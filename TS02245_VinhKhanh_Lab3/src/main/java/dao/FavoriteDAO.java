package dao;

import entity.Favorite;

import java.util.List;

public interface FavoriteDAO extends CrudDAO<Favorite, String>{
    List<Favorite> findByUserId(String userId);

}
