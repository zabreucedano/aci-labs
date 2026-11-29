# ACI Labs | Abreu Cedano Intelligence Labs

Open-source cyber threat intelligence reporting, detection content, and analyst tooling by **Zachary Abreu Cedano** (ACI Labs).

Former U.S. Navy Cryptologic Technician (Interpretive/Intelligence) with CTI operations experience supporting national-level missions, now a Senior SOC Analyst in the financial services sector. This repository is the public, unclassified body of work: every finding here is built from open sources and is reproducible.

> **TLP:CLEAR** unless a document states otherwise. See [DISCLAIMER.md](DISCLAIMER.md).

---

## Reports

| # | Date | Title | Type | Detections | Medium |
|---|------|-------|------|------------|--------|
| 01 | 2026-12 | [APT42 / Charming Kitten: Threat Actor Profile](content/reports/aci-2026-01-apt42/) | Actor profile | Sigma | _pending_ |

Full publishing plan: [ROADMAP.md](ROADMAP.md)

## Repository layout

```
content/reports/   One folder per report: index.md, iocs/, detections/
content/           Site pages (about, methodology)
archetypes/        Report template used by `hugo new`
detections/        Standalone Sigma and KQL content, indexed by ATT&CK technique
tools/             Python utilities for collection, enrichment, and analysis
templates/         Pre-publication gate and Medium cross-post checklist
archive/           Curated academic work (clearly dated, not current assessments)
setup.sh           One-time setup: installs Hugo and the PaperMod theme
preview.sh         Live preview of the site
```

## Quick start

```bash
bash setup.sh     # once per machine or Codespace
bash preview.sh   # live preview, drafts included
hugo new content reports/aci-YYYY-NN-short-name/index.md   # new report from the template
```

## How I write

- Estimative language and confidence levels follow ICD 203 conventions. See [methodology](content/methodology.md).
- Source reliability is graded (Admiralty Code) and every claim is cited.
- Adversary behavior is mapped to MITRE ATT&CK; intrusion activity is framed with the Diamond Model.
- Every report ships with something defenders can use: detections, hunt queries, or IOCs.

## Licensing

- Written reports and analysis: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
- Code and detection content: MIT. See [LICENSE](LICENSE).

## Contact

- Medium: `https://medium.com/@<handle>`
- LinkedIn: `https://linkedin.com/in/zacharyabreucedano`
- Consulting and collaboration: `zachary.abreucedano@gmail.com`
