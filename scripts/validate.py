#!/usr/bin/env python3
"""Valide la structure des skills du dépôt.

Pour chaque skills/<catégorie>/<nom>/SKILL.md, vérifie :
  - le frontmatter YAML est présent et fermé ;
  - le champ `name` est présent et identique au nom du dossier ;
  - le champ `description` est présent et non vide ;
  - les sections minimales du corps sont présentes.

Usage : python3 scripts/validate.py [racine_du_dépôt]
Code de sortie 0 si tout est valide, 1 sinon (messages d'erreur explicites).
Bibliothèque standard uniquement.
"""

import re
import sys
from pathlib import Path

REQUIRED_SECTIONS = [
    "Quand l'utiliser",
    "Entrées à rassembler",
    "Méthode pas à pas",
    "Format de sortie",
    "Garde-fous",
    "Checklist qualité",
]


def parse_frontmatter(text):
    """Retourne (dict des champs de premier niveau, corps) ou (None, erreur)."""
    if not text.startswith("---\n"):
        return None, "frontmatter absent (le fichier doit commencer par '---')"
    end = text.find("\n---\n", 4)
    if end == -1:
        return None, "frontmatter non fermé (ligne '---' de fin introuvable)"
    block = text[4:end]
    body = text[end + 5:]
    fields = {}
    for line in block.splitlines():
        # Champs de premier niveau uniquement (pas d'indentation).
        match = re.match(r"^([A-Za-z_][A-Za-z0-9_-]*):\s*(.*)$", line)
        if match:
            value = match.group(2).strip().strip('"').strip("'")
            fields[match.group(1)] = value
    return (fields, body), None


def validate_skill(skill_md):
    """Retourne la liste des erreurs pour un SKILL.md (vide si valide)."""
    errors = []
    folder_name = skill_md.parent.name
    text = skill_md.read_text(encoding="utf-8")

    parsed, error = parse_frontmatter(text)
    if error:
        return [error]
    fields, body = parsed

    name = fields.get("name", "")
    if not name:
        errors.append("champ 'name' absent ou vide dans le frontmatter")
    elif name != folder_name:
        errors.append(
            f"champ 'name' ({name!r}) différent du nom du dossier ({folder_name!r})"
        )

    if not fields.get("description", "").strip():
        errors.append("champ 'description' absent ou vide dans le frontmatter")

    for section in REQUIRED_SECTIONS:
        if not re.search(r"^#{1,3}\s+.*" + re.escape(section), body, re.MULTILINE):
            errors.append(f"section minimale absente : « {section} »")

    return errors


def main(argv):
    root = Path(argv[1]).resolve() if len(argv) > 1 else Path(__file__).resolve().parent.parent
    skills_dir = root / "skills"
    if not skills_dir.is_dir():
        print(f"ERREUR : dossier skills/ introuvable sous {root}", file=sys.stderr)
        return 1

    skill_files = sorted(skills_dir.glob("*/*/SKILL.md"))
    if not skill_files:
        print(f"ERREUR : aucun skills/*/*/SKILL.md trouvé sous {root}", file=sys.stderr)
        return 1

    failures = 0
    for skill_md in skill_files:
        rel = skill_md.relative_to(root)
        errors = validate_skill(skill_md)
        if errors:
            failures += 1
            print(f"ÉCHEC {rel}")
            for err in errors:
                print(f"  - {err}")
        else:
            print(f"OK    {rel}")

    print()
    if failures:
        print(f"Validation échouée : {failures}/{len(skill_files)} skill(s) invalide(s).")
        return 1
    print(f"Validation réussie : {len(skill_files)} skill(s) valide(s).")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
