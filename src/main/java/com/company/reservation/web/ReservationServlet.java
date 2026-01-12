package com.company.reservation.web;

import com.company.reservation.entity.ReservationStatus;
import com.company.reservation.entity.Room;
import com.company.reservation.service.ReservationService;
import com.company.reservation.service.RoomService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.ValidationException;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet(name = "ReservationServlet", urlPatterns = "/reservations")
public class ReservationServlet extends HttpServlet {

    private static final DateTimeFormatter FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    @Inject
    private ReservationService reservationService;

    @Inject
    private RoomService roomService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        SessionUser sessionUser = requireUser(req, resp);
        if (sessionUser == null) {
            return;
        }
        populateModel(req, sessionUser);
        req.getRequestDispatcher("/WEB-INF/jsp/reservations.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        SessionUser sessionUser = requireUser(req, resp);
        if (sessionUser == null) {
            return;
        }
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            handleCreateReservation(req, resp, sessionUser);
        } else if ("status".equals(action) && sessionUser.isAdmin()) {
            handleStatusUpdate(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Action inconnue");
        }
    }

    private void handleCreateReservation(HttpServletRequest req, HttpServletResponse resp, SessionUser sessionUser) throws IOException, ServletException {
        try {
            Long roomId = Long.valueOf(req.getParameter("roomId"));
            LocalDateTime start = LocalDateTime.parse(req.getParameter("startDateTime"), FORMATTER);
            LocalDateTime end = LocalDateTime.parse(req.getParameter("endDateTime"), FORMATTER);
            reservationService.createReservation(roomId, sessionUser.getId(), start, end);
            resp.sendRedirect(req.getContextPath() + "/reservations?success=1");
        } catch (ValidationException | IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            populateModel(req, sessionUser);
            try {
                req.getRequestDispatcher("/WEB-INF/jsp/reservations.jsp").forward(req, resp);
            } catch (ServletException ex) {
                throw new IOException(ex);
            }
        }
    }

    private void handleStatusUpdate(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long reservationId = Long.valueOf(req.getParameter("reservationId"));
        ReservationStatus status = ReservationStatus.valueOf(req.getParameter("status"));
        reservationService.updateStatus(reservationId, status);
        resp.sendRedirect(req.getContextPath() + "/reservations");
    }

    private SessionUser requireUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        SessionUser sessionUser = (SessionUser) req.getSession().getAttribute(SessionUser.ATTRIBUTE);
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
        }
        return sessionUser;
    }

    private void populateModel(HttpServletRequest req, SessionUser sessionUser) {
        List<Room> rooms = roomService.listRooms();
        req.setAttribute("rooms", rooms);
        req.setAttribute("isAdmin", sessionUser.isAdmin());
        req.setAttribute("reservations", sessionUser.isAdmin()
                ? reservationService.listAll()
                : reservationService.listForUser(sessionUser.getId()));
        req.setAttribute("statuses", ReservationStatus.values());
    }
}
