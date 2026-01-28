package dao;

import entity.Video;

import java.util.List;

public interface VideoDAO extends CrudDAO<Video, String> {
    List<Video> findByKeyword(String videoKeyWord);

    List<Video> findTop10dislike();

    List<Video> findTop10();

    List<Video> findByYear(int year);
}
