# Axion Stream

Axion Stream is the Axion build of [Proton Stream](https://github.com/narrrl/proton-stream): the
same Netflix-style app for share links, which also signs in to self-hosted
[Axion](https://github.com/narrrl/axion) servers, the self-hosted server that speaks the Proton
Drive API. It installs next to Proton Stream, with its own name, icon, data and credentials.

Not affiliated with Proton AG. For Proton Drive alone, install
[Proton Stream](https://github.com/narrrl/proton-stream) instead.

## Install

| Platform | Package |
|---|---|
| Arch Linux | [`axion-stream-bin`](https://aur.archlinux.org/packages/axion-stream-bin) in the AUR: `paru -S axion-stream-bin` |
| Other Linux | `axion-stream-<version>-x86_64-unknown-linux-gnu.tar.gz` from the [latest release](https://github.com/narrrl/axion-stream/releases/latest) |
| Windows | `axion-stream-<version>-x86_64-windows.zip`, portable |
| Android, Android TV | `axion-stream-<version>-android.apk` |

On Android, [Obtainium](https://github.com/ImranR98/Obtainium) can install and update the APK:
add `https://github.com/narrrl/axion-stream` as an app. The APK's package is
`io.narl.protonstream.axion`, so it installs beside Proton Stream.

Everything after installing works as in Proton Stream; see its
[documentation](https://github.com/narrrl/proton-stream/tree/main/docs).

## What is in this repository

The code lives upstream, behind the `axion` cargo feature and the `axion` Android flavour. This
repository only builds and releases it:

| Path | What it is |
|---|---|
| `upstream/` | proton-stream as a git submodule, checked out at the release it packs |
| `aur/` | The `axion-stream-bin` AUR recipe and the scripts that update and publish it |
| `.github/workflows/follow-upstream.yml` | Releases each new proton-stream release from here, every day |
| `.github/workflows/release.yml` | Builds the Linux tarball, the Windows `.zip` and the signed Android APK, releases them and publishes to the AUR |

Bugs in the app itself go to
[proton-stream's tracker](https://github.com/narrrl/proton-stream/issues); packaging issues go here.

## Building

```bash
git clone --recurse-submodules https://github.com/narrrl/axion-stream
cd axion-stream/upstream
scripts/build.sh --axion tarball            # Linux tarball
scripts/build-android.sh axion              # Android, debug and release
```

## Releasing

Each release packs the proton-stream release with the same version.

This happens by itself: `.github/workflows/follow-upstream.yml` looks for a new proton-stream release
every day, moves `upstream/` to it, tags it here and starts the release workflow. Start it by hand
to release at once. To release without it:

1. Wait for proton-stream's `vX.Y.Z` release.
2. Move the submodule to it and commit:
   ```bash
   git -C upstream fetch --tags && git -C upstream checkout vX.Y.Z
   git commit -am "chore(release): X.Y.Z"
   ```
3. Push `main`, then tag `vX.Y.Z` and push the tag. The release workflow checks that the tag and
   `upstream/Cargo.toml` agree and that `upstream/` is at proton-stream's tag, builds everything,
   creates the GitHub release with upstream's release notes, and publishes `axion-stream-bin` to
   the AUR.

The workflow needs the secrets `AUR_SSH_PRIVATE_KEY`, and for the APK `ANDROID_RELEASE_KEYSTORE_BASE64`,
`ANDROID_RELEASE_STORE_PASSWORD`, `ANDROID_RELEASE_KEY_ALIAS` and `ANDROID_RELEASE_KEY_PASSWORD`:
the key Axion Stream has always been signed with, so installed copies update.

## License

MIT, like upstream. See [LICENSE](LICENSE).
