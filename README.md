# Welcome to my EoY presentations!

## Development

Enter the dev environment with [devenv](https://devenv.sh/) (`direnv allow`, or `devenv shell`). This installs node, pnpm and the dependencies.

To start the slide show:

- `pnpm dev`
- visit http://localhost:3030

Edit the [slides.md](./slides.md) to see the changes.

Older presentations are moved to their own md file and built in sub paths for archival deployments.

To losslessly optimize images in `public/` (PNG and JPEG), run `optimize-images` inside the dev environment and commit the result.

Learn more about Slidev on [documentations](https://sli.dev/).
