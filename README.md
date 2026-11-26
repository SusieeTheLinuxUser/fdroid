# Lil-Ptero F-Droid repo

My own F-Droid repository. It serves [Lil-Ptero (Pterodactyl Mobile)](https://github.com/SusieeTheLinuxUser/Lil-Ptero), an Android app to view and control Minecraft servers on any Pterodactyl panel.

## Get it on my F-Droid repo

[![Add my F-Droid repo](https://img.shields.io/badge/F--Droid-Add%20my%20repo-1976D2?logo=f-droid&logoColor=white)](https://fdroid.link/#https://susieethelinuxuser.github.io/fdroid/repo?fingerprint=2114A3D71296AC8E8CA4A158DA5AA493E1DDB4F4A71EF173702BFAE18B71773D)

On your phone, tap the button above or scan the QR code. If F-Droid is installed it opens straight away and asks to add the repo. With Droid-ify or Neo Store, the link opens a small fdroid.link page in your browser: tap **Android Deep Link** there.

<img src="qr.png" width="180" alt="QR code that adds this F-Droid repo">

- Repo address: `https://susieethelinuxuser.github.io/fdroid/repo`
- Fingerprint: `2114A3D71296AC8E8CA4A158DA5AA493E1DDB4F4A71EF173702BFAE18B71773D`
- Direct link for any F-Droid client: `fdroidrepos://susieethelinuxuser.github.io/fdroid/repo?fingerprint=2114A3D71296AC8E8CA4A158DA5AA493E1DDB4F4A71EF173702BFAE18B71773D`

To add it by hand: open the repositories screen of your F-Droid client, add a new repo, and paste the address and fingerprint.

The APKs are the signed releases from [Lil-Ptero's GitHub releases](https://github.com/SusieeTheLinuxUser/Lil-Ptero/releases), unchanged (app signing key SHA-256 `940bcf557d80048ecd1bc7f2dd02de8f0d4591592b9922ee8f1af299754d56a6`). So an app installed from here and one installed from GitHub are the same app, and updates work across both.

## How it works

- [`update.sh`](update.sh) downloads the latest Lil-Ptero release's APKs (one per CPU type) and its store texts, then runs `fdroid update` from [fdroidserver](https://gitlab.com/fdroid/fdroidserver), which writes and signs the index in `repo/`.
- [`.github/workflows/publish.yml`](.github/workflows/publish.yml) runs it and deploys `repo/` to GitHub Pages: on every push, once a day, by hand, and when Lil-Ptero's release workflow sends a `lilptero-release` event.
- The index is signed with a repo key (separate from the app key). The keystore and its passwords are only in this repo's Actions secrets (`FDROID_KEYSTORE_BASE64`, `FDROID_KEYSTORE_PASS`, `FDROID_KEY_PASS`) and an offline backup. They are never committed; `config.yml` reads the passwords from environment variables.
- `metadata/dev.susiee.lilptero.yml` only accepts APKs signed with the Lil-Ptero release key (`AllowedAPKSigningKeys`).

Only the latest release is served.
