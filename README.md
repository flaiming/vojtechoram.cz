# vojtechoram.cz

Personal website of Vojtech Oram. Built with [Astro](https://astro.build).

## Development

```sh
npm install
npm run dev
```

## Build

```sh
npm run build
npm run preview
```

## Deployment

`./deploy.sh` (from the Mac) deploys a clean tree that matches `origin/main`: the server pulls from GitHub, runs `npm ci`
and `npm run build`, then the script checks that the site responds. nginx config (`nginx/`) is not deployed by it.

## Nápady na další úpravy

- [ ] Předělat osobní web a inspirovat se například na https://adam.porybny.cz/.
  - Více popsat své AI dovednosti: s čím umím pomoci, jaké nástroje používám a jak AI zapojuji do práce.
  - Doplnit konkrétní ukázky AI projektů, automatizací a jejich přínosů.
