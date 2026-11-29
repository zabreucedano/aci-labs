# Pre-publication Gate

Every box checked before merge to `main`. One "no" means it does not ship.

## OPSEC and obligations

- [ ] Every factual claim traces to a public source cited in the report, or to my own lab work.
- [ ] Nothing is derived from, shaped by, or hints at an employer's incidents, telemetry, customers, vendors, or internal reports, including "sanitized" versions.
- [ ] Nothing is derived from classified or government work, including tradecraft, tool names, target sets, or unit-specific terminology.
- [ ] If any doubt exists on the item above, the draft has gone through the applicable prepublication review before release.
- [ ] Employer outside-activity / social media policy reviewed for this kind of publication (one-time check, revisit if policy changes).
- [ ] No victim is named unless already publicly disclosed by the victim or a government source.

## Analytic quality

- [ ] BLUF stands on its own.
- [ ] Every key judgment carries both likelihood and confidence.
- [ ] Sources graded; single-source claims flagged as such.
- [ ] At least one alternative hypothesis considered where attribution or intent is claimed.
- [ ] Intelligence gaps stated.

## Technical

- [ ] Sigma rules pass `sigma check`; KQL runs without syntax errors.
- [ ] IOCs defanged in prose; `iocs.csv` follows the column schema.
- [ ] ATT&CK IDs verified against the version listed in front matter.
- [ ] Links checked.

## Dissemination

- [ ] Merged to GitHub; README report table updated.
- [ ] Medium cross-post imported with canonical URL pointing to GitHub (see medium-crosspost.md).
- [ ] LinkedIn post: BLUF + one key judgment + link.
