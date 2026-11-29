---
title: "<Report title>"
report_id: ACI-YYYY-NN
date: 2026-11-29T03:27:24Z
date_published: YYYY-MM-DD
last_updated: YYYY-MM-DD
tlp: CLEAR
draft: true
type: actor-profile | sector-assessment | vuln-intel | campaign | tradecraft | emerging-threat | tooling | strategic
attack_version: v18
tags: []
author: Zachary Abreu Cedano (ACI Labs)
---

# <Report title>

**TLP:CLEAR** | Report ACI-YYYY-NN | Published YYYY-MM-DD

## Bottom Line Up Front

Three to five sentences. What happened or what matters, who is affected, and what defenders should do. A reader who stops here should still be able to act.

## Key Judgments

1. We assess with **[high/moderate/low] confidence** that ... (**[likely/very likely/...]**)
2. ...
3. ...

## Intelligence Requirement

The question this report answers, and who it is for (e.g. "Which TTPs should a mid-size financial services SOC prioritize to detect APT42 credential harvesting?").

## Background

Minimum context needed. Aliases and naming crosswalk across vendors if this is an actor profile.

## Analysis

### Timeline

| Date | Event | Source (grade) |
|------|-------|----------------|

### Diamond Model

| Adversary | Capability |
|-----------|------------|
| Infrastructure | Victim |

### TTPs (MITRE ATT&CK)

| Tactic | Technique | ID | Observed behavior | Source |
|--------|-----------|----|-------------------|--------|

### Alternative hypotheses

What else could explain the evidence, and why it was weighted lower.

## Detection and Hunting

Short description of each rule/query, with links to files in `./detections/`. Note data source, expected false positives, and Pyramid of Pain level.

## Indicators of Compromise

Defanged in prose. Full list in `./iocs/iocs.csv` (columns: `type,value,first_seen,last_seen,source,confidence,notes`). State the IOC shelf life.

## Recommendations

Prioritized, specific, and tied to the key judgments. Separate "this week" from "this quarter."

## Intelligence Gaps

What is unknown and what collection would close it.

## Sources

| # | Source | Date | Grade |
|---|--------|------|-------|

---
*Open-source analysis in a personal capacity. See [DISCLAIMER](../../DISCLAIMER.md).*
