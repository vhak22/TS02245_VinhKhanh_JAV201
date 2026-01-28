package utils;

import jakarta.servlet.*;

import java.io.IOException;

public class Filter2 implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) throws IOException, ServletException {
        // Yêu cầu đề bài: Filter2 đọc và in ra console
        Object value = req.getAttribute("hello");
        System.out.println("Filter2 nhận được: " + value);

        chain.doFilter(req, resp);
    }

    @Override
    public void destroy() {
    }
}