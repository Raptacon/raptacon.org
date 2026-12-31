# Deployment

raptacon.org is a static site on Cloudflare Pages (project `raptacon-org`).
CI deploys it; nothing deploys from a laptop.

- **Pull request:** the checks and a build run with no secrets. A pull
  request from a branch in this repo then waits for a mentor to approve the
  `preview` environment, and deploys to `<branch>.raptacon-org.pages.dev`.
  The pull request links it ("View deployment").
- **Merge to main:** the same checks and build, then a production deploy.
- **The token is an environment secret, not a repository secret.** Only the
  deploy job can read it, and it runs main's code, never the branch's.
- **Before approving a preview,** check the pull request's Files tab: a change
  under `.github/` can change what the deploy job runs.

## One-time setup

1. **Pages project:** Cloudflare dashboard, Workers & Pages, Create, Pages,
   "Upload assets" (direct upload, no Git connection). Name it `raptacon-org`;
   its production branch is `main`. The first deploy from CI fills it.
2. **API token:** a custom token with Account, Cloudflare Pages, Edit, for the
   one account. The token `Raptacon/website` uses works too (same account).
3. **GitHub environments:** Settings, Environments: `preview` (Chris as
   required reviewer) and `production` (deployment branch `main` only).
4. **Secrets and variables**, from your own terminal (it prompts for values):

```bash
gh secret set CLOUDFLARE_API_TOKEN -R Raptacon/raptacon.org --env preview
gh secret set CLOUDFLARE_API_TOKEN -R Raptacon/raptacon.org --env production
gh variable set CLOUDFLARE_ACCOUNT_ID -R Raptacon/raptacon.org
```

5. **Custom domain:** once raptacon.org's DNS is on Cloudflare, the Pages
   project's Custom domains tab: add `raptacon.org` and `www.raptacon.org`.
