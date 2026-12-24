# Contributing to ARA 4050 · Planner

Thank you for helping improve this local-first, trilingual Kids Party agent. Crystal is the primary language; the web entry point is `index.html`.

## Before you start

- Keep personal data on the device: do not add trackers or required network calls.
- Update English, Portuguese (pt-BR), and Spanish text together when behavior changes.
- Keep the Crystal core in `src/`, specs in `spec/`, and Node checks in `tests/`.

## Verify your change

```sh
crystal spec
node tests/run.mjs
```

## Commits and pull requests

Use small, detailed commits with a clear scope, for example `feat(crystal): ...` or `docs(ara4050): ...`. Explain what changed, why it matters, and how you verified it.

## Português

Obrigado por contribuir. Mantenha os dados no dispositivo, atualize EN/PT/ES juntos e execute `crystal spec` e `node tests/run.mjs` antes de enviar.

## Español

Gracias por contribuir. Mantén los datos en el dispositivo, actualiza EN/PT/ES juntos y ejecuta `crystal spec` y `node tests/run.mjs` antes de enviar.
