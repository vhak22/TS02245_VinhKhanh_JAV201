package servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.FavoriteDAO;
import daoimpl.FavoriteDAOImpl;
import entity.Favorite;
import org.apache.commons.beanutils.BeanUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.UserDAO;
import daoimpl.UserDAOImpl;
import entity.User;

@WebServlet({
        "/crud/index",
        "/crud/edit/*",
        "/crud/create",
        "/crud/update",
        "/crud/delete",
        "/crud/reset"
})
public class UserCRUDServlet extends HttpServlet {

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8"); // Đảm bảo tiếng Việt

        UserDAO dao = new UserDAOImpl();
        FavoriteDAO favDao = new FavoriteDAOImpl();

        User form = new User();
        String message = "";
        String path = req.getServletPath();

        // Populate dữ liệu từ form (nếu có) vào Bean
        try {
            BeanUtils.populate(form, req.getParameterMap());
        } catch (Exception e) {
            e.printStackTrace();
        }

        String tempId = form.getId(); // Dùng để load danh sách yêu thích

        // Xử lý logic dựa trên đường dẫn
        try {
            if (path.contains("edit")) {
                // Lấy ID từ URL: /crud/edit/User01
                String pathInfo = req.getPathInfo();
                if (pathInfo != null && pathInfo.length() > 1) {
                    String id = pathInfo.substring(1);
                    User existUser = dao.findById(id);
                    if (existUser != null) {
                        form = existUser;
                        tempId = id;
                        message = "Đang chỉnh sửa người dùng: " + id;
                    }
                }
            } else if (path.contains("create")) {
                if (dao.findById(form.getId()) != null) {
                    message = "Lỗi: Mã người dùng (" + form.getId() + ") đã tồn tại!";
                } else {
                    dao.create(form);
                    message = "Thêm mới thành công!";
                    form = new User(); // Reset form sau khi thêm
                }
            } else if (path.contains("update")) {
                if (dao.findById(form.getId()) == null) {
                    message = "Lỗi: Người dùng không tồn tại để cập nhật!";
                } else {
                    dao.update(form);
                    message = "Cập nhật thành công người dùng: " + form.getId();
                    tempId = form.getId();
                }
            } else if (path.contains("delete")) {
                // ID có thể đến từ form (hidden) hoặc param url (?id=...)
                // BeanUtils đã map vào form.getId() rồi
                if (form.getId() != null && !form.getId().isEmpty()) {
                    dao.deleteById(form.getId());
                    message = "Xóa thành công người dùng: " + form.getId();
                    form = new User(); // Reset form
                } else {
                    message = "Lỗi: Không tìm thấy ID để xóa!";
                }
            } else if (path.contains("reset")) {
                form = new User();
                message = "Đã làm mới form";
            }
        } catch (Exception e) {
            message = "Đã xảy ra lỗi: " + e.getMessage();
            e.printStackTrace();
        }

        // Đẩy dữ liệu ra view
        req.setAttribute("message", message);
        req.setAttribute("user", form); // Đối tượng hiển thị trên form input
        req.setAttribute("users", dao.findAll()); // Danh sách hiển thị bảng

        // Logic hiển thị danh sách yêu thích (nếu có User đang chọn)
        if (tempId != null && !tempId.isEmpty()) {
            req.setAttribute("favorites", favDao.findByUserId(tempId));
        }
        req.setAttribute("favTabList", favDao.findAll());

        req.getRequestDispatcher("/views/user-crud.jsp").forward(req, resp);
    }
}