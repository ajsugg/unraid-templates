# Install the Sugg catalog

1. Install Community Applications and User Scripts from Unraid if needed. Open the Unraid terminal and run `mkdir -p /boot/config/plugins/community.applications/private/Sugg`. Reserve this directory for synced files.
2. Open **Settings → User Scripts → Add New Script**. Name it **Sync Sugg Templates**.
3. Open [the sync script](../scripts/sync-templates.sh), copy the raw file contents, and paste them into **Edit Script**, replacing the default text. Save changes. This keeps a reviewed copy on your server. Future script changes require copying the script again.
4. Click **Run Script**. An empty catalog prints `Sugg catalog: 0 templates checked, 0 updated.` Once an app is released, reopen **Apps** and search for its name.
5. Choose **Daily** and click **Apply**. Run manually after a release if needed. The templates persist across reboots.

The script needs Bash, curl, sha256sum, cmp and PHP CLI with SimpleXML for nonempty catalogs. No GitHub token is required. On a validation or download failure, check the script log and retry. Files removed upstream remain on your server until you remove them manually. Local changes to matching filenames are overwritten on sync.

This workflow does not install or start containers. Review each app's settings before installation.
