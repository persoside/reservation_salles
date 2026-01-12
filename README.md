## Plateforme de réservation de salles (Jakarta EE)

### Objectifs fonctionnels
1. Authentifier les utilisateurs (rôles `ADMIN` et `USER`).
2. Lister les salles disponibles avec leur capacité.
3. Permettre la réservation d’une salle sur un créneau précis.
4. Refuser automatiquement toute réservation qui chevauche un créneau existant.
5. Permettre aux administrateurs de gérer salles et utilisateurs.

### Architecture en couches
| Couche | Technologies | Responsabilités |
| --- | --- | --- |
| Présentation | Servlets + JSP/EL + JSTL, Validation JS côté client | Collecte des saisies, navigation, rendu HTML |
| Métier | EJB (@Stateless) + CDI | Règles métier (conflits horaires, autorisations), orchestration transactionnelle |
| Persistance | JPA/Hibernate, `persistence.xml`, DAO | Mapping objet-relationnel, requêtes, contraintes d’intégrité |

### Modèle de données
- **User** (`id`, `username`, `passwordHash`, `role`)
- **Room** (`id`, `name`, `capacity`, `location`, `equipment`)
- **Reservation** (`id`, `room`, `owner`, `startDateTime`, `endDateTime`, `status`)

### Flux principaux
1. **Connexion** : `LoginServlet` → `AuthService` → session + redirection dashboard.
2. **Consultation salles** : `RoomServlet` → `RoomService` → JSP `rooms.jsp`.
3. **Réservation** : `ReservationServlet` → `ReservationService` (validation + check conflits) → JPA.
4. **Administration** : `AdminServlet` pour CRUD salles/utilisateurs (protégé par filtre de rôle).

### Validation & règles
- Validation client via `reservation.js` (format date/heure, champs requis).
- Validation serveur dans `ReservationService` (créneau complet, cohérence dates, disponibilité salle).
- Conflits détectés par requête JPA (`ReservationRepository#findConflicts`).

### Sécurité
- Authentification formulaire → hash BCrypt.
- `AuthFilter` protège les URLs sensibles.
- `RoleFilter` restreint `/admin/*`.
- Sessions HTTPS recommandées côté serveur (WildFly/Payara).

### Déploiement
1. `mvn clean package`
2. Déployer le WAR sur WildFly/Payara.
3. Configurer datasource `java:/jdbc/RoomDS`.
4. Créer utilisateurs initiaux via script SQL ou import JPA.

**📖 Guides de déploiement** :
- [DEPLOYMENT.md](DEPLOYMENT.md) - Guide complet de déploiement
- [MYSQL_SETUP.md](MYSQL_SETUP.md) - Guide rapide pour MySQL

### Prochaines étapes
- ✅ Implémentation complète des Servlets/EJB/JPA
- ✅ Interface d'administration (AdminServlet)
- ✅ Scripts de déploiement et documentation
- ⏳ Ajout de tests Arquillian ou integration tests
