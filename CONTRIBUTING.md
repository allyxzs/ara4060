# Contributing to ARA 4060 · Planner

Thanks for helping! / Obrigado por ajudar! / ¡Gracias por ayudar!

## Setup
- Crystal (latest stable) and Node 20.
- No dependencies to install for the web page: open `index.html`.

## Checks before a PR
```sh
crystal spec
node tests/run.mjs
crystal run src/demo.cr
```

## Guidelines
- Keep it local-first: no accounts, no tracking, no server required.
- Keep EN/PT/ES strings in sync across README, guide and UI.
- Crystal is the primary language: core logic belongs in `src/ara4060.cr` with specs in `spec/`.
- Small, focused commits with clear messages (`feat:`, `fix:`, `docs:`, `test:`, `ci:`).
