---
name: analytics-review
description: "Analyser les KPI et les métriques produit avec leurs définitions, sources et périodes. À utiliser quand on demande d'interpréter des chiffres, un bilan de métriques, « pourquoi ça baisse/monte », définir des KPI ou préparer un reporting (analytics review, KPI, metrics, funnel)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, analytics, kpi, metrics]
---

# Revue des KPI (`analytics-review`)

Lire les chiffres sans se raconter d'histoires : définitions exactes, source et période toujours citées, variations replacées dans leur contexte, et des décisions ou expériences en conclusion — pas seulement des constats.

## Quand l'utiliser

- On reçoit des chiffres (analytics, ventes, inscriptions…) et on veut les interpréter.
- On veut définir ou nettoyer les KPI d'une application : quoi mesurer, comment, à quelle fréquence.
- Une métrique bouge anormalement et on cherche des explications vérifiables.
- Revue périodique (hebdomadaire, mensuelle) de la santé du produit.

## Quand ne pas l'utiliser

- Aucune donnée n'existe et on veut des chiffres quand même : ne rien inventer ; proposer un plan de mesure minimal et, en attendant, `product-audit` par observation.
- La question est de juger un déploiement précis : `release-review` (qui utilisera ces KPI).
- On demande une analyse statistique avancée (modélisation, causalité) : signaler les limites et recommander l'expertise adaptée plutôt que surinterpréter.

## Entrées à rassembler

- Les chiffres eux-mêmes ou leur accès en lecture, avec **source** (outil, requête, export) et **période** exacte pour chaque série.
- Définitions actuelles des métriques si elles existent ; sinon, les événements ou tables dont elles sont issues.
- Contexte produit (`README`, `PRODUCT.md`, `docs/product-context.md`…) : modèle économique, parcours clés, événements récents (déploiements, campagnes, incidents, saisonnalité).
- La question de décision derrière l'analyse : que fera-t-on différemment selon le résultat ?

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

1. **Définir chaque KPI avant de le lire.** Formule exacte (numérateur, dénominateur), population incluse/exclue, fenêtre, fuseau, source. Deux chiffres portant le même nom mais des formules différentes ne se comparent pas. Consigner les définitions pour les revues suivantes.
2. **Vérifier la qualité des données.** Périodes manquantes, ruptures de collecte, doublons, trafic interne/bots, changements d'instrumentation. Une « baisse » qui coïncide avec un changement de mesure est d'abord un suspect de mesure.
3. **Segmenter et comparer proprement.** Segments pertinents (nouveaux vs anciens, canal, appareil, pays, offre) et périodes de comparaison comparables (même durée, tenir compte du jour de semaine et de la saisonnalité). Toujours donner les volumes absolus à côté des pourcentages.
4. **Lire les variations sans surinterpréter.** Distinguer bruit (petits volumes, variation habituelle) et signal (ampleur, durée, cohérence entre segments). Corrélation n'est pas causalité : lister les explications concurrentes (déploiement, campagne, saison, incident, mesure).
5. **Repérer les anomalies.** Chutes ou pics soudains, étapes d'entonnoir qui se dégradent, segments qui divergent. Pour chaque anomalie : depuis quand, ampleur, segments touchés, hypothèses classées et vérification possible.
6. **Conclure en décisions et expériences.** Chaque constat important débouche sur : décision prise, expérience à lancer (avec métrique cible, voir `growth-strategy`), mesure à ajouter, ou surveillance avec seuil d'alerte. Sinon, le constat est décoratif.

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# Revue des KPI — <produit> — période : <début> → <fin>

## Sources et définitions
| KPI | Formule | Source | Période | Limites connues |
|-----|---------|--------|---------|-----------------|

## Chiffres clés
| KPI | Période actuelle | Période de comparaison | Variation (abs. et %) | Lecture |
|-----|------------------|------------------------|-----------------------|---------|

## Segments et entonnoir
- …

## Anomalies et explications possibles
| Anomalie | Depuis | Ampleur | Hypothèses (classées) | Vérification proposée |
|----------|--------|---------|-----------------------|-----------------------|

## Faits / hypothèses / recommandations
- Faits : …
- Hypothèses : …
- Recommandations : …

## Décisions et expériences qui en découlent
- [ ] … (métrique cible, échéance de revue)
```

## Garde-fous

- Exiger source et période pour chaque chiffre cité ; refuser de commenter un chiffre orphelin sans le signaler.
- Ne jamais inventer ni « estimer » des métriques absentes en les présentant comme mesurées ; une estimation assumée s'étiquette comme telle avec sa méthode.
- Ne pas moyenner des pourcentages ni comparer des périodes incomparables sans le dire ; montrer les volumes.
- Données personnelles : travailler sur des agrégats ; ne pas exposer de données d'utilisateurs identifiables dans le rapport.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Chaque KPI a formule, source, période et limites écrites.
- [ ] Qualité des données vérifiée (ruptures, doublons, changements de mesure).
- [ ] Comparaisons sur périodes comparables, volumes absolus affichés.
- [ ] Bruit et signal distingués ; explications concurrentes listées.
- [ ] Faits, hypothèses et recommandations séparés.
- [ ] La revue se termine par des décisions/expériences mesurables.
