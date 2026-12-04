# AGENTS.md

Handoff notes for coding agents. User-facing docs are in README.md and CONTRIBUTING.md.

## Branches

- `dev` is the default branch; branch from `dev` and open PRs into `dev`.
- `main` is prod. `.github/workflows/publish.yml` deploys to GitHub Pages on pushes to `main`, on a daily cron (`17 4 * * *`), on manual runs, and on the `lilptero-release` repository_dispatch event. A release is a PR from `dev` into `main`.
- Delete feature branches after their PR is merged.

## Files

- `update.sh`: downloads the latest Lil-Ptero release's APKs and store texts with `gh`, renames the APKs per CPU type, then runs `fdroid update` to write and sign the index in `repo/`.
- `config.yml`: fdroidserver config — repo URL/name, `keystore.p12`, passwords read from the `FDROID_KEYSTORE_PASS` / `FDROID_KEY_PASS` env vars, `archive_older: 0`.
- `metadata/dev.susiee.lilptero.yml`: app metadata; `AllowedAPKSigningKeys` accepts only APKs signed with the Lil-Ptero release key.
- `.github/workflows/publish.yml`: installs `fdroidserver==2.4.6`, checks for `apksigner`, writes `keystore.p12` from the `FDROID_KEYSTORE_BASE64` secret, runs `./update.sh`, deploys `repo/` to GitHub Pages.
- `qr.png`: QR code that adds this repo in an F-Droid client.
- `.coderabbit.yaml`: CodeRabbit overrides — AI-written PRs are expected in this repo.

## Test

- `./update.sh` (what CI runs): a green run means `fdroid update` validated the metadata and wrote and signed the index. Needs `gh`, fdroidserver, `apksigner`, and the keystore env vars set.
- CI also fails when no `apksigner` is under `$ANDROID_HOME/build-tools/*/apksigner`.
- No unit tests; YAML changes are checked by the next publish run.

## Gotchas

- The signing keystore and its passwords live only in Actions secrets (`FDROID_KEYSTORE_BASE64`, `FDROID_KEYSTORE_PASS`, `FDROID_KEY_PASS`) and an offline backup. Never commit them; `keystore.p12` is gitignored and `config.yml` reads the passwords from env vars.
- Only the latest release is served (`archive_older: 0`).
- `fdroid update` rejects any APK not signed with the Lil-Ptero release key (`AllowedAPKSigningKeys` in the metadata file).
