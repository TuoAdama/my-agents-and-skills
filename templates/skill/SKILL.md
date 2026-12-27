---
name: nom-du-skill
description: "Décrire en une ou deux phrases ce que fait le skill et quand l'utiliser, avec les mots-déclencheurs probables (en français, quelques termes anglais utiles acceptés). Exemple : « Auditer… À utiliser quand on demande… (mot-clé, synonyme, english term). »"
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, mot-cle]
---

# Titre du skill (`nom-du-skill`)

<!-- Gabarit : copier ce dossier vers skills/<catégorie>/<nom>/, renommer,
     remplacer tous les passages entre chevrons et supprimer les commentaires.
     Le skill final doit être autonome : utilisable seul, copié dans une
     application ou dans Hermes, sans dépendre d'un fichier externe. -->

<En deux ou trois phrases : le but du skill, le résultat produit, et la question à laquelle il répond.>

## Quand l'utiliser

- <Situation concrète 1, formulée comme l'utilisateur la demanderait.>
- <Situation concrète 2.>
- <Situation concrète 3.>

## Quand ne pas l'utiliser

- <Cas voisin qui relève d'un autre skill — nommer lequel.>
- <Cas où ce skill serait disproportionné ou hors sujet.>

## Entrées à rassembler

- <Information ou accès nécessaire, et où la trouver si elle existe.>
- <Données avec source et période exigées.>
- <Contraintes à connaître avant de commencer.>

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

1. **<Étape 1>.** <Ce qu'on fait, comment, et ce qu'on produit à cette étape.>
2. **<Étape 2>.** <…>
3. **<Étape 3>.** <…>
4. **<Étape de synthèse>.** <Comment on passe des constats aux recommandations priorisées.>

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
# <Titre du livrable> — <application> — <date>

## Résumé
<…>

## Faits observés
| # | Constat | Preuve (source, date) |
|---|---------|----------------------|

## Hypothèses
- …

## Recommandations priorisées
| Priorité | Action | Impact attendu | Effort estimé | Critère de réussite |
|----------|--------|----------------|---------------|---------------------|

## Prochaines actions
- [ ] …
```

## Garde-fous

- <Risque spécifique à ce skill et comment l'éviter.>
- <Ce qu'il ne faut jamais faire dans ce cadre, même si on le demande indirectement.>

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] <Critère vérifiable 1.>
- [ ] Faits, hypothèses et recommandations sont dans des sections distinctes.
- [ ] Aucun chiffre ni fait inventé ; les inconnues sont nommées.
- [ ] Les prochaines actions sont priorisées et mesurables.
