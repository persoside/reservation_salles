package com.company.reservation.web;

import com.company.reservation.service.ReservationService;
import com.company.reservation.service.RoomService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "DashboardServlet", urlPatterns = "/dashboard")
public class DashboardServlet extends HttpServlet {

    @Inject
    private RoomService roomService;

    @Inject
    private ReservationService reservationService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        SessionUser sessionUser = (SessionUser) req.getSession().getAttribute(SessionUser.ATTRIBUTE);
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.setAttribute("roomsCount", roomService.listRooms().size());
        req.setAttribute("myReservations",
                sessionUser.isAdmin()
                        ? reservationService.listAll()
                        : reservationService.listForUser(sessionUser.getId()));
        req.setAttribute("isAdmin", sessionUser.isAdmin());
        req.getRequestDispatcher("/WEB-INF/jsp/dashboard.jsp").forward(req, resp);
    }
}
