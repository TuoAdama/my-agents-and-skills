---
name: release-review
description: "Évaluer les résultats après un déploiement en comparant avant et après sur une fenêtre définie. À utiliser quand on demande un bilan de release, « est-ce que la fonctionnalité marche », faut-il garder, ajuster ou rollback (release review, post-release, bilan de déploiement)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, release, deployment, retrospective]
---

# Revue de déploiement (`release-review`)

Juger un déploiement sur preuves : ce qui était attendu, ce qui s'est réellement passé sur une fenêtre définie, les effets de bord, puis une recommandation garder / ajuster / rollback — proposée, jamais exécutée sans demande explicite.

## Quand l'utiliser

- Quelques jours ou semaines après un déploiement, pour vérifier l'effet réel d'une fonctionnalité ou d'un changement.
- Une métrique ou le support bouge après une release et on veut relier (ou non) au déploiement.
- Avant de généraliser un déploiement progressif (feature flag, pourcentage d'utilisateurs).

## Quand ne pas l'utiliser

- Le déploiement vient d'avoir lieu et il y a un incident en cours : traiter l'incident d'abord, la revue vient après.
- On veut un état des lieux global sans lien avec une release : `product-audit`.
- Aucune mesure avant/après n'existe : le dire, faire une revue qualitative assumée et mettre en place la mesure pour la prochaine fois.

## Entrées à rassembler

- Ce qui a été déployé : périmètre exact, date et heure, version, déploiement progressif ou total, PRD ou ticket d'origine avec les résultats attendus.
- Fenêtre d'observation choisie et fenêtre de référence avant déploiement, comparables (durée, jours de semaine).
- Métriques : adoption de la nouveauté, métriques métier visées, erreurs et performance, avec source et période (voir `analytics-review` pour les définitions).
- Signaux qualitatifs : tickets support, avis, retours directs, incidents, avec dates.
- Événements concomitants : campagnes, autres déploiements, saisonnalité, pannes externes.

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

1. **Rappeler l'attendu.** Objectif du déploiement, métrique cible et valeur de départ, critères de réussite définis avant (PRD, ticket). S'ils n'existaient pas, l'écrire : la revue servira aussi à en définir pour la suite.
2. **Définir les fenêtres de comparaison.** Avant/après de durées comparables, en excluant ou en signalant la période de déploiement elle-même. Noter les événements concomitants qui peuvent fausser la lecture.
3. **Mesurer l'adoption.** Qui a été exposé, qui a utilisé, à quelle fréquence, qui n'y touche pas et pourquoi c'est plausible (découverte, compréhension, besoin absent). Une fonctionnalité non utilisée n'a pas échoué de la même façon qu'une fonctionnalité utilisée puis abandonnée.
4. **Mesurer l'effet et les effets de bord.** Métrique cible, métriques métier voisines, erreurs, performance, volume et thèmes du support, plaintes ou compliments. Chercher activement les effets négatifs, y compris sur les segments non visés.
5. **Attribuer avec prudence.** Séparer ce qui est attribuable au déploiement de ce qui relève du contexte (campagne, saison, autre release). Étiqueter le niveau de confiance de chaque conclusion.
6. **Recommander : garder, ajuster ou rollback.** Une recommandation argumentée avec conditions : garder tel quel, ajuster (quoi, pour quel effet attendu), ou rollback (déclencheurs, risques, ce qu'on perd). La décision et son exécution appartiennent à l'utilisateur.
7. **Tirer les leçons.** Ce qu'on a appris sur les utilisateurs, le produit et le processus (mesure manquante, communication, découpage). Consigner dans `product-memory` si elle est utilisée.

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# Revue de déploiement — <fonctionnalité/version> — déployé le <date>

## Attendu
- Objectif : … · Métrique cible (départ → visée) : … · Critères de réussite initiaux : …

## Fenêtres comparées
- Avant : <dates> · Après : <dates> · Événements concomitants : …

## Adoption
- Exposés : … · Utilisateurs actifs de la nouveauté : … (source, période) · Non-usage probable : …

## Effets mesurés
| Métrique | Avant | Après | Variation | Source | Confiance d'attribution |
|----------|-------|-------|-----------|--------|-------------------------|

## Effets de bord
- Erreurs/performance : … · Support (volume, thèmes) : … · Segments touchés : …

## Recommandation
**Garder / Ajuster / Rollback** — justification, conditions, risques de chaque option.

## Leçons
- …
```

## Garde-fous

- Ne jamais exécuter un rollback, un déploiement ou un changement de feature flag sans demande explicite : recommander, puis attendre.
- Ne pas attribuer au déploiement ce qu'une campagne ou la saison explique mieux ; montrer les explications concurrentes.
- Ne pas conclure sur une fenêtre trop courte pour la métrique visée (rétention, revenu) : dire ce qui est lisible maintenant et ce qui demande plus de temps.
- Ne pas cacher les effets négatifs : une revue qui ne cherche que la confirmation ne sert à rien.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Attendu initial rappelé, ou son absence explicitement notée.
- [ ] Fenêtres avant/après comparables et événements concomitants listés.
- [ ] Adoption mesurée séparément de l'effet métier.
- [ ] Effets de bord cherchés activement (erreurs, support, segments).
- [ ] Niveau de confiance d'attribution indiqué par conclusion.
- [ ] Recommandation garder/ajuster/rollback argumentée, non exécutée sans accord.
