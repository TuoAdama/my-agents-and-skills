# Agents

Ce dossier accueillera les **agents** : des rôles réutilisables qui combinent plusieurs skills de ce dépôt pour accomplir une mission récurrente (par exemple, à terme, un agent « revue produit hebdomadaire » qui enchaînerait `analytics-review`, `product-memory` et `roadmap-management` — exemple fictif, aucun agent n'est défini pour l'instant).

Un skill décrit **un savoir-faire** (comment auditer, comment prioriser…). Un agent décrit **qui fait quoi, dans quel ordre, avec quelles limites** : il orchestre des skills, il ne les remplace pas. Si une instruction relève du savoir-faire, elle va dans un skill ; si elle relève du rôle, de l'enchaînement ou de l'autonomie, elle va dans l'agent.

## Format prévu d'un agent

Un agent = un fichier Markdown `agents/<nom>.md` (nom en kebab-case), créé à partir de [`../templates/agent.md`](../templates/agent.md), avec :

- **Frontmatter** : `name` (identique au nom du fichier), `description` (rôle et quand l'invoquer, avec mots-déclencheurs), `version`.
- **Rôle** : la mission en quelques phrases, le périmètre, et ce que l'agent ne fait pas.
- **Skills utilisés** : la liste des skills de ce dépôt qu'il mobilise, et dans quel ordre ou quelles conditions il les enchaîne.
- **Entrées** : ce qu'il lui faut pour démarrer (contexte produit de l'application, données, accès en lecture…) et quoi faire si une entrée manque.
- **Sorties** : les livrables attendus, leur format et où les consigner (proposé, pas imposé).
- **Limites d'autonomie** : ce que l'agent peut faire seul, ce qui exige une validation explicite (toute action externe : déploiement, envoi, publication, modification en production), et quand il doit s'arrêter et demander.
- **Garde-fous** : les règles spécifiques au rôle, en plus des conventions communes (voir [`../docs/conventions.md`](../docs/conventions.md)) : pas de secrets, pas de chiffres inventés, faits / hypothèses / recommandations distingués.

## État actuel

Aucun agent n'est encore défini : ce dossier ne contient que cette structure, en attendant que les premiers skills aient fait leurs preuves en usage réel. Les agents seront créés un par un, à partir de besoins récurrents constatés, plutôt qu'inventés à l'avance.
