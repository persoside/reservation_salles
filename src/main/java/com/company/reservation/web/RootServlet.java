package com.company.reservation.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "RootServlet", urlPatterns = {"/", ""}, loadOnStartup = 1)
public class RootServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String requestURI = req.getRequestURI();
        String contextPath = req.getContextPath();
        String path = requestURI.substring(contextPath.length());
        
        // Only handle root path, let default servlet handle static resources
        if (path.equals("/") || path.isEmpty()) {
            SessionUser sessionUser = (SessionUser) req.getSession().getAttribute(SessionUser.ATTRIBUTE);
            if (sessionUser == null) {
                resp.sendRedirect(contextPath + "/login");
            } else {
                resp.sendRedirect(contextPath + "/dashboard");
            }
        } else {
            // Let default servlet handle other requests (static resources)
            req.getRequestDispatcher(path).forward(req, resp);
        }
    }
}
