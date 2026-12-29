---
name: verify
description: Use when a change needs verification or a completion claim needs fresh evidence.
---

Verify the requested scope or the current changes. Do not fix failures unless asked.

1. Derive required checks from acceptance criteria, repo instructions, CI and build files. Identify a check that exercises the changed behavior directly.
2. After the last edit, run the focused check, documented build, lint and required test suites. Include integration or end-to-end checks where applicable. Respect scope and permission limits.
3. Report exact commands, exit status and decisive evidence. Distinguish **passed**, **failed** and **unverified**. A required check that was skipped, blocked or never run is unverified. Explain flaky retries; never hide the first failure.
4. Claim success only for the scope actually verified. A green unit suite alone does not establish end-to-end behavior.
