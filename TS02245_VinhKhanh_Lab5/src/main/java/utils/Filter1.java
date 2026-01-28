package utils;

import jakarta.servlet.*;

import java.io.IOException;

public class Filter1 implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Khởi tạo nếu cần
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) throws IOException, ServletException {
        // Yêu cầu đề bài: Filter1 setAttribute
        req.setAttribute("hello", "Tôi là filter 1");
        System.out.println("Im filter1");
        chain.doFilter(req, resp);
    }

    @Override
    public void destroy() {
        // Hủy tài nguyên nếu cần
    }
}