# site

The landing page: a static Astro site.

```bash
npm ci
npm run dev        # http://localhost:4321
npm run build      # writes dist/
```

It shares its framework, palette, structure and class names with the sibling sites
(`dorado`, `katydid`, `loblolly`). `global.css` carries their palette value for value; if
theirs changes, change it here too.

## The numbers

`samples/` is a small program that encodes a generated tune as every format with
LibAVKit, reads each back, and writes the sizes and the waveform to `src/formats.json`.
Run it after changing the encoder or its defaults:

```bash
swift run --package-path site/samples samples site/src/formats.json    # from the top
```

A format your FFmpeg cannot write is listed without a size, and the page says why:
change that sentence if yours has it.

## Deploying

A push to `main` that touches `site/` deploys it to <https://libavkit.alleato.dev>:
`.github/workflows/deploy-site.yml` runs `salpa deploy`, as set up in the root
`salpa.yaml`. The host is `projects/libav-kit` in `nycjv321-infrastructure`.
