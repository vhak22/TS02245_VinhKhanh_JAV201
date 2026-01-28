package servlet;

import dao.ShareDAO;
import dao.UserDAO;
import dao.VideoDAO;
import daoimpl.ShareDAOImpl;
import daoimpl.UserDAOImpl;
import daoimpl.VideoDAOImpl;
import entity.User;
import entity.Video;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet({
        "/find/index",
        "/find/user",
        "/find/video",
        "/find/share"
})
public class JpqlServlet extends HttpServlet {

    // Khởi tạo DAO
    private final UserDAO userDAO = new UserDAOImpl();
    private final VideoDAO videoDAO = new VideoDAOImpl();
    private final ShareDAO shareDAO = new ShareDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        // Mặc định load dữ liệu năm 2024
        loadCommonData(req, 2024);

        // Mặc định active tab đầu tiên nếu không có tham số
        req.setAttribute("activeTab", "userTab");

        req.getRequestDispatcher("/views/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String path = req.getServletPath();
        String tab = req.getParameter("currentTab");

        // Xử lý năm (Year): Mặc định là 2024 nếu không nhập hoặc lỗi
        int year = 2024;
        String yearParam = req.getParameter("year");
        try {
            if (yearParam != null && !yearParam.isEmpty()) {
                year = Integer.parseInt(yearParam);
            }
        } catch (NumberFormatException e) {
            year = 2024;
        }

        // Logic xử lý từng form
        if (path.contains("user")) {
            String id = req.getParameter("userId");
            User user = userDAO.findByEmailorId(id);
            req.setAttribute("u", user);
            req.setAttribute("message", "Kết quả tìm kiếm User: " + id);

        } else if (path.contains("video")) {
            String key = req.getParameter("vKey");
            List<Video> videoList = videoDAO.findByKeyword(key);
            req.setAttribute("Videos", videoList);
            req.setAttribute("message", "Kết quả tìm kiếm Video: " + key);

        } else if (path.contains("share")) {
            // Chỉ cần load lại data theo năm mới ở bước loadCommonData bên dưới
            req.setAttribute("message", "Báo cáo chia sẻ năm: " + year);
        }

        // Nạp dữ liệu chung cho trang (Top list, Reports...)
        loadCommonData(req, year);

        // Giữ lại tab đang active
        req.setAttribute("activeTab", tab);

        req.getRequestDispatcher("/views/index.jsp").forward(req, resp);
    }

    // Hàm hỗ trợ nạp dữ liệu dùng chung cho cả doGet và doPost
    private void loadCommonData(HttpServletRequest req, int year) {
        req.setAttribute("Top10", videoDAO.findTop10());
        req.setAttribute("Top10dislike", videoDAO.findTop10dislike());

        // Tìm video được chia sẻ theo năm (cho tab findShare)
        req.setAttribute("shares", videoDAO.findByYear(year));

        // Chi tiết chia sẻ (cho tab findVideoDetail) - Có thể cần truyền năm vào hàm này nếu DAO hỗ trợ
        // Hiện tại shareDAO.findDetail() đang lấy tất cả hoặc theo logic mặc định trong DAO
        List<Object[]> listDetail = shareDAO.findDetail();
        req.setAttribute("detailVideo", listDetail);

        req.setAttribute("titleDetail", "Thống kê video chia sẻ năm " + year);
        // Gửi lại năm để hiển thị trên ô input
        req.setAttribute("selectedYear", year);
    }
}