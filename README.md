# BLOCKBOUND online

One container that serves the browser game and runs its match server on the same address.

## Put it on Render (free)

1. Create a new repository on GitHub and upload everything in this folder to its top level
   (Add file > Upload files; include the `site` folder).
2. On https://dashboard.render.com choose New > Blueprint and pick that repository.
   Render reads `render.yaml`. Confirm the plan says Free, then apply.
3. When the build finishes, open the service's `onrender.com` address. That is the game link.

To update: run `tools/build_online.sh` in the game project and upload this folder again.

## Free plan limits

- It sleeps after 15 minutes without players; the next visit takes about a minute to wake it.
- Render may restart it at any time, which ends matches in progress.
- `region` in `render.yaml` is `singapore`. Change it before the first deploy if your players
  are elsewhere (oregon, ohio, virginia, frankfurt); it cannot be changed later.
