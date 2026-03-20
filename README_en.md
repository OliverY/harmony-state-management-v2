# Harmony State Management V2 Skill

`harmony-state-management-v2` is a HarmonyOS-focused skill for AI coding assistants. It specializes in **official HarmonyOS state management V2** usage, migration decisions, and V1/V2 transition strategy.

This repository is intentionally not a full offline API mirror. Instead, it provides:

- V2-first rules for new pages, components, and shared libraries
- migration evaluation and output templates
- optional integration with `harmony-next`
- a **local fallback reference** when `harmony-next` is not installed

## Key Behavior

1. Prefer `HARMONY_NEXT_SKILL_ROOT` when resolving `harmony-next`
2. Otherwise search common local skills directories
3. If `harmony-next` is still unavailable, fall back to the bundled lightweight reference set

## Main Entrypoints

- [`harmony-state-management-v2/SKILL.md`](./harmony-state-management-v2/SKILL.md)
- [`harmony-state-management-v2/references/official-doc-entrypoints.md`](./harmony-state-management-v2/references/official-doc-entrypoints.md)

## Optional Dependency

If you already have `harmony-next` installed, set:

```bash
export HARMONY_NEXT_SKILL_ROOT="/path/to/harmony-next"
```

The skill will then reuse the full offline HarmonyOS reference set.

If not, the skill automatically falls back to its bundled **local lightweight reference** under `references/fallback/`.

## Packaging

GitHub Actions packages `harmony-state-management-v2/` into `harmony-state-management-v2.skill` for nightly and tagged releases.
