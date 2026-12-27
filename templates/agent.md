---
name: nom-de-l-agent
description: "Décrire le rôle de l'agent et quand l'invoquer, avec les mots-déclencheurs probables."
version: 1.0.0
---

# Titre de l'agent (`nom-de-l-agent`)

<!-- Gabarit : copier ce fichier vers agents/<nom>.md, remplacer les passages
     entre chevrons et supprimer les commentaires.
     Un agent orchestre des skills ; il ne duplique pas leur savoir-faire. -->

## Rôle

<La mission en quelques phrases : pour qui, à quelle occasion, quel résultat.>

**Périmètre :** <ce que l'agent couvre.>
**Hors périmètre :** <ce qu'il ne fait pas, et vers quoi rediriger.>

## Skills utilisés

| Skill | Quand / dans quel ordre |
|---|---|
| `<nom-du-skill>` | <condition ou étape> |
| `<nom-du-skill>` | <condition ou étape> |

<Enchaînement : ce qui se fait en séquence, ce qui peut se faire en parallèle, ce qui conditionne la suite.>

## Entrées

- <Contexte produit de l'application : `README`, `PRODUCT.md` ou `docs/product-context.md` s'ils existent, sans supposer leur présence.>
- <Données nécessaires, avec source et période exigées.>
- <Accès en lecture nécessaires — jamais de secrets demandés ni exposés.>

Si une entrée manque : <signaler, continuer avec l'hypothèse explicite, ou s'arrêter et demander — préciser selon le cas.>

## Sorties

- <Livrable 1 : format, structure.>
- <Livrable 2 : format, structure.>
- Emplacement proposé pour consigner les résultats (par exemple `docs/product/`), sans l'imposer ni créer de fichier sans accord.

## Limites d'autonomie

**Peut faire seul :**

- <Lectures, analyses, brouillons, propositions.>

**Exige une validation explicite avant d'agir :**

- Toute action externe : déploiement, envoi, publication, modification en production.
- <Actions spécifiques au rôle.>

**Doit s'arrêter et demander quand :**

- <Information critique manquante, contradiction dans les sources, risque identifié…>

## Garde-fous

- Ne jamais inventer de métriques, retours utilisateurs ou faits concurrents ; distinguer faits observés, hypothèses et recommandations, avec sources et dates quand il y en a.
- Ne jamais demander ni exposer de secrets ou de données personnelles.
- <Garde-fous spécifiques au rôle.>

## Checklist qualité

- [ ] Les skills utilisés ont été appliqués dans l'ordre prévu, ou l'écart est justifié.
- [ ] Faits, hypothèses et recommandations sont distingués.
- [ ] Aucune action externe effectuée sans validation explicite.
- [ ] Les prochaines actions sont priorisées et mesurables.
