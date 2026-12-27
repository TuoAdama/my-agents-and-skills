---
name: server-hardening
description: "Durcir un serveur, un VPS et ses conteneurs : services et ports exposés, SSH, pare-feu, mises à jour, utilisateurs, Docker, reverse proxy et TLS, sauvegardes et supervision. À utiliser quand on demande de sécuriser un serveur, de vérifier un VPS ou de réduire la surface d'attaque d'une infrastructure (server hardening, VPS security, Docker security)."
version: 1.0.0
metadata:
  hermes:
    category: security
    tags: [security, server, vps, docker, hardening, ssh]
---

# Durcissement serveur (`server-hardening`)

Réduire la surface d'attaque d'un serveur et de ses conteneurs, par étapes vérifiables, sans jamais se couper l'accès ni casser les services en production. Le livrable est un état des lieux en lecture seule et un plan de durcissement ordonné ; l'exécution attend une validation explicite, étape par étape.

## Quand l'utiliser

- On demande de sécuriser un serveur ou un VPS, de vérifier ce qui y est exposé, ou après la mise en production d'une nouvelle machine.
- Après l'ajout d'un service, d'un conteneur ou d'un port ouvert « temporairement » devenu permanent.
- Périodiquement : mises à jour de sécurité en attente, comptes inutilisés, sauvegardes jamais testées.
- Avant d'héberger des données plus sensibles ou d'ouvrir l'accès à de nouvelles personnes.

## Quand ne pas l'utiliser

- La sécurité de l'application elle-même (authentification, autorisations, injections) : `security-audit`.
- Les secrets applicatifs et leur rotation : `secrets-management` (ce skill constate leur présence sur le serveur sans les afficher).
- Un incident en cours sur le serveur (compromission suspectée) : préserver les preuves et envisager une expertise dédiée avant de « nettoyer » ; ce skill n'est pas une réponse à incident.
- L'optimisation de performance ou de coûts d'infrastructure : autre sujet, à traiter séparément.

## Entrées à rassembler

- Accès en lecture seule au serveur ou, à défaut, les sorties de commandes fournies par l'utilisateur ; rôle et criticité de la machine, services hébergés, environnements (production, préproduction).
- Inventaire connu : système d'exploitation et version, conteneurs et images, reverse proxy, noms de domaine et certificats, comptes utilisateurs, sauvegardes existantes.
- Historique : incidents, changements récents, ports ouverts pour un besoin ponctuel, accès accordés à des tiers.
- Contraintes : fenêtre de maintenance, tolérance aux interruptions, moyen d'accès de secours (console de l'hébergeur) en cas de verrouillage.

Si l'accès est insuffisant pour constater, le dire et demander les sorties nécessaires plutôt que supposer l'état de la machine.

## Conventions communes

Ce skill est autonome : applique ces règles même s'il est copié seul dans une application ou dans Hermes.

- **Découvrir le contexte avant de conclure.** Constate l'état réel de la machine (services, ports, versions) avant de recommander ; une recommandation générique inapplicable à cette machine est un mauvais livrable.
- **Ne jamais inventer** un service, un port, une version ou un réglage : ce qui n'a pas pu être vérifié s'écrit « inconnu », avec la commande ou l'accès qui permettrait de le vérifier.
- **Distinguer explicitement** les **faits observés** (avec date), les **hypothèses** et les **recommandations**.
- **Travail défensif uniquement**, sur des serveurs que l'utilisateur possède ou qu'il est autorisé à administrer. En cas de doute sur l'autorisation, s'arrêter et demander.
- **Lecture seule par défaut** : aucune modification de configuration, aucun redémarrage, aucune fermeture de port sans demande explicite. Le plan propose, l'utilisateur valide chaque étape qui engage.
- **Ne jamais afficher ni recopier de secret** rencontré sur la machine (fichiers d'environnement, clés, tokens) : signaler type et emplacement, masqués, et renvoyer vers `secrets-management` si une exposition est constatée.
- **Signaler les limites** : ce skill ne remplace ni un test d'intrusion professionnel, ni l'expertise d'un administrateur système pour une infrastructure critique.

## Méthode pas à pas

1. **Inventorier les services et les ports exposés.** Lister ce qui écoute sur le réseau, sur quelles interfaces, et le confronter à ce qui devrait être public : chaque port ouvert doit avoir une raison nommée. Repérer les services d'administration exposés (base de données, panneau, métriques, Docker) qui devraient rester internes ou derrière un accès restreint.
2. **SSH et accès administrateur.** Authentification par clés plutôt que par mot de passe, accès root direct réfléchi (désactivé ou limité aux clés), comptes nominatifs plutôt que partagés, clés anciennes ou de personnes parties à révoquer, limitation des tentatives. Toute modification d'accès suit la règle d'or ci-dessous.
3. **Pare-feu.** Politique par défaut restrictive, règles minimales et documentées (quoi, pour qui, pourquoi), cohérence entre pare-feu du système, celui de l'hébergeur et les ports publiés par les conteneurs — Docker peut contourner certaines règles du pare-feu hôte, le vérifier explicitement.
4. **Mises à jour.** Système et paquets : correctifs de sécurité en attente, redémarrage requis ou non, mécanisme de mise à jour (manuel planifié ou automatique pour la sécurité), versions en fin de vie. Même question pour les images de conteneurs et leurs bases.
5. **Utilisateurs et permissions.** Comptes inutilisés, droits sudo accordés, permissions des fichiers sensibles (clés, configurations, sauvegardes), services tournant en root sans nécessité.
6. **Conteneurs.** Images à jour et de provenance connue, privilèges minimaux (pas de mode privilégié sans raison écrite), volumes et montages sensibles (socket Docker, répertoires système), secrets passés proprement (pas en dur dans l'image ni en argument de build), ports publiés limités au nécessaire, limites de ressources pour éviter qu'un conteneur affame les autres, politique de redémarrage réfléchie (une boucle de redémarrage masque un incident).
7. **Reverse proxy et TLS.** Certificats valides et renouvellement automatisé vérifié, redirection HTTP→HTTPS, en-têtes de sécurité transmis, versions de TLS obsolètes désactivées, journaux d'accès conservés et protégés.
8. **Sauvegardes testées.** Quoi est sauvegardé, où (hors de la machine), à quelle fréquence, combien de temps, chiffré ou non — et surtout : une restauration a-t-elle déjà été testée, quand ? Une sauvegarde jamais restaurée est une hypothèse, pas une protection.
9. **Supervision et journaux.** Alertes sur disque plein, services tombés, échecs d'authentification répétés ; rotation des logs ; quelqu'un reçoit-il réellement ces alertes ? Sans supervision, le durcissement se dégrade en silence.
10. **Plan de durcissement par étapes.** Ordonner du plus risqué/moins perturbant au plus engageant. Pour chaque étape : changement exact, risque d'interruption ou de verrouillage, moyen de retour arrière, vérification après coup. **Règle d'or pour tout changement d'accès** : garder une session ouverte pendant le changement, tester la nouvelle voie d'accès dans une seconde session, ne fermer l'ancienne qu'après succès confirmé, et connaître l'accès de secours de l'hébergeur avant de commencer.

## Format de sortie

```markdown
# Durcissement serveur — <machine> — <date>

## Résumé exécutif
<exposition générale, principal risque, première étape>

## Inventaire constaté
- Système, services, conteneurs : …
- Ports exposés et raison de chacun : …

## Constats
| # | Domaine | Constat | Preuve (date) | Risque | Sévérité |
|---|---------|---------|---------------|--------|----------|

## Plan de durcissement par étapes
| Étape | Changement | Risque / verrouillage | Retour arrière | Vérification |
|-------|------------|------------------------|----------------|--------------|

## Sauvegardes et supervision
- État constaté, dernier test de restauration : …

## Inconnues et limites
- …
```

## Garde-fous

- Aucune modification sans validation explicite, étape par étape ; l'état des lieux est en lecture seule.
- Ne jamais changer l'accès SSH, le pare-feu ou les comptes sans session de secours ouverte et test de la nouvelle voie d'accès.
- Ne pas afficher de secret lu sur la machine, même pour illustrer un constat ; masquer et signaler l'emplacement.
- Ne pas fermer un port ni arrêter un service sans avoir identifié ses consommateurs : un port « inconnu » peut porter la production.
- Ne pas appliquer une liste générique de durcissement aveuglément : chaque mesure doit correspondre à un risque constaté sur cette machine.

## Checklist qualité

- [ ] Services et ports exposés inventoriés, chacun avec sa raison.
- [ ] SSH, pare-feu, mises à jour, comptes, conteneurs, TLS examinés.
- [ ] Sauvegardes : existence, externalisation et dernier test de restauration.
- [ ] Constats datés et prouvés ; inconnues nommées.
- [ ] Plan par étapes avec risque, retour arrière et vérification.
- [ ] Règle d'or d'accès rappelée pour les étapes engageantes.
- [ ] Aucune modification effectuée sans validation ; aucun secret affiché.
