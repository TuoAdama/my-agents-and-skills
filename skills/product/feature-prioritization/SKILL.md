---
name: feature-prioritization
description: "Classer les fonctionnalités selon leur impact, leur effort, la confiance et le risque. À utiliser quand on demande quoi développer ensuite, prioriser un backlog ou une roadmap, arbitrer entre idées (feature prioritization, RICE, backlog, trade-off)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, prioritization, rice, backlog]
---

# Priorisation des fonctionnalités (`feature-prioritization`)

Transformer une liste d'idées en un classement argumenté et transparent : critères explicites, hypothèses visibles, et une décision claire sur ce qu'on ne fera pas (pour l'instant).

## Quand l'utiliser

- Plusieurs fonctionnalités candidates et une capacité de développement limitée.
- Arbitrage entre demandes d'utilisateurs, idées internes, dette technique et obligations.
- Préparation d'une roadmap (`roadmap-management`) ou d'un sprint de développement.

## Quand ne pas l'utiliser

- Il manque le diagnostic : si on ne sait pas quel problème compte le plus, commencer par `product-audit` ou `analytics-review`.
- Une seule option évidente ou une obligation légale/sécurité immédiate : la traiter sans fausse notation.
- Le besoin est de spécifier une fonctionnalité déjà choisie : `prd-generator`.

## Entrées à rassembler

- La liste des fonctionnalités candidates, chacune formulée comme un problème utilisateur ou un résultat visé, pas seulement une solution.
- Objectif de la période (croissance, rétention, revenu, fiabilité…) et horizon de décision.
- Contexte produit existant (`README`, `PRODUCT.md`, `docs/product-context.md`…) et contraintes : capacité réelle, délais, dépendances, obligations.
- Preuves disponibles par idée : demandes utilisateurs, chiffres, tickets, avec source et date ; ou absence de preuve assumée.
- Estimations d'effort existantes, même grossières, et qui les a produites.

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

1. **Reformuler chaque candidate.** Pour chaque idée : utilisateur concerné, problème, résultat attendu. Fusionner les doublons, écarter ce qui est déjà fait ou hors objectif, et le dire.
2. **Fixer les critères et l'échelle.** Par défaut : **Impact** (ampleur du bénéfice pour l'objectif, 1–5), **Confiance** (qualité des preuves, 0,5 / 0,8 / 1), **Effort** (personnes-semaines estimées, en fourchette), **Risque** (technique, produit, réputation — faible/moyen/élevé). Adapter si le contexte l'exige, mais écrire l'échelle avant de noter.
3. **Noter en explicitant les hypothèses.** Score type RICE adapté : `(Impact × Confiance) ÷ Effort`, ajusté qualitativement par le risque. Pour chaque note, une phrase de justification et la preuve ou l'hypothèse derrière. Une note sans justification ne vaut rien.
4. **Tester la sensibilité.** Vérifier si le classement tient quand on fait varier les hypothèses fragiles (effort doublé, confiance baissée). Signaler les idées dont le rang dépend d'une seule hypothèse incertaine : ce sont des candidates à une vérification rapide avant de construire.
5. **Classer et découper.** Produire le classement, puis découper le haut du classement en plus petite version livrable qui teste l'hypothèse principale. Identifier les dépendances et les enchaînements obligés.
6. **Décider ce qu'on ne fait pas.** Lister explicitement les idées reportées ou abandonnées et pourquoi, avec la condition qui les ferait revenir. Un classement sans renoncements n'est pas une priorisation.

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# Priorisation — <produit/période> — <date>

## Objectif et horizon
- Objectif : … · Capacité disponible : … · Contraintes : …

## Critères et échelle
- Impact (1–5) : … · Confiance (0,5/0,8/1) : … · Effort (personnes-semaines) : … · Risque : …
- Score = (Impact × Confiance) ÷ Effort, ajusté par le risque.

## Classement
| Rang | Fonctionnalité (problème visé) | Impact | Confiance | Effort | Risque | Score | Justification (preuve/hypothèse) |
|------|--------------------------------|--------|-----------|--------|--------|-------|----------------------------------|

## Sensibilité
- Rangs fragiles et hypothèse critique : … · Vérification rapide proposée : …

## À faire maintenant (plus petite version livrable)
1. …

## Ce qu'on ne fait pas (et condition de retour)
- … — reporté parce que … ; à reconsidérer si …
```

## Garde-fous

- Ne pas fabriquer de précision : des scores à deux décimales sur des hypothèses fragiles donnent une fausse certitude ; arrondir et montrer les fourchettes.
- Ne pas laisser la personne qui propose une idée être seule juge de son impact ; croiser avec des preuves ou baisser la confiance.
- Ne pas ignorer dette technique, fiabilité et obligations : les noter comme des candidates à part entière avec leur risque si on les reporte.
- Le classement propose, l'utilisateur décide : présenter les arbitrages, ne pas les trancher en silence.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Chaque candidate est formulée en problème/résultat, doublons fusionnés.
- [ ] Critères et échelle sont écrits avant les notes.
- [ ] Chaque note a une justification (preuve sourcée ou hypothèse nommée).
- [ ] La sensibilité du classement aux hypothèses fragiles est testée.
- [ ] Le haut du classement est découpé en versions livrables minimales.
- [ ] Les renoncements sont explicites avec leur condition de retour.
