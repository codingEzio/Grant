## ADR-001 | 2026-12-29 | Manage grant through Z-Platform

Only build the desktop candidate with the configured identities. Leave
system authorization, plug-ins and sudo policy to their separately
reviewed setup.

Keep app.toml as the primary declaration. Run just test for the local
checks and zp doctor grant before delivery. Clean preserves generated
platform files in a dated backup.
