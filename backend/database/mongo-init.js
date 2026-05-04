// Sélectionne la base de données
db = db.getSiblingDB('innovevents_logs');

// Crée la collection logs avec validation du schéma
db.createCollection('logs', {
  validator: {
    $jsonSchema: {
      bsonType: 'object',
      required: ['horodatage', 'type_action', 'id_utilisateur', 'details'],
      properties: {
        horodatage: {
          bsonType: 'date',
          description: 'Date et heure exactes de l\'action'
        },
        type_action: {
          bsonType: 'string',
          description: 'Type d\'action standardisé',
          enum: [
            'CONNEXION_REUSSIE',
            'CONNEXION_ECHOUEE',
            'CREATION_CLIENT',
            'MODIFICATION_CLIENT',
            'SUPPRESSION_CLIENT',
            'CREATION_EVENEMENT',
            'MODIFICATION_STATUT_EVENEMENT',
            'GENERATION_DEVIS_PDF'
          ]
        },
        id_utilisateur: {
          bsonType: 'int',
          description: 'ID de l\'utilisateur qui a réalisé l\'action'
        },
        details: {
          bsonType: 'object',
          description: 'Informations contextuelles de l\'action'
        }
      }
    }
  }
});

// Index sur horodatage pour les recherches chronologiques
db.logs.createIndex({ horodatage: -1 });

// Index sur type_action pour filtrer par type
db.logs.createIndex({ type_action: 1 });

// Index sur id_utilisateur pour filtrer par utilisateur
db.logs.createIndex({ id_utilisateur: 1 });

// Index composé pour les recherches combinées
db.logs.createIndex({ type_action: 1, horodatage: -1 });

print('MongoDB initialisé — collection logs créée avec succès');