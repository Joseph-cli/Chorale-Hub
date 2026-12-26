# Préparation à l'intégration Supabase

## État actuel

Le client Supabase, l'authentification email/mot de passe et le schéma initial sont intégrés. Le projet distant doit encore être créé/configuré puis les deux variables publiques doivent être renseignées.

Appliquer `supabase/migrations/202612260001_initial_schema.sql` depuis le SQL Editor ou Supabase CLI. La migration ajoute `profiles`, `events`, `songs` et `event_rsvps`, active RLS et crée un profil membre à chaque création de compte Auth.

Créer d'abord les comptes dans Supabase Auth, puis promouvoir explicitement l'administrateur par SQL. Le site n'offre pas d'inscription publique.

## Séparation recommandée

- `src/services/supabase.js` : création du client ;
- `src/services/auth.service.js` : authentification ;
- `src/services/members.service.js` : choristes ;
- `src/services/songs.service.js` : chants ;
- `src/services/events.service.js` : événements ;
- `src/services/media.service.js` : médias ;
- `src/stores/` : état utilisateur partagé ;
- `src/composables/` : comportements réactifs autour des services.

## Variables d'environnement

Le fichier `.env.example` prévoit les emplacements suivants :

```dotenv
VITE_SUPABASE_URL=
VITE_SUPABASE_ANON_KEY=
```

La clé `anon` est destinée aux usages publics autorisés par les règles Supabase. Elle ne remplace pas les règles de sécurité.

## Modèles métier à définir

### Utilisateurs

- identité ;
- adresse électronique ;
- statut ;
- profil ;
- rôles ;
- date d'arrivée ;
- date de départ.

### Rôles possibles

- membre ;
- responsable ;
- modérateur ;
- administrateur.

Les rôles doivent être vérifiés côté serveur par des règles de sécurité. Ils ne doivent pas dépendre uniquement d'un champ visible dans l'interface.

### Choristes

- identité ;
- voix/pupitre ;
- coordonnées ;
- statut ;
- groupe ;
- droits ;
- préférences.

### Chants

- titre ;
- artiste ou auteur ;
- paroles ;
- partitions ;
- fichiers ;
- catégorie ;
- statut de publication.

### Événements

- titre ;
- date ;
- lieu ;
- catégorie ;
- statut ;
- participants ;
- confirmations.

### Médias

- type ;
- chemin ;
- métadonnées ;
- statut ;
- droits ;
- ordre ;
- auteur ou source.

Le rôle admin et le statut actif sont contrôlés en base par `is_active_admin()` et les politiques RLS. La garde Vue Router améliore l'expérience, mais la base reste la frontière de sécurité.

La migration initiale couvre événements, chants, profils et RSVP. Le téléversement d'images, la galerie, le contact et les intégrations vidéo ne sont pas encore branchés à Supabase.

## Sécurité attendue

Avant activation :

- activer les politiques RLS ;
- définir des politiques par rôle ;
- restreindre les opérations d'écriture ;
- valider les données côté serveur ;
- protéger les fichiers privés ;
- limiter les tailles et types de fichiers ;
- désactiver les écritures anonymes ;
- auditer les modifications sensibles.

## Authentification

La page `/connexion` ne doit pas être considérée comme sécurisée tant qu'elle n'est pas reliée à Supabase Auth.

Le flux futur devra :

1. ouvrir une session ;
2. vérifier l'utilisateur ;
3. charger son profil ;
4. charger ses rôles ;
5. restreindre les vues administratives ;
6. gérer expiration et déconnexion ;
7. ne jamais afficher les données d'un autre utilisateur.
