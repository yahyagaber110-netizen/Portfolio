# Portfolio

## Why images break on deployment

This project currently tracks `assets/**` with Git LFS.
If your hosting provider serves repository files directly (without resolving LFS objects), image files are published as tiny text pointer files, not real JPG/PNG binaries.
That causes broken images in the browser.

## Check before deploying

Run this command in the repo root:

```bash
./scripts/check-lfs-pointers.sh
```

- If it reports pointer files, your deploy output will show broken images.
- If it reports no pointers, your assets are real image binaries.

## Update assets from CMD locally (Windows-friendly Git commands)

Use these commands in your local clone (the one connected to GitHub):

```bash
git pull
git lfs install
git lfs pull
git lfs ls-files
```

Then replace/add your files inside `assets/`, and commit:

```bash
git add assets
git commit -m "Update portfolio assets"
git push
```

## If hosting still shows broken images

Your host likely does not support serving Git LFS content from source.
In that case, remove LFS for web assets and store them as regular files:

```bash
git lfs untrack "assets/**"
# edit .gitattributes and remove the assets/** lfs rule
git add .gitattributes assets
git commit -m "Store assets as regular files for static hosting"
git push
```

After push, redeploy and hard-refresh your browser.
