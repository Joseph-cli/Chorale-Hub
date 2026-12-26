# Déploiement

## Build de production

Exécuter :

```powershell
npm.cmd install
npm.cmd run build
```

Vite produit le dossier `dist/`.

Tester la sortie :

```powershell
npm.cmd run preview
```

## Vercel

Le contenu de `dist/` peut être publié sur un hébergeur de fichiers statiques.

Le dépôt contient `vercel.json` pour rediriger les routes applicatives vers `index.html`.

Exemples de routes nécessaires :

```text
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

## Configuration SPA

Pour un serveur nginx, utiliser une règle équivalente à :

```nginx
location / {
  try_files $uri $uri/ /index.html;
}
```

Pour les hébergeurs SaaS, activer les redirections SPA ou ajouter une règle de réécriture vers `/index.html`.

Dans Vercel, importer le dépôt GitHub avec `npm run build` et `dist` comme dossier de sortie. Ajouter `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY` dans les environnements Preview et Production, puis redéployer après toute modification.

## Variables d'environnement

Configurer les variables uniquement après intégration de Supabase :

```dotenv
VITE_SUPABASE_URL=
VITE_SUPABASE_ANON_KEY=
```

Ne jamais publier de secret avec un préfixe `VITE_`. Ces variables sont incluses dans le JavaScript livré au navigateur.

## Cache

Recommandations générales :

- mettre en cache les fichiers avec hash dans `dist/assets/` ;
- utiliser un délai court pour `index.html` ;
- vérifier les redirections après mise en ligne ;
- invalider le cache lors d'une nouvelle publication.

## Vérification après déploiement

Vérifier :

1. la page d'accueil ;
2. chaque route principale ;
3. le menu mobile ;
4. le menu ordinateur ;
5. les liens internes ;
6. le pied de page ;
7. les erreurs dans la console ;
8. le chargement des assets ;
9. la redirection HTTP ;
10. le certificat HTTPS.
