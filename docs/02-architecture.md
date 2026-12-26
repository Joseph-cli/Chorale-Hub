# Architecture technique

## Principes

Le projet respecte les objectifs suivants :

- séparation des responsabilités ;
- composants réutilisables ;
- vues regroupées par page ;
- routes centralisées ;
- styles centralisés ;
- chargement différé des pages ;
- préparation des services, stores et composables ;
- absence de données sensibles côté interface.

## Entrée de l'application

`src/main.js` :

1. crée l'application Vue ;
2. charge l'instance du routeur ;
3. charge les styles globaux ;
4. monte l'application dans `#app`.

## Shell global

`src/App.vue` contient uniquement la structure globale :

- `SiteHeader.vue` ;
- `RouterView` ;
- `SiteFooter.vue`.

La logique métier ne doit pas être ajoutée dans `App.vue` lorsque celle-ci peut être portée par un composant, un composable ou un service.

## Vue et routage

Les fichiers dans `src/views/` représentent les écrans accessibles par une URL.

Le routeur utilise :

- `createRouter()` ;
- `createWebHistory()` ;
- des imports dynamiques ;
- un comportement de défilement remontant en haut de page après navigation.

Chaque route possède un chemin, un nom logique et une vue associée.

## Composants

Les composants sont répartis selon leur rôle :

- `layout` : éléments présents autour du contenu ;
- `common` : composants réutilisables indépendants du métier ;
- futures sous-domaines : composants propres à l'accueil, aux chants, aux événements, etc.

## Assets

- `src/assets/styles/main.css` : styles globaux ;
- `src/assets/images/` : images importées par le code ;
- `public/images/` : fichiers publics accessibles directement par URL.

## Services

Le dossier `src/services/` est réservé aux interfaces vers les API, Supabase ou les plateformes tierces.

Un service futur devrait :

- isoler les appels réseau ;
- normaliser les données reçues ;
- éviter les appels Supabase directement dans les templates ;
- rendre les erreurs exploitablement ;
- ne jamais contenir de clé privée.

## Composables

Le dossier `src/composables/` est réservé aux comportements réutilisables basés sur Vue, par exemple :

- chargement d'une liste ;
- gestion d'un formulaire ;
- abonnement à une source ;
- détection responsive ;
- accès à l'utilisateur authentifié.

## Stores

Le dossier `src/stores/` peut accueillir une bibliothèque d'état telle que Pinia après validation du besoin. Une interface d'état globale doit être utilisée pour les données réellement partagées, pas pour toute variable locale.

## Évolutivité prévue

Les modules futurs peuvent suivre les domaines suivants :

- choristes ;
- chants ;
- médias ;
- annonces ;
- événements ;
- participations ;
- utilisateurs et rôles ;
- diffusions ;
- intégrations externes.

## Nomenclature recommandée

- fichiers Vue : PascalCase ;
- vues : suffixe `View.vue` ;
- routes : noms courts en anglais ou français cohérents ;
- dossiers : minuscules ;
- variables JavaScript : camelCase ;
- variables CSS : `--nom-en-kebab`.
