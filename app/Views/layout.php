<?php
/**
 * @var string $title
 * @var array<string, mixed>|null $user
 * @var array<string, string>|null $flash
 * @var string $content
 */
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= htmlspecialchars($title) ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100">

<nav class="navbar navbar-dark bg-primary px-3">
    <a class="navbar-brand" href="<?= ($user['role'] ?? '') === 'admin' ? '/admin' : '/' ?>">Covoiturage</a>

    <div class="d-flex align-items-center gap-2 text-white">
        <?php if ($user === null): ?>
            <a href="/login" class="btn btn-light btn-sm">Connexion</a>
        <?php elseif ($user['role'] === 'admin'): ?>
            <a href="/admin/utilisateurs" class="btn btn-outline-light btn-sm">Utilisateurs</a>
            <a href="/admin/agences" class="btn btn-outline-light btn-sm">Agences</a>
            <a href="/admin/trajets" class="btn btn-outline-light btn-sm">Trajets</a>
            <form method="post" action="/logout" class="m-0">
                <button class="btn btn-light btn-sm">Déconnexion</button>
            </form>
        <?php else: ?>
            <a href="/trajets/nouveau" class="btn btn-light btn-sm">Proposer un trajet</a>
            <span><?= htmlspecialchars($user['prenom'] . ' ' . $user['nom']) ?></span>
            <form method="post" action="/logout" class="m-0">
                <button class="btn btn-outline-light btn-sm">Déconnexion</button>
            </form>
        <?php endif; ?>
    </div>
</nav>

<main class="container my-4 flex-grow-1">
    <?php if ($flash !== null): ?>
        <div class="alert alert-<?= $flash['type'] === 'error' ? 'danger' : 'success' ?>">
            <?= htmlspecialchars($flash['message']) ?>
        </div>
    <?php endif; ?>

    <?= $content ?>
</main>

<footer class="bg-light text-center py-3">
    Covoiturage &copy; <?= date('Y') ?>
</footer>

</body>
</html>