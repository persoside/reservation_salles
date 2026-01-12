package com.company.reservation.service;

import com.company.reservation.entity.User;
import com.company.reservation.entity.UserRole;
import com.company.reservation.repository.UserRepository;
import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import jakarta.validation.ValidationException;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import org.mindrot.jbcrypt.BCrypt;

import java.util.Optional;

@Stateless
public class AuthService {

    @Inject
    private UserRepository userRepository;

    public Optional<User> authenticate(@NotBlank String username, @NotBlank String password) {
        return userRepository.findByUsername(username)
                .filter(user -> BCrypt.checkpw(password, user.getPasswordHash()));
    }

    public User createUser(@NotBlank String username,
                           @NotBlank String password,
                           @NotBlank String fullName,
                           @NotBlank String email,
                           @NotNull UserRole role) {
        if (userRepository.findByUsername(username).isPresent()) {
            throw new ValidationException("Ce nom d'utilisateur existe déjà");
        }
        User user = new User();
        user.setUsername(username);
        user.setPasswordHash(hash(password));
        user.setFullName(fullName);
        user.setEmail(email);
        user.setRole(role);
        return userRepository.save(user);
    }

    public User updateUser(Long userId,
                           String username,
                           String password,
                           String fullName,
                           String email,
                           UserRole role) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ValidationException("Utilisateur introuvable"));
        
        if (username != null && !username.isBlank()) {
            Optional<User> existingUser = userRepository.findByUsername(username);
            if (existingUser.isPresent() && !existingUser.get().getId().equals(userId)) {
                throw new ValidationException("Ce nom d'utilisateur existe déjà");
            }
            user.setUsername(username);
        }
        if (password != null && !password.isBlank()) {
            user.setPasswordHash(hash(password));
        }
        if (fullName != null && !fullName.isBlank()) {
            user.setFullName(fullName);
        }
        if (email != null && !email.isBlank()) {
            user.setEmail(email);
        }
        if (role != null) {
            user.setRole(role);
        }
        return userRepository.save(user);
    }

    public void deleteUser(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ValidationException("Utilisateur introuvable"));
        userRepository.delete(userId);
    }

    public java.util.List<User> listAllUsers() {
        return userRepository.findAll();
    }

    public Optional<User> findUser(Long userId) {
        return userRepository.findById(userId);
    }

    private String hash(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt());
    }
}
