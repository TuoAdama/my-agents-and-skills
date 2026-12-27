---
name: product-audit
description: "Auditer une application en production : valeur, parcours clés, fiabilité perçue, performance, confiance et monétisation. À utiliser quand on demande un audit produit, un état des lieux, un bilan d'une app en prod, « qu'est-ce qui ne va pas / quoi améliorer en priorité » (product audit, health check)."
version: 1.0.1
metadata:
  hermes:
    category: product
    tags: [product, audit, production, quality]
---

# Audit produit (`product-audit`)

Produire un état des lieux factuel et priorisé d'une application en production, fondé sur des preuves observables — pas sur des impressions. L'audit répond à trois questions : l'application tient-elle sa promesse de valeur ? Où perd-elle ses utilisateurs ? Quoi corriger en premier ?

## Quand l'utiliser

- On demande un audit, un état des lieux ou un bilan d'une application déjà en production.
- Avant une refonte, une levée, une reprise de projet ou un changement de cap, pour partir de faits.
- Après une période sans revue produit, pour détecter les régressions silencieuses (parcours cassés, lenteurs, messages d'erreur, confiance érodée).
- Pour préparer une priorisation : l'audit fournit la matière, `feature-prioritization` tranche ensuite.

## Quand ne pas l'utiliser

- L'application n'existe pas encore : utiliser `prd-generator` ou `competitor-analysis`.
- La question porte sur un seul écran ou un seul parcours : `ux-review` sera plus précis.
- On veut uniquement lire des chiffres : `analytics-review`. On veut juger un déploiement précis : `release-review`.
- Un audit de sécurité est demandé : utiliser `security-audit` (et `dependency-audit`, `secrets-management` ou `server-hardening` selon le volet). Pour la conformité données personnelles : `privacy-review`. Signaler ici les signaux visibles sans les traiter.

## Entrées à rassembler

- URL de production et, si disponibles, environnements de préproduction ; comptes de test fournis par l'utilisateur (jamais de vrais identifiants d'utilisateurs).
- Contexte produit existant : `README`, `PRODUCT.md`, `docs/product-context.md`, documentation, proposition de valeur annoncée.
- Parcours clés déclarés (inscription, action principale, paiement, support…) et public cible.
- Données disponibles : analytics, erreurs/logs agrégés, retours support, avis publics, avec leurs périodes.
- Historique récent : déploiements, incidents connus, changements majeurs (voir `product-memory` si elle existe).
- Contraintes connues : budget, délais, obligations légales, limites techniques assumées.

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

1. **Cadrer le périmètre.** Confirme avec l'utilisateur : application et environnements audités, parcours clés, public cible, questions auxquelles l'audit doit répondre, et ce qui est hors périmètre. Note la date de l'audit : tout constat est daté.
2. **Découvrir le contexte.** Lis la documentation et le code accessibles. Note la promesse de valeur annoncée, les fonctionnalités mises en avant et les métriques suivies. Liste ce qui manque (pas d'analytics, pas de doc…) : c'est déjà un constat.
3. **Parcourir comme un nouvel utilisateur.** Exécute les parcours clés de bout en bout, sur mobile et desktop si pertinent : arrivée, compréhension de la valeur, inscription, première action utile (activation), action principale répétée, sortie. Capture les preuves : écrans, messages, temps d'attente ressentis, étapes inutiles.
4. **Auditer par dimensions.** Examine chaque dimension et note preuves et manques : **valeur** (promesse claire ? tenue ?), **parcours clés** (frictions, abandons probables), **fiabilité perçue** (erreurs, états vides, liens morts, incohérences), **performance** (lenteurs observées, poids des pages si mesurable), **confiance** (mentions légales, confidentialité, contact, signaux de sérieux, orthographe), **monétisation** si applicable (prix visibles, essai, paiement, résiliation).
5. **Croiser avec les données.** Confronte les observations aux analytics, logs agrégés et retours fournis, en citant source et période. Un parcours qui semble fluide mais où les chiffres montrent un abandon massif est un signal fort ; l'inverse aussi.
6. **Classer par sévérité.** Attribue à chaque problème un niveau : **Critique** (bloque un parcours clé, perte de données, confiance détruite), **Majeur** (dégrade fortement l'activation, la rétention ou le revenu), **Mineur** (gêne sans bloquer), **Amélioration** (opportunité, pas un défaut). Justifie chaque niveau par l'impact utilisateur, pas par le goût.
7. **Synthétiser.** Dégage le top 3–5 problèmes et le top 3–5 opportunités, puis des recommandations priorisées (impact estimé, effort estimé, première étape concrète). Sépare ce qui est prouvé de ce qui reste à vérifier.

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# Audit produit — <application> — <date>

## Résumé exécutif
<5 lignes max : état général, principal risque, principale opportunité>

## Périmètre et méthode
- Environnements et parcours audités : …
- Sources consultées (avec dates/périodes) : …
- Limites de l'audit (accès manquants, données absentes) : …

## Faits observés
| # | Dimension | Constat | Preuve (source, date) | Sévérité |
|---|-----------|---------|----------------------|----------|

## Hypothèses à vérifier
- <hypothèse> — comment la vérifier : …

## Top problèmes / Top opportunités
1. …

## Recommandations priorisées
| Priorité | Action | Impact attendu | Effort estimé | Critère de réussite |
|----------|--------|----------------|---------------|---------------------|

## Prochaines actions
- [ ] … (responsable, échéance proposée)
```

## Garde-fous

- Ne pas tester en production avec de vraies données personnelles ni créer de comptes qui polluent les métriques sans le signaler ; préférer les comptes de test fournis.
- Ne pas conclure sur la performance ou la fiabilité à partir d'une seule visite : indiquer le nombre d'observations et leurs conditions.
- Ne pas transformer l'audit en liste de goûts personnels : chaque constat majeur doit s'appuyer sur une preuve ou être étiqueté hypothèse.
- Aucune correction, aucun déploiement pendant l'audit sans demande explicite : l'audit constate et recommande.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Le périmètre, la date et les limites de l'audit sont écrits.
- [ ] Chaque constat critique/majeur cite une preuve (écran, message, chiffre sourcé et daté).
- [ ] Faits, hypothèses et recommandations sont dans des sections distinctes.
- [ ] La sévérité est justifiée par l'impact utilisateur.
- [ ] Les recommandations sont priorisées avec impact, effort et critère de réussite.
- [ ] Aucun chiffre ni retour utilisateur inventé ; les inconnues sont nommées.
