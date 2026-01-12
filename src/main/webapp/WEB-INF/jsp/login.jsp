<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - MeetSpace</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <%@ include file="include/styles.jspf" %>
</head>
<body class="login-body">
<div class="login-shell">
    <section class="login-hero">
        <span class="heading-chip">Plateforme interne</span>
        <h1>Progammation fluide de vos espaces</h1>
        <p>Réservez, approuvez et suivez chaque salle sans friction. Notifications instantanées, visibilité totale.</p>
        <ul>
            <li>Gestion granulaire des rôles</li>
            <li>Détection automatique des conflits</li>
            <li>Suivi en temps réel des demandes</li>
        </ul>
    </section>
    <div class="login-card">
        <h2>Connexion</h2>
        <p>Connectez-vous pour accéder au cockpit MeetSpace.</p>
        <c:if test="${not empty error}">
            <div class="alert alert-error"><i class="fas fa-exclamation-circle"></i> ${error}</div>
        </c:if>
        <form method="post" action="${pageContext.request.contextPath}/login">
            <label for="username">Identifiant</label>
            <input id="username" name="username" type="text" required minlength="3" placeholder="admin">

            <label for="password">Mot de passe</label>
            <input id="password" name="password" type="password" required minlength="6" placeholder="•••••••">

            <button type="submit" class="btn btn-primary" style="width:100%;"><i class="fas fa-sign-in-alt"></i> Se connecter</button>
        </form>
        <p class="login-hint">Admin: <strong>admin / Admin#123</strong><br>Utilisateur: <strong>user / User#123</strong></p>
    </div>
</div>
</body>
</html>
