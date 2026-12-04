# Covoiturage inter-sites

Application intranet permettant aux employés de proposer et de consulter des trajets
afin de favoriser le covoiturage entre les sites de l'entreprise.

## Fonctionnalités

- Page d'accueil publique : trajets à venir ayant des places disponibles, triés par date de départ
- Employés connectés : détails d'un trajet (fenêtre modale), création, modification et suppression de leurs trajets
- Administrateur : liste des utilisateurs, gestion des agences, liste et suppression des trajets

## Prérequis

- PHP 8.1 ou supérieur (extensions `pdo_mysql`, `mbstring`)
- Composer
- MySQL ou MariaDB
- Node.js : uniquement pour modifier les styles Sass (le CSS compilé est fourni)

## Installation

1. Cloner le dépôt puis installer les dépendances PHP :
   ```
   git clone https://github.com/chloemimie-cpu/covoiturage-intranet.git
   cd covoiturage-intranet
   composer install
   ```
2. Créer le fichier de configuration :
   ```
   copy .env.example .env
   ```
   Renseigner dans `.env` l'hôte, le **port** de la base (3306 par défaut, 3307 avec certaines
   installations XAMPP), le nom d'utilisateur et le mot de passe.
3. Dans `database/01_creation.sql`, remplacer `CHANGE_MOI` par le mot de passe choisi 
   (le même que `DB_PASS` dans `.env`), puis créer la base et le jeu d'essai :
   ```
   mysql -u root -e "source database/01_creation.sql"
   mysql -u root --default-character-set=utf8mb4 -e "source database/02_alimentation.sql"
   ```
   (ajouter `--port=3307` si nécessaire)
4. Lancer l'application :
   ```
   composer start
   ```
   puis ouvrir http://localhost:8000

## Comptes de démonstration

| Rôle | Identifiant | Mot de passe |
|---|---|---|
| Administrateur | alexandre.martin@email.fr | Covoit2026! |
| Employé | sophie.dubois@email.fr | Covoit2026! |

## Tests et qualité du code

1. Créer la base de test : `mysql -u root -e "source database/03_base_de_test.sql"`
2. Lancer les tests PHPUnit : `composer test`
3. Lancer l'analyse statique PHPStan : `composer stan`

## Architecture

Architecture MVC avec le routeur `izniburak/router` :

- `public/` : point d'entrée (`index.php`) et ressources (CSS, JS)
- `app/Controllers/` : contrôleurs
- `app/Models/` : accès aux données (PDO, requêtes préparées)
- `app/Views/` : vues et gabarit
- `app/Core/` : code réutilisable (configuration, connexion, session, CSRF)
- `app/Validators/` : validation des données
- `database/` : scripts SQL
- `tests/` : tests PHPUnit
- `assets/scss/` : sources Sass (`_variables.scss` contient la palette)

## Sécurité

Mots de passe hachés (`password_hash`), requêtes préparées, échappement des sorties,
protection CSRF, contrôle des droits côté serveur, validation de toutes les entrées.

## Changer la palette de couleurs

Modifier les variables Bootstrap dans `assets/scss/_variables.scss`, puis :
```
npm install
npm run build:css
```