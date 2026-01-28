package daoimpl;

import dao.AbstractDAO;
import dao.FavoriteDAO;
import entity.Favorite;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import utils.XJPA;

import java.util.List;

public class FavoriteDAOImpl extends AbstractDAO<Favorite, String> implements FavoriteDAO {
    public FavoriteDAOImpl() {
        super(Favorite.class);
    }


    @Override
    public List<Favorite> findByUserId(String userId) {
        EntityManager em = XJPA.getEntityManager();
        try {

            String jpql = "SELECT f FROM Favorite f JOIN FETCH f.video WHERE f.user.id = :uid";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("uid", userId);
            return query.getResultList();
        } finally {
            em.close();
        }

    }

    @Override
    public List<Favorite> findAll() {
        EntityManager em = XJPA.getEntityManager();
        try {
            // Sử dụng JOIN FETCH để nạp luôn thông tin Video và User
            String jpql = "SELECT f FROM Favorite f JOIN FETCH f.video JOIN FETCH f.user";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
}
