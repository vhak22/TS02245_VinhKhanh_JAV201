package servlet;

import dao.UserDAO;
import daoimpl.UserDAOImpl;
import entity.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet({
        "/find/login",
})
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String emailOrId = req.getParameter("idEmail");
        String passWord = req.getParameter("passWord");

        // 1. Kiểm tra đầu vào trống
        if (emailOrId == null || emailOrId.trim().isEmpty() || passWord == null || passWord.trim().isEmpty()) {
            req.setAttribute("error", "Vui lòng nhập đầy đủ thông tin");
            req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
            return;
        }

        User u = userDAO.findByEmailorId(emailOrId);

        // 2. Kiểm tra người dùng tồn tại và so sánh mật khẩu bằng .equals()
        if (u != null && u.getPassword().equals(passWord)) {
            // Đăng nhập thành công
            HttpSession session = req.getSession();
            session.setAttribute("user", u);

            if (u.isAdmin()) {
                resp.sendRedirect(req.getContextPath() + "/find/index");
            } else {
                resp.sendRedirect(req.getContextPath() + "/crud/index");
            }
        } else {
            // 3. Sai tài khoản HOẶC sai mật khẩu (gộp chung để bảo mật)
            req.setAttribute("error", "Sai tài khoản hoặc mật khẩu");
            req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
        }
    }

}
