# Home Assistant Apps (Forked)

![Project Stage][project-stage-shield]
![Maintenance][maintenance-shield]
[![License][license-shield]](LICENSE.md)

## About

Home Assistant allows anyone to create app repositories to share their
apps for Home Assistant easily. This repository is one of those repositories,
providing extra Home Assistant apps for your installation.

## Installation

In Home Assistant, open **Settings → Apps → App store → ⋮ → Repositories**
and add this URL:

```txt
https://github.com/martinkuhl/ha-repository
```

Or use this button:

[![Add repository to Home Assistant][add-repository-badge]][add-repository]

## Apps provided by this repository

### &#10003; [Vaultwarden (Bitwarden)][addon-bitwarden]

![Latest Version][bitwarden-version-shield]
![Supports armhf Architecture][bitwarden-armhf-shield]
![Supports armv7 Architecture][bitwarden-armv7-shield]
![Supports aarch64 Architecture][bitwarden-aarch64-shield]
![Supports amd64 Architecture][bitwarden-amd64-shield]
![Supports i386 Architecture][bitwarden-i386-shield]

Open source password management solution

### &#10003; [Alexa via AirPlay][addon-alexa_via_airplay]

![Latest Version][alexa_via_airplay-version-shield]
![Supports armhf Architecture][alexa_via_airplay-armhf-shield]
![Supports armv7 Architecture][alexa_via_airplay-armv7-shield]
![Supports aarch64 Architecture][alexa_via_airplay-aarch64-shield]
![Supports amd64 Architecture][alexa_via_airplay-amd64-shield]
![Supports i386 Architecture][alexa_via_airplay-i386-shield]

Expose Amazon Echo speakers as AirPlay 2 receivers

## Support

Each app has its own repository. Please open issues there:

- [Vaultwarden (Bitwarden)][bitwarden-issue]
- [Alexa via AirPlay][alexa_via_airplay-issue]

## Updates

Each app's release workflow notifies this repository, which then copies the
app's files from the release tag (see `.addons.yml` and
`.github/workflows/repository-updater.yaml`). Version badges read the version
from each app's `config.yaml`.

## License

MIT License

Copyright (c) 2017-2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

[add-repository-badge]: https://my.home-assistant.io/badges/supervisor_store.svg
[add-repository]: https://my.home-assistant.io/redirect/supervisor_store/?repository_url=https%3A%2F%2Fgithub.com%2Fmartinkuhl%2Fha-repository
[addon-bitwarden]: https://github.com/martinkuhl/addon-bitwarden
[bitwarden-issue]: https://github.com/martinkuhl/addon-bitwarden/issues
[bitwarden-version-shield]: https://img.shields.io/badge/dynamic/yaml?url=https%3A%2F%2Fraw.githubusercontent.com%2Fmartinkuhl%2Fha-repository%2Fmaster%2Fbitwarden%2Fconfig.yaml&query=%24.version&label=version&prefix=v&color=blue
[bitwarden-aarch64-shield]: https://img.shields.io/badge/aarch64-yes-green.svg
[bitwarden-amd64-shield]: https://img.shields.io/badge/amd64-yes-green.svg
[bitwarden-armhf-shield]: https://img.shields.io/badge/armhf-no-red.svg
[bitwarden-armv7-shield]: https://img.shields.io/badge/armv7-no-red.svg
[bitwarden-i386-shield]: https://img.shields.io/badge/i386-no-red.svg
[addon-alexa_via_airplay]: https://github.com/martinkuhl/alexa-via-airplay
[alexa_via_airplay-issue]: https://github.com/martinkuhl/alexa-via-airplay/issues
[alexa_via_airplay-version-shield]: https://img.shields.io/badge/dynamic/yaml?url=https%3A%2F%2Fraw.githubusercontent.com%2Fmartinkuhl%2Fha-repository%2Fmaster%2Falexa_via_airplay%2Fconfig.yaml&query=%24.version&label=version&prefix=v&color=blue
[alexa_via_airplay-aarch64-shield]: https://img.shields.io/badge/aarch64-yes-green.svg
[alexa_via_airplay-amd64-shield]: https://img.shields.io/badge/amd64-yes-green.svg
[alexa_via_airplay-armhf-shield]: https://img.shields.io/badge/armhf-no-red.svg
[alexa_via_airplay-armv7-shield]: https://img.shields.io/badge/armv7-no-red.svg
[alexa_via_airplay-i386-shield]: https://img.shields.io/badge/i386-no-red.svg
[license-shield]: https://img.shields.io/github/license/martinkuhl/ha-repository.svg
[maintenance-shield]: https://img.shields.io/maintenance/yes/2026.svg
[project-stage-shield]: https://img.shields.io/badge/project%20stage-production%20ready-brightgreen.svg
