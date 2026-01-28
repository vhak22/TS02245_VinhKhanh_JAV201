package daoimpl;

import dao.AbstractDAO;
import dao.CrudDAO;
import dao.LogDAO;
import entity.Log;

public class LogDAOImpl extends AbstractDAO<Log, String> implements LogDAO {
    public LogDAOImpl() {
        super(Log.class);
    }
}
