---
name: growth-strategy
description: "Proposer des actions d'acquisition et de fidélisation fondées sur le positionnement et l'entonnoir. À utiliser quand on demande comment acquérir des utilisateurs, augmenter les inscriptions, la rétention ou le revenu, un plan growth ou des idées d'expériences (growth strategy, acquisition, retention)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, growth, acquisition, retention]
---

# Stratégie de croissance (`growth-strategy`)

Construire un plan de croissance réaliste : clarifier pour qui le produit crée de la valeur, repérer où l'entonnoir fuit, puis proposer des expériences priorisées et mesurables — plutôt qu'une liste de tactiques à la mode.

## Quand l'utiliser

- On cherche plus d'utilisateurs, d'activations, de rétention ou de revenu pour une application existante ou en lancement.
- Un canal marche mal et on veut décider où investir l'effort (contenu, partenariats, produit, communauté…).
- On veut un portefeuille d'expériences à tester sur les prochaines semaines.

## Quand ne pas l'utiliser

- Le produit ne tient pas encore sa promesse de base : commencer par `product-audit` ou `ux-review`, la croissance amplifierait les fuites.
- On veut uniquement comparer les concurrents : `competitor-analysis`. On veut lire les chiffres actuels : `analytics-review`.
- On demande des tactiques de spam, d'achat de faux avis ou de manipulation : refuser ces leviers et proposer des alternatives honnêtes.

## Entrées à rassembler

- Positionnement actuel : cible, problème résolu, proposition de valeur, prix éventuel.
- Contexte produit existant (`README`, `PRODUCT.md`, `docs/product-context.md`…) et canaux déjà essayés avec leurs résultats datés.
- Chiffres disponibles par étape d'entonnoir (visites, inscriptions, activation, rétention, revenu) avec source et période — ou l'absence explicite de ces chiffres.
- Ressources réelles : temps disponible, budget, compétences (contenu, vidéo, communauté, partenariats), audience existante (réseaux, liste e-mail consentie).
- Contraintes : marché géographique, langue, réglementation (consentement, publicité), saisonnalité.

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

1. **Clarifier positionnement et audience.** Qui a le problème, dans quelle situation, et pourquoi ce produit plutôt qu'une alternative (y compris ne rien faire) ? Si c'est flou, le dire : aucune tactique ne compense un positionnement indistinct.
2. **Cartographier l'entonnoir.** Acquisition → activation (première valeur reçue) → rétention (retour régulier) → revenu → recommandation. Pour chaque étape : définition, chiffre actuel sourcé et daté ou « inconnu », fuite principale supposée.
3. **Choisir le goulot.** Identifier l'étape qui limite le plus la croissance : acquérir plus d'utilisateurs qui n'activent pas ne sert à rien. Justifier le choix par les chiffres ou, à défaut, par l'observation du parcours.
4. **Générer des expériences ciblées.** Pour le goulot (et éventuellement l'étape suivante), proposer des expériences variées : produit (simplifier l'activation), contenu/SEO, communautés où la cible se trouve déjà, partenariats, recommandation par les utilisateurs satisfaits, offres d'essai. Écarter spam et dark patterns.
5. **Prioriser et cadrer chaque expérience.** Pour chacune : hypothèse (« si…, alors… parce que… »), métrique cible et valeur de départ, coût/effort, durée, critère de réussite et **critère d'arrêt** (à partir de quand on abandonne). Classer par impact attendu × confiance ÷ effort.
6. **Planifier la séquence.** Ordonner 3–5 expériences maximum à la fois selon les ressources réelles, avec un rythme de revue (par exemple hebdomadaire) et où consigner les résultats (voir `product-memory`).

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# Stratégie de croissance — <application> — <date>

## Positionnement et audience
- Cible : … · Problème : … · Proposition de valeur : … · Alternatives actuelles : …

## Entonnoir actuel
| Étape | Définition | Valeur (source, période) | Fuite principale |
|-------|------------|--------------------------|------------------|
| Acquisition | | | |
| Activation | | | |
| Rétention | | | |
| Revenu | | | |
| Recommandation | | | |

## Goulot prioritaire
<étape choisie et justification, faits vs hypothèses>

## Expériences priorisées
| # | Expérience | Hypothèse | Métrique cible (départ → visée) | Coût/effort | Durée | Critère d'arrêt |
|---|------------|-----------|---------------------------------|-------------|-------|-----------------|

## Séquence proposée
1. … (semaine, responsable, revue prévue)

## Ce qu'on ne fera pas
- …
```

## Garde-fous

- Pas de spam, d'achat de faux avis/abonnés, de scraping de contacts ni de dark patterns ; pas de promesses de résultats chiffrés sans base.
- Ne pas recommander un canal sans vérifier que la cible s'y trouve et que les ressources pour l'alimenter existent réellement.
- Ne pas lancer d'acquisition payante avant de connaître, au moins grossièrement, l'activation et la valeur d'un utilisateur ; sinon le budget part en fuites.
- Respecter le consentement (e-mails, notifications) et les règles des plateformes utilisées.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Positionnement et audience sont formulés en une phrase chacun.
- [ ] Chaque étape d'entonnoir a une définition et un chiffre sourcé/daté ou « inconnu ».
- [ ] Le goulot choisi est justifié, faits et hypothèses séparés.
- [ ] Chaque expérience a hypothèse, métrique cible, coût/effort et critère d'arrêt.
- [ ] La séquence tient dans les ressources réelles annoncées.
- [ ] Aucune tactique spam ou trompeuse ; les leviers écartés sont nommés.
