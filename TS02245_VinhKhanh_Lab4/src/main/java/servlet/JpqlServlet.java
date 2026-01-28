package servlet;

import dao.ShareDAO;
import dao.UserDAO;
import dao.VideoDAO;
import daoimpl.ShareDAOImpl;
import daoimpl.UserDAOImpl;
import daoimpl.VideoDAOImpl;
import entity.Share;
import entity.User;
import entity.Video;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet({
        "/find/index",
        "/find/user/*",
        "/find/video/*",
})

public class JpqlServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        UserDAO userDAO = new UserDAOImpl();
        VideoDAO videoDAO = new VideoDAOImpl();
        ShareDAO shareDAO = new ShareDAOImpl();
        List<Object[]> list = shareDAO.findDetail();

        req.setAttribute("Top10", videoDAO.findTop10());
        req.setAttribute("Top10dislike", videoDAO.findTop10dislike());
        req.setAttribute("shares", videoDAO.findByYear(2024));
        req.setAttribute("titleDetail", "Video được chia sẽ năm 2024");
        req.setAttribute("detailVideo", list);
        req.getRequestDispatcher("/views/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserDAO userDAO = new UserDAOImpl();
        VideoDAO videoDAO = new VideoDAOImpl();
        User user = new User();
        List<Video> videoList = new ArrayList<>();
        ShareDAO shareDao = new ShareDAOImpl();
        String path = req.getServletPath();
        String message = "Enter user information";
        String tab = req.getParameter("currentTab");
        String year = req.getParameter("year");
        ShareDAO shareDAO = new ShareDAOImpl();
        List<Object[]> list = shareDAO.findDetail();


        if (path.contains("user")) {
            String id = req.getParameter("userId");
            message = "find user: " + id;
            user = userDAO.findByEmailorId(id);
        } else if (path.contains("video")) {
            String key = req.getParameter("vKey");
            message = "find video" + key;
            videoList = videoDAO.findByKeyword(key);
        }

        System.out.println(message);
        req.setAttribute("activeTab", tab);
        req.setAttribute("u", user);
        req.setAttribute("Videos", videoList);
        req.setAttribute("Top10", videoDAO.findTop10());
        req.setAttribute("Top10dislike", videoDAO.findTop10dislike());
        req.setAttribute("shares", videoDAO.findByYear(Integer.parseInt(year)));
        req.setAttribute("titleDetail", "Trình tìm kiếm video được chia sẽ theo năm");
        req.setAttribute("detailVideo", list);
        req.getRequestDispatcher("/views/index.jsp").forward(req, resp);
    }
}