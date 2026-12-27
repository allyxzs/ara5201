# Contributing to ARA 5201

Thanks for helping the Organizer · Selective Collection agent grow.

- Keep the interface and docs trilingual: English, Português (BR) and Español. Update all three when you change user-facing text.
- Keep it local-first: user data stays in the browser; do not add servers, trackers or accounts.
- Keep the Crystal core in `src/` and its specs in `spec/` in step with the interface.
- Before opening a pull request, run:

```sh
crystal spec
node tests/run.mjs
```

- Describe what changed and why, in any of the three languages.
