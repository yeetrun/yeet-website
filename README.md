# Yeet Docs Website

This repository contains the documentation website for **yeet** and **catch**.

## Local Development

### Tooling (recommended: mise)

```bash
mise install
```

### Run the dev server

```bash
npm ci
npm run dev
```

Then open `http://localhost:3000` in your browser.

## Content

- Edit the [manual in yeet-os](https://github.com/yeetrun/yeet-os/tree/main/yeet/website/docs). The entire `docs/` directory mirrors the latest stable release. Make corrections upstream so the next sync keeps them.
- The release publisher triggers [Sync release docs](https://github.com/yeetrun/yeet-website/actions/workflows/sync-release-docs.yml). It also runs every two hours to catch missed releases. It checks the tag, version and changelog, commits changed docs to main, and verifies the new heading on the [public changelog](https://yeetrun.com/docs/changelog). Cloudflare Workers Builds deploys changes to main.
- To retry, run `gh workflow run sync-release-docs.yml --repo yeetrun/yeet-website --ref main`. If the manual already matches, the workflow only verifies the site. Check the Cloudflare build if deployment failed.
- `docs/nav.json` defines navigation.
- Site pages are in `src/pages/`.
- Use `STYLEGUIDE.md` for public docs writing and information architecture.

## Build

```bash
npm run build
npm start
```
