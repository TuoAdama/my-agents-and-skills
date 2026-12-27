---
name: secrets-management
description: "Gérer les secrets d'une application : détecter les clés, mots de passe et tokens exposés (dépôt, historique Git, CI, logs, images Docker), conduire la révocation et la rotation en cas de fuite, et mettre en place les bonnes pratiques (coffre, secrets CI, moindre privilège). À utiliser quand un secret a fuité, quand on demande où sont stockées les clés ou comment sécuriser les variables d'environnement (secrets management, leaked credentials, key rotation)."
version: 1.0.0
metadata:
  hermes:
    category: security
    tags: [security, secrets, credentials, rotation, ci]
---

# Gestion des secrets (`secrets-management`)

Savoir où vivent les secrets d'une application, détecter ceux qui ont fuité, et réagir dans le bon ordre quand c'est le cas : révoquer d'abord, nettoyer ensuite. Un secret exposé, même brièvement, même dans un dépôt devenu privé, doit être considéré comme compromis.

## Quand l'utiliser

- Un secret a été committé, collé dans un ticket, un log, une capture ou un message : conduite à tenir immédiate.
- On demande où sont stockées les clés d'une application, comment sécuriser les variables d'environnement ou les secrets de CI.
- Avant d'ouvrir un dépôt au public, de changer d'hébergeur ou d'accueillir un nouveau collaborateur : vérifier qu'aucun secret ne traîne.
- Périodiquement : inventaire des secrets, rotation, suppression des accès devenus inutiles.

## Quand ne pas l'utiliser

- On veut l'audit de sécurité global : `security-audit`. La revue d'un diff précis : `secure-code-review` (qui signalera un secret en dur et renverra ici pour la réaction).
- Le serveur lui-même (SSH, pare-feu, conteneurs) : `server-hardening`, même si les deux sujets se recoupent sur les variables d'environnement.
- Une compromission active est en cours (accès inconnu constaté, données exfiltrées) : ce skill aide à révoquer et inventorier, mais la réponse à incident complète peut exiger une expertise dédiée ; le dire.

## Entrées à rassembler

- Inventaire connu des secrets : services concernés (base de données, API tierces, envoi d'e-mails, paiements…), où ils sont stockés (coffre, secrets de CI, variables d'environnement du serveur, fichier `.env` local), qui y a accès.
- Périmètre à vérifier : dépôt et son historique, configuration CI/CD, images Docker et leurs couches, logs accessibles, documentation et tickets.
- En cas de fuite : nature du secret, endroit et durée d'exposition, qui a pu y accéder, journaux d'utilisation du service concerné si disponibles.
- Contraintes : fenêtre de maintenance possible pour une rotation, dépendances entre services partageant un même secret.

Ne jamais demander la valeur d'un secret pour « vérifier » : le type, l'emplacement et les droits associés suffisent.

## Conventions communes

Ce skill est autonome : applique ces règles même s'il est copié seul dans une application ou dans Hermes.

- **Découvrir le contexte avant de conclure.** Inventorie les services et les emplacements réels avant de recommander un outil ou une procédure ; ne suppose ni coffre existant ni absence de fuite.
- **Ne jamais inventer** une fuite, un accès ou une date d'exposition : distinguer ce qui est constaté de ce qui est supposé.
- **Distinguer explicitement** les **faits observés** (emplacements vérifiés, dates), les **hypothèses** et les **recommandations**.
- **Travail défensif uniquement**, sur des systèmes et dépôts que l'utilisateur possède ou qu'il est autorisé à vérifier. En cas de doute sur l'autorisation, s'arrêter et demander.
- **Lecture seule par défaut** : détecter et inventorier sans modifier ; aucune révocation, rotation ou réécriture d'historique sans demande explicite, car ce sont des actions qui peuvent casser la production.
- **Ne jamais afficher, copier ni committer une valeur de secret** dans un rapport, un ticket, un log ou un commit. Toujours masqué : type + emplacement suffisent ; au maximum les 4 derniers caractères si c'est indispensable pour identifier de quel secret il s'agit, idéalement aucun.
- **Signaler les limites** : ce skill ne remplace ni une réponse à incident professionnelle, ni un avis juridique en cas de fuite de données personnelles (`privacy-review` pour le volet données).

## Méthode pas à pas

1. **Inventorier les secrets et leurs emplacements.** Pour chaque service : type de secret, environnements (développement, préproduction, production — jamais le même secret partout), emplacement de stockage, personnes et systèmes qui y ont accès, date de dernière rotation si connue. Un secret sans propriétaire identifié est un constat.
2. **Chercher les expositions.** Vérifier, en lecture seule et sans recopier de valeur : code et configuration committés, historique Git (un secret supprimé dans un commit récent reste dans l'historique), fichiers `.env` suivis par Git, variables de CI affichées dans les logs de build, couches d'images Docker (arguments de build, fichiers copiés), documentation, tickets et messages partagés. Utiliser les outils de détection de secrets de la plateforme quand ils existent, en notant l'outil et la date.
3. **Qualifier chaque exposition.** Pour chaque secret trouvé : où, depuis quand (premier commit ou log concerné), visibilité (public, équipe, interne), droits que le secret confère, signes d'utilisation anormale dans les journaux du service si accessibles. Classer par urgence : secret de production public = immédiat.
4. **En cas de fuite : révoquer et rotater d'abord.** L'ordre compte : (a) créer le nouveau secret, (b) le déployer partout où il est consommé, (c) révoquer l'ancien, (d) vérifier que l'ancien est bien refusé. Nettoyer l'historique Git ou les logs ne vient qu'ensuite : cela ne rend pas le secret à nouveau sûr. Si la rotation casse un service, préférer une fenêtre courte et annoncée à une exposition prolongée.
5. **Vérifier la présence sans afficher.** Pour contrôler qu'un secret requis est bien configuré (CI, serveur), vérifier l'existence et la non-vacuité de la variable, jamais sa valeur : un contrôle qui affiche le secret dans un log crée la fuite qu'il prétend éviter.
6. **Mettre en place les bonnes pratiques.** Coffre de secrets ou secrets natifs de la plateforme CI plutôt que fichiers partagés ; `.env.example` committé avec les noms de variables sans valeurs ; `.env` réel ignoré par Git et jamais copié dans une image Docker ; moindre privilège (un secret par service et par environnement, droits minimaux) ; durée de vie limitée et rotation périodique planifiée ; accès nominatifs et révocables plutôt que comptes partagés.
7. **Prévenir la récidive.** Détection de secrets avant commit ou en CI, revue des accès lors des départs et changements de rôle, procédure écrite de rotation testée une fois à froid pour ne pas l'improviser pendant un incident.

## Format de sortie

```markdown
# Gestion des secrets — <application> — <date>

## Résumé
<état général, exposition la plus urgente le cas échéant, première action>

## Inventaire (sans valeurs)
| Service | Type de secret | Environnements | Emplacement | Accès | Dernière rotation |
|---------|----------------|----------------|-------------|-------|-------------------|

## Expositions constatées
| # | Type | Emplacement | Depuis | Visibilité | Droits conférés | Urgence |
|---|------|-------------|--------|------------|-----------------|---------|

## Plan de réaction / rotation
| Priorité | Action | Ordre | Risque d'interruption | Vérification |
|----------|--------|-------|----------------------|--------------|

## Bonnes pratiques à mettre en place
- …

## Inconnues et limites
- …
```

Aucune valeur de secret dans ce livrable, même tronquée au-delà de l'indispensable.

## Garde-fous

- Ne jamais recopier, afficher ou committer une valeur de secret, y compris pour « prouver » la fuite : type et emplacement suffisent.
- Ne pas considérer un secret comme sauf parce qu'il a été supprimé du code, du dépôt rendu privé ou de l'historique réécrit : seule la révocation le neutralise.
- Ne pas révoquer ni rotater sans demande explicite et sans avoir identifié les consommateurs du secret : une rotation improvisée peut couper la production.
- Ne pas tester un secret trouvé ailleurs que dans le périmètre autorisé, ni l'utiliser pour accéder à un service.
- Signaler immédiatement, sans attendre la fin de l'inventaire, toute exposition publique d'un secret de production.

## Checklist qualité

- [ ] Inventaire par service/environnement/emplacement, sans valeurs.
- [ ] Expositions qualifiées : lieu, durée, visibilité, droits, urgence.
- [ ] Ordre de réaction respecté : rotater/révoquer avant nettoyage.
- [ ] Aucune valeur de secret dans le rapport ni les tickets proposés.
- [ ] Moindre privilège et séparation des environnements vérifiés.
- [ ] Procédure de rotation et prévention proposées.
- [ ] Aucune action de révocation/rotation sans validation explicite.
