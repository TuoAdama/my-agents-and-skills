---
name: dependency-audit
description: "Auditer les dépendances d'une application : bibliothèques vulnérables ou obsolètes, avis de sécurité officiels, exploitabilité réelle dans le contexte, plan de mise à jour et dépendances abandonnées. À utiliser quand on demande de vérifier les dépendances, les CVE, les mises à jour de sécurité ou l'état des packages (dependency audit, vulnerability scan, outdated packages)."
version: 1.0.0
metadata:
  hermes:
    category: security
    tags: [security, dependencies, cve, supply-chain, updates]
---

# Audit des dépendances (`dependency-audit`)

Établir quelles dépendances exposent réellement l'application, lesquelles sont simplement anciennes, et dans quel ordre les mettre à jour. Le but n'est pas de recopier la sortie d'un scanner : c'est de trier le bruit, vérifier chaque alerte à la source officielle et produire un plan de mise à jour tenable.

## Quand l'utiliser

- On demande de vérifier les dépendances, les vulnérabilités connues (CVE) ou les mises à jour de sécurité en attente.
- Après une alerte d'un outil (Dependabot, scanner, avis public) : faut-il s'inquiéter, et pour quand ?
- Avant un lancement, une reprise de projet ou après une longue période sans mise à jour.
- Périodiquement, pour éviter l'accumulation : quelques mises à jour régulières valent mieux qu'une migration paniquée.

## Quand ne pas l'utiliser

- On veut l'audit de sécurité global de l'application : `security-audit` (qui renverra ici pour le volet dépendances).
- Le problème est dans le code de l'application, pas dans une bibliothèque : `secure-code-review`.
- On veut mettre à jour sans analyse préalable parce qu'une faille critique activement exploitée est confirmée : appliquer le correctif d'abord, auditer ensuite, et le dire.
- Les images de conteneurs et le système du serveur : `server-hardening` pour la partie infrastructure.

## Entrées à rassembler

- Manifestes et lockfiles de chaque écosystème présent (par exemple `package.json`/`package-lock.json`, `composer.json`/`composer.lock`, `requirements.txt`/`pyproject.toml`, `pom.xml`, `Gemfile.lock`…), y compris les dépendances de développement séparées de celles de production.
- Résultats d'outils déjà disponibles : alertes de la plateforme d'hébergement du code, rapports de scanner, avec leur date.
- Contexte d'usage : quelles dépendances sont réellement utilisées en production, lesquelles ne servent qu'aux tests ou au build.
- Contraintes : versions du langage/framework imposées, fenêtre de maintenance, couverture de tests permettant de mettre à jour sereinement.
- Historique : dernière mise à jour globale, dépendances connues comme figées et pourquoi.

Si aucun lockfile n'existe, c'est un premier constat : les versions réellement déployées sont inconnues.

## Conventions communes

Ce skill est autonome : applique ces règles même s'il est copié seul dans une application ou dans Hermes.

- **Découvrir le contexte avant de conclure.** Inventorie les écosystèmes réellement présents et leurs lockfiles avant de parler de vulnérabilités ; ne suppose ni les versions ni l'usage.
- **Ne jamais inventer** un identifiant de vulnérabilité (CVE ou autre), un score de sévérité, une version corrigée ou une date. Chaque alerte rapportée est vérifiée dans l'avis officiel de l'écosystème ou de l'éditeur, cité avec sa date.
- **Distinguer explicitement** les **faits observés** (versions présentes, avis officiels), les **hypothèses** (exploitabilité supposée) et les **recommandations**.
- **Travail défensif uniquement**, sur des applications que l'utilisateur possède ou qu'il est autorisé à auditer. En cas de doute sur l'autorisation, s'arrêter et demander.
- **Lecture seule par défaut** : l'audit constate et planifie ; aucune mise à jour, aucun déploiement sans demande explicite.
- **Ne jamais afficher ni recopier de secret** rencontré au passage (registre privé, token dans une URL de dépendance…) : masquer systématiquement.
- **Signaler les limites** : un audit de dépendances ne prouve pas l'absence de faille, notamment pour les vulnérabilités non encore publiées ; il ne remplace ni un audit complet ni un test d'intrusion.

## Méthode pas à pas

1. **Inventorier.** Pour chaque écosystème : manifeste, lockfile, nombre de dépendances directes et transitives, séparation production/développement, versions du langage et du framework. Noter les dépendances épinglées à une version exacte et les raisons connues.
2. **Collecter les alertes avec les outils officiels.** Utiliser l'outil de l'écosystème quand il est disponible — exemples à adapter : `npm audit`, `composer audit`, `pip-audit`, `bundle audit`, les alertes de la plateforme d'hébergement du code. Noter l'outil, sa version si connue, et la date du scan : un résultat sans date vieillit en silence.
3. **Vérifier chaque alerte à la source.** Pour chaque vulnérabilité signalée, ouvrir l'avis officiel (base de l'écosystème, éditeur, CVE) : versions affectées, version corrigée, conditions d'exploitation, sévérité officielle. Écarter les faux positifs (version déjà corrigée, paquet homonyme, alerte sur une branche non utilisée) en le justifiant.
4. **Juger l'exploitabilité dans ce contexte.** Une vulnérabilité n'a pas le même poids selon qu'elle touche du code de production exposé à des entrées non fiables, un outil de build interne, ou une fonction de la bibliothèque jamais appelée. Classer : **exploitable ici**, **théorique dans ce contexte** (avec la raison), **inconnu** (avec le moyen de trancher). Ne jamais déclasser sur une simple intuition.
5. **Repérer l'obsolescence et l'abandon.** Dépendances majeures en retard, versions en fin de vie (langage, framework, bibliothèque), projets sans publication ni correctif depuis longtemps, mainteneur unique sans activité. Ce sont des risques futurs, à distinguer des vulnérabilités actuelles.
6. **Construire le plan de mise à jour.** Ordonner : correctifs de sécurité exploitables d'abord (mise à jour minimale vers la version corrigée), puis montées de version majeures planifiées. Pour chacune : version cible, changements incompatibles annoncés par l'éditeur, effort estimé, tests à lancer, possibilité de retour arrière. Regrouper ce qui peut l'être pour limiter les déploiements, sans tout mélanger.
7. **Proposer le rythme d'entretien.** Fréquence de revue réaliste, alertes automatiques à activer, règle simple pour les correctifs de sécurité (délai cible selon la sévérité) — à faire valider, pas à imposer.

## Format de sortie

```markdown
# Audit des dépendances — <application> — <date>

## Résumé exécutif
<état général, alertes réellement préoccupantes, première mise à jour>

## Inventaire
| Écosystème | Manifeste / lockfile | Directes | Transitives | Prod / dev |
|------------|----------------------|----------|-------------|------------|

## Vulnérabilités vérifiées
| Paquet | Version présente | Avis officiel (référence, date) | Version corrigée | Exploitable ici ? | Sévérité |
|--------|------------------|---------------------------------|------------------|-------------------|----------|

## Alertes écartées
- <alerte> — raison vérifiée : …

## Obsolescence et abandon
| Paquet | Version présente | Dernière version / fin de vie | Risque |
|---------|------------------|--------------------------------|--------|

## Plan de mise à jour priorisé
| Priorité | Mise à jour | Raison | Changements incompatibles | Tests | Effort |
|----------|-------------|--------|---------------------------|-------|--------|

## Inconnues et limites
- …
```

## Garde-fous

- Aucun CVE, score ou version corrigée rapportés sans vérification dans l'avis officiel ; en cas de doute, écrire « à vérifier » plutôt qu'un chiffre.
- Ne pas conclure « aucun risque » à partir d'un scan propre : préciser l'outil, la date et le périmètre couvert.
- Ne pas lancer de mise à jour ni modifier de lockfile pendant l'audit sans demande explicite.
- Ne pas recopier d'URL contenant un token ni aucun secret rencontré dans les manifestes ; masquer et signaler via `secrets-management` si besoin.
- Distinguer dépendances de production et de développement sans pour autant ignorer ces dernières : un outil de build compromis peut contaminer le livrable.

## Checklist qualité

- [ ] Inventaire par écosystème avec lockfiles, daté.
- [ ] Chaque vulnérabilité vérifiée dans l'avis officiel cité.
- [ ] Exploitabilité jugée dans le contexte, pas seulement sévérité théorique.
- [ ] Alertes écartées justifiées, pas supprimées en silence.
- [ ] Plan de mise à jour priorisé avec changements incompatibles et tests.
- [ ] Aucun identifiant ni score inventé ; inconnues nommées.
- [ ] Aucune mise à jour appliquée sans validation.
