# Susiee's apps

My F-Droid repository includes [Drip](https://github.com/SusieeTheLinuxUser/drip) for tracking subscriptions and [Pterodactyl Mobile](https://github.com/SusieeTheLinuxUser/Lil-Ptero) for managing game servers.

## Get it on my F-Droid repo

[![Add my F-Droid repo](https://img.shields.io/badge/F--Droid-Add%20my%20repo-1976D2?logo=f-droid&logoColor=white)](https://fdroid.link/#https://susieethelinuxuser.github.io/fdroid/repo?fingerprint=2114A3D71296AC8E8CA4A158DA5AA493E1DDB4F4A71EF173702BFAE18B71773D)

On your phone, tap the button above or scan the QR code. If F-Droid is installed it opens straight away and asks to add the repo. With Droid-ify or Neo Store, the link opens a small fdroid.link page in your browser: tap **Android Deep Link** there.

<img src="qr.png" width="180" alt="QR code that adds this F-Droid repo">

- Repo address: `https://susieethelinuxuser.github.io/fdroid/repo`
- Fingerprint: `2114A3D71296AC8E8CA4A158DA5AA493E1DDB4F4A71EF173702BFAE18B71773D`
- Direct link for any F-Droid client: `fdroidrepos://susieethelinuxuser.github.io/fdroid/repo?fingerprint=2114A3D71296AC8E8CA4A158DA5AA493E1DDB4F4A71EF173702BFAE18B71773D`

To add it by hand: open the repositories screen of your F-Droid client, add a new repo, and paste the address and fingerprint.

After adding the repo, refresh F-Droid and search for **Drip** or **Pterodactyl Mobile**. Already have this repo? Just refresh it. The address and fingerprint are unchanged.

## Updates

The APKs come unchanged from [Drip releases](https://github.com/SusieeTheLinuxUser/drip/releases) and [Pterodactyl Mobile releases](https://github.com/SusieeTheLinuxUser/Lil-Ptero/releases). You can switch between GitHub and F-Droid for updates.

[`update.sh`](update.sh) downloads both latest releases and their store listings. Each app has its own allowed signing certificate in [metadata](metadata). The repo key signs the index separately. Only a complete index with both apps and all three Pterodactyl Mobile builds goes live.

[GitHub Pages](.github/workflows/publish.yml) updates daily, on pushes to main, on the lilptero-release event and by hand. To publish immediately after either release, run:

```sh
gh workflow run publish.yml -R SusieeTheLinuxUser/fdroid --ref main
```
