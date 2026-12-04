# Contributing

This is SusieeTheLinuxUser's personal F-Droid repository. It serves Lil-Ptero (Pterodactyl Mobile), an Android app to view and control Minecraft servers on any Pterodactyl panel. The APKs come unchanged from Lil-Ptero's GitHub releases.

## Build and test

There is no app code in this repo; "building" means refreshing the F-Droid index. CI (`.github/workflows/publish.yml`) checks that `apksigner` exists under `$ANDROID_HOME/build-tools`, installs fdroidserver, and runs `./update.sh`, which downloads the latest release's APKs and runs `fdroid update` to write and sign the index in `repo/`:

```sh
pip install fdroidserver==2.4.6
./update.sh   # needs gh (logged in), fdroid, apksigner, and keystore.p12 + FDROID_KEYSTORE_PASS / FDROID_KEY_PASS
```

CI checks: `apksigner` is present, `./update.sh` (and with it `fdroid update`) succeeds, then `repo/` deploys to GitHub Pages.

## Branches

- `dev` is the default branch. Branch from `dev` and open PRs into `dev`.
- `main` is prod. Releases are a PR from `dev` into `main`. Don't open other PRs into `main`.

## Commits

Keep commits and PRs small and focused. Say what changed and why in the commit message and PR description.

## AI-assisted PRs

AI-assisted PRs are welcome. Say so in the PR description (which tool or model you used).

## Reporting bugs

Open a GitHub issue at https://github.com/SusieeTheLinuxUser/fdroid/issues with:

- steps to reproduce,
- what you expected,
- what happened,
- your F-Droid client and Android version.

Security problems: open an issue without exploit details, or say so in the issue and wait to be contacted.

## License

Contributions are under the repo's license, see [LICENSE](LICENSE) (MIT).
