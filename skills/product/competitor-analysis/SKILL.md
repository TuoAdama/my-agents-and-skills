---
name: competitor-analysis
description: "Analyser les concurrents et leurs propositions de valeur à partir de sources publiques datées. À utiliser quand on demande une analyse concurrentielle, un benchmark, « que font les concurrents », se différencier ou fixer un prix (competitor analysis, benchmark, market)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, competitors, market, positioning]
---

# Analyse concurrentielle (`competitor-analysis`)

Comprendre comment les alternatives répondent au même problème, pour en tirer une différenciation actionnable — pas pour copier. Toute affirmation repose sur une source publique datée.

## Quand l'utiliser

- Avant de lancer ou repositionner un produit, pour situer l'offre.
- Pour décider d'une différenciation, d'un prix ou d'une fonctionnalité « table stakes » (attendue par défaut).
- En revue périodique, pour détecter les mouvements du marché (nouvelles offres, prix, messages).

## Quand ne pas l'utiliser

- La question porte sur ses propres utilisateurs ou chiffres : `analytics-review` ou `ux-review`.
- On veut un plan d'acquisition : `growth-strategy` (elle consommera cette analyse).
- L'information demandée exigerait un accès non autorisé (compte d'autrui, données internes fuitées) : refuser et s'en tenir au public.

## Entrées à rassembler

- Le produit analysé : cible, problème, proposition de valeur actuelle (contexte produit existant : `README`, `PRODUCT.md`, `docs/product-context.md`…).
- Concurrents déjà connus de l'utilisateur et critères de choix (même cible ? même problème ? même budget ?).
- Questions précises auxquelles l'analyse doit répondre (prix ? fonctionnalités ? messages ? canaux ?).
- Sources publiques accessibles : sites, pages de prix, boutiques d'applications, avis publics, presse, documentation publique.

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

1. **Choisir le périmètre concurrentiel.** Distinguer **directs** (même cible, même problème, solution comparable), **indirects** (même problème, solution différente) et **substituts** (ne rien faire, tableur, solution maison, intermédiaire humain). Viser 3–6 acteurs pertinents plutôt qu'une liste exhaustive.
2. **Collecter des sources publiques datées.** Pour chaque acteur : site et pages clés, prix publics, avis publics récents, annonces. Noter l'URL et la date de consultation pour chaque fait ; dater aussi l'information quand la source la date.
3. **Décrire chaque proposition de valeur.** Cible affichée, promesse principale (reprendre l'idée, pas copier les textes), fonctionnalités mises en avant, modèle de prix si public, canaux visibles, signaux de traction publics (avis, téléchargements affichés) sans les surinterpréter.
4. **Comparer dans un tableau.** Mêmes critères pour tous, y compris son propre produit. Marquer « non public » ou « inconnu » plutôt que deviner. Faire ressortir les critères où tout le monde se ressemble (table stakes) et ceux où des choix divergent.
5. **Identifier forces, faiblesses et angles morts.** Forces/faiblesses étayées par les sources (avis récurrents, absences visibles). Chercher les segments mal servis, les frictions répétées dans les avis, les promesses non tenues.
6. **Conclure en différenciation actionnable.** 2–4 pistes de différenciation cohérentes avec ses ressources, ce qu'il faut aligner (table stakes), ce qu'il faut éviter de copier, et les vérifications à faire (parler à des utilisateurs, tester un prix…).

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# Analyse concurrentielle — <produit> — <date>

## Périmètre
- Question traitée : … · Acteurs retenus et pourquoi (directs/indirects/substituts) : …

## Tableau comparatif
| Critère | <Notre produit> | <Concurrent A> | <Concurrent B> | … |
|---------|-----------------|----------------|----------------|---|
| Cible affichée | | | | |
| Proposition de valeur | | | | |
| Fonctionnalités mises en avant | | | | |
| Prix public | | | | |
| Canaux visibles | | | | |
| Signaux publics (avis…) | | | | |

## Forces et faiblesses (avec sources datées)
### <Concurrent A>
- Forces : … (source, date)
- Faiblesses : … (source, date)

## Table stakes et angles morts
- Attendu par défaut : …
- Mal servi / ignoré : …

## Différenciation actionnable
1. … (pourquoi c'est défendable avec nos ressources, première vérification)

## Limites
- Informations non publiques ou périmées : …
```

## Garde-fous

- Sources publiques uniquement : pas de création de comptes trompeurs, pas d'accès non autorisé, pas de contournement de paywalls ou de conditions d'utilisation.
- Ne pas copier les textes, visuels ou contenus protégés des concurrents ; résumer avec ses propres mots et citer les sources.
- Dater chaque fait : un prix ou une fonctionnalité peut avoir changé ; indiquer la date de consultation.
- Ne pas déduire des chiffres d'affaires, parts de marché ou intentions sans source ; les étiqueter hypothèses si on les évoque.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Directs, indirects et substituts sont distingués et justifiés.
- [ ] Chaque fait du tableau est sourcé et daté, ou marqué inconnu/non public.
- [ ] Le produit de l'utilisateur figure dans la comparaison.
- [ ] Table stakes et angles morts sont identifiés.
- [ ] La conclusion est une différenciation actionnable, pas une liste de copies.
- [ ] Aucun contenu protégé reproduit, aucun accès non autorisé suggéré.
