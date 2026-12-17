#!/bin/bash
set -eu
repo=$(cd "$(dirname "$0")" && pwd -L)
codex_home=${CODEX_HOME:-"$HOME/.codex"}
planning="$repo/third-party-skills"
git_rules=false
linus=
while (( $# )); do
    case "$1" in
        --git-rules) git_rules=true ;;
        --linus) shift; linus=$(cd "${1:?Missing Linus checkout}" && pwd -P) ;;
        *) echo "Usage: bash install.sh [--git-rules] [--linus PATH]" >&2; exit 1 ;;
    esac
    shift
done

fail() { echo "$*" >&2; exit 1; }

if [[ -n "$linus" ]]; then
    [[ -f "$linus/docs/agents/working-agreements.md" ]] || fail "Unexpected Linus checkout: $linus"
fi

planning_skills=(domain-modeling grill-me grill-with-docs grilling)
for file in LICENSE domain-modeling/ADR-FORMAT.md domain-modeling/GLOSSARY-FORMAT.md; do
    [[ -s "$planning/$file" ]] || fail "Missing $planning/$file"
done
for name in "${planning_skills[@]}"; do
    for file in SKILL.md agents/openai.yaml; do
        [[ -s "$planning/$name/$file" ]] || fail "Missing $planning/$name/$file"
    done
done

# Check all destinations before installing links.
link_item() {
    local src="$1" dst="$2" parent
    parent=${dst%/*}
    [[ -e "$src" ]] || fail "Missing source: $src"
    if [[ ( -e "$parent" || -L "$parent" ) && ! -d "$parent" ]]; then
        fail "Expected a directory: $parent"
    fi
    if [[ "$dst" -ef "$src" ]]; then
        if [[ "$dst" == "$linus/.agents/toolkit" ]]; then return 0; fi
        # Flatten old indirect links (for example via a company checkout).
        if [[ ! -L "$dst" || "$(readlink "$dst")" == "$src" ]]; then return; fi
    elif [[ -e "$dst" ]]; then
        fail "Existing path needs review: $dst"
    fi
    if [[ "$phase" == check ]]; then return; fi
    mkdir -p "$parent"
    if [[ -L "$dst" ]]; then
        ln -sfn "$src" "$dst"
    else
        ln -s "$src" "$dst"
    fi
    [[ "$dst" -ef "$src" ]]
    echo "$dst -> $src"
}

# Add one reference to existing guidance, preserving user content and overrides.
guide="$codex_home/AGENTS.md"
if [[ -s "$codex_home/AGENTS.override.md" ]]; then
    guide="$codex_home/AGENTS.override.md"
elif [[ ! -e "$guide" && -f "$codex_home/agents.md" ]]; then
    fail "Rename $codex_home/agents.md to AGENTS.md before installing."
fi
pointer="Read and apply the Supercodex working agreements at \`$repo/instructions/working-agreements.md\` and delegation policy at \`$repo/instructions/delegation.md\`."
if [[ -L "$guide" || ( -e "$guide" && ! -f "$guide" ) ]]; then fail "Review $guide before installing."; fi
if [[ -f "$guide" ]] && grep -Fq 'Read and apply the Supercodex working agreements at' "$guide" && ! grep -Fxq "$pointer" "$guide"; then
    fail "Update the existing Supercodex reference in $guide before reinstalling."
fi

for phase in check install; do
    for file in "$repo"/*/SKILL.md; do
        [ -s "$file" ] || continue
        skill=${file%/*}
        link_item "$skill" "$HOME/.agents/skills/${skill##*/}"
    done
    for file in "$repo"/agents/*.toml; do
        [ -s "$file" ] || continue
        link_item "$file" "$codex_home/agents/${file##*/}"
    done
    for name in "${planning_skills[@]}"; do
        link_item "$planning/$name" "$HOME/.agents/skills/$name"
    done
    if [[ -n "$linus" ]]; then link_item "$repo" "$linus/.agents/toolkit"; fi
    if "$git_rules"; then link_item "$repo/rules/git.rules" "$codex_home/rules/git.rules"; fi
done
if [[ ! -f "$guide" ]] || ! grep -Fxq "$pointer" "$guide"; then
    printf '\n%s\n' "$pointer" >> "$guide"
    echo "Added toolkit reference to $guide"
fi

# Retire only obsolete Supercodex links after the replacement is installed.
old="$HOME/.agents/skills/verify"
if [[ -L "$old" && ! -e "$old/SKILL.md" && "$HOME/.agents/skills/validate" -ef "$repo/validate" ]]; then
    case "$(readlink "$old")" in
        "$repo/verify"|"$HOME/projectsplus/skills/verify") unlink "$old" ;;
    esac
fi
