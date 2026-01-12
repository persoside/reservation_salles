package com.company.reservation.repository;

import com.company.reservation.entity.Reservation;
import com.company.reservation.entity.ReservationStatus;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class ReservationRepository {

    @PersistenceContext(unitName = "roomPU")
    private EntityManager entityManager;

    public Optional<Reservation> findById(Long id) {
        return Optional.ofNullable(entityManager.find(Reservation.class, id));
    }

    public List<Reservation> findForRoomBetween(Long roomId, LocalDateTime start, LocalDateTime end) {
        return entityManager.createQuery("""
                        SELECT r FROM Reservation r
                        WHERE r.room.id = :roomId
                        AND r.status IN (:pendingStatus, :approvedStatus)
                        AND r.startDateTime < :end
                        AND r.endDateTime > :start
                        ORDER BY r.startDateTime
                """, Reservation.class)
                .setParameter("roomId", roomId)
                .setParameter("start", start)
                .setParameter("end", end)
                .setParameter("pendingStatus", ReservationStatus.PENDING)
                .setParameter("approvedStatus", ReservationStatus.APPROVED)
                .getResultList();
    }

    public List<Reservation> findAllForUser(Long userId) {
        return entityManager.createQuery("""
                        SELECT r FROM Reservation r
                        WHERE r.owner.id = :userId
                        ORDER BY r.startDateTime DESC
                """, Reservation.class)
                .setParameter("userId", userId)
                .getResultList();
    }

    public List<Reservation> findAll() {
        return entityManager.createQuery("""
                        SELECT r FROM Reservation r
                        ORDER BY r.startDateTime DESC
                """, Reservation.class)
                .getResultList();
    }

    public Reservation save(Reservation reservation) {
        if (reservation.getId() == null) {
            entityManager.persist(reservation);
            return reservation;
        }
        return entityManager.merge(reservation);
    }
}
