<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - MeetSpace</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <%@ include file="include/styles.jspf" %>
</head>
<body>
<div class="layout">
    <%@ include file="include/header.jspf" %>
    <main>
        <section class="page-heading">
            <div>
                <span class="eyebrow">Pilotage</span>
                <h1>Vue d'ensemble</h1>
                <p class="page-subtitle">Gardez un coup d’avance sur les demandes de salles, les créneaux critiques et les décisions à prendre.</p>
            </div>
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/reservations"><i class="fas fa-plus"></i> Nouvelle réservation</a>
        </section>

        <div class="grid grid-2">
            <div class="card">
                <span class="heading-chip"><i class="fas fa-door-open"></i> Inventaire</span>
                <h3 style="margin:0.4rem 0;font-size:2.6rem;background:var(--primary-gradient);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;">${roomsCount}</h3>
                <p class="page-subtitle">Salles actives dans l'écosystème</p>
            </div>
            <div class="card">
                <span class="heading-chip"><i class="fas fa-calendar-check"></i> ${isAdmin ? 'À traiter' : 'Mes demandes'}</span>
                <h3 style="margin:0.4rem 0;font-size:2.6rem;background:var(--primary-gradient);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;">${fn:length(myReservations)}</h3>
                <p class="page-subtitle">
                    <c:choose>
                        <c:when test="${isAdmin}">
                            Réservations nécessitant une décision
                        </c:when>
                        <c:otherwise>
                            Derniers créneaux déposés
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>
        </div>

        <div class="card">
            <div class="page-heading" style="margin-bottom:1rem;">
                <div>
                    <span class="eyebrow">Feed</span>
                    <h2 style="margin:0;">Réservations récentes</h2>
                </div>
            </div>
            <c:if test="${empty myReservations}">
                <p class="page-subtitle">Aucune réservation pour le moment.</p>
            </c:if>
            <c:if test="${not empty myReservations}">
                <div class="table-wrapper">
                    <table>
                        <thead>
                        <tr>
                            <th>Salle</th>
                            <th>Début</th>
                            <th>Fin</th>
                            <th>Statut</th>
                            <c:if test="${isAdmin}">
                                <th>Utilisateur</th>
                            </c:if>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="reservation" items="${myReservations}" end="4">
                            <tr>
                                <td>${reservation.room.name}</td>
                                <td>${reservation.startDateTime}</td>
                                <td>${reservation.endDateTime}</td>
                                <td><span class="badge ${reservation.status.name().toLowerCase()}">${reservation.status}</span></td>
                                <c:if test="${isAdmin}">
                                    <td>${reservation.owner.fullName}</td>
                                </c:if>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>
        </div>
    </main>
</div>
</body>
</html>
