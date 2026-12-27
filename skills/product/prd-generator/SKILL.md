---
name: prd-generator
description: "Rédiger les spécifications produit (PRD) d'une fonctionnalité : problème, utilisateurs, périmètre, user stories et critères d'acceptation testables. À utiliser quand on demande un PRD, des spécifications, un cahier des charges fonctionnel ou de cadrer une fonctionnalité avant développement (PRD, spec, requirements)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, prd, specifications, requirements]
---

# Générateur de PRD (`prd-generator`)

Produire un document de spécification qui permette de construire la bonne chose et de vérifier qu'elle est construite : problème clair, périmètre borné, critères d'acceptation testables, inconnues signalées plutôt que comblées en silence.

## Quand l'utiliser

- Une fonctionnalité est choisie (voir `feature-prioritization`) et va être développée par soi-même, une équipe ou un agent.
- On veut aligner les parties prenantes avant de coder : périmètre, règles métier, cas limites.
- On reprend une idée floue et on veut la rendre construisible et testable.

## Quand ne pas l'utiliser

- On ne sait pas encore si la fonctionnalité vaut le coup : `feature-prioritization`, `competitor-analysis` ou `growth-strategy` d'abord.
- Il s'agit d'un correctif trivial et évident : un ticket court suffit, pas un PRD complet.
- On demande des choix d'architecture technique détaillés : le PRD cadre le quoi et le pourquoi ; signaler les questions techniques ouvertes sans les trancher à la place des développeurs.

## Entrées à rassembler

- Le problème à résoudre et pour qui, avec les preuves disponibles (retours, chiffres, tickets — source et date).
- Contexte produit existant (`README`, `PRODUCT.md`, `docs/product-context.md`…), parcours et règles métier déjà en place.
- Objectifs visés et comment on saura que ça marche (métriques, signaux qualitatifs).
- Contraintes : délais, plateformes, obligations légales, dépendances, existant à ne pas casser.
- Ce qui est déjà décidé et ce qui reste ouvert — distinguer les deux dès le départ.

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

1. **Poser le problème avant la solution.** Qui souffre de quoi, dans quelle situation, avec quelles conséquences ? Citer les preuves ; si le problème n'est qu'une hypothèse, l'écrire et proposer comment la vérifier avant ou pendant la construction.
2. **Définir utilisateurs et objectifs.** Utilisateurs principaux et secondaires, objectifs produit, métriques de succès avec valeur de départ si elle existe (sinon « à mesurer avant lancement ») et horizon d'évaluation.
3. **Borner le périmètre.** Dans le périmètre / hors périmètre, explicitement. Le hors-périmètre évite la dérive : lister les idées voisines reportées et pourquoi.
4. **Écrire les user stories.** Format « En tant que…, je veux…, afin de… », couvrant le parcours principal et les parcours secondaires importants (première utilisation, retour, annulation…).
5. **Détailler règles métier et cas limites.** Règles de gestion, états et transitions, droits et permissions, limites (quantités, délais), cas limites : données vides, doublons, erreurs réseau, concurrence, suppression, utilisateurs sans droits. Chaque cas limite a un comportement attendu.
6. **Rendre les critères d'acceptation testables.** Pour chaque story : critères vérifiables du type « Étant donné…, quand…, alors… » ou liste de conditions observables. Un critère qu'on ne peut pas tester (adjectifs vagues : « rapide », « intuitif ») doit être reformulé en seuil ou comportement.
7. **Lister risques et questions ouvertes.** Risques (adoption, technique, légal, données), questions ouvertes avec responsable proposé pour y répondre, et décisions déjà prises avec leur date. Ne jamais combler une inconnue par une invention plausible.

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# PRD — <fonctionnalité> — <date> — statut : brouillon/validé

## 1. Problème
<qui, quoi, situation, conséquences ; preuves avec source et date, ou hypothèse assumée>

## 2. Utilisateurs
- Principaux : … · Secondaires : …

## 3. Objectifs et métriques de succès
| Objectif | Métrique | Valeur de départ | Cible | Horizon |
|----------|----------|------------------|-------|---------|

## 4. Périmètre
- Dans le périmètre : …
- Hors périmètre (et pourquoi) : …

## 5. User stories
- En tant que …, je veux …, afin de …

## 6. Règles métier et cas limites
| Règle / cas | Comportement attendu |
|-------------|----------------------|

## 7. Critères d'acceptation
- [ ] Étant donné …, quand …, alors …

## 8. Risques et questions ouvertes
- Risque : … · Atténuation : …
- Question ouverte : … · Qui tranche : … · Pour quand : …

## 9. Décisions prises
- <date> — <décision> — <raison>
```

## Garde-fous

- Signaler les inconnues au lieu de les combler : une question ouverte visible vaut mieux qu'une supposition silencieuse découverte en production.
- Ne pas spécifier l'implémentation technique au-delà des contraintes réelles ; laisser les choix techniques à ceux qui construisent, sauf contrainte justifiée.
- Ne pas inclure de données personnelles réelles ni de secrets dans les exemples du PRD ; utiliser des exemples fictifs clairement marqués.
- Versionner le document : date, statut, décisions datées ; un PRD modifié sans trace crée des malentendus.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Le problème est formulé avant la solution, preuves ou hypothèse explicites.
- [ ] Périmètre et hors-périmètre sont tous deux écrits.
- [ ] Chaque user story a des critères d'acceptation testables.
- [ ] Cas limites et états d'erreur ont un comportement attendu.
- [ ] Métriques de succès avec valeur de départ ou mesure préalable prévue.
- [ ] Risques, questions ouvertes et décisions sont listés, aucune inconnue comblée en silence.
