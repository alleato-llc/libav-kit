// @ts-check
import { defineConfig } from "astro/config";

// A static site: one page.
export default defineConfig({
  // Emit flat files (about.html, not about/index.html) so extensionless URLs
  // resolve cleanly on static hosts that append `.html`, as the siblings do.
  build: { format: "file" },
});
