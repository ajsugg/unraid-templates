# unraid-templates

A collection of custom Docker application templates, icons, and deployment configurations for Unraid Community Applications. Designed for native Unraid installation, configuration, and management.

[Install the Sugg catalog](docs/installation.md) · [Validation runs](https://github.com/ajsugg/unraid-templates/actions)

## Available applications

**Sugg-Catalog-Test** uses Docker’s hello-world image. Search for it in Apps after syncing. Installation is optional. The container prints a greeting and exits.

## Publishing a template

1. Add a Docker XML file under `templates/` using a simple filename such as `tilted-studio.xml`. Store optional artwork under `icons/`. Use public URLs for icons.
2. From the repository root, run `bash scripts/index.sh` and commit the resulting manifest with the XML.
3. Check the validation run and review the container image, mounts and permissions before installing.

Keep credentials, customer data and server-specific settings out of this public repository. The manifest verifies file consistency. Anyone who can change both the manifest and templates can change the catalog.

Syncing updates the installation catalog only. Manage running containers and image updates from Unraid's Docker tab.
