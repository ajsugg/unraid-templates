# unraid-templates

A collection of custom Docker application templates, icons, and deployment configurations for Unraid Community Applications. Designed for native Unraid installation, configuration, and management.

[Install the Sugg catalog](docs/installation.md) · [Validation runs](https://github.com/ajsugg/unraid-templates/actions)

## Available applications

**Tilted-Studio** · Private dashboard preview. Authenticate to GHCR on Unraid before installing. Use on a trusted LAN only. Default port 8787.

**Tilted-Studio-Proofs** · Separate customer proof page for Tilted Studio. Create its network and data folder first. [Installation instructions](docs/tilted-studio-proofs.md).

**mcp-server** and **mcp-tunnel-client** · Private modular MCP gateway and OpenAI outbound-only tunnel companion. [Installation instructions](docs/mcp-server.md).

## Publishing a template

1. Add a Docker XML file under `templates/` using a simple filename such as `tilted-studio.xml`. Store optional artwork under `icons/`. Use public URLs for icons.
2. From the repository root, run `bash scripts/index.sh` and commit the resulting manifest with the XML.
3. Check the validation run and review the container image, mounts and permissions before installing.

Keep credentials, customer data and server-specific settings out of this public repository. The manifest verifies file consistency. Anyone who can change both the manifest and templates can change the catalog.

Syncing updates the installation catalog only. Manage running containers and image updates from Unraid's Docker tab.
