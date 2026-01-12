<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administration - MeetSpace</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <%@ include file="../include/styles.jspf" %>
</head>
<body>
<div class="layout">
    <%@ include file="../include/header.jspf" %>
    <main>
        <section class="page-heading">
            <div>
                <span class="eyebrow">Administration</span>
                <h1>Panneau de contrôle</h1>
                <p class="page-subtitle">Gérez les utilisateurs, les salles et surveillez l'activité de la plateforme.</p>
            </div>
        </section>
        <div class="grid grid-2">
            <div class="card">
                <span class="heading-chip"><i class="fas fa-users"></i> Utilisateurs</span>
                <h3 style="margin:0.4rem 0;font-size:2.6rem;background:var(--primary-gradient);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;">${usersCount}</h3>
                <p class="page-subtitle">Utilisateurs enregistrés</p>
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/admin/users" style="margin-top:1rem;"><i class="fas fa-cog"></i> Gérer les utilisateurs</a>
            </div>
            <div class="card">
                <span class="heading-chip"><i class="fas fa-door-open"></i> Salles</span>
                <h3 style="margin:0.4rem 0;font-size:2.6rem;background:var(--primary-gradient);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;">${roomsCount}</h3>
                <p class="page-subtitle">Salles disponibles</p>
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/admin/rooms" style="margin-top:1rem;"><i class="fas fa-cog"></i> Gérer les salles</a>
            </div>
        </div>
    </main>
</div>
</body>
</html>

