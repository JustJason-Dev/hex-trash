# hex-trash v1.0.0
By JustJason Designs

**Version 1.0.0 — Initial public release.**

Requires ox_inventory (and its usual ox_lib dependency). Uses a shared temporary stash, created on first authorized use. No physical location or persistent stash database record. Items are lost on full server restart, ox_inventory restart, or hex-trash restart. Authorized admins can retrieve items before then. Temporary inventories may also be cleaned up by the installed inventory version after inactivity; test this on your server.

## Installation
Place hex-trash in resources and add to server.cfg after ox_inventory:

```cfg
ensure hex-trash
add_ace group.admin hextrash.use allow
add_ace group.god hextrash.use allow
```

Use /admintrash. Grant the permission to any additional trusted groups explicitly. Configure slots, weight (grams), command and permission in config.lua.

## Testing
On a staging server, verify an admin can deposit and retrieve a test item, a second admin sees it, an ordinary player cannot open or move items into/out of the stash (including direct inventory requests), and a full restart empties the stash. Initial in-game functionality has been confirmed by the server administrator. Repeat these checks on your own installation. It targets standard ox_inventory server exports and hooks; forks may differ. Other trusted server resources can bypass normal inventory access controls.

## Release notes — v1.0.0
- Initial release of hex-trash.
- Shared, temporary, admin-only disposal storage via `/admintrash`.
- Server-side ACE access controls and configurable storage capacity.
- No physical location or persistent storage required.
