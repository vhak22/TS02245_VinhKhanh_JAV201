package servlet;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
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
        "/user/crud/index",
        "/user/crud/edit/*",
        "/user/crud/create",
        "/user/crud/update",
        "/user/crud/delete",
        "/user/crud/reset" })

public class UserCRUDServlet extends HttpServlet {
    // @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        UserDAO dao = new UserDAOImpl();
        FavoriteDAO favDao = new FavoriteDAOImpl();

        List<Favorite> favList =new ArrayList<>();
        User form = new User();
        String tempId = "";
        try {
            BeanUtils.populate(form, req.getParameterMap());
        } catch (Exception e) {
            e.printStackTrace();
        }
        String message = "Enter user information";
        String path = req.getServletPath();
        if (path.contains("edit")) {
            String id = req.getPathInfo().substring(1);
            message = "Edit: " + id;
            form = dao.findById(id);
            tempId = id;
        } else if (path.contains("create")) {
            if (dao.findById(form.getId()) != null) {
                req.setAttribute("message", "Lỗi: Mã người dùng đã tồn tại!");
            } else {
                try {
                    dao.create(form);
                    message = "Thêm mới thành công!";
                } catch (Exception e) {
                    message = "Lỗi: Email này đã được sử dụng bởi người dùng khác!";
                }
            }
        } else if (path.contains("update")) {
            message = "Update: " + form.getId();
            tempId = form.getId();
            dao.update(form);
            form = new User();
        } else if (path.contains("delete")) {
            message = "Delete: " + form.getId();
            dao.deleteById(form.getId());
            form = new User();
        } else if (path.contains("reset")) {
            form = new User();

        }


        req.setAttribute("message", message);
        req.setAttribute("user", form);
        req.setAttribute("users", dao.findAll());
        req.setAttribute("favorites", favDao.findByUserId(tempId));
        req.setAttribute("favTabList", favDao.findAll());
        req.getRequestDispatcher("/views/user-crud.jsp").forward(req, resp);
    }
}
