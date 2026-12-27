# Skills et agents de Tuo

Dépôt personnel qui centralise mes **skills** (savoir-faire réutilisables, un dossier par skill avec un `SKILL.md`) et, à terme, mes **agents** (rôles qui combinent plusieurs skills), afin de les réutiliser dans presque toutes mes applications et dans [Hermes Agent](https://agentskills.io) (format compatible [agentskills.io](https://agentskills.io)).

> **Dépôt public.** Ce dépôt contient mes méthodes de travail sous forme de skills et d'agents réutilisables. Aucune licence n'est accordée pour l'instant : le contenu est consultable publiquement, mais sa réutilisation par des tiers n'est pas autorisée par défaut.

## Objectif

- Écrire chaque savoir-faire **une seule fois**, ici, puis le brancher dans chaque application ou dans Hermes, au lieu de recopier des prompts divergents partout.
- Garder des skills **autonomes** : un skill copié seul dans une application ou dans Hermes doit rester complet et utilisable, sans dépendre d'un fichier de ce dépôt.
- Améliorer les skills au fil de l'usage réel : quand un skill déçoit dans une application, on corrige ici, puis on redéploie.

## Arborescence

```
my-agents-and-skills/
├── README.md                  # ce fichier
├── skills/
│   └── product/               # catégorie « produit »
│       ├── product-audit/SKILL.md
│       ├── ux-review/SKILL.md
│       ├── growth-strategy/SKILL.md
│       ├── competitor-analysis/SKILL.md
│       ├── feature-prioritization/SKILL.md
│       ├── prd-generator/SKILL.md
│       ├── roadmap-management/SKILL.md
│       ├── analytics-review/SKILL.md
│       ├── release-review/SKILL.md
│       └── product-memory/SKILL.md
├── agents/
│   └── README.md              # structure prévue des agents (aucun agent pour l'instant)
├── templates/
│   ├── skill/SKILL.md         # gabarit d'un nouveau skill
│   └── agent.md               # gabarit d'un nouvel agent
├── docs/
│   └── conventions.md         # conventions communes détaillées
└── scripts/
    ├── validate.py            # vérifie la structure des skills
    └── install.sh             # copie les skills vers une destination
```

Les skills sont rangés par catégorie (`skills/<catégorie>/<nom>/SKILL.md`). Pour l'instant, une seule catégorie : `product`. D'autres catégories (par exemple `dev`, `content`) pourront s'ajouter sur le même modèle.

## Skills produit

| Skill | Fonction |
|---|---|
| [`product-audit`](skills/product/product-audit/SKILL.md) | Auditer une application en production |
| [`ux-review`](skills/product/ux-review/SKILL.md) | Identifier les frictions et améliorer l'expérience utilisateur |
| [`growth-strategy`](skills/product/growth-strategy/SKILL.md) | Proposer des actions d'acquisition et de fidélisation |
| [`competitor-analysis`](skills/product/competitor-analysis/SKILL.md) | Analyser les concurrents et leurs propositions de valeur |
| [`feature-prioritization`](skills/product/feature-prioritization/SKILL.md) | Classer les fonctionnalités selon leur impact et leur effort |
| [`prd-generator`](skills/product/prd-generator/SKILL.md) | Rédiger les spécifications produit |
| [`roadmap-management`](skills/product/roadmap-management/SKILL.md) | Maintenir la feuille de route |
| [`analytics-review`](skills/product/analytics-review/SKILL.md) | Analyser les KPI |
| [`release-review`](skills/product/release-review/SKILL.md) | Évaluer les résultats après un déploiement |
| [`product-memory`](skills/product/product-memory/SKILL.md) | Capitaliser sur les décisions et apprentissages |

Chaque `SKILL.md` suit le format agentskills.io : un frontmatter YAML (`name`, `description`, `version`, `metadata.hermes.category` et `tags`), puis un corps en français — quand l'utiliser, entrées à rassembler, méthode pas à pas, format de sortie avec gabarit, garde-fous et checklist qualité.

## Réutiliser dans une application

Aucun outil n'est imposé. Trois façons de brancher les skills dans une application, à choisir selon le contexte :

1. **Copie** — copier le dossier du skill (ou toute la catégorie) dans le dépôt de l'application, par exemple sous `.agents/skills/` ou `skills/`. Simple et autonome ; en contrepartie, les mises à jour faites ici doivent être recopiées. Le script `bash scripts/install.sh` automatise la copie sans écraser silencieusement un skill existant différent.
2. **Lien symbolique (symlink)** — sur une même machine, lier le dossier de skills de l'application vers le clone local de ce dépôt. Les mises à jour sont immédiates partout ; en contrepartie, le lien ne voyage pas avec le dépôt de l'application (CI, autre machine…).
3. **Sous-module Git** — ajouter ce dépôt comme sous-module de l'application. La version des skills est épinglée et voyage avec l'application ; en contrepartie, la mise à jour demande un commit explicite dans l'application.

Dans tous les cas, le skill reste le même fichier : c'est ce dépôt qui fait foi, les copies sont des déploiements.

### Contexte produit par application

Les skills sont génériques ; ce qui les rend pertinents dans une application donnée, c'est le **contexte produit de cette application**. Convention recommandée dans chaque application :

- Un fichier de contexte produit, par exemple `PRODUCT.md` à la racine ou `docs/product-context.md` : cible, problème résolu, proposition de valeur, parcours clés, modèle économique, métriques suivies et leurs définitions, contraintes connues.
- Un dossier `docs/product/` pour les livrables (audits, PRD, revues, journal de décisions de `product-memory`).

Les skills cherchent d'abord ce qui existe (`README`, `PRODUCT.md`, `docs/product-context.md`, documentation, code, analytics fournis) sans supposer qu'un fichier précis est présent : si le contexte manque, ils le signalent au lieu d'inventer. Voir [`docs/conventions.md`](docs/conventions.md) pour le détail.

## Brancher dans Hermes

Hermes Agent peut scanner un dossier externe de skills via `skills.external_dirs` dans sa configuration. Pointer cette option sur le dossier `skills/` du clone local de ce dépôt :

```yaml
skills:
  external_dirs:
    - /chemin/vers/my-agents-and-skills/skills
```

Hermes découvre alors chaque skill (`skills/product/<nom>/SKILL.md`), avec sa catégorie et ses tags issus de `metadata.hermes`. Aucune copie n'est nécessaire : mettre à jour le clone met à jour les skills vus par Hermes.

Alternative : copier les skills dans le dossier de skills de Hermes avec `bash scripts/install.sh hermes` (destination `~/.hermes/skills/product`). Utile si on ne veut pas dépendre du chemin du clone ; en contrepartie, il faut relancer l'installation après chaque mise à jour.

## Ajouter un skill ou un agent

**Un skill :**

1. Copier `templates/skill/` vers `skills/<catégorie>/<nom>/` (nom en kebab-case, identique au champ `name` du frontmatter).
2. Remplir le frontmatter : `description` précise disant quoi faire **et** quand l'utiliser, avec les mots-déclencheurs ; `version: 1.0.0` ; catégorie et tags Hermes.
3. Rédiger le corps en français, autonome : quand l'utiliser / ne pas l'utiliser, entrées, méthode, format de sortie avec gabarit, garde-fous, checklist. Répéter brièvement les conventions communes plutôt que renvoyer à un fichier externe.
4. Lancer `python3 scripts/validate.py` et corriger jusqu'à succès.
5. Ajouter le skill au tableau de ce README.

**Un agent :** suivre le format décrit dans [`agents/README.md`](agents/README.md) et le gabarit [`templates/agent.md`](templates/agent.md) : rôle, skills utilisés, entrées/sorties, limites d'autonomie.

## Règles de qualité

- **Autonomie** : chaque skill fonctionne seul, copié dans une application ou Hermes, sans dépendre de ce dépôt.
- **Preuves avant conclusions** : jamais de métriques, retours utilisateurs ou faits concurrents inventés ; faits observés, hypothèses et recommandations toujours distingués, avec sources et dates quand il y en a.
- **Pas de secrets** : aucun skill ne demande ni n'expose de clés, mots de passe ou données personnelles.
- **Pas d'action externe sans demande explicite** : déploiement, envoi, publication ou modification en production uniquement sur validation.
- **Générique** : aucun contenu spécifique à une seule application dans les skills ; les exemples restent génériques ou clairement marqués comme exemples. Le spécifique vit dans le contexte produit de chaque application.
- **Validé** : `scripts/validate.py` passe avant chaque commit qui touche un skill.
- **Versionné** : toute modification substantielle d'un skill incrémente sa `version` (voir [`docs/conventions.md`](docs/conventions.md)).

## Scripts

```bash
# Vérifier la structure de tous les skills
python3 scripts/validate.py

# Voir ce qui serait copié, sans rien écrire
bash scripts/install.sh hermes --dry-run
bash scripts/install.sh agents --dry-run
bash scripts/install.sh /chemin/destination --dry-run

# Copier réellement (n'écrase pas un skill existant différent sans --force)
bash scripts/install.sh hermes
bash scripts/install.sh ~/.agents/skills --force
```

Destinations reconnues par `install.sh` : `hermes` → `~/.hermes/skills/product`, `agents` → `~/.agents/skills`, ou tout chemin explicite.
