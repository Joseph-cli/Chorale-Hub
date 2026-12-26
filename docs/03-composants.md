# Guide des composants

## Convention

Les composants Vue utilisent JavaScript et `<script setup>`.

Un composant doit :

- avoir une responsabilité unique ;
- accepter des props explicites ;
- éviter les effets globaux ;
- être réutilisable lorsque le besoin est réel ;
- documenter les comportements non évidents ;
- rester accessible au clavier.

## Composants de mise en page

### `SiteHeader.vue`

Emplacement : `src/components/layout/SiteHeader.vue`

Responsabilités :

- afficher la marque provisoire ;
- construire la navigation principale ;
- détecter la route active ;
- ouvrir et fermer le menu mobile ;
- fermer le menu après changement de route.

### `SiteFooter.vue`

Emplacement : `src/components/layout/SiteFooter.vue`

Responsabilités :

- présenter les liens principaux ;
- afficher les coordonnées provisoires ;
- mentionner l'année courante ;
- indiquer l'état provisoire du projet.

## Composants communs

### `PageIntro.vue`

Emplacement : `src/components/common/PageIntro.vue`

Props :

- `eyebrow` : texte secondaire optionnel ;
- `title` : titre principal obligatoire ;
- `description` : texte descriptif optionnel.

Utilisation :

```vue
<PageIntro
  eyebrow="Notre identité"
  title="À propos"
  description="Présentation de la chorale."
/>
```

### `ContentPlaceholder.vue`

Emplacement : `src/components/common/ContentPlaceholder.vue`

Props :

- `title` : titre obligatoire ;
- `description` : message obligatoire.

Ce composant signale explicitement qu'une zone attend des données réelles et ne doit pas être utilisé pour masquer une fonctionnalité inexistante sans information.

## Bonnes pratiques

- importer les composants directement dans le script ;
- utiliser des props plutôt que des variables globales ;
- préférer les événements pour remonter une interaction ;
- ne pas ajouter de données officielles non validées ;
- utiliser les liens `<RouterLink>` pour les routes internes ;
- utiliser les liens standards pour les ressources externes ;
- désactiver clairement les actions non disponibles ;
- fournir des textes accessibles aux commandes d'interface.
