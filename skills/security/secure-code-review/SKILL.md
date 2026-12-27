---
name: secure-code-review
description: "Relire un diff ou une pull request sous l'angle sécurité : injections, authentification et autorisations manquantes, secrets en dur, SSRF, path traversal, désérialisation, cryptographie maison, logs et erreurs qui fuient. À utiliser quand on demande une revue de code sécurité, de vérifier qu'un changement est sûr avant merge (secure code review, security review of a PR)."
version: 1.0.0
metadata:
  hermes:
    category: security
    tags: [security, code-review, pull-request, diff]
---

# Revue de code sécurité (`secure-code-review`)

Relire un changement de code en cherchant ce qu'un attaquant pourrait en faire, et produire des commentaires actionnables, classés par gravité. Le but n'est pas de refaire la revue fonctionnelle ni de commenter le style : c'est d'empêcher qu'une faille entre en production par un merge.

## Quand l'utiliser

- Avant de fusionner une pull request qui touche à l'authentification, aux autorisations, aux paiements, aux uploads, aux requêtes externes ou aux données personnelles.
- Quand on demande « ce code est-il sûr ? », « relis cette PR côté sécurité » ou après un correctif de faille, pour vérifier qu'il ferme bien le trou sans en ouvrir un autre.
- Sur un diff local avant commit, quand le changement manipule des entrées utilisateur ou des secrets.
- En complément d'une revue humaine : le skill systématise les vérifications que l'œil fatigué oublie.

## Quand ne pas l'utiliser

- On veut l'état de sécurité global d'une application en production : `security-audit`.
- On veut uniquement les vulnérabilités des bibliothèques : `dependency-audit`. Un secret déjà exposé : `secrets-management` pour la conduite à tenir.
- On veut une revue fonctionnelle, UX ou de performance : ce skill ne juge que la sécurité ; signaler les autres sujets sans les traiter.
- Le changement est purement documentaire ou cosmétique sans logique : le dire brièvement plutôt qu'inventer des risques.

## Entrées à rassembler

- Le diff complet (pull request, branche, ou fichiers modifiés) et le contexte : intention du changement, ticket ou description associée.
- Le code environnant nécessaire pour juger : d'où viennent les données manipulées, qui peut appeler ce code, quelles vérifications existent déjà en amont.
- Les conventions du projet : framework et ses protections intégrées, bibliothèque d'authentification, façon habituelle de valider et d'échapper.
- Les tests ajoutés ou modifiés, en particulier ceux qui couvrent les cas d'accès refusé.
- L'historique pertinent : faille récente dans la même zone, correctif en cours de vérification.

Si le diff est tronqué ou le contexte manquant, le signaler et limiter les conclusions à ce qui est visible.

## Conventions communes

Ce skill est autonome : applique ces règles même s'il est copié seul dans une application ou dans Hermes.

- **Découvrir le contexte avant de conclure.** Lis le code environnant et les conventions du projet avant de juger une ligne isolée : une protection peut exister en amont (middleware, framework) ou manquer malgré un code d'apparence propre.
- **Ne jamais inventer** de vulnérabilité : chaque commentaire cite le code concerné et le scénario d'attaque plausible, ou s'étiquette question/hypothèse à vérifier.
- **Distinguer explicitement** les **faits observés** dans le diff, les **hypothèses** (dépendent de code non visible) et les **recommandations**.
- **Travail défensif uniquement**, sur du code que l'utilisateur possède ou qu'il est autorisé à relire. En cas de doute sur l'autorisation, s'arrêter et demander.
- **Lecture seule par défaut** : la revue commente, elle ne modifie pas le code et ne teste rien en production sans demande explicite.
- **Ne jamais recopier une valeur de secret** trouvée dans le diff : signaler type et emplacement, masqués, et renvoyer vers `secrets-management`.
- **Aucune correction, aucun merge, aucun déploiement sans demande explicite** : proposer le correctif, attendre la validation.
- **Signaler les limites** : une revue de diff ne remplace ni un audit complet (`security-audit`), ni un test d'intrusion professionnel.

## Méthode pas à pas

1. **Comprendre le changement.** Résume en deux phrases ce que fait le diff et pourquoi. Identifie les frontières de confiance traversées : entrées utilisateur, appels externes, fichiers, base de données, privilèges. Si le changement ne traverse aucune frontière, la revue sera courte — le dire.
2. **Suivre les données.** Pour chaque entrée nouvelle ou modifiée (paramètre, corps de requête, en-tête, fichier, webhook), suis-la jusqu'à son usage : est-elle validée (type, format, bornes), échappée selon le contexte de sortie, et l'autorisation est-elle vérifiée côté serveur pour l'objet précis visé ?
3. **Chercher les familles de failles.** Passe systématiquement en revue, en ne retenant que ce qui s'applique au diff :
   - **Injections** : SQL/NoSQL par concaténation, commande shell, gabarit, LDAP, en-têtes ; requêtes paramétrées et API sûres attendues.
   - **Authentification et autorisations** : endpoint sans contrôle, contrôle côté client seulement, identifiant d'objet accepté sans vérification d'appartenance (accès horizontal), rôle supposé au lieu d'être vérifié (accès vertical).
   - **Secrets en dur** : clés, mots de passe, tokens dans le code, les tests ou la configuration committée.
   - **SSRF et requêtes externes** : URL fournie par l'utilisateur fetchée sans liste d'autorisation, redirections suivies aveuglément, délais et tailles non bornés.
   - **Path traversal et fichiers** : chemin construit depuis une entrée, upload sans contrôle de type/taille, nom de fichier réutilisé tel quel, extraction d'archive sans vérification des chemins.
   - **Désérialisation et parsing** : formats dangereux sur données non fiables, parseurs XML/JSON sans limites, expressions régulières vulnérables au déni de service.
   - **Cryptographie maison** : algorithmes inventés, hachage de mot de passe rapide ou sans sel, comparaisons de tokens non constantes, aléatoire prévisible pour des jetons.
   - **Fuites par les logs et les erreurs** : secrets, tokens ou données personnelles journalisés ; messages d'erreur renvoyant traces, requêtes ou détails internes au client.
   - **Configuration** : CORS ouvert à toutes les origines avec identifiants, cookies sans attributs de sécurité, mode debug activé, en-têtes affaiblis.
4. **Vérifier les tests.** Le changement ajoute-t-il des tests pour les cas refusés (non authentifié, mauvais propriétaire, entrée malveillante) ? L'absence de test sur un contrôle d'accès nouveau est un commentaire en soi.
5. **Classer chaque commentaire.** **Bloquant** : faille exploitable introduite ou laissée ouverte, à corriger avant merge. **Important** : faiblesse réelle mais exploitation conditionnelle ou impact limité, à corriger ou assumer explicitement. **Mineur** : durcissement opportuniste, sans risque immédiat. Chaque commentaire donne : emplacement (`fichier:ligne` quand disponible), scénario d'attaque en une phrase, correctif proposé concret.
6. **Conclure sans noyer.** Verdict clair (bloquant présent ou non), liste courte des points à traiter, et ce qui n'a pas pu être vérifié faute de contexte. Ne pas commenter le style, le nommage ou la performance sauf s'ils créent un risque.

## Format de sortie

```markdown
# Revue de code sécurité — <PR / changement> — <date>

## Résumé
<ce que fait le changement, frontières de confiance traversées, verdict>

## Bloquants
- `fichier:ligne` — <faille> : <scénario d'attaque>. Correctif proposé : …

## Importants
- `fichier:ligne` — …

## Mineurs / durcissement
- `fichier:ligne` — …

## Questions et hypothèses à vérifier
- <point dépendant de code non visible> — comment vérifier : …

## Tests de sécurité
- Présents : … / Manquants : …
```

Si aucun problème n'est trouvé, le dire explicitement avec le périmètre réellement relu, plutôt qu'une liste vide ambiguë.

## Garde-fous

- Ne pas affirmer une faille sans scénario d'attaque plausible dans ce code ; sinon, poser une question étiquetée hypothèse.
- Ne pas recopier un secret trouvé dans le diff, même partiellement au-delà du nécessaire pour le localiser ; le signaler masqué et recommander la rotation (`secrets-management`), car un secret committé est un secret exposé.
- Ne pas proposer de correctif qui affaiblit ailleurs (désactiver une vérification, ouvrir un CORS, journaliser davantage de données sensibles).
- Ne pas modifier le code, approuver ni fusionner la PR sans demande explicite.
- Signaler les limites : revue limitée au diff et au contexte fourni.

## Checklist qualité

- [ ] Le changement et ses frontières de confiance sont résumés.
- [ ] Chaque commentaire cite un emplacement et un scénario d'attaque.
- [ ] Bloquants / importants / mineurs sont distingués et justifiés.
- [ ] Les hypothèses dépendant de code non visible sont étiquetées.
- [ ] Aucune valeur de secret recopiée.
- [ ] Les tests des cas refusés sont vérifiés ou leur absence signalée.
- [ ] Aucun commentaire de style déguisé en sécurité.
