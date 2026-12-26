# Routes et navigation

## Configuration

La configuration se trouve dans `src/router/index.js`.

Le routeur utilise `createWebHistory`, ce qui produit des URL sans `#`.

Exemples :

```text
/a-propos
/chants
/evenements
```

## Liste des routes

| Nom | Chemin | Charge | Accès |
|---|---|---|---|
| `home` | `/` | Public | Public |
| `about` | `/a-propos` | Public | Public |
| `songs` | `/chants` | Public | Public |
| `gallery` | `/galerie` | Public | Public |
| `leaders` | `/responsables` | Public | Public |
| `events` | `/evenements` | Public | Public |
| `live` | `/direct` | Public | Public |
| `contact` | `/contact` | Public | Public |
| `login` | `/connexion` | Interface préparée | À sécuriser |
| `admin` | `/administration` | Interface préparée | À restreindre |

## Chargement différé

Toutes les vues sont actuellement chargées dynamiquement avec `import()`. Cela permet à Vite de créer des fragments séparés et de charger les pages seulement lorsqu'elles sont nécessaires.

## Navigation active

Les liens utilisent `RouterLink`, qui ajoute automatiquement les classes d'état et permet à la barre de navigation d'afficher la page active.

## Retour en haut

Le routeur configure :

```javascript
scrollBehavior: () => ({ top: 0 })
```

Toute navigation affichera donc le haut de la nouvelle page.

## Ajout d'une route

1. créer la vue dans `src/views/` ;
2. ajouter l'import dynamique dans `src/router/index.js` ;
3. ajouter le lien dans `SiteHeader.vue` si la page doit apparaître dans la navigation ;
4. ajouter le lien utile dans `SiteFooter.vue` si nécessaire ;
5. tester directement l'URL ;
6. documenter la route.

## Gestion des routes protégées

Avant l'intégration de Supabase, aucune route n'est réellement protégée.

Plus tard, une garde globale pourra :

- vérifier la session ;
- vérifier les rôles ;
- rediriger vers `/connexion` ;
- afficher une page d'accès refusé ;
- empêcher le rendu du contenu administratif ;
- renouveler la session selon la politique choisie.
