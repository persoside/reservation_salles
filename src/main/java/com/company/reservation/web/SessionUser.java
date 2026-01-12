package com.company.reservation.web;

import com.company.reservation.entity.User;
import com.company.reservation.entity.UserRole;

import java.io.Serializable;

public class SessionUser implements Serializable {

    public static final String ATTRIBUTE = "AUTH_USER";

    private final Long id;
    private final String username;
    private final String fullName;
    private final UserRole role;

    public SessionUser(Long id, String username, String fullName, UserRole role) {
        this.id = id;
        this.username = username;
        this.fullName = fullName;
        this.role = role;
    }

    public static SessionUser from(User user) {
        return new SessionUser(user.getId(), user.getUsername(), user.getFullName(), user.getRole());
    }

    public Long getId() {
        return id;
    }

    public String getUsername() {
        return username;
    }

    public String getFullName() {
        return fullName;
    }

    public UserRole getRole() {
        return role;
    }

    public boolean isAdmin() {
        return role == UserRole.ADMIN;
    }
}
