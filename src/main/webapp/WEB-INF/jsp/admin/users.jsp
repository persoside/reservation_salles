<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des utilisateurs - MeetSpace</title>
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
                <h1>Gestion des utilisateurs</h1>
                <p class="page-subtitle">Créez, modifiez et supprimez les comptes utilisateurs de la plateforme.</p>
            </div>
        </section>
        <c:if test="${param.success == '1'}">
            <div class="alert alert-success"><i class="fas fa-check-circle"></i> Opération réussie</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error"><i class="fas fa-exclamation-circle"></i> ${error}</div>
        </c:if>

        <div class="card">
            <div class="page-heading" style="margin-bottom:1rem;">
                <div>
                    <span class="eyebrow">Utilisateurs</span>
                    <h2 style="margin:0;"><i class="fas fa-list"></i> Liste des utilisateurs</h2>
                </div>
            </div>
            <div class="table-wrapper">
                <table>
                <thead>
                <tr>
                    <th>Nom d'utilisateur</th>
                    <th>Nom complet</th>
                    <th>Email</th>
                    <th>Rôle</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="user" items="${users}">
                    <tr>
                        <td>${user.username}</td>
                        <td>${user.fullName}</td>
                        <td>${user.email}</td>
                        <td><span class="badge ${user.role.name().toLowerCase()}">${user.role}</span></td>
                        <td>
                            <div style="display:flex;gap:0.5rem;flex-wrap:wrap;">
                                <button class="btn btn-outline" data-user-id="${user.id}" data-username="${fn:escapeXml(user.username)}" data-fullname="${fn:escapeXml(user.fullName)}" data-email="${fn:escapeXml(user.email)}" data-role="${user.role}" onclick="editUserFromButton(this)"><i class="fas fa-edit"></i> Modifier</button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/users" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="userId" value="${user.id}">
                                    <button class="btn btn-outline" type="submit" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur ?')" style="color:var(--danger);border-color:var(--danger);"><i class="fas fa-trash"></i> Supprimer</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
        </div>

        <div class="card">
            <div class="page-heading" style="margin-bottom:1rem;">
                <div>
                    <span class="eyebrow">Création</span>
                    <h2 style="margin:0;" id="formTitle"><i class="fas fa-user-plus"></i> Ajouter un utilisateur</h2>
                </div>
            </div>
            <form method="post" action="${pageContext.request.contextPath}/admin/users" id="userForm">
                <input type="hidden" name="action" value="create" id="formAction">
                <input type="hidden" name="userId" id="userId">
                
                <label for="username">Nom d'utilisateur</label>
                <input id="username" name="username" required minlength="3" maxlength="40">

                <label for="password">Mot de passe</label>
                <input id="password" name="password" type="password" minlength="6">
                <small id="passwordHint" style="display:none;">Laissez vide pour ne pas modifier le mot de passe lors de la mise à jour</small>

                <label for="fullName">Nom complet</label>
                <input id="fullName" name="fullName" required minlength="3" maxlength="80">

                <label for="email">Email</label>
                <input id="email" name="email" type="email" required>

                <label for="role">Rôle</label>
                <select id="role" name="role" required>
                    <c:forEach var="role" items="${roles}">
                        <option value="${role}">${role}</option>
                    </c:forEach>
                </select>

                <button class="btn btn-primary" type="submit" id="submitBtn"><i class="fas fa-check"></i> Créer</button>
                <button class="btn btn-outline" type="button" onclick="resetForm()" id="cancelBtn" style="display:none;"><i class="fas fa-times"></i> Annuler</button>
            </form>
        </div>
    </main>
</div>
<script>
    function editUserFromButton(button) {
        const id = button.getAttribute('data-user-id');
        const username = button.getAttribute('data-username');
        const fullName = button.getAttribute('data-fullname');
        const email = button.getAttribute('data-email');
        const role = button.getAttribute('data-role');
        editUser(id, username, fullName, email, role);
    }
    
    function editUser(id, username, fullName, email, role) {
        document.getElementById('formTitle').innerHTML = '<i class="fas fa-edit"></i> Modifier un utilisateur';
        document.getElementById('formAction').value = 'update';
        document.getElementById('userId').value = id;
        document.getElementById('username').value = username;
        document.getElementById('password').value = '';
        document.getElementById('password').required = false;
        document.getElementById('passwordHint').style.display = 'block';
        document.getElementById('fullName').value = fullName;
        document.getElementById('email').value = email;
        document.getElementById('role').value = role;
        document.getElementById('submitBtn').innerHTML = '<i class="fas fa-check"></i> Mettre à jour';
        document.getElementById('cancelBtn').style.display = 'inline-block';
        document.getElementById('userForm').scrollIntoView({ behavior: 'smooth' });
    }

    function resetForm() {
        document.getElementById('formTitle').innerHTML = '<i class="fas fa-user-plus"></i> Ajouter un utilisateur';
        document.getElementById('formAction').value = 'create';
        document.getElementById('userId').value = '';
        document.getElementById('userForm').reset();
        document.getElementById('password').required = true;
        document.getElementById('passwordHint').style.display = 'none';
        document.getElementById('submitBtn').innerHTML = '<i class="fas fa-check"></i> Créer';
        document.getElementById('cancelBtn').style.display = 'none';
    }
</script>
</body>
</html>

