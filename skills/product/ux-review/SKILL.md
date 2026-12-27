---
name: ux-review
description: "Identifier les frictions d'un parcours ou d'écrans et améliorer l'expérience utilisateur. À utiliser quand on demande une revue UX, « pourquoi les utilisateurs abandonnent », simplifier un formulaire, améliorer un onboarding ou un écran (UX review, usability, friction)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, ux, usability, accessibility]
---

# Revue UX (`ux-review`)

Examiner un parcours ou un ensemble d'écrans du point de vue de l'utilisateur : comprend-il, peut-il agir sans effort inutile, peut-il se tromper et se rattraper ? Le livrable est une liste de frictions prouvées et de recommandations avant/après priorisées.

## Quand l'utiliser

- Un parcours précis pose problème : inscription, onboarding, paiement, création d'un élément, recherche…
- On prépare une refonte d'écran et on veut un diagnostic avant de dessiner.
- Les chiffres montrent un abandon à une étape (à croiser avec `analytics-review`) et on cherche les causes visibles.
- Avant de livrer une fonctionnalité, pour une relecture critique des états et des textes.

## Quand ne pas l'utiliser

- Le problème est stratégique (positionnement, cible) plutôt qu'ergonomique : `growth-strategy` ou `competitor-analysis`.
- Il faut un état des lieux global de l'application : `product-audit`.
- Il s'agit de choisir entre fonctionnalités : `feature-prioritization`.

## Entrées à rassembler

- Le parcours ou les écrans à revoir : URL, captures, maquettes ou prototype, et le point d'entrée.
- L'objectif utilisateur du parcours (ce qu'il veut accomplir) et le public (niveau d'aisance, appareil dominant).
- Le contexte produit existant (`README`, `PRODUCT.md`, `docs/product-context.md`…) et les conventions d'interface déjà en place.
- Données disponibles : taux d'abandon par étape, retours utilisateurs, tickets support liés, avec source et période.
- Contraintes : délais, composants imposés, obligations d'accessibilité ou légales.

Si une entrée manque, le dire explicitement et décider avec l'utilisateur : continuer avec l'hypothèse signalée, ou d'abord aller chercher l'information.

## Conventions communes

Ce skill est autonome : applique ces règles même s'il est copié seul dans une application ou dans Hermes.

- **Découvrir le contexte avant de conclure.** Cherche d'abord ce qui existe dans l'application : `README`, `PRODUCT.md`, `docs/product-context.md`, documentation, code, tickets, analytics ou retours fournis. Aucun de ces fichiers n'est garanti : constate ce qui est présent, signale ce qui manque, ne suppose pas le reste.
- **Ne jamais inventer** de métriques, de retours utilisateurs, de faits sur des concurrents, de prix ou de dates. Si une donnée manque, écris « inconnu » et indique comment l'obtenir.
- **Distinguer explicitement** les **faits observés** (avec source et date quand il y en a), les **hypothèses** et les **recommandations**. Ne présente jamais une hypothèse comme un fait.
- **Ne jamais demander ni exposer de secrets** (clés API, mots de passe, tokens, données personnelles). Si un accès est nécessaire, décris ce qu'il faut vérifier sans demander la valeur du secret.
- **Aucune action externe sans demande explicite** : pas de déploiement, d'envoi, de publication ni de modification en production de ta propre initiative. Propose, puis attends la validation.
- **Conclure par des prochaines actions priorisées et mesurables** quand c'est pertinent : quoi, pour qui, avec quel critère de réussite.
- **Proposer où consigner le résultat** (par exemple `docs/product/`) sans l'imposer ni créer de fichier sans accord.

## Méthode pas à pas

1. **Définir la tâche utilisateur.** Formule la tâche en une phrase du point de vue de l'utilisateur (« publier une annonce en moins de 3 minutes ») et le critère de réussite. Toute friction se juge par rapport à cette tâche.
2. **Parcourir pas à pas.** Exécute le parcours lentement, écran par écran, sur l'appareil dominant (souvent mobile) puis sur l'autre format. À chaque étape, note : ce que l'utilisateur voit, ce qu'il doit comprendre, décider, saisir, attendre.
3. **Repérer les frictions par famille.** **Compréhension** (libellés ambigus, jargon, valeur non expliquée), **effort** (étapes, champs, répétitions, saisie évitable), **erreurs** (validation tardive, messages flous, perte de saisie), **états** (vide, chargement, erreur, succès — existent-ils ? sont-ils utiles ?), **mobile** (zones tactiles, clavier, défilement, éléments masqués), **accessibilité de base** (contrastes, taille de texte, libellés de champs, navigation clavier, alternatives aux couleurs seules).
4. **Quantifier quand c'est possible.** Compte les étapes, les champs obligatoires, les décisions demandées. Croise avec les données d'abandon si elles existent, en citant source et période ; sinon, étiquette l'impact comme hypothèse.
5. **Formuler des recommandations avant/après.** Pour chaque friction : situation actuelle (preuve), problème pour l'utilisateur, proposition concrète (texte, ordre, suppression, valeur par défaut…), bénéfice attendu. Préférer les suppressions et simplifications aux ajouts.
6. **Prioriser.** Classe par impact sur la tâche × fréquence du parcours, puis par effort. Distingue les correctifs rapides (textes, ordre, valeurs par défaut) des chantiers (refonte du parcours).

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# Revue UX — <parcours> — <date>

## Tâche utilisateur et périmètre
- Tâche : … · Appareils examinés : … · Sources : …

## Parcours en un coup d'œil
<étapes numérotées, avec le point de friction principal de chacune>

## Frictions
| # | Étape/écran | Friction (famille) | Preuve | Impact | Sévérité |
|---|-------------|--------------------|--------|--------|----------|

## Recommandations avant / après
### R1 — <titre>
- Avant : …
- Après (proposition) : …
- Bénéfice attendu et comment le mesurer : …

## Priorisation
| Priorité | Recommandation | Impact | Effort | Type (rapide/chantier) |
|----------|----------------|--------|--------|------------------------|

## Hypothèses à tester
- … (test utilisateur, mesure avant/après, A/B si le trafic le permet)
```

## Garde-fous

- Ne pas confondre préférence esthétique et friction : chaque problème doit gêner la compréhension, l'action ou la récupération d'erreur.
- Ne pas proposer de dark patterns (cases pré-cochées trompeuses, résiliation cachée, faux compteurs) même si « ça convertit ».
- Ne pas réécrire toute l'interface quand un libellé ou une suppression suffit ; respecter les conventions existantes sauf preuve qu'elles nuisent.
- Ne pas affirmer ce que « les utilisateurs pensent » sans retours réels : proposer un test simple pour vérifier.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] La tâche utilisateur et les appareils examinés sont explicites.
- [ ] Chaque friction a une preuve (écran, texte exact, comptage) et une famille.
- [ ] Les états vide/chargement/erreur/succès ont été vérifiés.
- [ ] Mobile et accessibilité de base ont été examinés, pas seulement le desktop.
- [ ] Chaque recommandation est concrète (avant/après) et priorisée.
- [ ] Les impacts non mesurés sont étiquetés hypothèses avec un moyen de vérification.
