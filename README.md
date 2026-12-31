# raptacon.org

The site for **Raptacon Boosters**, the 501(c)(3) nonprofit behind FRC Team
3200 Raptacon: who the Boosters are, how to donate, pay or sponsor, and the
organization's legal details. The team's own site, its skill trees and the
members portal are on raptacon.com (repo `Raptacon/website`).

Astro, built to static files for Cloudflare Pages. Logos and fonts come from
the `brand-kit` submodule.

## Working on it

Node is pinned in `.tool-versions`. Clone with the submodule, then use the
Makefile:

```sh
git clone --recurse-submodules https://github.com/Raptacon/raptacon.org.git
make -C raptacon.org install
make -C raptacon.org dev     # http://localhost:4321
make -C raptacon.org ci      # everything CI runs; run it before every push
```

`make ci` needs gitleaks and zizmor (`brew install gitleaks zizmor`).

The legal name, status, EIN, address and mission live in one place,
`src/data/boosters.ts`, and appear on the home page and in every footer. They
must match the Articles of Incorporation and the IRS determination letter.

CI deploys it to Cloudflare Pages: see `docs/DEPLOYMENT.md`.
