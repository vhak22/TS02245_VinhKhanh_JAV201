package daoimpl;

import dao.AbstractDAO;
import dao.ShareDAO;
import entity.Share;
import entity.Test;
import entity.Video;
import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;
import jakarta.persistence.TypedQuery;
import utils.XJPA;

import java.util.List;

public class ShareDAOImpl extends AbstractDAO<Share, String> implements ShareDAO {


    public ShareDAOImpl() {
        super(Share.class);
    }

    @Override
    public List<Object[]> findDetail() {
        EntityManager em = XJPA.getEntityManager();
        try {
            String jpql = "SELECT s.video.title, COUNT(s), MIN(s.shareDate), MAX(s.shareDate) " +
                    "FROM Share s " +
                    "GROUP BY s.video.title";

            // SỬA: Bỏ <Test> hoặc <Share>, dùng Query thuần
            Query query = em.createQuery(jpql);

            return query.getResultList();
        } finally {
            em.close();
        }
    }
}



