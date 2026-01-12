<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Salles - MeetSpace</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <%@ include file="include/styles.jspf" %>
</head>
<body>
<div class="layout">
    <%@ include file="include/header.jspf" %>
    <main>
        <section class="page-heading">
            <div>
                <span class="eyebrow">Capacités</span>
                <h1>Inventaire des salles</h1>
                <p class="page-subtitle">Visualisez vos espaces disponibles et gardez un historique propre des capacités et équipements.</p>
            </div>
            <c:if test="${isAdmin}">
                <span class="heading-chip">Mode admin</span>
            </c:if>
        </section>

        <div class="card">
            <div class="table-wrapper">
                <table>
                    <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Capacité</th>
                        <th>Emplacement</th>
                        <th>Équipements</th>
                        <c:if test="${isAdmin}">
                            <th>Actions</th>
                        </c:if>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="room" items="${rooms}">
                        <tr>
                            <td>${room.name}</td>
                            <td>${room.capacity}</td>
                            <td>${room.location}</td>
                            <td>${room.equipment}</td>
                            <c:if test="${isAdmin}">
                                <td>
                                    <form method="post" action="${pageContext.request.contextPath}/rooms" style="display:flex;gap:.4rem;">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="roomId" value="${room.id}">
                                        <button class="btn btn-outline" type="submit"><i class="fas fa-trash"></i> Supprimer</button>
                                    </form>
                                </td>
                            </c:if>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <c:if test="${isAdmin}">
            <div class="card">
                <span class="heading-chip">Nouvelle salle</span>
                <h3 style="margin:0.4rem 0;">Créer un espace</h3>
                <p class="page-subtitle">Définissez les caractéristiques essentielles pour garder l’inventaire cohérent.</p>
                <c:if test="${not empty error}">
                    <div class="alert alert-error"><i class="fas fa-exclamation-circle"></i> ${error}</div>
                </c:if>
                <form method="post" action="${pageContext.request.contextPath}/rooms" class="grid" style="grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:1rem;">
                    <input type="hidden" name="action" value="create">
                    <div>
                        <label for="name">Nom</label>
                        <input id="name" name="name" required minlength="3">
                    </div>
                    <div>
                        <label for="capacity">Capacité</label>
                        <input id="capacity" name="capacity" type="number" min="1" required>
                    </div>
                    <div>
                        <label for="location">Emplacement</label>
                        <input id="location" name="location" required>
                    </div>
                    <div>
                        <label for="equipment">Équipements</label>
                        <input id="equipment" name="equipment" placeholder="TV, VC, Whiteboard...">
                    </div>
                    <div style="grid-column:1 / -1;text-align:right;">
                        <button class="btn btn-primary" type="submit"><i class="fas fa-plus"></i> Créer</button>
                    </div>
                </form>
            </div>
        </c:if>
    </main>
</div>
</body>
</html>
