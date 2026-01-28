package daoimpl;

import dao.AbstractDAO;
import dao.VideoDAO;
import entity.Share;
import entity.User;
import entity.Video;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import utils.XJPA;

import java.util.ArrayList;
import java.util.List;

public class VideoDAOImpl extends AbstractDAO<Video, String> implements VideoDAO {
    public VideoDAOImpl() {
        super(Video.class);
    }


    //    public List<Video> findByYear(int year) {
//        EntityManager em = XJPA.getEntityManager();
//
//        String jpql = "SELECT DISTINCT s.video FROM Share s WHERE YEAR(s.shareDate) = :year ORDER BY s.shareDate DESC";
//        TypedQuery query = em.createQuery(jpql, Video.class);
//        query.setParameter("year", year);
//        for (Object i : query.getResultList()) {
//            System.out.println(
//                    i
//            );
//        }
//
//        return query.getResultList();
//
//
//    }
    @Override
    public List<Video> findByYear(int year) {
        EntityManager em = XJPA.getEntityManager();
        try {
            // Lấy những Video có Id nằm trong danh sách các video được share năm :year
            String jpql = "SELECT v FROM Video v WHERE v.id IN (" +
                    "  SELECT s.video.id FROM Share s " +
                    "  WHERE YEAR(s.shareDate) = :year" +
                    ") ORDER BY v.id DESC"; // Bạn có thể sắp xếp theo v.id hoặc trường khác của Video

            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            query.setParameter("year", year);

            return query.getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Video> findByKeyword(String videoKeyWord) {
        EntityManager em = XJPA.getEntityManager();
        try {
            String jpql = "SELECT o FROM Video o WHERE LOWER(o.title) LIKE LOWER(:videoKey) ORDER BY o.id DESC";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            query.setParameter("videoKey", "%" + videoKeyWord + "%");
            return query.getResultList();
        } catch (Exception e) {
            return null; // Trả về null nếu không tìm thấy User nào
        }
    }

    @Override
    public List<Video> findTop10dislike() {
        EntityManager em = XJPA.getEntityManager();
        try {
            String jpql = "SELECT v FROM Video v WHERE v.favorites IS EMPTY";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            return query.getResultList();
        } catch (Exception e) {
            return null; // Trả về null nếu không tìm thấy User nào
        }
    }

    @Override
    public List<Video> findTop10() {
        EntityManager em = XJPA.getEntityManager();
        try {
            String jpqlIds = "SELECT f.video.id FROM Favorite f " +
                    "GROUP BY f.video.id " +
                    "ORDER BY COUNT(f) DESC";

            List<String> topIds = em.createQuery(jpqlIds, String.class)
                    .setMaxResults(10)
                    .getResultList();

            if (topIds.isEmpty()) return new ArrayList<>();

            // Bước 2: Lấy thông tin chi tiết các Video dựa trên danh sách ID đã tìm được
            String jpqlVideos = "SELECT v FROM Video v WHERE v.id IN :ids";
            List<Video> result = em.createQuery(jpqlVideos, Video.class)
                    .setParameter("ids", topIds)
                    .getResultList();

            // Lưu ý: Toán tử IN không giữ thứ tự, chúng ta cần sắp xếp lại theo đúng top 1-10
            result.sort((v1, v2) -> Integer.compare(topIds.indexOf(v1.getId()), topIds.indexOf(v2.getId())));
            return result;
        } catch (Exception e) {
            return null; // Trả về null nếu không tìm thấy User nào
        }
    }
}
