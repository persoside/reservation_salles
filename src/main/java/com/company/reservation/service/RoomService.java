package com.company.reservation.service;

import com.company.reservation.entity.Room;
import com.company.reservation.repository.RoomRepository;
import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import jakarta.validation.constraints.NotBlank;

import java.util.List;
import java.util.Optional;

@Stateless
public class RoomService {

    @Inject
    private RoomRepository roomRepository;

    public List<Room> listRooms() {
        return roomRepository.findAll();
    }

    public Optional<Room> find(Long id) {
        return roomRepository.findById(id);
    }

    public Room createRoom(@NotBlank String name, int capacity, String location, String equipment) {
        Room room = new Room();
        room.setName(name);
        room.setCapacity(capacity);
        room.setLocation(location);
        room.setEquipment(equipment);
        return roomRepository.save(room);
    }

    public Room updateRoom(Room room) {
        return roomRepository.save(room);
    }

    public void deleteRoom(Long id) {
        roomRepository.delete(id);
    }
}
