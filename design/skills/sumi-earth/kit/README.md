# Sumi Earth · portable UI

Open `index.html` in a browser. Its sample bird journal switches themes, validates entries and updates a local chart. Reload to reset the weekly totals.

To integrate, copy the kit directory. Reference `sumi.css` and load `sumi.js` as a deferred classic script. Use `fn-root` on a single container. Set `data-theme` on the html element to `light` or `dark`. Keep tokens.css beside sumi.css and keep the fonts directory intact. No package manager, remote CDN or framework is required.

The script exposes `window.FieldNotes` and `window.brushReady`. Await the latter before making screenshots. The SVG API includes `icon`, `lines`, `columns`, `hbars`, `stacked`, `heatmap`, `sparkline`, `steps` and `track`. The script embeds one local brush image and creates object URLs for masks. If a host has a strict Content Security Policy, review its handling of data and blob images and local fonts. Use trusted values for SVG generation. Attach product-specific behaviour and state in the host application.

See the parent DESIGN.md for design decisions. Use tokens.json for a framework port. Preserve all font copyright and licence notices. Caveat and Yuji Boku are display subsets. The reference art and brush impressions were AI-generated for the project.
