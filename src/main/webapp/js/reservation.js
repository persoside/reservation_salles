const form = document.getElementById('reservationForm');
if (form) {
    form.addEventListener('submit', (event) => {
        const start = new Date(form.startDateTime.value);
        const end = new Date(form.endDateTime.value);
        if (!form.roomId.value) {
            alert('Merci de choisir une salle.');
            event.preventDefault();
            return;
        }
        if (isNaN(start.getTime()) || isNaN(end.getTime())) {
            alert('Merci de saisir des dates valides.');
            event.preventDefault();
            return;
        }
        if (start >= end) {
            alert('La date de début doit précéder la date de fin.');
            event.preventDefault();
        }
    });
}

// Amélioration des formulaires de changement de statut
document.addEventListener('DOMContentLoaded', function() {
    const statusForms = document.querySelectorAll('.status-form');
    statusForms.forEach(form => {
        const select = form.querySelector('.status-select');
        const originalValue = select.value;
        
        select.addEventListener('change', function() {
            if (this.value !== originalValue) {
                form.querySelector('button').style.background = 'var(--primary-gradient)';
                form.querySelector('button').style.transform = 'scale(1.05)';
            } else {
                form.querySelector('button').style.background = '';
                form.querySelector('button').style.transform = '';
            }
        });
        
        form.addEventListener('submit', function(e) {
            const button = this.querySelector('button');
            button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> En cours...';
            button.disabled = true;
        });
    });
});