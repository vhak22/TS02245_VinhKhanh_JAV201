package dao;

import entity.User;

public interface UserDAO extends CrudDAO<User, String> {
    public User findByEmailorId(String idOrEmail);
}
