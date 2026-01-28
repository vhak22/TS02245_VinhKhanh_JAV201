package daoimpl;

import dao.AbstractDAO;
import dao.ShareDAO;
import entity.Share;
import jakarta.persistence.EntityManager;
import utils.XJPA;

public class ShareDAOImpl extends AbstractDAO<Share, String> implements ShareDAO {


    public ShareDAOImpl() {
        super(Share.class);
    }
}
