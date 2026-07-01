---
name: Supabase new key format
description: Newer Supabase projects use sb_publishable_ prefix for anon keys, not the legacy eyJ JWT format.
---

Supabase anon/publishable keys come in two formats depending on project age:
- **Legacy**: JWT starting with `eyJ` (base64-encoded header)
- **New (2025+)**: starts with `sb_publishable_`

**Why:** Supabase rolled out a new key format for newer projects. The `@supabase/supabase-js` client accepts both.

**How to apply:** When validating the anon key format, check for BOTH prefixes. Do not warn if only `eyJ` check fails — also check `sb_publishable_`.
