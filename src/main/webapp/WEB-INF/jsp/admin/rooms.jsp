<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des salles - MeetSpace</title>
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
                <h1>Gestion des salles</h1>
                <p class="page-subtitle">Créez, modifiez et supprimez les salles disponibles pour les réservations.</p>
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
                    <span class="eyebrow">Inventaire</span>
                    <h2 style="margin:0;"><i class="fas fa-list"></i> Liste des salles</h2>
                </div>
            </div>
            <div class="table-wrapper">
                <table>
                <thead>
                <tr>
                    <th>Nom</th>
                    <th>Capacité</th>
                    <th>Emplacement</th>
                    <th>Équipements</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="room" items="${rooms}">
                    <tr>
                        <td>${room.name}</td>
                        <td>${room.capacity}</td>
                        <td>${room.location}</td>
                        <td>${room.equipment}</td>
                        <td>
                            <div style="display:flex;gap:0.5rem;flex-wrap:wrap;">
                                <button class="btn btn-outline" data-room-id="${room.id}" data-name="${fn:escapeXml(room.name)}" data-capacity="${room.capacity}" data-location="${fn:escapeXml(room.location)}" data-equipment="${fn:escapeXml(room.equipment)}" onclick="editRoomFromButton(this)"><i class="fas fa-edit"></i> Modifier</button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/rooms" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="roomId" value="${room.id}">
                                    <button class="btn btn-outline" type="submit" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette salle ?')" style="color:var(--danger);border-color:var(--danger);"><i class="fas fa-trash"></i> Supprimer</button>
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
                    <h2 style="margin:0;" id="formTitle"><i class="fas fa-plus-circle"></i> Ajouter une salle</h2>
                </div>
            </div>
            <form method="post" action="${pageContext.request.contextPath}/admin/rooms" id="roomForm">
                <input type="hidden" name="action" value="create" id="formAction">
                <input type="hidden" name="roomId" id="roomId">
                
                <label for="name">Nom</label>
                <input id="name" name="name" required minlength="3" maxlength="80">

                <label for="capacity">Capacité</label>
                <input id="capacity" name="capacity" type="number" min="1" required>

                <label for="location">Emplacement</label>
                <input id="location" name="location" required>

                <label for="equipment">Équipements</label>
                <input id="equipment" name="equipment">

                <button class="btn btn-primary" type="submit" id="submitBtn"><i class="fas fa-check"></i> Créer</button>
                <button class="btn btn-outline" type="button" onclick="resetForm()" id="cancelBtn" style="display:none;"><i class="fas fa-times"></i> Annuler</button>
            </form>
        </div>
    </main>
</div>
<script>
    function editRoomFromButton(button) {
        const id = button.getAttribute('data-room-id');
        const name = button.getAttribute('data-name');
        const capacity = button.getAttribute('data-capacity');
        const location = button.getAttribute('data-location');
        const equipment = button.getAttribute('data-equipment');
        editRoom(id, name, capacity, location, equipment);
    }
    
    function editRoom(id, name, capacity, location, equipment) {
        document.getElementById('formTitle').innerHTML = '<i class="fas fa-edit"></i> Modifier une salle';
        document.getElementById('formAction').value = 'update';
        document.getElementById('roomId').value = id;
        document.getElementById('name').value = name;
        document.getElementById('capacity').value = capacity;
        document.getElementById('location').value = location;
        document.getElementById('equipment').value = equipment || '';
        document.getElementById('submitBtn').innerHTML = '<i class="fas fa-check"></i> Mettre à jour';
        document.getElementById('cancelBtn').style.display = 'inline-block';
        document.getElementById('roomForm').scrollIntoView({ behavior: 'smooth' });
    }

    function resetForm() {
        document.getElementById('formTitle').innerHTML = '<i class="fas fa-plus-circle"></i> Ajouter une salle';
        document.getElementById('formAction').value = 'create';
        document.getElementById('roomId').value = '';
        document.getElementById('roomForm').reset();
        document.getElementById('submitBtn').innerHTML = '<i class="fas fa-check"></i> Créer';
        document.getElementById('cancelBtn').style.display = 'none';
    }
</script>
</body>
</html>

