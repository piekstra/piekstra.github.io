# piekstra.github.io

Serves `https://piekstra.github.io/mychart-cli/` and `https://piekstra.github.io/modmed-cli/` (below) and redirects for sites that moved to the creator-desk organization.

## mychart-cli and modmed-cli

Those two projects moved to the [own-your-health](https://github.com/own-your-health) organization, which moved their own GitHub Pages sites to `own-your-health.github.io`. Their sign-in callback pages are registered at Epic and ModMed under the `piekstra.github.io` addresses, so this site keeps a copy at the old paths:

- `mychart-cli/callback` passes a MyChart sign-in's answer to `mychart` on `http://127.0.0.1:7468/callback`.
- `modmed-cli/callback` passes a ModMed sign-in's answer to `modmed` on `http://127.0.0.1:7470/callback`.
- `mychart-cli/terms` and `mychart-cli/privacy` are the terms and privacy pages the Epic registration links to.

When a project changes its callback page, copy the change here too. `make check` (run by CI) fails if a callback page stops forwarding to its port.

## Sites that moved to creator-desk

On 2026-12-14 creator-portal, meta-cli, youtube-cli, tiktok-cli and divoom-64-cli moved to the [creator-desk](https://github.com/creator-desk) organization, and their GitHub Pages sites to `creator-desk.github.io`. Their old addresses are in posts, bios and registrations (meta's OAuth callback at Meta, the privacy and terms pages at Meta and TikTok), so this site keeps a page at each old path that sends the visitor to the same path on `creator-desk.github.io`, query and fragment kept. The registered privacy and terms pages (`youtube-cli/privacy` and `terms`, `tiktok-cli/privacy` and `terms`) are full copies of the real pages with a canonical link instead, because policy checkers at Meta, Google and TikTok read the page without running scripts. Copy them again when the real page changes. `404.html` does the same for any deeper path under those sites. `divoom-64-cli` is the exception: its design library is now https://briochepixels.com. Its old address has no page since 2026-12-20, so search engines see a 404 and drop it from results; `404.html` still sends a visitor there, query and fragment kept. `creator-portal` has no page here either since 2026-12-30: its phone page left `creator-desk.github.io`. Without JavaScript each page says where to go.

`make check` fails if one of the redirect pages stops forwarding the path, query and fragment, or loses its note for browsers without JavaScript. For the four policy copies it checks the opposite: each must have a `Privacy policy` or `Terms of use` heading, at least 150 words of text, a canonical link and a `<base href>` to creator-desk.github.io, and no redirect script.

## License

Copyright (C) 2026 Caleb Piekstra. Licensed under the GNU Affero General Public
License, version 3 only (AGPL-3.0-only); see [LICENSE](LICENSE).
