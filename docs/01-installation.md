# Installation et démarrage

## Prérequis

- Node.js 20 ou supérieur ;
- npm 10 ou supérieur ;
- Git ;
- un terminal PowerShell sous Windows ;
- un navigateur récent.

## Vérifier les outils

```powershell
node --version
npm.cmd --version
git --version
```

## Cloner le dépôt

```powershell
git clone <url-du-depot>
cd Chorale-Hub
```

Si le dépôt est déjà disponible localement :

```powershell
cd C:\Project
```

## Installer les dépendances

```powershell
npm.cmd install
```

Cette commande lit `package.json` et installe Vue, Vue Router et Vite.

## Démarrer l'environnement local

```powershell
npm.cmd run dev
```

Ouvrir ensuite l'adresse affichée par Vite. L'adresse par défaut est généralement :

```text
http://localhost:5173/
```

Pour être accessible sur le réseau local :

```powershell
npm.cmd run dev -- --host 0.0.0.0
```

## Générer le projet

```powershell
npm.cmd run build
```

Le résultat est placé dans `dist/`. Ce dossier peut être publié sur un hébergeur compatible avec une application Vue Router.

## Prévisualiser le build

```powershell
npm.cmd run preview
```

## Variables d'environnement

Le fichier `.env.example` décrit les variables futures de Supabase. Copier uniquement les variables nécessaires lorsqu'elles seront officiellement configurées :

```powershell
Copy-Item .env.example .env.local
```

Ne jamais placer une clé privée, une clé de service ou un secret dans une variable débutant par `VITE_`.

## Résolution des problèmes

### `npm` est bloqué par une politique PowerShell

Utiliser `npm.cmd` à la place de `npm`.

### Le port 5173 est occupé

Vite propose automatiquement un autre port ou accepte une option explicite :

```powershell
npm.cmd run dev -- --port 5174
```

### Une dépendance manque

Supprimer uniquement `node_modules` si nécessaire, puis réinstaller :

```powershell
Remove-Item -Recurse -Force node_modules
npm.cmd install
```
