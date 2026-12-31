# Cherryfields umbrel apps

Community app store for umbrelOS. Add this repo's URL under App Store → ⋯ → Community App Stores.

- `cherryfields-couchdb` — CouchDB 3.4 configured for Obsidian Self-hosted LiveSync.
- `cherryfields-dagu`: Dagu 2.19, cron jobs and scripts with a web UI (basic auth `admin` / umbrel app password).
- `cherryfields-metadata-remote`: Metadata Remote 1.2.0, web-based audio tag editor.
- `cherryfields-files-mcp`: filesystem MCP server over Streamable HTTP at `/mcp`, limited to folders mounted under `/data`; API key in `data/api-key`.
- `cherryfields-tailshare`: Tailshare, end-to-end encrypted share links; shareable folders come from the app's Storage settings. The manager binary is downloaded on start from the `tailshare-v<version>` GitHub release (checksum pinned in docker-compose.yml).
- `cherryfields-memoroute`: Memoroute (formerly Overland Tracks, app id `cherryfields-overland` until 2026-12-22), receiver and map for the Overland iOS location app; at https://memoroute.cherryfields.de (NPM host → `cherryfields-memoroute_web_1:8476`); endpoint `/api/overland?token=<app password>`, same password for the web login. Binary downloaded on start from the `overland-v<version>` GitHub release (checksum pinned). Map data in the custom folder `backup/docker/memoroute/maps` → `/maps`. Source: ~/overland-receiver on the MacBook Air.
- `cherryfields-canary`: Canary 1.0.0, sends a heartbeat (uptime, load, memory, disk) every 10 s to the status page at canary.cherryfields.de; token in `data/state/token`. Worker source: github.com/pinkfllwyd-cherryfields/canary.
- `cherryfields-tapedeck`: Tapedeck, web player for Navidrome with offline downloads. Static files only; binary downloaded on start from the `tapedeck-v<version>` GitHub release (checksum pinned).
