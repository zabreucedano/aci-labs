---
title: "Methodology"
---

# Methodology

## Intelligence lifecycle

Each report moves through: **Requirement > Collection > Processing > Analysis > Production > Dissemination > Feedback.** Every report opens with the intelligence requirement it answers. If there is no requirement, there is no report.

## Estimative language (ICD 203 style)

| Term | Approximate likelihood |
|------|------------------------|
| Almost no chance / remote | 1-5% |
| Very unlikely / highly improbable | 5-20% |
| Unlikely / improbable | 20-45% |
| Roughly even chance | 45-55% |
| Likely / probable | 55-80% |
| Very likely / highly probable | 80-95% |
| Almost certainly / nearly certain | 95-99% |

Likelihood and confidence are kept separate.

| Confidence | Meaning |
|-----------|---------|
| **High** | Multiple independent, reliable sources; judgment is well corroborated |
| **Moderate** | Credible sources but limited corroboration, or plausible alternatives exist |
| **Low** | Fragmentary, single-source, or questionable sourcing; judgment is tentative |

## Source grading (Admiralty Code)

Reliability: **A** Completely reliable / **B** Usually reliable / **C** Fairly reliable / **D** Not usually reliable / **E** Unreliable / **F** Cannot be judged

Credibility: **1** Confirmed / **2** Probably true / **3** Possibly true / **4** Doubtful / **5** Improbable / **6** Cannot be judged

Example: a CISA advisory corroborated by two vendor reports might be graded **A1**; a single unattributed forum post **F3**.

## Frameworks

- **MITRE ATT&CK** (Enterprise, current version noted per report) for TTP mapping. Navigator layers included where useful.
- **Diamond Model** (Adversary, Capability, Infrastructure, Victim) for intrusion and campaign analysis.
- **Analysis of Competing Hypotheses** for attribution and contested judgments.
- **Pyramid of Pain** to prioritize which indicators are worth hunting.

## Detection standards

- Sigma rules validated with `sigma-cli` before commit; include ATT&CK tags, false-positive notes, and a test case or sample log.
- KQL queries note the target table (Microsoft Sentinel / Defender XDR) and expected noise level.
