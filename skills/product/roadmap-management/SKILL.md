---
name: roadmap-management
description: "Créer et maintenir la feuille de route produit par horizons et thèmes. À utiliser quand on demande une roadmap, un plan produit sur plusieurs mois, mettre à jour les priorités ou communiquer ce qui arrive (roadmap, planning, Now/Next/Later)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, roadmap, planning, strategy]
---

# Gestion de la feuille de route (`roadmap-management`)

Tenir une feuille de route qui guide sans promettre ce qu'on ne peut pas garantir : des horizons (maintenant / ensuite / plus tard), des thèmes reliés à des objectifs, des dépendances visibles et un journal des changements.

## Quand l'utiliser

- On veut une vision produit sur un trimestre ou plus, pour soi, une équipe ou des utilisateurs.
- La roadmap existante est périmée, trop détaillée en dates, ou déconnectée des priorités réelles.
- Après une priorisation (`feature-prioritization`), pour placer les chantiers dans le temps.

## Quand ne pas l'utiliser

- Il s'agit de planifier un sprint ou des tickets : c'est de la gestion de backlog, pas une roadmap.
- On ne sait pas encore quoi prioriser : `feature-prioritization` d'abord.
- On demande des dates de livraison fermes à communiquer comme engagements : expliquer le risque et proposer des horizons, sauf contrainte contractuelle explicite.

## Entrées à rassembler

- Objectifs produit de la période et contexte existant (`README`, `PRODUCT.md`, `docs/product-context.md`…, roadmap actuelle si elle existe).
- Chantiers candidats et leur priorisation éventuelle, avec dépendances connues.
- Capacité réelle (personnes, temps) et contraintes : échéances externes, obligations, saisonnalité.
- Public de la roadmap : interne (détaillée) ou externe (thèmes et horizons, sans promesses datées).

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

1. **Rappeler les objectifs.** Chaque thème de la roadmap doit servir un objectif nommé (activation, rétention, revenu, fiabilité…). Un chantier sans objectif rattaché est un candidat à la sortie.
2. **Organiser par horizons.** **Maintenant** (engagé, en cours ou imminent, périmètre assez précis), **Ensuite** (probable, périmètre à affiner), **Plus tard** (intentions et problèmes à explorer, pas des promesses). Plus l'horizon est lointain, moins on détaille.
3. **Regrouper en thèmes.** Préférer les thèmes orientés résultat (« réduire le temps de première valeur ») aux listes de fonctionnalités : ils survivent aux changements de solution.
4. **Expliciter dépendances et critères.** Pour chaque chantier : dépendances (techniques, externes, décisions), critères d'entrée (ce qu'il faut avant de commencer) et critères de sortie (ce qui définit « terminé » au niveau produit, pas seulement « code livré »).
5. **Vérifier la capacité.** Confronter le « Maintenant » à la capacité réelle : si tout est prioritaire, rien ne l'est. Réduire ou déplacer explicitement, en notant l'arbitrage.
6. **Mettre en place la revue et le journal.** Rythme de revue (par exemple mensuel, ou à chaque changement majeur), qui y participe, et journal des changements daté : quoi a bougé, pourquoi, décidé par qui. C'est ce journal qui rend la roadmap crédible dans le temps (voir aussi `product-memory`).

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# Feuille de route — <produit> — mise à jour le <date>

## Objectifs de la période
1. …

## Maintenant (engagé)
| Thème / chantier | Objectif servi | Critères de sortie | Dépendances |
|------------------|----------------|--------------------|-------------|

## Ensuite (probable)
| Thème / chantier | Objectif servi | Critères d'entrée |
|------------------|----------------|-------------------|

## Plus tard (intentions à explorer)
- <problème ou thème> — pourquoi ça compte, ce qu'il faudra apprendre

## Ce qu'on ne fera pas sur la période
- …

## Revue
- Rythme : … · Prochaine revue : … · Responsable : …

## Journal des changements
- <date> — <changement> — <raison> — <décidé par>
```

## Garde-fous

- Ne pas transformer la roadmap en promesses de dates, surtout en externe ; si une date est communiquée, indiquer son niveau de confiance.
- Ne pas surcharger le « Maintenant » au-delà de la capacité réelle pour faire plaisir : un retard annoncé tôt vaut mieux qu'un retard découvert tard.
- Ne pas laisser la roadmap vieillir sans revue : une roadmap périmée présentée comme actuelle détruit la confiance.
- Ne pas y inscrire d'informations sensibles (négociations, données personnelles) si elle est partagée largement.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Chaque thème est rattaché à un objectif nommé.
- [ ] Les trois horizons sont distingués, le détail décroît avec la distance.
- [ ] Dépendances, critères d'entrée et de sortie sont écrits pour le « Maintenant ».
- [ ] Le « Maintenant » tient dans la capacité réelle annoncée.
- [ ] Les renoncements de la période sont explicites.
- [ ] Revue périodique et journal des changements daté sont en place.
