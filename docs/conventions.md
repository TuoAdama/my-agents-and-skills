# Conventions communes

Ce document détaille les conventions que tous les skills et agents de ce dépôt partagent. Chaque skill en répète une version brève dans sa section « Conventions communes », parce qu'un skill copié seul dans une application ou dans Hermes doit rester autonome. Ce fichier est la référence complète ; en cas de divergence, corriger le skill pour le réaligner.

## 1. Contexte produit par application

Les skills sont génériques ; le spécifique de chaque application vit dans l'application, pas dans le skill.

**Convention recommandée dans chaque application :**

- `PRODUCT.md` à la racine, ou `docs/product-context.md` : cible, problème résolu, proposition de valeur, parcours clés, modèle économique, métriques suivies et leurs définitions, contraintes connues, liens vers les sources de données.
- `docs/product/` pour les livrables : audits, PRD, revues de KPI, revues de déploiement, journal de décisions (`product-memory`).

**Règle pour les skills :** découvrir d'abord ce qui existe — `README`, `PRODUCT.md`, `docs/product-context.md`, documentation, code, tickets, analytics ou retours fournis. Aucun de ces fichiers n'est garanti. Constater ce qui est présent, signaler ce qui manque, ne jamais supposer le reste. Si le contexte produit est absent et que la tâche le justifie, proposer de le créer (sans l'imposer) : c'est un investissement qui rend tous les skills suivants plus pertinents.

**Règle pour ce dépôt :** aucun contenu spécifique à une seule application dans les skills. Les exemples restent génériques ou clairement marqués comme exemples fictifs.

## 2. Preuves, hypothèses, recommandations

- **Ne jamais inventer** de métriques, de retours utilisateurs, de faits sur des concurrents, de prix ou de dates. Une donnée manquante s'écrit « inconnu », avec la façon de l'obtenir.
- **Trois catégories, toujours distinguées** dans les livrables :
  - *Faits observés* : vérifiables, avec source et date (ou période) quand il y en a.
  - *Hypothèses* : plausibles mais non vérifiées, avec le moyen de les vérifier.
  - *Recommandations* : décisions proposées, avec impact attendu, effort estimé et critère de réussite.
- Un chiffre sans source ni période ne se commente pas : on demande la source, ou on signale explicitement qu'elle manque.
- Les volumes absolus accompagnent les pourcentages ; les comparaisons portent sur des périodes comparables.
- Corrélation n'est pas causalité : lister les explications concurrentes avant de conclure.

## 3. Sécurité et limites d'action

- **Jamais de secrets** : aucun skill ni agent ne demande, n'expose ni ne consigne de clés API, mots de passe, tokens ou données personnelles identifiables. Si un accès est nécessaire, décrire ce qu'il faut vérifier sans demander la valeur du secret. Les exemples utilisent des données fictives clairement marquées.
- **Aucune action externe sans demande explicite** : déploiement, envoi (e-mail, message), publication, modification en production, rollback… Les skills constatent et recommandent ; l'exécution attend une validation.
- **Consigner sans imposer** : proposer où ranger le livrable (par exemple `docs/product/`), ne pas créer de fichiers dans l'application sans accord.
- **Pas de tactiques malhonnêtes** : spam, faux avis, dark patterns, accès non autorisés, copie de contenus protégés sont hors limites, même présentés comme des raccourcis efficaces.

## 4. Forme des livrables

- **En français**, sauf termes techniques consacrés. Les descriptions du frontmatter incluent les mots-déclencheurs probables, y compris quelques termes anglais courants (`product audit`, `roadmap`…), pour que le skill soit retrouvé quelle que soit la langue de la demande.
- **Datés** : tout constat porte sa date ou sa période ; un audit ou une revue sans date vieillit en silence.
- **Conclusion actionnable** : quand c'est pertinent, terminer par des prochaines actions priorisées et mesurables (quoi, pour qui, critère de réussite), et par ce qu'on décide de ne pas faire.
- **Structure stable** : chaque skill impose son format de sortie avec gabarit ; les rubriques vides sont marquées « sans objet » plutôt que supprimées en silence.

## 5. Nommage

- Skills : `skills/<catégorie>/<nom>/SKILL.md`, nom en kebab-case anglais court et descriptif (`product-audit`, `ux-review`), identique au champ `name` du frontmatter.
- Catégories : un mot, en kebab-case si besoin (`product`, plus tard `dev`, `content`…). La catégorie du dossier correspond à `metadata.hermes.category`.
- Agents : `agents/<nom>.md`, nom en kebab-case, identique au champ `name` du frontmatter.
- Tags Hermes : quelques mots-clés en minuscules, sans accents, pertinents pour la recherche (`product`, `audit`, `kpi`…).

## 6. Frontmatter d'un skill

Format compatible agentskills.io / Hermes :

```yaml
---
name: product-audit            # identique au nom du dossier
description: "…"               # quoi + quand l'utiliser + mots-déclencheurs
version: 1.0.0
metadata:
  hermes:
    category: product          # identique au dossier de catégorie
    tags: [product, audit]
---
```

La `description` est ce qui permet à un agent de choisir le bon skill : elle dit **ce que fait** le skill, **quand** l'utiliser et reprend les formulations probables de la demande. Une description vague (« aide sur le produit ») rend le skill introuvable.

## 7. Versionnement des skills

Chaque skill porte sa propre `version` (semver simplifié) :

- **Correctif (x.y.Z)** : coquille, clarification, exemple ajouté — le comportement ne change pas.
- **Mineur (x.Y.0)** : étape ajoutée, format de sortie enrichi, garde-fou nouveau — compatible avec l'usage précédent.
- **Majeur (X.0.0)** : méthode ou format de sortie repensés — les livrables produits avant/après ne sont plus directement comparables.

Le dépôt lui-même est versionné par Git : un commit par changement cohérent, message décrivant le skill touché et la raison (idéalement l'apprentissage d'usage qui l'a motivé, voir `product-memory`). Avant chaque commit touchant un skill, lancer `python3 scripts/validate.py`.

## 8. Qualité

- Un skill est **substantiel et directement utilisable**, pas un stub : méthode pas à pas, gabarit de sortie concret, garde-fous spécifiques, checklist vérifiable.
- La **checklist qualité** en fin de skill est faite pour être réellement cochée avant livraison, pas pour décorer.
- Quand un skill déçoit en usage réel, corriger le skill ici (et incrémenter sa version) plutôt que contourner dans chaque application : c'est tout l'intérêt de la centralisation.
