package com.company.reservation.web;

import com.company.reservation.service.RoomService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.ValidationException;

import java.io.IOException;

@WebServlet(name = "RoomServlet", urlPatterns = "/rooms")
public class RoomServlet extends HttpServlet {

    @Inject
    private RoomService roomService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        SessionUser sessionUser = requireUser(req, resp);
        if (sessionUser == null) {
            return;
        }
        populateModel(req, sessionUser);
        req.getRequestDispatcher("/WEB-INF/jsp/rooms.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        SessionUser sessionUser = requireUser(req, resp);
        if (sessionUser == null) {
            return;
        }
        if (!sessionUser.isAdmin()) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès refusé");
            return;
        }
        try {
            String action = req.getParameter("action");
            if ("create".equals(action)) {
                roomService.createRoom(
                        req.getParameter("name"),
                        Integer.parseInt(req.getParameter("capacity")),
                        req.getParameter("location"),
                        req.getParameter("equipment"));
            } else if ("delete".equals(action)) {
                Long roomId = Long.valueOf(req.getParameter("roomId"));
                roomService.deleteRoom(roomId);
            }
            resp.sendRedirect(req.getContextPath() + "/rooms");
        } catch (ValidationException | IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            populateModel(req, sessionUser);
            req.getRequestDispatcher("/WEB-INF/jsp/rooms.jsp").forward(req, resp);
        }
    }

    private SessionUser requireUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        SessionUser sessionUser = (SessionUser) req.getSession().getAttribute(SessionUser.ATTRIBUTE);
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
        }
        return sessionUser;
    }

    private void populateModel(HttpServletRequest req, SessionUser sessionUser) {
        req.setAttribute("rooms", roomService.listRooms());
        req.setAttribute("isAdmin", sessionUser.isAdmin());
    }
}
