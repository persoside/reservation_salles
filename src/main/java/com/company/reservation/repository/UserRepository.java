package com.company.reservation.repository;

import com.company.reservation.entity.User;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class UserRepository {

    @PersistenceContext(unitName = "roomPU")
    private EntityManager entityManager;

    public Optional<User> findById(Long id) {
        return Optional.ofNullable(entityManager.find(User.class, id));
    }

    public Optional<User> findByUsername(String username) {
        return entityManager.createQuery("""
                        SELECT u FROM User u WHERE LOWER(u.username) = LOWER(:username)
                """, User.class)
                .setParameter("username", username)
                .getResultStream()
                .findFirst();
    }

    public List<User> findAll() {
        return entityManager.createQuery("SELECT u FROM User u ORDER BY u.username", User.class)
                .getResultList();
    }

    public long count() {
        return entityManager.createQuery("SELECT COUNT(u) FROM User u", Long.class)
                .getSingleResult();
    }

    public User save(User user) {
        if (user.getId() == null) {
            entityManager.persist(user);
            return user;
        }
        return entityManager.merge(user);
    }

    public void delete(Long id) {
        findById(id).ifPresent(entityManager::remove);
    }
}
