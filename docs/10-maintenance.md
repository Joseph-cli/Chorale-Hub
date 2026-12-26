# Maintenance

## Avant une modification

1. vérifier `git status` ;
2. conserver les changements existants ;
3. créer une branche dédiée ;
4. identifier les composants concernés ;
5. limiter les modifications ;
6. mettre à jour la documentation associée.

## Workflow Git recommandé

```powershell
git switch -c feature/nom-de-la-fonctionnalite
git add -A
git diff --cached
git commit -m "feat: ajouter la fonctionnalité"
git push -u origin feature/nom-de-la-fonctionnalite
```

Ne pas faire `git reset --hard` ni supprimer des changements qui ne sont pas les siens sans accord.

## Vérifications

Avant chaque demande de fusion :

```powershell
npm.cmd run build
```

Puis vérifier les routes principales :

```text
/
/a-propos
/chants
/galerie
/responsables
/evenements
/direct
/contact
/connexion
/administration
```

## Ajout d'une nouvelle page

1. créer la vue ;
2. ajouter la route ;
3. ajouter les liens nécessaires ;
4. réutiliser `PageIntro` ;
5. utiliser des données provisoires clairement signalées ;
6. tester desktop et mobile ;
7. documenter la nouvelle route.

## Ajout d'une intégration

1. définir les données attendues ;
2. écrire un service ;
3. ne pas appeler l'API depuis les templates ;
4. documenter les variables ;
5. ne pas committer de secrets ;
6. traiter les erreurs ;
7. prévoir les états chargement, vide et échec ;
8. tester les autorisations ;
9. vérifier les conditions d'utilisation externe.

## Revue régulière

- vérifier les dépendances npm ;
- contrôler les liens externes ;
- vérifier les médias ;
- vérifier les pages mortes ;
- vérifier l'accessibilité ;
- vérifier les contenus provisoires ;
- archiver les anciennes diffusions ;
- mettre à jour les coordonnées ;
- maintenir les règles de sécurité.

## Sauvegarde

Une fois Supabase intégré :

- définir une politique de sauvegarde ;
- tester les restaurations ;
- exporter les données sensibles selon les règles applicables ;
- tester les politiques RLS ;
- documenter les responsabilités d'administration.
