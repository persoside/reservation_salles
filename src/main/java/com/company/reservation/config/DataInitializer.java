package com.company.reservation.config;

import com.company.reservation.entity.UserRole;
import com.company.reservation.repository.RoomRepository;
import com.company.reservation.repository.UserRepository;
import com.company.reservation.service.AuthService;
import jakarta.annotation.PostConstruct;
import jakarta.ejb.Singleton;
import jakarta.ejb.Startup;
import jakarta.inject.Inject;

@Singleton
@Startup
public class DataInitializer {

    @Inject
    private AuthService authService;

    @Inject
    private UserRepository userRepository;

    @Inject
    private RoomRepository roomRepository;

    @PostConstruct
    public void init() {
        createDefaultAdmin();
        createSampleRooms();
    }

    private void createDefaultAdmin() {
        if (userRepository.count() == 0) {
            authService.createUser("admin", "Admin#123", "Administrateur", "admin@company.com", UserRole.ADMIN);
            authService.createUser("user", "User#123", "Utilisateur Standard", "user@company.com", UserRole.USER);
        }
    }

    private void createSampleRooms() {
        if (roomRepository.findAll().isEmpty()) {
            roomRepository.save(buildRoom("Salle Atlas", 12, "Niveau 3", "TV 75\", Visioconf"));
            roomRepository.save(buildRoom("Salle Orion", 8, "Niveau 2", "Whiteboard, HDMI"));
            roomRepository.save(buildRoom("Auditorium", 80, "Rez-de-chaussée", "Projection 4K, Sonorisation"));
        }
    }

    private com.company.reservation.entity.Room buildRoom(String name, int capacity, String location, String equipment) {
        com.company.reservation.entity.Room room = new com.company.reservation.entity.Room();
        room.setName(name);
        room.setCapacity(capacity);
        room.setLocation(location);
        room.setEquipment(equipment);
        return room;
    }
}
