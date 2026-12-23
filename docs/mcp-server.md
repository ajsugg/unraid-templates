# Install MCP Server in Unraid

Use the existing Sync Sugg Templates User Scripts job, then reopen Apps and select Private / Sugg. Install **mcp-server** and **mcp-tunnel-client**; these are separate containers on one dedicated Docker bridge. They do not publish host ports.

Before installation, from Unraid's terminal, create the network if it doesn't already exist:

```sh
docker network inspect mcp-private >/dev/null 2>&1 || docker network create mcp-private
mkdir -p /mnt/ssd_pool/docker/appdata/mcp-server
chown 10001:10001 /mnt/ssd_pool/docker/appdata/mcp-server
chmod 700 /mnt/ssd_pool/docker/appdata/mcp-server
```

If your appdata storage location differs, adjust the path in both terminal commands and template. Keep the directory private because it will contain API credentials. Authenticate to GHCR with access to the private image if not already signed in.

Install mcp-server first, selecting the **mcp-private** custom network if Unraid does not select it automatically. Preserve the name mcp-server. Then authorize Pinterest locally:

```sh
docker exec -it mcp-server python -m connectors.pinterest authorize --write
```

Register the exact callback URI in Pinterest Developer settings and enter credentials only in the interactive terminal. For ads-only, request user_accounts:read,boards:read,pins:read,ads:read,ads:write. The app has no public HTTP listener; the OAuth flow accepts the browser's redirected URL pasted locally even if the loopback page fails to load.

Create a Secure MCP Tunnel in OpenAI Platform for the intended ChatGPT workspace. Install mcp-tunnel-client on the same custom network and fill in the tunnel ID and restricted runtime key in Unraid, leaving its MCP endpoint set to http://mcp-server:8765/mcp. Docker administrators can see container environment variables; never include keys in public templates, screenshots, Git, or chat.

Both containers need outbound HTTPS; **no inbound port forwarding is needed**. Check logs and tunnel readiness before adding a custom MCP server plugin in ChatGPT with the Tunnel connection. Keep the tunnel private. Confirm that the initial read-only call lists the expected Pinterest account. Draft/paused ad creation requires explicit user approval; ads cannot be activated by the connector.

Use the Docker tab for image updates. Do not expose the unauthenticated MCP gateway on the LAN or WAN. For details see https://github.com/ajsugg/mcp-server (private) and the official OpenAI Secure MCP Tunnel documentation at https://developers.openai.com/api/docs/guides/secure-mcp-tunnels.
