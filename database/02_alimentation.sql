USE covoiturage;

-- Jeu d'essai de l'application de covoiturage inter-sites
-- À exécuter après 01_creation.sql.

-- Empreinte (bcrypt) du mot de passe de test, commune à tous les comptes : Covoit2026!
SET @mdp = '$2y$10$Q/d6wXWVglKOeC1gLpydG.ILTen3iniI2wpzV/y.4McnySiz0xW9C';

-- Agences (ids 1 à 12 dans l'ordre)
INSERT INTO agences (nom) VALUES
('Paris'), ('Lyon'), ('Marseille'), ('Toulouse'), ('Nice'), ('Nantes'),
('Strasbourg'), ('Montpellier'), ('Bordeaux'), ('Lille'), ('Rennes'), ('Reims');

-- Employés (ids 1 à 20 dans l'ordre) : le premier est l'administrateur
INSERT INTO employes (nom, prenom, telephone, email, mot_de_passe, role) VALUES
('Martin',    'Alexandre', '0612345678', 'alexandre.martin@email.fr',  @mdp, 'admin'),
('Dubois',    'Sophie',    '0698765432', 'sophie.dubois@email.fr',     @mdp, 'employe'),
('Bernard',   'Julien',    '0622446688', 'julien.bernard@email.fr',    @mdp, 'employe'),
('Moreau',    'Camille',   '0611223344', 'camille.moreau@email.fr',    @mdp, 'employe'),
('Lefèvre',   'Lucie',     '0777889900', 'lucie.lefevre@email.fr',     @mdp, 'employe'),
('Leroy',     'Thomas',    '0655443322', 'thomas.leroy@email.fr',      @mdp, 'employe'),
('Roux',      'Chloé',     '0633221199', 'chloe.roux@email.fr',        @mdp, 'employe'),
('Petit',     'Maxime',    '0766778899', 'maxime.petit@email.fr',      @mdp, 'employe'),
('Garnier',   'Laura',     '0688776655', 'laura.garnier@email.fr',     @mdp, 'employe'),
('Dupuis',    'Antoine',   '0744556677', 'antoine.dupuis@email.fr',    @mdp, 'employe'),
('Lefebvre',  'Emma',      '0699887766', 'emma.lefebvre@email.fr',     @mdp, 'employe'),
('Fontaine',  'Louis',     '0655667788', 'louis.fontaine@email.fr',    @mdp, 'employe'),
('Chevalier', 'Clara',     '0788990011', 'clara.chevalier@email.fr',   @mdp, 'employe'),
('Robin',     'Nicolas',   '0644332211', 'nicolas.robin@email.fr',     @mdp, 'employe'),
('Gauthier',  'Marine',    '0677889922', 'marine.gauthier@email.fr',   @mdp, 'employe'),
('Fournier',  'Pierre',    '0722334455', 'pierre.fournier@email.fr',   @mdp, 'employe'),
('Girard',    'Sarah',     '0688665544', 'sarah.girard@email.fr',      @mdp, 'employe'),
('Lambert',   'Hugo',      '0611223366', 'hugo.lambert@email.fr',      @mdp, 'employe'),
('Masson',    'Julie',     '0733445566', 'julie.masson@email.fr',      @mdp, 'employe'),
('Henry',     'Arthur',    '0666554433', 'arthur.henry@email.fr',      @mdp, 'employe');

-- Trajets : les dates sont calculées à partir du jour d'installation,
-- pour que le jeu d'essai contienne toujours des trajets à venir.
-- (départ, arrivée, places totales, places dispo, id employé, id agence départ, id agence arrivée)
INSERT INTO trajets (date_depart, date_arrivee, places_total, places_disponibles, id_employe, id_agence_depart, id_agence_arrivee) VALUES
(TIMESTAMP(CURDATE() + INTERVAL 1 DAY,  '08:00:00'), TIMESTAMP(CURDATE() + INTERVAL 1 DAY,  '12:00:00'), 4, 3,  2,  1,  2),  -- Paris -> Lyon
(TIMESTAMP(CURDATE() + INTERVAL 1 DAY,  '14:00:00'), TIMESTAMP(CURDATE() + INTERVAL 1 DAY,  '17:30:00'), 3, 2,  3,  2,  3),  -- Lyon -> Marseille
(TIMESTAMP(CURDATE() + INTERVAL 1 DAY,  '08:30:00'), TIMESTAMP(CURDATE() + INTERVAL 1 DAY,  '12:30:00'), 3, 0,  4,  1,  2),  -- Paris -> Lyon, COMPLET
(TIMESTAMP(CURDATE() + INTERVAL 2 DAY,  '07:30:00'), TIMESTAMP(CURDATE() + INTERVAL 2 DAY,  '10:30:00'), 4, 4,  5,  4,  9),  -- Toulouse -> Bordeaux
(TIMESTAMP(CURDATE() + INTERVAL 3 DAY,  '09:00:00'), TIMESTAMP(CURDATE() + INTERVAL 3 DAY,  '10:30:00'), 3, 1,  6,  6, 11),  -- Nantes -> Rennes
(TIMESTAMP(CURDATE() + INTERVAL 4 DAY,  '13:00:00'), TIMESTAMP(CURDATE() + INTERVAL 4 DAY,  '15:30:00'), 4, 2,  7, 10, 12),  -- Lille -> Reims
(TIMESTAMP(CURDATE() + INTERVAL 7 DAY,  '06:45:00'), TIMESTAMP(CURDATE() + INTERVAL 7 DAY,  '11:00:00'), 4, 3,  8,  7,  1),  -- Strasbourg -> Paris
(TIMESTAMP(CURDATE() + INTERVAL 8 DAY,  '10:00:00'), TIMESTAMP(CURDATE() + INTERVAL 8 DAY,  '12:30:00'), 2, 1,  9,  5,  3),  -- Nice -> Marseille
(TIMESTAMP(CURDATE() + INTERVAL 9 DAY,  '15:00:00'), TIMESTAMP(CURDATE() + INTERVAL 9 DAY,  '17:30:00'), 3, 3,  2,  8,  4),  -- Montpellier -> Toulouse
(TIMESTAMP(CURDATE() + INTERVAL 10 DAY, '08:00:00'), TIMESTAMP(CURDATE() + INTERVAL 10 DAY, '12:00:00'), 4, 2, 10,  9,  6),  -- Bordeaux -> Nantes
(TIMESTAMP(CURDATE() - INTERVAL 23 DAY, '08:00:00'), TIMESTAMP(CURDATE() - INTERVAL 23 DAY, '10:00:00'), 3, 2, 11,  1, 12),  -- trajet PASSÉ
(TIMESTAMP(CURDATE() - INTERVAL 18 DAY, '09:00:00'), TIMESTAMP(CURDATE() - INTERVAL 18 DAY, '14:00:00'), 4, 1, 12,  2,  5);  -- trajet PASSÉ