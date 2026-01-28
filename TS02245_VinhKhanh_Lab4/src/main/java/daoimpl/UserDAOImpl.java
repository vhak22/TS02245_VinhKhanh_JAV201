package daoimpl;

import dao.AbstractDAO;


import dao.UserDAO;

import entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import utils.XJPA;


public class UserDAOImpl extends AbstractDAO<User, String> implements UserDAO {

    public UserDAOImpl() {
        super(User.class);
    }

    @Override
    public User findByEmailorId(String idOrEmail) {
        EntityManager em = XJPA.getEntityManager();
        try {
            String jpql = "SELECT o FROM User o WHERE o.id = :username OR o.email = :email";
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            query.setParameter("username", idOrEmail);
            query.setParameter("email", idOrEmail);
            return query.getSingleResult();
        } catch (Exception e) {
            
            return null; // Trả về null nếu không tìm thấy User nào
        }
    }


}
