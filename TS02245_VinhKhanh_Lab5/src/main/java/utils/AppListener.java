package utils;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;

@WebListener
public class AppListener implements ServletContextListener, HttpSessionListener {


    String path = "C:/Users/nhukhue/IdeaProjects/JAV201/TS02245_VinhKhanh_Lab5/visitors.txt";

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        Integer visitors = 0;
        try {
            Path p = Paths.get(path);
            if (Files.exists(p)) {
                List<String> lines = Files.readAllLines(p);
                if (!lines.isEmpty()) {
                    visitors = Integer.valueOf(lines.get(0));
                }
            }
        } catch (Exception e) {
            visitors = 0; // Nếu lỗi hoặc file chưa có thì bắt đầu từ 0
            e.printStackTrace();
        }

        // Chia sẻ qua application scope với tên "visitors" [cite: 32]
        ServletContext app = sce.getServletContext();
        app.setAttribute("visitors", visitors);
        System.out.println("Server started. Current visitors: " + visitors);
    }

    // 3. Phương thức sessionCreated: Chạy mỗi khi có người dùng mới mở trình duyệt vào web
    @Override
    public void sessionCreated(HttpSessionEvent se) {
        // Lấy application scope từ session
        ServletContext app = se.getSession().getServletContext();

        // Lấy số đếm hiện tại
        Integer visitors = (Integer) app.getAttribute("visitors");

        // Tăng số đếm lên 1 [cite: 33]
        visitors++;

        // Cập nhật lại vào application scope [cite: 33]
        app.setAttribute("visitors", visitors);
        System.out.println("New session created. Visitors count: " + visitors);
    }

    // 4. Phương thức contextDestroyed: Chạy 1 lần khi Server tắt (Stop)
    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        ServletContext app = sce.getServletContext();
        Integer visitors = (Integer) app.getAttribute("visitors");

        try {

            Path p = Paths.get(path);
            // Tạo thư mục nếu chưa có (nếu cần)
            if (Files.notExists(p.getParent())) {
                Files.createDirectories(p.getParent());
            }
            Files.write(p, String.valueOf(visitors).getBytes());
            System.out.println("Server stopped. Saved visitors: " + visitors);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
    }
}