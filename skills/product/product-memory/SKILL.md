---
name: product-memory
description: "Capitaliser sur les décisions et apprentissages produit dans un journal daté et relisible. À utiliser quand on demande de consigner une décision, retrouver pourquoi un choix a été fait, tenir un journal produit ou éviter de refaire les mêmes erreurs (product memory, decision log, ADR produit, lessons learned)."
version: 1.0.0
metadata:
  hermes:
    category: product
    tags: [product, memory, decisions, learnings]
---

# Mémoire produit (`product-memory`)

Tenir la mémoire du produit : décisions, raisons, alternatives écartées et résultats observés, dans un format daté et court qui se relit avant la prochaine décision — pour ne pas redébattre ce qui a déjà été tranché ni répéter les erreurs.

## Quand l'utiliser

- Une décision produit importante vient d'être prise (périmètre, prix, cible, abandon d'une fonctionnalité…).
- Une expérience, un audit ou une revue (`release-review`, `analytics-review`…) produit un apprentissage à conserver.
- On s'apprête à décider et on veut vérifier ce qui a déjà été essayé ou tranché sur le sujet.
- On reprend un produit après une pause et on veut reconstituer le fil des choix.

## Quand ne pas l'utiliser

- Il s'agit de documentation utilisateur ou technique : elle vit dans la doc du produit, la mémoire produit consigne le pourquoi, pas le comment détaillé.
- L'information est sensible (données personnelles, négociations en cours, secrets) : ne pas l'inscrire, ou la résumer sans les éléments sensibles.
- Un simple fait éphémère sans portée future : tout consigner noie l'essentiel.

## Entrées à rassembler

- La décision ou l'apprentissage à consigner, sa date et qui l'a prise.
- Le contexte au moment de la décision : problème, contraintes, chiffres connus alors (source et période).
- Les alternatives envisagées et pourquoi elles ont été écartées.
- Le résultat attendu et à quelle échéance on pourra l'observer.
- L'emplacement existant éventuel : journal déjà tenu, `docs/product/`, `PRODUCT.md`… ; sinon, proposer un emplacement.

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

1. **Choisir l'emplacement dans l'application.** Par défaut, proposer `docs/product/memory.md` (journal unique, cherchable) ou `docs/product/decisions/` (un fichier daté par décision) selon le volume. S'aligner sur ce qui existe déjà ; ne pas imposer ni créer sans accord.
2. **Écrire l'entrée au format standard.** Date, titre court, contexte, décision, alternatives écartées, raisons, résultat attendu, échéance de vérification. Court : une entrée qui prend dix minutes à relire ne sera pas relue.
3. **Séparer décision et résultat.** Au moment de décider, le résultat observé est « en attente ». Revenir compléter l'entrée à l'échéance : résultat observé (avec source), écart par rapport à l'attendu, leçon. Ne pas réécrire l'histoire : ajouter, dater, ne pas effacer le raisonnement initial.
4. **Relire avant de décider.** Avant toute nouvelle décision sur un sujet voisin : rechercher dans le journal (mots-clés, fonctionnalité, métrique), citer les entrées pertinentes avec leurs dates, et dire si la nouvelle décision confirme, ajuste ou contredit les anciennes — et pourquoi.
5. **Éviter doublons et dérive.** Vérifier qu'une entrée équivalente n'existe pas avant d'en créer une ; fusionner ou référencer plutôt que dupliquer. Périodiquement, archiver ou résumer les entrées devenues sans objet, sans supprimer les leçons.
6. **Protéger les informations sensibles.** Aucun secret, aucune donnée personnelle identifiable, aucun élément de négociation confidentiel dans le journal. Si le dépôt est partagé, écrire en supposant qu'il sera lu par toute l'équipe, voire au-delà.

## Format de sortie

Produire le livrable dans cette structure (adapter les rubriques vides en les marquant « sans objet » plutôt qu'en les supprimant en silence) :

```markdown
## <AAAA-MM-JJ> — <titre court de la décision>

- **Contexte** : <problème, contraintes, chiffres connus alors (source, période)>
- **Décision** : <ce qui a été décidé, par qui>
- **Alternatives écartées** : <option> — écartée parce que …
- **Raisons** : <pourquoi cette option, preuves ou hypothèses assumées>
- **Résultat attendu** : <effet visé, métrique, échéance de vérification>
- **Résultat observé** : en attente / <constat daté, source>
- **Leçon** : <ce qu'on referait ou éviterait, une ou deux phrases>
```

## Garde-fous

- Ne jamais y inscrire de secrets ni de données personnelles ; résumer ou omettre les éléments sensibles.
- Ne pas réécrire les anciennes entrées pour les rendre plus flatteuses : corriger par un ajout daté.
- Ne pas consigner à la place de l'utilisateur une décision qu'il n'a pas prise : proposer l'entrée, la faire valider si elle engage.
- Garder les entrées courtes et factuelles ; le journal est un outil de décision, pas un journal intime du produit.

## Checklist qualité

Avant de livrer, vérifier point par point :

- [ ] Chaque entrée est datée et suit le format standard complet.
- [ ] Alternatives écartées et raisons sont écrites, pas seulement la décision.
- [ ] Résultat attendu avec échéance de vérification ; résultat observé complété ensuite.
- [ ] Avant une nouvelle décision, le journal a été relu et cité.
- [ ] Aucun doublon créé, aucune information sensible inscrite.
- [ ] L'emplacement du journal est connu et proposé sans être imposé.
