---
name: security-audit
description: "Auditer la sécurité d'une application en production : surface d'attaque, authentification, autorisations, injections, exposition de données, en-têtes, TLS, uploads, API et journalisation. À utiliser quand on demande un audit de sécurité, de vérifier si une app est sécurisée, de chercher des failles ou des vulnérabilités (security audit, vulnerability assessment, OWASP review)."
version: 1.0.0
metadata:
  hermes:
    category: security
    tags: [security, audit, owasp, production, vulnerabilities]
---

# Audit de sécurité (`security-audit`)

Produire un état des lieux défensif et priorisé de la sécurité d'une application en production, fondé sur des preuves vérifiées — pas sur des soupçons. L'audit répond à trois questions : qu'est-ce qu'un attaquant peut atteindre ? Quelles faiblesses sont réellement exploitables ? Quoi corriger en premier ?

## Quand l'utiliser

- On demande un audit de sécurité, de « vérifier si l'application est sécurisée » ou de chercher des failles avant un lancement, une ouverture au public ou un partenariat.
- Après un incident ou un signalement, pour cartographier l'exposition réelle (sans se substituer à la réponse à incident).
- Périodiquement, pour détecter les régressions : nouvel endpoint non protégé, en-tête disparu, dépendance devenue vulnérable.
- Pour préparer un plan de durcissement argumenté, classé par risque réel plutôt que par peur.

## Quand ne pas l'utiliser

- La question porte sur un diff ou une pull request précise : `secure-code-review` sera plus précis.
- On veut uniquement l'état des dépendances : `dependency-audit`. La gestion des secrets : `secrets-management`. Le serveur et les conteneurs : `server-hardening`.
- On veut la conformité données personnelles (RGPD, consentement, conservation) : `privacy-review`.
- On veut un test d'intrusion offensif complet : ce skill est un audit défensif en lecture seule ; recommander un prestataire spécialisé si l'enjeu le justifie.

## Entrées à rassembler

- **Autorisation explicite** : qui autorise l'audit, sur quels environnements (production, préproduction), quelles actions sont permises ou interdites, fenêtre horaire éventuelle.
- Périmètre : domaines, applications, API, rôles utilisateurs (visiteur, utilisateur, administrateur…), comptes de test fournis pour chaque rôle.
- Contexte existant : `README`, documentation d'architecture, liste des services exposés, historique d'incidents connus.
- Accès en lecture seule disponibles : code source, configuration, logs agrégés, résultats d'outils déjà en place (scan de dépendances, en-têtes, TLS).
- Contraintes : données sensibles hébergées, obligations réglementaires connues, tolérance au risque, capacité de correction.

Si l'autorisation ou le périmètre est flou, s'arrêter et clarifier avant tout test. Si une entrée manque, le dire et décider avec l'utilisateur plutôt que supposer.

## Conventions communes

Ce skill est autonome : applique ces règles même s'il est copié seul dans une application ou dans Hermes.

- **Découvrir le contexte avant de conclure.** Cherche d'abord ce qui existe : `README`, documentation, code, configuration, résultats d'outils fournis. Aucun de ces éléments n'est garanti : constate ce qui est présent, signale ce qui manque, ne suppose pas le reste.
- **Ne jamais inventer** de vulnérabilité, de score, de version ou de fait. Si une information manque, écris « inconnu » et indique comment l'obtenir.
- **Distinguer explicitement** les **faits observés** (avec preuve et date), les **hypothèses** et les **recommandations**. Une faiblesse soupçonnée mais non vérifiée s'étiquette hypothèse, avec le moyen de la vérifier.
- **Travail défensif uniquement**, sur des systèmes que l'utilisateur possède ou pour lesquels il a une autorisation explicite. En cas de doute sur l'autorisation, s'arrêter et demander.
- **Lecture seule par défaut** : aucune exploitation au-delà de la preuve minimale nécessaire, aucun test destructif, aucun déni de service, pas de brute force, pas d'accès aux données d'autres utilisateurs pour « prouver » une faille.
- **Ne jamais afficher, copier ni committer** une valeur de secret ou une donnée personnelle réelle dans un rapport, un ticket ou un commit : masquer systématiquement (type et emplacement suffisent).
- **Aucune correction, rotation, modification serveur ou déploiement sans demande explicite** : proposer le plan, attendre la validation.
- **Signaler les limites** : ce skill ne remplace ni un test d'intrusion professionnel, ni un avis juridique.
- **Proposer où consigner le résultat** (par exemple `docs/security/`) sans l'imposer ; un rapport d'audit détaillé ne se publie pas dans un dépôt public sans réflexion.

## Méthode pas à pas

1. **Cadrer et autoriser.** Confirme par écrit : périmètre (domaines, apps, API, environnements), rôles testés, comptes de test fournis, actions interdites, date de l'audit. Tout constat sera daté.
2. **Cartographier la surface d'attaque.** Liste ce qui est atteignable sans authentification puis avec chaque rôle : pages, endpoints API, formulaires, uploads, webhooks, panneaux d'administration, services annexes (statut, métriques, documentation d'API exposée). Ce qui n'est pas cartographié ne peut pas être audité.
3. **Authentification et sessions.** Vérifie : politique de mots de passe et limitation des tentatives (sans brute force : constater la configuration et le comportement sur les comptes de test), réinitialisation de mot de passe (jetons à durée de vie limitée, usage unique), cookies de session (`HttpOnly`, `Secure`, `SameSite`, expiration), déconnexion effective, double authentification si proposée, messages d'erreur qui ne révèlent pas si un compte existe.
4. **Autorisations.** Pour chaque rôle, vérifie l'accès horizontal (les données d'un autre utilisateur du même rôle, avec deux comptes de test fournis — jamais de vraies données) et vertical (fonctions d'administration avec un compte standard). Chercher les endpoints qui font confiance à un identifiant fourni par le client sans contrôle côté serveur.
5. **Validation des entrées et injections.** Examine les points d'entrée : paramètres, formulaires, en-têtes, fichiers. Chercher les signes d'injection (SQL, commande, gabarit), de XSS stocké/réfléchi et de requêtes forgées (CSRF) par lecture du code et tests bénins sur comptes de test, sans charge destructrice ni exfiltration.
6. **Exposition de données et d'erreurs.** Vérifie ce que les réponses API renvoient en trop (champs internes, données d'autres utilisateurs), les messages d'erreur verbeux (traces, versions, chemins), les fichiers accessibles publiquement par erreur (sauvegardes, `.env`, dépôts, listings de répertoires) — constater l'existence sans télécharger ni recopier de contenu sensible.
7. **Transport et en-têtes.** TLS : certificat valide, versions et redirections HTTP→HTTPS. En-têtes de sécurité présents et cohérents (`Content-Security-Policy`, `Strict-Transport-Security`, `X-Content-Type-Options`, politique de référent, protection contre l'encadrement). Noter les écarts sans en faire des failles critiques par défaut.
8. **Fichiers uploadés et API.** Uploads : types acceptés, taille, stockage hors racine web ou service dédié, noms régénérés, accès contrôlé aux fichiers privés. API : authentification sur chaque endpoint, limitation de débit, pagination bornée, CORS restreint aux origines légitimes, versionnement.
9. **Journalisation et détection.** Les événements de sécurité (échecs de connexion, changements de droits, actions d'administration) sont-ils journalisés, sans secrets ni données personnelles en clair, et quelqu'un les regarde-t-il ? Un audit sans détection laisse les incidents invisibles.
10. **Classer par sévérité argumentée.** Pour chaque constat vérifié : **Critique** (exploitable à distance, impact majeur : données massives, prise de contrôle), **Élevée**, **Moyenne**, **Faible**, **Information**. Justifier par impact × exploitabilité dans ce contexte précis, sans faux score chiffré précis. Séparer constats vérifiés et hypothèses à vérifier.
11. **Synthétiser.** Top risques, recommandations priorisées (correction, effort estimé, vérification après correction), et ce qui n'a pas pu être audité faute d'accès.

## Format de sortie

```markdown
# Audit de sécurité — <application> — <date>

## Résumé exécutif
<5 lignes max : exposition générale, principal risque, première correction>

## Périmètre et autorisation
- Environnements, domaines, rôles testés : …
- Autorisation : <qui, quand, limites>
- Limites de l'audit (accès manquants, zones non testées) : …

## Surface d'attaque cartographiée
- Public : … / Authentifié : … / Administration : …

## Constats vérifiés
| # | Constat | Preuve (méthode, date) | Impact | Exploitabilité | Sévérité |
|---|---------|------------------------|--------|----------------|----------|

## Hypothèses à vérifier
- <hypothèse> — comment la vérifier sans risque : …

## Recommandations priorisées
| Priorité | Correction | Constats visés | Effort estimé | Vérification après correction |
|----------|------------|----------------|---------------|-------------------------------|

## Prochaines actions
- [ ] … (responsable, échéance proposée)
```

## Garde-fous

- Aucun test sur un système sans autorisation explicite, même « juste pour voir » ; en cas de doute, s'arrêter et demander.
- Preuve minimale : dès qu'une faiblesse est démontrée sur un compte de test, on s'arrête ; pas d'exploitation en chaîne, pas de données réelles consultées ou copiées.
- Ne jamais recopier un secret ou une donnée personnelle rencontrés pendant l'audit : signaler type et emplacement, masqués.
- Ne pas affirmer une vulnérabilité à partir d'une simple bannière de version ou d'un en-tête absent : vérifier l'exploitabilité ou étiqueter hypothèse.
- Aucune correction pendant l'audit sans demande explicite ; l'audit constate et recommande.

## Checklist qualité

- [ ] Autorisation, périmètre, date et limites sont écrits.
- [ ] Chaque constat cite une preuve datée et la méthode de vérification.
- [ ] Sévérités justifiées par impact × exploitabilité, sans score inventé.
- [ ] Faits, hypothèses et recommandations sont distingués.
- [ ] Aucun secret ni donnée personnelle réelle dans le rapport.
- [ ] Recommandations priorisées avec vérification après correction.
- [ ] Limites rappelées : pas un test d'intrusion professionnel.
