package com.company.reservation.service;

import com.company.reservation.entity.Reservation;
import com.company.reservation.entity.ReservationStatus;
import com.company.reservation.entity.Room;
import com.company.reservation.repository.ReservationRepository;
import com.company.reservation.repository.RoomRepository;
import com.company.reservation.repository.UserRepository;
import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import jakarta.validation.ValidationException;

import java.time.LocalDateTime;
import java.util.List;

@Stateless
public class ReservationService {

    @Inject
    private ReservationRepository reservationRepository;

    @Inject
    private RoomRepository roomRepository;

    @Inject
    private UserRepository userRepository;

    public Reservation createReservation(Long roomId, Long ownerId,
                                         LocalDateTime start, LocalDateTime end) {
        validateDates(start, end);
        Room room = roomRepository.findById(roomId)
                .orElseThrow(() -> new ValidationException("Salle introuvable"));
        var owner = userRepository.findById(ownerId)
                .orElseThrow(() -> new ValidationException("Utilisateur introuvable"));
        ensureNoConflict(room.getId(), start, end);

        Reservation reservation = new Reservation();
        reservation.setRoom(room);
        reservation.setOwner(owner);
        reservation.setStartDateTime(start);
        reservation.setEndDateTime(end);
        reservation.setStatus(ReservationStatus.PENDING);
        return reservationRepository.save(reservation);
    }

    public Reservation updateStatus(Long reservationId, ReservationStatus status) {
        Reservation reservation = reservationRepository.findById(reservationId)
                .orElseThrow(() -> new ValidationException("Réservation introuvable"));
        reservation.setStatus(status);
        return reservationRepository.save(reservation);
    }

    public List<Reservation> listAll() {
        return reservationRepository.findAll();
    }

    public List<Reservation> listForUser(Long userId) {
        if (userId == null) {
            throw new ValidationException("Utilisateur invalide");
        }
        return reservationRepository.findAllForUser(userId);
    }

    private void validateDates(LocalDateTime start, LocalDateTime end) {
        if (start == null || end == null) {
            throw new ValidationException("Merci de saisir une date de début et de fin.");
        }
        if (!start.isBefore(end)) {
            throw new ValidationException("La date de début doit précéder la date de fin.");
        }
        if (start.isBefore(LocalDateTime.now())) {
            throw new ValidationException("Les réservations ne peuvent pas être dans le passé.");
        }
    }

    private void ensureNoConflict(Long roomId, LocalDateTime start, LocalDateTime end) {
        boolean conflict = !reservationRepository
                .findForRoomBetween(roomId, start, end)
                .isEmpty();
        if (conflict) {
            throw new ValidationException("Ce créneau est déjà réservé.");
        }
    }
}
