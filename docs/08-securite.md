# Sécurité

## Limites actuelles

Le navigateur utilise uniquement le Project URL et la clé anon/publishable. La protection des données dépend des politiques RLS de la migration Supabase.

La route `/administration` vérifie la session et le rôle, et les écritures sont à nouveau contrôlées en base. Appliquer la migration avant d'exposer le site et vérifier les politiques dans Supabase.

## Interdictions

Ne jamais :

- committer `.env.local` ;
- committer une clé de service ;
- committer un jeton privé ;
- placer un secret dans une variable `VITE_` ;
- afficher un mot de passe dans le code ;
- invoquer des opérations administratives uniquement depuis le navigateur ;
- considérer qu'une interface cachée protège une donnée ;
- publier un média sans droit d'utilisation.

## Validation future

Chaque formulaire devra être protégé par :

- validation côté client ;
- validation côté serveur ;
- vérification des droits ;
- limitation des tailles ;
- protection contre les injections ;
- gestion explicite des erreurs ;
- journaux opérationnels sans données sensibles.

## Authentification

La mise en place de Supabase Auth devra utiliser :

- des sessions gérées par le fournisseur ;
- une déconnexion explicite ;
- des gardes de route ;
- des autorisations côté serveur ;
- des politiques RLS ;
- une gestion des utilisateurs désactivés ;
- une stratégie de récupération de mot de passe approuvée.

## Autorisations

Les autorisations doivent être fondées sur le serveur ou sur les politiques de données. Une liste de rôles uniquement utilisée dans Vue Router peut être contournée.

Exemples de rôles :

- membre ;
- responsable ;
- administrateur.

La séparation minimale doit empêcher :

- un membre de modifier les responsables ;
- un utilisateur externe de lire les données privées ;
- un membre de modifier une participation qui ne lui appartient pas ;
- un utilisateur anonyme d'envoyer des invitations ;
- un utilisateur non administrateur de gérer les autres rôles.

## Contenus externes

Les intégrations TikTok, WhatsApp et YouTube doivent uniquement utiliser les liens et API autorisés.

Les intégrations YouTube ou de diffusion ne doivent pas exposer de jeton privé dans le JavaScript du navigateur.

## Dépendances

- vérifier régulièrement les mises à jour ;
- contrôler les sorties npm ;
- produire un build reproductible ;
- examiner les modifications de dépendances dans les revues de code ;
- éviter d'ajouter une bibliothèque pour une fonctionnalité standard.
