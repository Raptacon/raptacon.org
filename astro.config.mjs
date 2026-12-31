// Static site: every page is prebuilt, with no scripts from anywhere else.
import { defineConfig } from "astro/config";

export default defineConfig({
  site: "https://raptacon.org",
  build: {
    // CSS as files, never inline <style>, so the Content-Security-Policy in
    // public/_headers allows styles from the site only.
    inlineStylesheets: "never",
  },
});
