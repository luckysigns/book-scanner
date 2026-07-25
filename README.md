# Book Scanner

A single-file OCR web app — photos in, text and PDF out. No build step, no
dependencies: the whole app is `index.html`.

## Updating the live site

Save the new version of the app over `index.html`, then run:

```
./deploy.sh
```

(Or just tell Claude Code "deploy my update".)

That commits the change, pushes to GitHub, and Vercel auto-redeploys — no manual
uploading. The new version is live within a few seconds.

You can pass a note to use as the commit message:

```
./deploy.sh "better page-edge detection"
```

Without one it uses the current date and time.

## Notes

- `index.html` is the app itself. It's what Vercel serves at the root URL, so keep
  the filename as-is.
- This is a static site: no build command, no output directory, nothing to install.
