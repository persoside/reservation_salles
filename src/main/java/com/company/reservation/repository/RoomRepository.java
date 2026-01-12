package com.company.reservation.repository;

import com.company.reservation.entity.Room;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class RoomRepository {

    @PersistenceContext(unitName = "roomPU")
    private EntityManager entityManager;

    public Optional<Room> findById(Long id) {
        return Optional.ofNullable(entityManager.find(Room.class, id));
    }

    public Optional<Room> findByName(String name) {
        return entityManager.createQuery("""
                        SELECT r FROM Room r WHERE LOWER(r.name) = LOWER(:name)
                """, Room.class)
                .setParameter("name", name)
                .getResultStream()
                .findFirst();
    }

    public List<Room> findAll() {
        return entityManager.createQuery("SELECT r FROM Room r ORDER BY r.name", Room.class)
                .getResultList();
    }

    public Room save(Room room) {
        if (room.getId() == null) {
            entityManager.persist(room);
            return room;
        }
        return entityManager.merge(room);
    }

    public void delete(Long id) {
        findById(id).ifPresent(entityManager::remove);
    }
}
