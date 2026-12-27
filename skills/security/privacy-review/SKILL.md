---
name: privacy-review
description: "Examiner le traitement des données personnelles d'une application : données collectées et finalités, minimisation, conservation, droits des personnes, sous-traitants, cookies et consentement, cohérence de la politique de confidentialité avec le code réel. À utiliser quand on demande une revue vie privée, conformité RGPD, données personnelles ou cookies (privacy review, GDPR, personal data)."
version: 1.0.0
metadata:
  hermes:
    category: security
    tags: [security, privacy, gdpr, rgpd, personal-data, cookies]
---

# Revue vie privée (`privacy-review`)

Cartographier ce qu'une application collecte réellement comme données personnelles, pourquoi, combien de temps et avec qui elle les partage — puis confronter cette réalité aux engagements affichés (politique de confidentialité, consentement) et aux principes de protection des données. Le livrable classe les écarts par risque et propose des corrections ; il ne constitue pas un avis juridique.

## Quand l'utiliser

- Avant un lancement, une ouverture à un nouveau public ou l'ajout d'une fonctionnalité qui collecte de nouvelles données.
- Quand on demande « sommes-nous conformes RGPD ? », « que collectons-nous exactement ? » ou après l'ajout d'un outil tiers (analytics, support, paiement, e-mails).
- Après un signalement d'utilisateur sur ses données (accès, suppression, export) pour vérifier que le processus fonctionne réellement.
- Périodiquement, car la collecte dérive : nouveaux champs, nouveaux traceurs, durées de conservation jamais appliquées.

## Quand ne pas l'utiliser

- On veut la sécurité technique de l'application : `security-audit`. Les secrets : `secrets-management`. Le serveur : `server-hardening`.
- On veut un avis juridique opposable, la rédaction définitive de mentions légales ou la réponse à une autorité : ce skill prépare la matière factuelle, un juriste ou un délégué à la protection des données tranche.
- Une fuite de données personnelles est avérée : les obligations de notification ont des délais courts ; signaler l'urgence et recommander un accompagnement spécialisé sans attendre la fin de la revue.

## Entrées à rassembler

- Schéma de données et code : tables et champs contenant des données personnelles, formulaires, journaux applicatifs, fichiers uploadés, sauvegardes.
- Parcours utilisateurs : inscription, profil, paiement, support, notifications, et ce qui est collecté à chaque étape.
- Outils tiers intégrés : analytics, traceurs, envoi d'e-mails, paiement, hébergement, support — et les données que chacun reçoit.
- Documents existants : politique de confidentialité, mentions légales, bandeau cookies, registre des traitements s'il existe, durées de conservation annoncées.
- Processus actuels : comment une demande d'accès, d'export ou de suppression est traitée aujourd'hui, et par qui.

Ne jamais consulter ni recopier de vraies données personnelles pour la revue : les schémas, les champs et des exemples fictifs suffisent.

## Conventions communes

Ce skill est autonome : applique ces règles même s'il est copié seul dans une application ou dans Hermes.

- **Découvrir le contexte avant de conclure.** Constate ce que le code et la configuration collectent réellement avant de lire les documents affichés : l'écart entre les deux est souvent le principal constat.
- **Ne jamais inventer** une collecte, une durée, un sous-traitant ou une obligation : ce qui n'est pas vérifié s'écrit « inconnu », avec le moyen de le vérifier.
- **Distinguer explicitement** les **faits observés** (champs, traceurs, documents, datés), les **hypothèses** et les **recommandations**.
- **Travail défensif uniquement**, sur des applications que l'utilisateur possède ou qu'il est autorisé à examiner. En cas de doute sur l'autorisation, s'arrêter et demander.
- **Lecture seule par défaut** : aucune suppression de données, aucun changement de configuration, aucun envoi aux utilisateurs sans demande explicite.
- **Ne jamais afficher ni recopier de donnée personnelle réelle** dans un rapport ou un ticket ; décrire les catégories de données, pas les valeurs.
- **Ce skill n'est pas un avis juridique** et doit le dire dans son livrable : les bases légales, obligations et délais réglementaires sont à faire valider par un juriste ou un délégué à la protection des données.

## Méthode pas à pas

1. **Cartographier les données.** Pour chaque catégorie collectée (identité, contact, contenu utilisateur, données techniques, localisation, paiement…) : source (formulaire, capteur, tiers), finalité déclarée ou réelle, caractère obligatoire ou optionnel, où elle est stockée, qui y accède en interne.
2. **Finalités et base légale à faire valider.** Pour chaque finalité, noter la justification envisagée (contrat, consentement, intérêt légitime, obligation légale) en la marquant « à faire valider » : le skill constate et questionne, il ne tranche pas juridiquement. Repérer les collectes sans finalité claire : ce sont des candidates à la suppression.
3. **Minimisation.** Chaque champ est-il nécessaire à la finalité ? Données demandées « au cas où », champs obligatoires qui pourraient être optionnels, journaux contenant plus que nécessaire (adresses, contenus, identifiants), copies de données dans des outils tiers sans besoin.
4. **Durées de conservation.** Pour chaque catégorie : durée annoncée, durée réellement appliquée (purge automatique, anonymisation, ou conservation indéfinie de fait), sort des sauvegardes et des comptes supprimés. Une durée écrite mais jamais appliquée est un écart à classer.
5. **Droits des personnes.** Accès, rectification, export (portabilité), suppression, opposition : le processus existe-t-il, est-il documenté, testé sur un compte de test, dans des délais tenables ? La suppression couvre-t-elle les copies (sauvegardes à échéance, outils tiers, journaux) ou seulement la table principale ?
6. **Sous-traitants et transferts.** Liste des tiers recevant des données, rôle de chacun, pays d'hébergement quand il est connu, existence d'un accord de sous-traitance, et cohérence avec ce qui est annoncé aux utilisateurs. Un tiers ajouté sans mise à jour des documents est un constat fréquent.
7. **Cookies, traceurs et consentement.** Inventaire des cookies et traceurs réellement déposés, avant et après consentement, finalité de chacun, durée de vie, et qualité du choix offert (refus aussi simple que l'acceptation, pas de cases pré-cochées). Confronter à la liste annoncée.
8. **Sécurité des données personnelles.** Renvoi aux constats techniques pertinents sans les refaire : chiffrement en transit et au repos quand c'est vérifiable, contrôle des accès internes, journalisation des accès sensibles (`security-audit` et `server-hardening` pour le détail).
9. **Cohérence des documents.** Politique de confidentialité et mentions comparées point par point à la cartographie réelle : données oubliées, tiers non mentionnés, durées différentes, droits promis mais non outillés. Chaque écart est cité des deux côtés (document et réalité).
10. **Classer les écarts par risque.** **Élevé** : collecte sans finalité, données sensibles exposées, droits impossibles à exercer, tiers non déclaré recevant beaucoup de données. **Moyen**, **Faible** ensuite, en justifiant par le volume, la sensibilité et la visibilité pour les personnes concernées. Recommandations priorisées : supprimer, réduire, documenter, outiller — dans cet ordre de préférence.

## Format de sortie

```markdown
# Revue vie privée — <application> — <date>

> Cette revue est un constat factuel et technique ; elle ne constitue pas un avis juridique. Les bases légales et obligations sont à faire valider par un juriste ou un délégué à la protection des données.

## Résumé exécutif
<collecte réelle en quelques lignes, principal écart, première correction>

## Cartographie des données
| Catégorie | Source | Finalité | Obligatoire ? | Stockage | Accès interne | Conservation réelle |
|-----------|--------|----------|---------------|----------|---------------|---------------------|

## Sous-traitants et transferts
| Tiers | Données reçues | Rôle | Hébergement | Annoncé aux utilisateurs ? |
|-------|----------------|------|-------------|----------------------------|

## Cookies et traceurs
| Nom / outil | Finalité | Avant consentement ? | Durée | Annoncé ? |
|-------------|----------|----------------------|-------|-----------|

## Écarts constatés
| # | Écart (document vs réalité, ou principe vs pratique) | Risque |
|---|--------------------------------------------------------|--------|

## Droits des personnes
- Accès / export / suppression : processus constaté, testé ou non

## Recommandations priorisées
| Priorité | Action | Écarts visés | Effort estimé |
|----------|--------|--------------|---------------|

## Inconnues et points à faire valider juridiquement
- …
```

## Garde-fous

- Ne jamais consulter ni recopier de vraies données personnelles ; travailler sur les schémas et des comptes de test.
- Ne pas présenter une base légale, un délai ou une obligation comme certains : les marquer « à faire valider » et recommander l'expertise adaptée.
- Ne pas supprimer de données, modifier de configuration ni contacter d'utilisateurs pendant la revue sans demande explicite.
- En cas de fuite de données avérée découverte pendant la revue, interrompre le cours normal pour signaler l'urgence et les délais possibles de notification, à faire confirmer immédiatement par un spécialiste.
- Ne pas conclure « conforme » : conclure sur les écarts constatés et ceux qui restent à vérifier.

## Checklist qualité

- [ ] Cartographie issue du code et de la configuration réels, datée.
- [ ] Finalités et minimisation questionnées champ par champ.
- [ ] Conservation réelle comparée à la conservation annoncée.
- [ ] Droits des personnes vérifiés sur le processus, pas seulement promis.
- [ ] Sous-traitants, cookies et traceurs confrontés aux documents.
- [ ] Écarts classés par risque, recommandations priorisées.
- [ ] Mention « pas un avis juridique » présente ; points à valider listés.
- [ ] Aucune donnée personnelle réelle dans le rapport.
