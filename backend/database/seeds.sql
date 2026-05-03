-- ============================================================
-- Innov'Events Manager — Script d'insertion des jeux de données
-- seeds.sql
-- ============================================================

-- ============================================================
-- PARAMETRES
-- ============================================================
UPDATE "parametre" 
SET "valeur" = 'Merci pour votre demande. Chloé vous recontactera dans les plus brefs délais pour discuter de votre projet.'
WHERE "cle" = 'message_remerciement';


-- ============================================================
-- UTILISATEURS
-- ============================================================
-- id 1 : Chloé (admin)
-- id 2 : José (employé actif)
-- id 3 : Alice (client actif confirmé)
-- id 4 : Marc (client actif confirmé)
-- id 5 : Sophie (client inactif non confirmé)
-- id 6 : Thomas (employé suspendu)
-- id 7 : Julie (client avec doit_changer_mdp)
-- id 8 : Kevin (inscription non confirmée)
INSERT INTO "utilisateur" ("email", "mot_de_passe", "prenom", "nom", "username", "role", "est_actif", "email_confirme", "doit_changer_mdp", "token_confirmation") VALUES
  ('chloe@innovevents.com',  '$2b$10$xJ8Kv2mN3pL9qR5tY7wZ1uOeIhGfDcBaS4nM6kP0jH2lQ8vE3iA9o', 'Chloé',   'Martin',   'chloe.martin',   'admin',   true,  true,  false, NULL),
  ('jose@innovevents.com',   '$2b$10$xJ8Kv2mN3pL9qR5tY7wZ1uOeIhGfDcBaS4nM6kP0jH2lQ8vE3iA9o', 'José',    'Dupont',   'jose.dupont',    'employe', true,  true,  false, NULL),
  ('alice@entreprise.com',   '$2b$10$xJ8Kv2mN3pL9qR5tY7wZ1uOeIhGfDcBaS4nM6kP0jH2lQ8vE3iA9o', 'Alice',   'Lemaire',  'alice.lemaire',  'client',  true,  true,  false, NULL),
  ('marc@techcorp.com',      '$2b$10$xJ8Kv2mN3pL9qR5tY7wZ1uOeIhGfDcBaS4nM6kP0jH2lQ8vE3iA9o', 'Marc',    'Dubois',   'marc.dubois',    'client',  true,  true,  false, NULL),
  ('sophie@startup.com',     '$2b$10$xJ8Kv2mN3pL9qR5tY7wZ1uOeIhGfDcBaS4nM6kP0jH2lQ8vE3iA9o', 'Sophie',  'Bernard',  'sophie.bernard', 'client',  false, false, false, NULL),
  ('thomas@innovevents.com', '$2b$10$xJ8Kv2mN3pL9qR5tY7wZ1uOeIhGfDcBaS4nM6kP0jH2lQ8vE3iA9o', 'Thomas',  'Laurent',  'thomas.laurent', 'employe', false, true,  false, NULL),
  ('julie@luxgroup.com',     '$2b$10$xJ8Kv2mN3pL9qR5tY7wZ1uOeIhGfDcBaS4nM6kP0jH2lQ8vE3iA9o', 'Julie',   'Rousseau', 'julie.rousseau', 'client',  true,  true,  true,  NULL),
  ('kevin@mediacorp.com',    '$2b$10$xJ8Kv2mN3pL9qR5tY7wZ1uOeIhGfDcBaS4nM6kP0jH2lQ8vE3iA9o', 'Kevin',   'Garnier',  'kevin.garnier',  'client',  true,  false, false, 'token_confirm_kevin_abc123');


-- ============================================================
-- PROSPECTS
-- ============================================================
-- id 1 : Entreprise SA — converti
-- id 2 : TechCorp — converti
-- id 3 : StartupXYZ — échoué
-- id 4 : GlobalEvents — à contacter non converti
-- id 5 : InnovateCo — à contacter non converti
-- id 6 : LuxGroup — converti (Julie)
-- id 7 : MediaCorp — converti (Kevin)
INSERT INTO "prospect" ("nom_entreprise", "nom", "prenom", "email", "telephone", "lieu", "type_evenement", "date_souhaitee", "nombre_participants", "description_besoin", "statut", "converti") VALUES
  ('Entreprise SA',  'Lemaire',  'Alice',  'alice@entreprise.com', '0612345678', 'Paris',     'Séminaire',           '2026-06-15', 80,  'Séminaire annuel de cohésion équipe',          'à contacter', true),
  ('TechCorp',       'Dubois',   'Marc',   'marc@techcorp.com',    '0623456789', 'Lyon',      'Conférence',          '2026-07-20', 150, 'Conférence produit pour nos partenaires',      'à contacter', true),
  ('StartupXYZ',     'Bernard',  'Sophie', 'sophie@startup.com',   '0634567890', 'Bordeaux',  'Soirée d''entreprise','2026-05-30', 50,  'Soirée de lancement produit',                  'échoué',      false),
  ('GlobalEvents',   'Moreau',   'Pierre', 'pierre@global.com',    '0645678901', 'Marseille', 'Séminaire',           '2026-08-10', 200, 'Séminaire international pour nos équipes',     'à contacter', false),
  ('InnovateCo',     'Petit',    'Claire', 'claire@innovate.com',  '0656789012', 'Nantes',    'Conférence',          '2026-09-05', 100, 'Conférence annuelle innovation',               'à contacter', false),
  ('LuxGroup',       'Rousseau', 'Julie',  'julie@luxgroup.com',   '0667890123', 'Paris',     'Soirée d''entreprise','2025-12-10', 120, 'Soirée de fin d''année haut de gamme',         'à contacter', true),
  ('MediaCorp',      'Garnier',  'Kevin',  'kevin@mediacorp.com',  '0678901234', 'Toulouse',  'Conférence',          '2025-11-20', 300, 'Conférence presse annuelle',                   'à contacter', true);


-- ============================================================
-- CLIENTS
-- ============================================================
-- id 1 : Alice (utilisateur 3, prospect 1)
-- id 2 : Marc (utilisateur 4, prospect 2)
-- id 3 : Julie (utilisateur 7, prospect 6)
-- id 4 : Kevin (utilisateur 8, prospect 7)
INSERT INTO "client" ("utilisateur_id", "prospect_id", "nom_entreprise", "nom", "prenom", "email", "telephone", "adresse") VALUES
  (3, 1, 'Entreprise SA', 'Lemaire',  'Alice', 'alice@entreprise.com', '0612345678', '12 rue de la Paix, 75001 Paris'),
  (4, 2, 'TechCorp',      'Dubois',   'Marc',  'marc@techcorp.com',    '0623456789', '5 avenue des Tech, 69001 Lyon'),
  (7, 6, 'LuxGroup',      'Rousseau', 'Julie', 'julie@luxgroup.com',   '0667890123', '8 boulevard Haussmann, 75009 Paris'),
  (8, 7, 'MediaCorp',     'Garnier',  'Kevin', 'kevin@mediacorp.com',  '0678901234', '15 rue des Médias, 31000 Toulouse');


-- ============================================================
-- EVENEMENTS
-- ============================================================
INSERT INTO "evenement" ("client_id", "nom", "date_debut", "date_fin", "lieu", "statut", "visible", "accord_client", "type_evenement", "theme") VALUES
  (1, 'Séminaire Entreprise SA 2026',       '2026-06-15 09:00:00', '2026-06-16 18:00:00', 'Paris',    'en cours',  true,  true,  'Séminaire',           'Cohésion'),
  (1, 'Team Building Entreprise SA',        '2026-09-10 10:00:00', '2026-09-10 18:00:00', 'Paris',    'brouillon', false, false, 'Séminaire',           'Team Building'),
  (2, 'Conférence TechCorp 2026',           '2026-07-20 08:00:00', '2026-07-20 20:00:00', 'Lyon',     'accepté',   true,  true,  'Conférence',          'Innovation'),
  (2, 'Soirée Partenaires TechCorp',        '2026-11-15 19:00:00', '2026-11-15 23:00:00', 'Lyon',     'brouillon', false, false, 'Soirée d''entreprise','Networking'),
  (3, 'Soirée LuxGroup Décembre 2025',      '2025-12-10 19:00:00', '2025-12-10 23:59:00', 'Paris',    'terminé',   true,  true,  'Soirée d''entreprise','Prestige'),
  (4, 'Conférence Presse MediaCorp 2025',   '2025-11-20 09:00:00', '2025-11-20 18:00:00', 'Toulouse', 'terminé',   true,  true,  'Conférence',          'Médias'),
  (1, 'Séminaire Annulé Test',              '2026-03-01 09:00:00', '2026-03-02 18:00:00', 'Bordeaux', 'annulé',    false, false, 'Séminaire',           'Test'),
  (2, 'Workshop TechCorp',                  '2026-10-05 09:00:00', '2026-10-05 17:00:00', 'Lyon',     'accepté',   true,  true,  'Conférence',          'Digital');


-- ============================================================
-- DEVIS
-- ============================================================
INSERT INTO "devis" ("client_id", "evenement_id", "createur_id", "statut", "montant_ht", "tva_taux", "montant_tva", "montant_ttc", "motif_modification", "date_envoi") VALUES
  (1, 1, 1, 'en cours',          15000.00, 20.00, 3000.00, 18000.00, NULL,                                        '2026-01-15 10:00:00'),
  (1, 2, 1, 'étude côté client', 8000.00,  20.00, 1600.00, 9600.00,  NULL,                                        '2026-02-01 14:00:00'),
  (2, 3, 1, 'accepté',           25000.00, 20.00, 5000.00, 30000.00, NULL,                                        '2026-01-20 09:00:00'),
  (2, 4, 1, 'refusé',            12000.00, 20.00, 2400.00, 14400.00, NULL,                                        '2026-02-10 11:00:00'),
  (3, 5, 1, 'en cours',          18000.00, 20.00, 3600.00, 21600.00, NULL,                                        '2025-10-01 10:00:00'),
  (4, 6, 1, 'en cours',          35000.00, 20.00, 7000.00, 42000.00, NULL,                                        '2025-09-15 09:00:00'),
  (1, 1, 1, 'modification',      16000.00, 20.00, 3200.00, 19200.00, 'Budget revu à la hausse, ajout animation.', '2026-02-20 16:00:00'),
  (2, 8, 1, 'étude côté client', 9500.00,  20.00, 1900.00, 11400.00, NULL,                                        '2026-03-01 10:00:00');


-- ============================================================
-- PRESTATIONS
-- ============================================================
INSERT INTO "prestation" ("devis_id", "libelle", "montant_ht") VALUES
  (1, 'Location salle de conférence', 3000.00),
  (1, 'Traiteur déjeuner J1',         2500.00),
  (1, 'Traiteur déjeuner J2',         2500.00),
  (1, 'Hébergement équipe',           4000.00),
  (1, 'Animation team building',      3000.00),
  (2, 'Location salle',               3000.00),
  (2, 'Traiteur',                     2500.00),
  (2, 'Sonorisation',                 2500.00),
  (3, 'Location centre de conférence',8000.00),
  (3, 'Traiteur cocktail',            4000.00),
  (3, 'Sonorisation et vidéo',        6000.00),
  (3, 'Hôtesses d''accueil',          3000.00),
  (3, 'Transport participants',       4000.00),
  (4, 'Location restaurant privatisé',6000.00),
  (4, 'Traiteur soirée',              4000.00),
  (4, 'Animation musicale',           2000.00),
  (5, 'Location villa prestige',      8000.00),
  (5, 'Traiteur gastronomique',       6000.00),
  (5, 'Animation DJ',                 2000.00),
  (5, 'Décoration florale',           2000.00),
  (6, 'Location grand auditorium',   15000.00),
  (6, 'Traiteur cocktail presse',     8000.00),
  (6, 'Sonorisation professionnelle', 7000.00),
  (6, 'Hôtesses et sécurité',         5000.00),
  (7, 'Location salle de conférence', 3500.00),
  (7, 'Traiteur déjeuner J1',         2500.00),
  (7, 'Traiteur déjeuner J2',         2500.00),
  (7, 'Hébergement équipe',           4000.00),
  (7, 'Animation team building',      3500.00),
  (8, 'Location salle workshop',      4000.00),
  (8, 'Traiteur pauses',              2500.00),
  (8, 'Matériel technique',           3000.00);


-- ============================================================
-- NOTES
-- ============================================================
INSERT INTO "note" ("auteur_id", "evenement_id", "contenu", "est_globale", "date_modification") VALUES
  (1, 1,    'Client très exigeant sur la qualité du traiteur, prévoir un backup.',     false, NULL),
  (2, 1,    'Salle confirmée avec le prestataire, contrat signé.',                     false, '2026-01-20 10:00:00'),
  (1, 1,    'Menu validé avec le traiteur, allergie noix à prendre en compte.',        false, NULL),
  (1, 3,    'Conférence validée, attendre confirmation du nombre exact de places.',    false, NULL),
  (2, 3,    'Plan de salle envoyé au client pour validation.',                         false, NULL),
  (1, 5,    'Soirée terminée avec succès, client très satisfait.',                     false, NULL),
  (1, 6,    'Conférence presse très médiatisée, excellent retour client.',             false, NULL),
  (1, NULL, 'Rappel : réunion d''équipe tous les lundis à 9h.',                        true,  NULL),
  (1, NULL, 'Nouveau prestataire traiteur à tester : Saveurs & Co.',                   true,  '2026-01-05 09:00:00'),
  (1, NULL, 'Fermeture bureaux du 24 décembre au 2 janvier.',                          true,  NULL);


-- ============================================================
-- TACHES
-- ============================================================
INSERT INTO "tache" ("evenement_id", "createur_id", "assigne_id", "libelle", "statut") VALUES
  (1, 1, 2, 'Confirmer la réservation de la salle',     'terminé'),
  (1, 1, 2, 'Envoyer le programme aux participants',    'en cours'),
  (1, 1, NULL, 'Préparer les badges participants',      'à faire'),
  (1, 1, 1, 'Valider le budget final avec le client',   'à faire'),
  (1, 1, 2, 'Contacter le traiteur backup',             'à faire'),
  (3, 1, 2, 'Contacter le prestataire sonorisation',    'terminé'),
  (3, 1, 2, 'Valider le plan de salle',                 'en cours'),
  (3, 1, NULL, 'Envoyer les invitations partenaires',   'terminé'),
  (5, 1, 2, 'Décoration et mise en place',              'terminé'),
  (5, 1, 2, 'Coordination traiteur sur place',          'terminé'),
  (6, 1, 2, 'Accréditations presse',                    'terminé'),
  (6, 1, 1, 'Dossier de presse à préparer',             'terminé'),
  (8, 1, 2, 'Réserver la salle workshop',               'en cours'),
  (8, 1, NULL, 'Préparer le matériel pédagogique',      'à faire');


-- ============================================================
-- AVIS
-- ============================================================
INSERT INTO "avis" ("client_id", "evenement_id", "valideur_id", "contenu", "note", "statut") VALUES
  (3, 5, 2, 'Soirée exceptionnelle, organisation parfaite et prestataires au top.',    5, 'validé'),
  (4, 6, 2, 'Très bonne conférence, logistique impeccable.',                           4, 'validé'),
  (2, 3, NULL, 'Bonne conférence mais timing un peu serré.',                           4, 'en attente'),
  (1, 1, NULL, 'Très satisfait de l''organisation jusqu''ici.',                        5, 'en attente'),
  (3, 5, 2, 'Rapport qualité/prix excellent pour ce type d''événement.',               3, 'refusé');