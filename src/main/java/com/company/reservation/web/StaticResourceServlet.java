package com.company.reservation.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

@WebServlet(name = "StaticResourceServlet", urlPatterns = {"/css/*", "/js/*"})
public class StaticResourceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null) {
            pathInfo = req.getRequestURI().substring(req.getContextPath().length());
        }
        
        // Determine content type
        String contentType = "text/plain";
        if (pathInfo.endsWith(".css")) {
            contentType = "text/css; charset=UTF-8";
        } else if (pathInfo.endsWith(".js")) {
            contentType = "text/javascript; charset=UTF-8";
        }
        
        resp.setContentType(contentType);
        resp.setCharacterEncoding("UTF-8");
        
        // Get resource from webapp
        InputStream resourceStream = getServletContext().getResourceAsStream(pathInfo);
        if (resourceStream == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Resource not found: " + pathInfo);
            return;
        }
        
        try (OutputStream out = resp.getOutputStream();
             InputStream in = resourceStream) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = in.read(buffer)) != -1) {
                out.write(buffer, 0, bytesRead);
            }
        }
    }
}

