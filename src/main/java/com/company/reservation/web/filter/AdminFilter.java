package com.company.reservation.web.filter;

import com.company.reservation.entity.UserRole;
import com.company.reservation.web.SessionUser;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebFilter(filterName = "AdminFilter", urlPatterns = "/admin/*")
public class AdminFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        SessionUser sessionUser = (SessionUser) httpRequest.getSession().getAttribute(SessionUser.ATTRIBUTE);
        if (sessionUser == null || sessionUser.getRole() != UserRole.ADMIN) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès refusé");
            return;
        }
        chain.doFilter(request, response);
    }
}
