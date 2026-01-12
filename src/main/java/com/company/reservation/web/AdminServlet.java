package com.company.reservation.web;

import com.company.reservation.entity.UserRole;
import com.company.reservation.service.AuthService;
import com.company.reservation.service.RoomService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.ValidationException;

import java.io.IOException;

@WebServlet(name = "AdminServlet", urlPatterns = "/admin/*")
public class AdminServlet extends HttpServlet {

    @Inject
    private RoomService roomService;

    @Inject
    private AuthService authService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        SessionUser sessionUser = requireUser(req, resp);
        if (sessionUser == null) {
            return;
        }
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            showAdminDashboard(req, resp);
        } else if (pathInfo.equals("/users")) {
            showUsersManagement(req, resp);
        } else if (pathInfo.equals("/rooms")) {
            showRoomsManagement(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        SessionUser sessionUser = requireUser(req, resp);
        if (sessionUser == null) {
            return;
        }
        String pathInfo = req.getPathInfo();
        String action = req.getParameter("action");
        
        if (pathInfo == null || pathInfo.equals("/")) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        
        try {
            if (pathInfo.equals("/users")) {
                handleUserAction(req, resp, action);
            } else if (pathInfo.equals("/rooms")) {
                handleRoomAction(req, resp, action);
            } else {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (ValidationException | IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            if (pathInfo.equals("/users")) {
                showUsersManagement(req, resp);
            } else if (pathInfo.equals("/rooms")) {
                showRoomsManagement(req, resp);
            }
        }
    }

    private void handleUserAction(HttpServletRequest req, HttpServletResponse resp, String action) throws IOException, ServletException {
        if ("create".equals(action)) {
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            String fullName = req.getParameter("fullName");
            String email = req.getParameter("email");
            UserRole role = UserRole.valueOf(req.getParameter("role"));
            authService.createUser(username, password, fullName, email, role);
            resp.sendRedirect(req.getContextPath() + "/admin/users?success=1");
        } else if ("update".equals(action)) {
            Long userId = Long.valueOf(req.getParameter("userId"));
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            String fullName = req.getParameter("fullName");
            String email = req.getParameter("email");
            UserRole role = UserRole.valueOf(req.getParameter("role"));
            authService.updateUser(userId, username, password, fullName, email, role);
            resp.sendRedirect(req.getContextPath() + "/admin/users?success=1");
        } else if ("delete".equals(action)) {
            Long userId = Long.valueOf(req.getParameter("userId"));
            authService.deleteUser(userId);
            resp.sendRedirect(req.getContextPath() + "/admin/users?success=1");
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Action inconnue");
        }
    }

    private void handleRoomAction(HttpServletRequest req, HttpServletResponse resp, String action) throws IOException, ServletException {
        if ("create".equals(action)) {
            String name = req.getParameter("name");
            int capacity = Integer.parseInt(req.getParameter("capacity"));
            String location = req.getParameter("location");
            String equipment = req.getParameter("equipment");
            roomService.createRoom(name, capacity, location, equipment);
            resp.sendRedirect(req.getContextPath() + "/admin/rooms?success=1");
        } else if ("update".equals(action)) {
            Long roomId = Long.valueOf(req.getParameter("roomId"));
            var room = roomService.find(roomId)
                    .orElseThrow(() -> new ValidationException("Salle introuvable"));
            room.setName(req.getParameter("name"));
            room.setCapacity(Integer.parseInt(req.getParameter("capacity")));
            room.setLocation(req.getParameter("location"));
            room.setEquipment(req.getParameter("equipment"));
            roomService.updateRoom(room);
            resp.sendRedirect(req.getContextPath() + "/admin/rooms?success=1");
        } else if ("delete".equals(action)) {
            Long roomId = Long.valueOf(req.getParameter("roomId"));
            roomService.deleteRoom(roomId);
            resp.sendRedirect(req.getContextPath() + "/admin/rooms?success=1");
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Action inconnue");
        }
    }

    private void showAdminDashboard(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("usersCount", authService.listAllUsers().size());
        req.setAttribute("roomsCount", roomService.listRooms().size());
        req.getRequestDispatcher("/WEB-INF/jsp/admin/dashboard.jsp").forward(req, resp);
    }

    private void showUsersManagement(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("users", authService.listAllUsers());
        req.setAttribute("roles", UserRole.values());
        req.getRequestDispatcher("/WEB-INF/jsp/admin/users.jsp").forward(req, resp);
    }

    private void showRoomsManagement(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("rooms", roomService.listRooms());
        req.getRequestDispatcher("/WEB-INF/jsp/admin/rooms.jsp").forward(req, resp);
    }

    private SessionUser requireUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        SessionUser sessionUser = (SessionUser) req.getSession().getAttribute(SessionUser.ATTRIBUTE);
        if (sessionUser == null || !sessionUser.isAdmin()) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès refusé");
            return null;
        }
        return sessionUser;
    }
}

