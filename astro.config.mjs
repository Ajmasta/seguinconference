// @ts-check
import { defineConfig } from 'astro/config';

// Set SITE_URL to the live address (e.g. https://scpec.ca) when you deploy,
// so Open Graph images and canonical links use the right domain.
export default defineConfig({
  // GitHub Pages reports the origin as http:// for custom domains; always publish https links
  // so Facebook/X previews and shared links never point at the insecure address.
  site: (process.env.SITE_URL || 'https://seguincpec.ca').replace(/^http:\/\//, 'https://'),
  // For GitHub Pages without a custom domain, also set BASE_PATH=/repo-name
  base: process.env.BASE_PATH || '/',
  trailingSlash: 'ignore',
  build: { format: 'directory' },
  devToolbar: { enabled: false },
});
