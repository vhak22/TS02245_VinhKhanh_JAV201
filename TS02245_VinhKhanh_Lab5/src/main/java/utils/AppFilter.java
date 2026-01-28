package utils;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import entity.User; // Class User của bạn
import entity.Log;  // Class Log của bạn
import daoimpl.LogDAOImpl; // DAO để ghi log

import java.io.IOException;
import java.util.Date;

// Map cho tất cả các request
//@WebFilter("/*")
public class AppFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain)
            throws IOException, ServletException {

        // 1. Ép kiểu request
        HttpServletRequest httpRequest = (HttpServletRequest) req;

        // 2. Yêu cầu 1: Thiết lập UTF-8 cho tất cả các trang
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        // 3. Yêu cầu 2: Ghi log nếu đã đăng nhập
        HttpSession session = httpRequest.getSession();
        User user = (User) session.getAttribute("user"); // Lấy user từ session

        if (user != null) {
            try {
                // Tạo đối tượng Log (cấu trúc: Id, Url, Time, Username) [cite: 43]
                Log log = new Log();
                log.setUri(httpRequest.getRequestURI());
                log.setAccessTime(new Date()); // Thời gian hiện tại
                log.setUsername(user.getId()); // Hoặc user.getUsername() tùy entity của bạn

                LogDAOImpl dao = new LogDAOImpl();
                dao.create(log);

                System.out.println("Đã ghi log cho user: " + user.getId());
            } catch (Exception e) {
                e.printStackTrace(); // In lỗi nếu ghi log thất bại nhưng vẫn cho web chạy tiếp
            }
        }

        // 4. Cho phép request đi tiếp đến đích (Servlet/JSP)
        chain.doFilter(req, resp);
    }

    @Override
    public void destroy() {
    }
}