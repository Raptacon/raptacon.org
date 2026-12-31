# raptacon.org

Public repo: the Raptacon Boosters site (Astro, static, Cloudflare Pages).
raptacon.org is the Boosters - donors, sponsors, paying parents, the board.
The team, its students and the members portal are raptacon.com
(`Raptacon/website`); student photos and roles go there, not here.

## Rules

- Public repo: never commit real people's data (names, emails, phones, Student
  IDs, anything from the roster or forms) or secrets. The Boosters' legal
  details (name, EIN, registered address, mission) are public record and live
  only in `src/data/boosters.ts`.
- No logins and no outside connections: the Content-Security-Policy in
  `public/_headers` allows the site only. A new outside host needs an entry
  there and a code owner's review.
- `make ci` before every push. Every change goes through a branch and a pull
  request.
