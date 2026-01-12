<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Réservations - MeetSpace</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <%@ include file="include/styles.jspf" %>
</head>
<body>
<div class="layout">
    <%@ include file="include/header.jspf" %>
    <main>
        <section class="page-heading">
            <div>
                <span class="eyebrow">Planification</span>
                <h1>Réservations</h1>
                <p class="page-subtitle">Soumettez un créneau et suivez vos demandes. Les administrateurs peuvent piloter les statuts en un clic.</p>
            </div>
        </section>

        <div class="grid" style="grid-template-columns: 1fr 1.8fr;gap:2rem;">
            <div class="card">
                <span class="heading-chip">Créer une demande</span>
                <h3 style="margin:0.4rem 0;">Nouvelle réservation</h3>
                <c:if test="${not empty error}">
                    <div class="alert alert-error"><i class="fas fa-exclamation-circle"></i> ${error}</div>
                </c:if>
                <form id="reservationForm" method="post" action="${pageContext.request.contextPath}/reservations" class="grid" style="grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:1rem;">
                    <input type="hidden" name="action" value="create">
                    <div style="grid-column:1 / -1;">
                        <label for="roomId">Salle</label>
                        <select id="roomId" name="roomId" required>
                            <option value="">Sélectionnez…</option>
                            <c:forEach var="room" items="${rooms}">
                                <option value="${room.id}">${room.name} · ${room.capacity} places</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div>
                        <label for="startDateTime">Début</label>
                        <input id="startDateTime" type="datetime-local" name="startDateTime" required>
                    </div>

                    <div>
                        <label for="endDateTime">Fin</label>
                        <input id="endDateTime" type="datetime-local" name="endDateTime" required>
                    </div>

                    <div style="grid-column:1 / -1;">
                        <button type="submit" class="btn btn-primary" style="width:100%;"><i class="fas fa-check"></i> Réserver</button>
                    </div>
                </form>
            </div>

            <div class="card">
                <div class="page-heading" style="margin-bottom:1.5rem;">
                    <div>
                        <span class="heading-chip"><i class="fas fa-history"></i> ${isAdmin ? 'À traiter' : 'Mes créneaux'}</span>
                        <h3 style="margin:0.4rem 0;">Historique des réservations</h3>
                    </div>
                </div>
                <c:if test="${param.success == '1'}">
                    <div class="alert alert-success"><i class="fas fa-check-circle"></i> Réservation enregistrée avec succès.</div>
                </c:if>
                <c:if test="${empty reservations}">
                    <div style="text-align:center;padding:3rem 1rem;color:var(--muted);">
                        <i class="fas fa-calendar-times" style="font-size:3rem;margin-bottom:1rem;opacity:0.3;"></i>
                        <p style="font-size:1.1rem;margin:0;">Aucune réservation pour le moment.</p>
                    </div>
                </c:if>
                <c:if test="${not empty reservations}">
                    <div class="table-wrapper">
                        <table>
                            <thead>
                            <tr>
                                <th><i class="fas fa-door-open"></i> Salle</th>
                                <th><i class="fas fa-calendar-alt"></i> Début</th>
                                <th><i class="fas fa-calendar-check"></i> Fin</th>
                                <th><i class="fas fa-info-circle"></i> Statut</th>
                                <c:if test="${isAdmin}">
                                    <th><i class="fas fa-user"></i> Demandeur</th>
                                    <th><i class="fas fa-cog"></i> Actions</th>
                                </c:if>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="reservation" items="${reservations}">
                                <tr>
                                    <td>
                                        <strong>${reservation.room.name}</strong>
                                        <small style="display:block;color:var(--muted);font-size:0.85rem;margin-top:0.25rem;">
                                            <i class="fas fa-users"></i> ${reservation.room.capacity} places
                                        </small>
                                    </td>
                                    <td>
                                        <div style="font-weight:500;">${reservation.startDateTime}</div>
                                    </td>
                                    <td>
                                        <div style="font-weight:500;">${reservation.endDateTime}</div>
                                    </td>
                                    <td>
                                        <span class="badge ${reservation.status.name().toLowerCase()}">
                                            <i class="fas fa-${reservation.status.name() == 'APPROVED' ? 'check-circle' : reservation.status.name() == 'PENDING' ? 'clock' : 'times-circle'}"></i>
                                            ${reservation.status}
                                        </span>
                                    </td>
                                    <c:if test="${isAdmin}">
                                        <td>
                                            <div style="display:flex;align-items:center;gap:0.5rem;">
                                                <div style="width:32px;height:32px;border-radius:50%;background:var(--primary-gradient);display:grid;place-items:center;color:white;font-weight:600;font-size:0.85rem;">
                                                    ${fn:substring(reservation.owner.fullName, 0, 1)}
                                                </div>
                                                <span>${reservation.owner.fullName}</span>
                                            </div>
                                        </td>
                                        <td>
                                            <form method="post" action="${pageContext.request.contextPath}/reservations" class="status-form" data-reservation-id="${reservation.id}">
                                                <input type="hidden" name="action" value="status">
                                                <input type="hidden" name="reservationId" value="${reservation.id}">
                                                <div style="display:flex;gap:0.5rem;align-items:center;flex-wrap:nowrap;">
                                                    <select name="status" class="status-select" style="min-width:140px;padding:0.5rem;border-radius:var(--radius-sm);border:2px solid var(--border);font-size:0.85rem;font-weight:500;flex-shrink:0;">
                                                        <c:forEach var="status" items="${statuses}">
                                                            <option value="${status}" ${status == reservation.status ? 'selected' : ''}>${status}</option>
                                                        </c:forEach>
                                                    </select>
                                                    <button class="btn btn-primary" type="submit" style="padding:0.5rem 1rem;font-size:0.85rem;white-space:nowrap;flex-shrink:0;">
                                                        <i class="fas fa-check"></i> Appliquer
                                                    </button>
                                                </div>
                                            </form>
                                        </td>
                                    </c:if>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:if>
            </div>
        </div>
    </main>
</div>
<script src="${pageContext.request.contextPath}/js/reservation.js"></script>
</body>
</html>
