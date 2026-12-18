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


## Release notes — v1.0.0
- Initial release of hex-trash.
- Shared, temporary, admin-only disposal storage via `/admintrash`.
- Server-side ACE access controls and configurable storage capacity.
- No physical location or persistent storage required.
