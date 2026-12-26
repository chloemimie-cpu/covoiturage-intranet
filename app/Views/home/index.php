<?php
/**
 * @var array<int, array<string, mixed>> $trajets
 * @var array<string, mixed>|null $user
 */
?>
<h1 class="h3 mb-4">Trajets disponibles</h1>

<?php if ($trajets === []): ?>
    <p class="text-muted">Aucun trajet disponible pour le moment.</p>
<?php else: ?>
    <table class="table table-striped">
        <thead>
            <tr>
                <th>Départ</th>
                <th>Date de départ</th>
                <th>Arrivée</th>
                <th>Date d'arrivée</th>
                <th>Places disponibles</th>
            </tr>
        </thead>
        <tbody>
        <?php foreach ($trajets as $t): ?>
            <tr>
                <td><?= htmlspecialchars((string) $t['agence_depart']) ?></td>
                <td><?= htmlspecialchars((string) $t['date_depart']) ?></td>
                <td><?= htmlspecialchars((string) $t['agence_arrivee']) ?></td>
                <td><?= htmlspecialchars((string) $t['date_arrivee']) ?></td>
                <td><?= (int) $t['places_disponibles'] ?></td>
            </tr>
        <?php endforeach; ?>
        </tbody>
    </table>
<?php endif; ?> 