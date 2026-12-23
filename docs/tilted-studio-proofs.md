# Install Tilted-Studio-Proofs

This container shows customers their proofs. Studio stays private. You need Studio 2.9.0 or newer, and Unraid must already be signed in to GHCR.

1. In **Settings → Docker**, check that **Preserve user defined networks** is **Yes** (Advanced View). To change it you must stop Docker, which briefly stops every container.
2. In the Unraid terminal, create the network and data folder. Change the folder path here and in the template if yours differs.

   ```
   docker network create proofs-private
   mkdir -p /mnt/ssd_pool/docker/appdata/tilted-studio-proofs
   chown 99:100 /mnt/ssd_pool/docker/appdata/tilted-studio-proofs
   chmod 700 /mnt/ssd_pool/docker/appdata/tilted-studio-proofs
   ```

3. Run **Sync Sugg Templates**, then open **Apps** and search for **Tilted-Studio-Proofs**.
4. In Studio, open **Customer proofs → Proof page setup** and create the secret. Paste it into the template.
5. Enter the public host name, then install.
6. In Studio, enter `http://UNRAID-IP:8091` as the private address and your `https://` address as the public one. Save, then choose **Test connection**.
7. Put your `cloudflared` container on `proofs-private`. Send the public host name to `http://Tilted-Studio-Proofs:8090`.
8. Switch the proof page on in Studio. Test one proof from a phone on cellular data before sending a customer link.

Docker's separation does not stop this container from opening connections to your LAN. The code never does, but a hacked container could try. If your router can filter by address, give the container its own address and block it from starting connections to your LAN, including Studio. Allow replies to Studio's connections.

Never forward port 8091, add it to a tunnel, or put Studio itself on the tunnel.

If **Test connection** fails and Studio has its own LAN address, turn on **Host access to custom networks** in Docker settings. If the container stops right away, check its log. The usual causes are a missing secret or host name, or a data folder not owned by 99:100.
