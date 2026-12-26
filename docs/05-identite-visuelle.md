# Identité visuelle

## Objectif

L'interface doit rester élégante, professionnelle, spirituelle et lisible sur ordinateur comme sur smartphone.

## Couleurs

| Usage | Variable | Couleur |
|---|---|---|
| Fond principal sombre | `--navy` | `#101b3f` |
| Bleu secondaire | `--navy-light` | `#192a5a` |
| Accent | `--gold` | `#c99a3d` |
| Accent clair | `--gold-light` | `#dcbf7a` |
| Fond ivoire | `--ivory` | `#fbfaf5` |
| Fond neutre | `--gray` | `#eef0f3` |
| Texte principal | `--text` | `#20263a` |
| Texte secondaire | `--muted` | `#687086` |
| Blanc | `--white` | `#ffffff` |

## Typographie

La police courante utilise une pile système :

```css
Inter, "Segoe UI", Arial, sans-serif
```

Les titres importants utilisent Georgia pour obtenir une expression plus institutionnelle.

## Mise en page

- conteneur maximal : `1160px` ;
- marges latérales : `20px` sur ordinateur ;
- marges latérales : `16px` sur mobile ;
- cartes arrondies avec bordures sobres ;
- ombres discrètes ;
- contrastes élevés entre bleu nuit, ivoire et blanc.

## Responsive

La navigation mobile remplace le menu horizontal sous `980px`.

Les grilles passent à une colonne sous `720px` pour :

- améliorer la lecture ;
- éviter les textes comprimés ;
- conserver des zones tactiles suffisantes ;
- supprimer l'emblème décoratif sur les petits écrans.

## Logo

Le projet affiche actuellement un emblème provisoire sous forme de cercle contenant « K ». Cet élément n'est pas une représentation officielle du logo de la chorale.

Lors de la livraison du logo officiel :

1. obtenir les fichiers approuvés ;
2. confirmer les règles d'utilisation ;
3. conserver une alternative textuelle ;
4. remplacer l'emblème provisoire ;
5. ajouter les variantes claire/sombre si nécessaires.

## Accessibilité

- utiliser des contrastes suffisants ;
- garder une taille lisible ;
- fournir une étiquette aux boutons ;
- utiliser des liens visibles au clavier ;
- conserver un état `aria-expanded` sur le menu ;
- ne pas transmettre une information uniquement par la couleur ;
- désactiver les contrôles qui ne sont pas encore fonctionnels ;
- fournir des alternatives aux images lorsque elles deviennent disponibles.
