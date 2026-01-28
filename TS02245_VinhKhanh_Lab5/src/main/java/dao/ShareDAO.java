package dao;

import entity.Share;
import entity.Test;

import java.util.List;

public interface ShareDAO extends CrudDAO<Share, String> {
    List<Object[]> findDetail();
//    List<Share> findByYear(int year);
}
