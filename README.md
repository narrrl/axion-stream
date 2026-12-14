# Axion Stream

Media streaming for [Axion](https://github.com/narrrl/axion), the self-hosted server that speaks the
Proton Drive API. It will be the Axion build of [Proton Stream](https://github.com/narrrl/proton-stream),
released from here so Proton Stream's releases carry only Proton apps.

Not affiliated with Proton AG. For Proton Drive, use
[Proton Stream](https://github.com/narrrl/proton-stream).

## Status

Planned. Proton Stream does not sign in to Axion servers yet. That needs an `axion` feature
upstream, like the one in proton-drive-linux and proton-gallery.

## How it will work

The code lives upstream, behind the `axion` feature. This repository will pin proton-stream as a
submodule, build it with Axion's name and icon, and release it. See
[axion-drive-linux](https://github.com/narrrl/axion-drive-linux) for the same setup.

## License

MIT, like upstream. See [LICENSE](LICENSE).
