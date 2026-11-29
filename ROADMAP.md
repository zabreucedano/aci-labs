# Publishing Roadmap: 10 Reports, Nov 2026 to May 2027

**Window:** Mon 2026-11-23 to Fri 2027-05-21 (26 weeks)
**Cadence:** one report every ~2.5 weeks, with two buffer weeks at the end
**Budget:** plan on 15-20 hours per report (research, writing, detection, review, cross-post)
**Rule:** a report does not count until it is merged to `main`, passes the pre-publication gate, and is cross-posted to Medium.

## Mix by design

Hiring teams at vendors want to see range: strategic writing, actor tracking, technical depth, and defender output. Ten actor profiles would show one skill ten times.

| Type | Count |
|------|-------|
| Threat actor profiles | 3 |
| Sector / strategic assessments | 2 |
| Vulnerability / exploitation intel | 1 |
| Campaign / TTP analysis | 1 |
| Tradecraft / methodology | 1 |
| Emerging threat (AI misuse) | 1 |
| Tooling write-up (Python) | 1 |

## Schedule

| # | Ship by | Report | Type | Defender deliverable | Status |
|---|---------|--------|------|---------------------|--------|
| 01 | 2026-12-04 | APT42 / Charming Kitten threat actor profile (convert existing Word report to Markdown, refresh sources) | Actor profile | Sigma rule(s) for credential-phishing and persistence TTPs | Drafted |
| 02 | 2026-12-18 | Real estate, title, and mortgage sector threat landscape: BEC, wire fraud, and closing-funds diversion (public sources only: FBI IC3, FinCEN, vendor reports) | Sector assessment | Hunt queries for mailbox-rule abuse and inbox forwarding | Not started |
| 03 | 2027-01-08 | Exploited-in-the-wild vulnerability assessment: pick a recent CISA KEV edge-device CVE; exploitation timeline, actor use, exposure method | Vuln intel | KQL + Sigma for post-exploitation behavior | Not started |
| 04 | 2027-01-22 | Scattered Spider threat actor profile: help-desk social engineering and identity attacks against financial services | Actor profile | Entra ID / Okta sign-in anomaly queries | Not started |
| 05 | 2027-02-05 | Tooling: Python CTI script (e.g. RSS/advisory ingest that extracts IOCs and maps text to ATT&CK techniques) plus write-up | Tooling | Working script in `tools/` with README and sample output | Not started |
| 06 | 2027-02-26 | RMM tool abuse in intrusions (ScreenConnect, AnyDesk, etc.): TTP analysis across public incident reporting | Campaign / TTP | Sigma for unsanctioned RMM installs; allowlist approach | Not started |
| 07 | 2027-03-12 | Open-source image geolocation for threat intelligence: a worked, reproducible walkthrough on public material | Tradecraft | Methodology checklist | Not started |
| 08 | 2027-03-26 | DPRK remote IT worker schemes: tradecraft, hiring-pipeline red flags, and indictment-based analysis | Actor profile | HR/IT detection checklist + identity/VPN anomaly queries | Not started |
| 09 | 2027-04-16 | Threat actor use of AI and LLMs: assessment built from published vendor and AI-lab threat reports | Emerging threat | Defender recommendations matrix | Not started |
| 10 | 2027-05-07 | Financial services threat outlook, H2 2027: forward-looking strategic assessment using ICD 203 estimative language | Strategic | Key judgments + indicators to watch | Not started |
| -- | 2027-05-21 | Buffer: slips, holidays, on-call weeks, CISSP crunch | | | |

## OPSEC flags per report

- **02, 06:** Public sources only. Do not draw on, hint at, or "sanitize" any employer incident, telemetry, or internal assessment. If a detail can only be known from work, cut it.
- **07:** Unclassified, publicly documented techniques only. No government-specific tools, workflows, or terminology from F3EA or NSA training.
- **All:** Run [templates/prepublication-gate.md](templates/prepublication-gate.md) before merge.

## Bonus (does not count toward the 10)

- Curated academic papers in `archive/academic/`, only those that clear the bar in that folder's README.

## Per-report workflow (2.5-week sprint)

| Days | Work |
|------|------|
| 1-2 | Write the intelligence requirement and key questions; collect sources; grade them |
| 3-7 | Analysis: ATT&CK mapping, Diamond Model, timeline, competing hypotheses |
| 8-11 | Draft report from template; build detection content |
| 12-13 | Validate detections (sigma-cli / lab logs); self-review against gate |
| 14 | Merge to GitHub; cross-post to Medium with canonical link; post to LinkedIn |
| 15-17 | Slack: feedback, corrections, start next requirement |
