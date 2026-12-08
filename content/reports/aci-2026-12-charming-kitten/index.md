---
title: "ACI-2026-12: Charming Kitten (APT42 / APT35) Threat Actor Profile"
date: 2026-12-07
lastmod: 2026-12-08
draft: false
report_id: ACI-2026-12
tlp: CLEAR
attack_version: Enterprise v20
summary: "Charming Kitten is an Iranian state-sponsored espionage group that targets people, not just systems. Its primary weapon is trust, built through fake personas over weeks or months before any technical attack."
tags: ["APT42", "APT35", "Charming Kitten", "TA453", "Mint Sandstorm", "Iran", "TAMECAT", "NICECURL", "threat actor profile"]
ShowToc: true
TocOpen: false
---

| Field | Detail |
|---|---|
| **Threat Level** | **HIGH for the sectors in Section 4: active state-sponsored espionage actor with documented 2026 operations** |
| **Sponsoring Nation** | Islamic Republic of Iran’s IRGC; APT42 assessed to the IRGC-IO |
| **Active Since** | Documented since 2014 (APT35/Magic Hound, MITRE) and 2015 (APT42, Mandiant); possibly since 2011 (Newscaster) |
| **Primary Goal** | Espionage, credential theft, intelligence gathering, and influence operations in support of Iranian national security objectives |
| **Report Date** | December 7, 2026 |

**Report ID: ACI-2026-12 \| TLP:CLEAR \| MITRE ATT&CK Enterprise v20**

> **Bottom Line Up Front (BLUF)**
>
> Charming Kitten is an Iranian state-sponsored espionage group that targets people, not just systems. If you work in industries such as government, defense, policy, journalism, or advocacy touching on Iranian affairs, you are a very plausible target. The group's primary weapon is trust, built through fake personas over weeks, or even months, before any technical attack occurs. Activity has continued since the 2026 US-Iran conflict began.

## 1. Executive Summary

Charming Kitten is an umbrella name for several overlapping Iranian cyber espionage groups attributed to the IRGC. The operators have been active for over a decade, targeting journalists, government officials, academics, activists, and policy experts throughout the US, Europe, and the Middle East.

Vendors split this up in various ways, but only two really matter. APT42 is the human-oriented one and is assessed to be working for the IRGC Intelligence Organization. It's the group that runs the long-term social engineering campaigns, acting as journalists, academics, event organizers, and researchers from think tanks to gather credentials and conduct quiet email, cloud storage, and personal communications surveillance. APT35 is the network-focused group that runs espionage campaigns against government, defense, and energy organizations via phishing, vulnerability exploitation, and custom malware. They share tradecraft, infrastructure, and names in public reporting, so it's one ecosystem with two playbooks: one is the human one, and the other is the network one.

What's so dangerous about this whole exercise is the patience involved. Over the course of these operations, APT42 operators can spend weeks or months building up fake profiles and relationships before they even attempt any actual theft. By the time the victim realizes something is amiss, their accounts and communications will already have been compromised. From a technical intrusion perspective, APT35 adds the more traditional network intrusion threat on top of the people threat. That means organizations must watch for both the people threat and the network threat.

Since the US launched Operation Epic Fury on 28FEB2026 (in conjunction with Israeli strikes on Iran), public reporting has shown the IRGC-linked cyber actors continuing their activity against senior government officials, defense personnel, policy experts, and their families and loved ones across the West. The most recent example is APT42’s SpearSpecter campaign. The latest public reporting (AUG2026) shows them moving to AI-assisted target research and a hardened version of their TAMECAT backdoor. The targeting has extended beyond officials to include their family and loved ones. This is an active threat with active campaigns.

## 2. Who is Charming Kitten?

### 2.1 The Organization Behind the Group

Charming Kitten is an umbrella term for a set of Iranian state-sponsored APTs. There's a general agreement that both APT35 and APT42 are linked to the IRGC. Mandiant has moderate (2022) confidence that APT42 is specifically an IRGC-IO operation. The IRGC is Iran's most powerful military/intelligence body, and the IRGC-IO is its dedicated intelligence arm, tasked with monitoring foreign threats to the Islamic Republic and dealing with internal dissent. To put it another way, if the IRGC-IO is the intelligence arm, then Charming Kitten is one of its cyber operations units.

This is not a group of criminal hackers or hacktivists motivated by money or a cause. They are being tasked by the Iranian government, and their targets are those which might in some way impact, expose, or oppose the regime (i.e. people, nations, or organizations). That said, affiliated subgroups have run ransomware for profit and have also operated as fake hacktivists (see 3.3.2).

### 2.2 The Name Problem: SO. MANY. ALIASES.

Charming Kitten is known by a number of different names depending on which security company you're looking at. That's pretty typical in the threat intel world, really. Different researchers and groups track the same threat independently and give it a different name. All of the following refer to the same Charming Kitten activity:

| Name | Vendor | Cluster | Notes |
|---|---|---|---|
| **Charming Kitten** | CrowdStrike | Umbrella Term | Umbrella term |
| **APT35** | Mandiant / Google Cloud | APT35 | Usually lumped under Charming Kitten or separately as Magic Hound/TA453. Still tracked separately by Mandiant and MITRE (G0059) |
| **APT42 (G1044)** | Mandiant / Google Cloud / MITRE ATT&CK | APT42 | Current primary designation for IRGC-IO cluster |
| **Mint Sandstorm / Phosphorus** | Microsoft | Both | Microsoft's designation for same activity cluster with sub-groups |
| **TA453** | Proofpoint | Both | Used primarily in email threat reporting context, can also refer to APT35 activity |
| **Magic Hound (G0059)** | MITRE ATT&CK | APT35 | Mostly in reference to APT35 |
| **CALANQUE** | Google Threat Analysis Group | APT42 | Google TAG internal designation |

The chart above is by no means a complete list of all the names that Charming Kitten has been known by (its subgroups and all of its known aliases). These are the aliases that we found most pertinent to the reporting and the ones that were most commonly used across the platforms. For the purposes of this report we'll use the name Charming Kitten to refer to the totality of the IRGC-IO cyber espionage activity, with APT42 and APT35 used where it's necessary to distinguish between the sub-clusters for technical accuracy.

### 2.3 Historical Timeline

Charming Kitten didn't just show up one day as a full-fledged threat. It was a group that evolved over a period of well over 10 years, starting out as fairly basic social media impersonation and gradually maturing into a fairly sophisticated cyber espionage group with its own bespoke tools and AI-enhanced capabilities.

| Period | Event |
|---|---|
| **2011–14** | Early operations later associated with Charming Kitten by Microsoft: "Newscaster" used fake social media personas to target US military and government personnel and was publicly exposed in 2014; "Parastoo" claimed a breach of an IAEA server (2012). MITRE describes the Newscaster link as a potential relationship. |
| **2015-2022** | Mandiant later documents more than 30 confirmed APT42 operations since early 2015 (credential harvesting, surveillance, and malware), mostly against opponents of the Iranian regime. Operations were also seen expanding beyond just government personnel to NGOs, legal firms, academics, and journalists across the US and Europe. |
| 2017 | A hacker indicted for the HBO breach was linked to Charming Kitten with MEDIUM confidence by the Israeli cybersecurity firm, ClearSky. |
| 2022 | Mandiant formally publishes the APT42 designation with moderate confidence, providing the first dedicated public attribution to IRGC-IO. Google TAG documents a new email-harvesting tool targeting Gmail, Yahoo, and Microsoft accounts. |
| 2023 | Microsoft reports a Mint Sandstorm subgroup rapidly weaponizing newly disclosed (N-day) vulnerabilities to target critical infrastructure, including seaports, energy companies, and transit systems. |
| 2024 | Mandiant publishes analysis of APT42's NICECURL and TAMECAT backdoors. APT42 targets staff of both US presidential campaigns; the Trump campaign is breached, and in September the DOJ indicts three IRGC-affiliated individuals for the operation. |
| **Late 2025** | Internal documents leaked publicly (OCT2025), revealing organizational structure, internal processes, and Middle East targeting. DomainTools attributes the material to APT35, an example of the naming overlap described in 2.2. |
| **2025–26** | Israel's National Digital Agency exposes SpearSpecter, targeting senior defense and government officials and, in some cases, their family members. Proofpoint reports UNK_SmudgedSerpent targeting US academics and Iran policy experts; researchers assess it may overlap with APT42 but have not attributed it definitively. |
| **FEB-AUG2026** | After US-led Operation Epic Fury begins (28FEB2026, alongside Israeli strikes), Charming Kitten continues operations: Proofpoint observes credential phishing against a US think tank (MAR2026), and SpearSpecter adds AI-assisted target research and a hardened TAMECAT backdoor (JUL-AUG2026). No newer public reporting as of 7DEC2026. |

## 3. How They Operate: Tactics and Techniques

### 3.1 The Patience Play: A Plain-Language Explanation

Most people imagine hackers as burglars in the traditional sense, finding a weak lock and forcing it open. Charming Kitten is far more insidious. They're the ones who just walk up to the door, say "Hi, I'm a neighbor," spend weeks building a relationship with you, and then wait for you to hand them the keys.

This approach, called social engineering, is the group's defining characteristic. Before any technical attack occurs, Charming Kitten operators will:

- Create a convincing fake persona (usually one of a journalist, academic, think tank researcher, or event organizer).

- Make initial contact via email, LinkedIn, WhatsApp, or social media with some plausible and rather nice excuse.

- Engage in genuine, substantive conversation over days, weeks, or even months to build credibility.

- Only then introduce a malicious link, document, or fake login page… at a moment when the target's guard is lowest.

The key point is that by the time the attack occurs, the victim is often going to trust the person they're talking to. The security warning is going to be ignored. The macro is going to be enabled. The password is going to be entered on the fake site because up until that point everything has just looked legitimate.

### 3.2. The Charming Kitten Attack Chain

The two clusters achieve their objectives in quite different ways: APT42 is a people based threat (it works through trust), APT35 is a network based threat (it works through exploitation). You need different controls for each.

### 3.2.1 The APT42 Attack Chain: Step-by-Step

Once APT42 has established that initial level of trust it proceeds in a very predictable manner towards its end goal. Understanding that sequence is absolutely vital for the defender and for knowing when you might be in the firing line.

| Step | Phase | What happens |
|---|---|---|
| 1 | **Reconnaissance** | Operators research high-value targets: publications, affiliations, social media, professional networks, and, as of 2026, family members. SpearSpecter reporting shows AI-assisted research. |
| 2 | **Persona Creation and Infrastructure** | Operators build fake personas on LinkedIn, email, and WhatsApp, impersonate real journalists, researchers, and organizations, register look-alike domains, and sometimes take over real people's accounts. |
| 3 | **Initial Contact** | Outreach with a believable pretext: interview requests, conference or podcast invitations, academic collaboration, requests for comment. |
| 4 | **Trust Building** | Genuine conversation, sometimes for weeks, often across more than one persona or platform. Typically no malicious content at this stage. |
| 5 | **Lure Delivery** | A link to a fake login page (Google, Microsoft, Yahoo); a macro document (TAMECAT, 2024); an LNK file (NICECURL); or, in SpearSpecter (2025–26), a WhatsApp link that opens a WebDAV share showing a fake PDF that is actually an LNK file loading TAMECAT. Lures are often hosted on legitimate services such as DocSend or Google Sites. |
| 6 | **Credential Harvest, MFA Theft, or Malware** | Phishing kits capture passwords and MFA codes; operators check in advance which second factor the target uses. Malicious files install NICECURL or TAMECAT. |
| 7 | **Account Access and Collection** | Stolen credentials open personal and corporate email and cloud accounts (Gmail, M365, Google Workspace). Data is taken with the platform's own features, leaving a small footprint. |
| 8 | **Onward Targeting and Surveillance** | Breached accounts are used to phish the victim's contacts, who are more likely to trust a message from a known colleague. Each compromise can open the door to the next target. Mobile malware may also track location and collect calls and messages. |

### 3.2.2 The APT35 Attack Chain: Step-by-Step

APT35's chain is essentially a straight network intrusion rather than the sign of a relationship operation. The public reporting on this side is a bit older and less consistent. Microsoft refer to the activity below as the 'Mint Sandstorm' subgroup and other vendors group it in various ways so it's a composite. The most recent technical reporting on this is from 2023 (Microsoft) and October 2025 (leaked internal docs from DomainTools).

| Step | Phase | What happens |
|---|---|---|
| 1 | **Reconnaissance** | Scans internet-facing systems at target organizations. Microsoft observed one subgroup move from reconnaissance (late 2021) to direct targeting of US seaports, energy companies, transit systems, and a major utility (by mid-2022). |
| 2 | **Initial Access** | Exploits known vulnerabilities in public-facing applications, increasingly within days of public proof-of-concept code. Also runs targeted phishing. |
| 3 | **Persistence and C2** | Deploys custom implants (Microsoft names Soldier and Drokbk). |
| 4 | **Collection** | Accesses mailboxes and sensitive data; leaked internal documents describe Exchange attack chains. |
| 5 | **Exfiltration** | Takes data out to attacker infrastructure. This then gets recycled for further intelligence use, targeting and reconnaissance. |

### 3.3 Technical Toolset

Tooling varies by cluster. APT42 is primarily a stolen credentials operation and will only use malware when it needs to go deeper or have longer-term access. APT35-related activity appears to be standard intrusion work (vulnerability exploitation, custom implantation, some of the subgroups even have ransomware).

| Tool | Cluster | Type | First reported |
|---|---|---|---|
| NICECURL (BASICSTAR) | APT42 | VBScript backdoor | 2024 (Volexity, Mandiant) |
| TAMECAT | APT42 | PowerShell backdoor | 2024 (Mandiant): 2025 (INDA): 2026 (DarkAtlas) |
| BlackSmith / AnvilEcho | TA453 (overlaps APT42) | Malware toolkit / PowerShell trojan | 2024 (Proofpoint) |
| HYPERSCRAPE | Charming Kitten (Google's label) | Inbox-download tool used after a breach | 2022 (Google TAG) |
| Soldier, Drokbk | APT35-linked (Mint Sandstorm subgroup / Cobalt Mirage) | Custom implants | 2022–23 (Secureworks, Microsoft) |
| BitLocker / DiskCryptor abuse | IRGC-affiliated subgroups (Nemesis Kitten, Cobalt Mirage) | Ransomware using built-in or legitimate encryption tools | 2022 (Secureworks, Microsoft, CISA) |

#### 3.3.1 APT42 Tools

##### NICECURL (also tracked as BASICSTAR)

A VBScript backdoor delivered via malicious shortcut (LNK) files which are effectively masquerading as legitimate documents or software. It communicates to the attacker's infrastructure over HTTPS. Capabilities:

- Executing arbitrary commands

- Downloading and running additional modules, including data-mining modules

- A "kill" command that removes its artifacts and ends execution

##### TAMECAT

A modular PowerShell backdoor that can run arbitrary PowerShell or C# code. Its loader uses WMI to check which antivirus product is installed and changes how it launches based on the result. Three versions are documented:

- *2024 (Mandiant):* dropped by malicious macro documents; Base64-encoded command-and-control (C2) over HTTP.

- *2025–26 (Israel National Digital Agency, SpearSpecter):* delivered through a search-ms link that opens a WebDAV share showing a "PDF" that is actually an LNK file; runs in memory without writing files to disk; loads modules from Cloudflare Workers; uses HTTPS, Discord, and Telegram as backup C2 channels; steals browser and VPN credentials, Outlook mailbox files, and screenshots; and exfiltrates over AES-encrypted channels.

- *2026 (DarkAtlas, July 2026):* steals live browser session cookies through Edge's remote debugging port, so **a password reset alone might not remove the attacker; active sessions must also be revoked to be absolutely certain**. Also takes screenshots every 15 seconds, stages Outlook mailbox files and KeePass (.kdbx) password databases, and persists through registry Run keys and a Firebase beacon.

##### BlackSmith / AnvilEcho

In 2024, Proofpoint observed TA453 sending a fake podcast invitation that delivered BlackSmith, a malware toolkit that installed AnvilEcho, a PowerShell trojan.

##### HYPERSCRAPE

A tool that downloads a victim's entire Gmail, Yahoo, or Outlook inbox using credentials or session cookies the attackers already stole. Google TAG found it in December 2021 and saw it used against fewer than two dozen accounts in Iran. Google attributed it to "Charming Kitten (APT35)," another example of the naming overlap in Section 2.2.

#### 3.3.2 APT35-Linked Tools

##### Custom implants: Soldier and Drokbk

Microsoft reported that a Mint Sandstorm subgroup used two custom implants, Soldier and Drokbk. Secureworks separately linked Drokbk to an intrusion that began with Log4j exploitation of a VMware Horizon server.

##### Public exploits

This activity relies on known vulnerabilities in internet-facing software, including Log4Shell, ProxyShell, Fortinet, Zoho ManageEngine, and Aspera Faspex. Exploitation sometimes began within days of public proof-of-concept code.

##### Ransomware with built-in tools

IRGC-affiliated subgroups that overlap with APT35, including Nemesis Kitten (DEV-0270) and Cobalt Mirage, encrypted victim systems with Windows BitLocker and DiskCryptor rather than custom ransomware. Microsoft assesses, with low confidence, that some of this activity was the operators earning money on the side rather than carrying out state tasking.

#### 3.3.3 Phishing Infrastructure

*Organizations impersonated by APT42* (Mandiant did not observe these organizations being targeted or breached, only impersonated):

- The Washington Post, The Economist, The Jerusalem Post, Khaleej Times (UAE), Azadliq (Azerbaijan); the Aspen Institute, the McCain Institute, the Washington Institute.

*Also impersonated (Proofpoint, TA453):* the Institute for the Study of War, starting in February 2024.

*Fake login pages:* Google, Microsoft (Outlook), and Yahoo; video-meeting lures such as fake Google Meet invitations often on look-alike domains.

*Legitimate services abused to host lures:* DocSend and Google Sites.

#### 3.3.4 AI-Assisted Operations (2025–26)

Check Point reported AI assisted lure writing in 2025. SpearSpecter reporting in 2026 details AI assisted target research. DarkAtlas reporting in 2026 describes operators using AI to build personas, translate lures and script conversations prior to even attempting to make first contact with their targets. The lures are reportedly no longer the poor quality we'd expect from a group that is so reliant on precision. In terms of outreach, better quality matters far more than volume. The improvements to the AI make it far easier for them to build credibility.

## 4. Who Do They Target?

### 4.1 Target Profiles

Charming Kitten's targets are by no means random. They are a reflection of the Iranian government's own strategic intelligence priorities. If Iran is interested in what a group is up to, what they're thinking, what they're talking about, Charming Kitten will go after people who are associated with that group.

| Target | Cluster | Detail |
|---|---|---|
| **Government Officials** | APT42 | Diplomats, policy advisors, and officials involved in Iran policy, including those connected to the 2015 nuclear deal (Certfa). |
| Senior defense officials and their families | APT42 | SpearSpecter (2025–26) targeted senior defense and government officials and, in some cases, their spouses, adult children, and relatives (INDA, DarkAtlas). |
| **Journalists & Media** | APT42 | Reporters covering Iran and the Middle East. *Assessment:* likely to monitor coverage and sources. |
| Academics, think tanks, nuclear experts | APT42/TA453 | Researchers on Iran, nuclear policy, and regional security. Proofpoint (2023) saw Mac and Windows malware aimed at nuclear security experts. Proofpoint also reported UNK_SmudgedSerpent (2025) targeting US academics and Iran policy experts; possible overlap with APT42, not definitively attributed. |
| **Iranian Dissidents & Activists** | APT42 | Inside and outside Iran. Watching dissidents is a core IRGC-IO mission (Mandiant). |
| NGOs, human rights groups, legal services | APT42 | Named as target sectors in Mandiant's 2024 report. *Assessment:* likely tied to human rights and sanctions-related work. |
| Medical researchers | TA453 | US and Israeli researchers in genetics, oncology, and neurology (Proofpoint, 2021). |
| Cybersecurity and computer science experts | APT42 | Israeli cyber professionals and computer science professors (Check Point, 2025). |
| Political campaigns | APT42 | Staff of the Biden and Trump campaigns targeted in May–June 2024; the Trump campaign was breached (Google TAG, DOJ). |
| Critical infrastructure | APT35-linked | US seaports, energy companies, transit systems, and a major utility, late 2021 to mid-2022 (Microsoft). |
| Local government and broad enterprise | APT35-linked / IRGC-affiliated | US local government networks (Drokbk, Secureworks); critical infrastructure and other organizations in the US, UK, Australia, and Canada, including ransomware (CISA, 2022). |

### 4.2 Geographic Focus

The United States and Israel are the clearest priorities: Google TAG found that more than 60% of users targeted by APT42 in early-to-mid 2024 were in those two countries.

- **United States:** policy community, academia, presidential campaigns, government officials (APT42); critical infrastructure and local government (APT35-linked)

- **Israel:** defense and government officials, technology and cybersecurity professionals, computer science academics (APT42)

- **Gulf states:** the October 2025 leaks show campaigns against targets in Kuwait and Saudi Arabia (DomainTools)

- **Europe and the UK:** NGOs, Iranian diaspora, journalists, academics (APT42); organizations hit in intrusion and ransomware operations (APT35-linked)

- **Australia and Canada:** organizations hit in intrusion and ransomware operations (APT35-linked; CISA, Secureworks)

- **Iran:** dissidents, journalists, civil society; HYPERSCRAPE was used against accounts inside Iran (Google TAG)

### 4.3 Recognized Operations

> **Presidential Campaign Targeting (2020 and 2024)**
>
> Google TAG disrupted APT42 attempts against the Biden and Trump campaigns in 2020. In May–June 2024, APT42 targeted the personal email accounts of roughly a dozen people tied to both campaigns, and Google observed the group gaining access to a high-profile political consultant's personal Gmail account. The Trump campaign was breached, stolen campaign material was sent to news outlets, and in September 2024 the DOJ indicted three IRGC-affiliated individuals. This is one of the most politically consequential operations publicly linked to Charming Kitten.

> **Critical Infrastructure and Ransomware Operations (2021–2022)**
>
> A Mint Sandstorm subgroup targeted US seaports, energy companies, transit systems, and a major utility (Microsoft). IRGC-affiliated subgroups overlapping with APT35 (Nemesis Kitten, Cobalt Mirage) ran BitLocker- and DiskCryptor-based ransomware against organizations in the US, Israel, Europe, and Australia, leading to US sanctions on 10 individuals and two Iranian front companies, as well as indictments against three individuals in September 2022 (Treasury, CISA).

> **UNK_SmudgedSerpent (June–August 2025): an attribution case study**
>
> Proofpoint tracked a cluster that targeted more than 20 Iran-policy experts at a US think tank. It opened with benign conversation starters (a hallmark of TA453/Charming Kitten), then moved to fake Microsoft 365, Teams, and OnlyOffice pages and a fake Teams installer that deployed legitimate remote management tools (PDQ Connect, then ISL Online). That tooling resembles other Iranian groups (MuddyWater, TA455), so Proofpoint did not attribute the activity to any known group. *Assessment:* this may reflect shared contractors or tooling across Iran's cyber ecosystem; it is not confirmed Charming Kitten activity.

> **SpearSpecter (2025–2026)**
>
> Israel's National Digital Agency disclosed the campaign in November 2025 (activity detected from September 2025). Operators targeted senior defense and government officials through weeks of personalized WhatsApp and email contact, extended targeting to family members, and delivered TAMECAT through a WebDAV and LNK chain when stolen credentials were not enough. 2026 reporting (Israel's National Digital Agency; DarkAtlas) added AI-assisted target research, AI-generated personas and translated lures, and a TAMECAT version that steals browser session cookies. *Assessment:* targeting family members likely expands both access and leverage over primary targets.

## 5. MITRE ATT&CK Mapping

The MITRE ATT&CK framework is a globally recognized reference guide that catalogs the specific behaviors cyber adversaries use during operations. Each behavior has an ID code. The following table (MITRE ATT&CK Enterprise v20) maps Charming Kitten's documented behaviors to the ATT&CK framework, enabling defenders and detection engineers to build targeted monitoring rules.

For non-technical readers: think of this table as a detailed fingerprint of how the group operates. Each row describes one specific technique the group uses, documented through years of observed operations.

| Tactic | ID | Technique | Cluster | Application | Source |
|---|---|---|---|---|---|
| Reconnaissance | [T1589](https://attack.mitre.org/techniques/T1589/), [T1593.001](https://attack.mitre.org/techniques/T1593/001/) | Gather Victim Identity Info; Social Media | APT42 | Researches targets and, since 2025–26, their family members; AI-assisted research reported in 2026 | INDA; DarkAtlas |
| Resource Development | [T1583.001](https://attack.mitre.org/techniques/T1583/001/) | Acquire Infrastructure: Domains | APT42 | Typosquatted domains such as washinqtonpost[.]press | Mandiant 2024 |
| Resource Development | [T1585.001](https://attack.mitre.org/techniques/T1585/001/) | Establish Accounts: Social Media | APT42 | Fake journalist, researcher, and event-organizer personas | Mandiant; INDA |
| Resource Development | [T1585.002](https://attack.mitre.org/techniques/T1585/002/) | Establish Accounts: Email | APT42 | Email accounts created for spearphishing | MITRE G1044 |
| Resource Development | [T1586.002](https://attack.mitre.org/techniques/T1586/002/) | Compromise Accounts: Email | APT42 | Hijacked real accounts used to send lures (2024 campaigns) | Google TAG; press reporting |
| Initial Access | [T1566.001](https://attack.mitre.org/techniques/T1566/001/) | Spearphishing Attachment | APT42 | Macro documents dropping TAMECAT (2024) | Mandiant 2024 |
| Initial Access | [T1566.002](https://attack.mitre.org/techniques/T1566/002/) | Spearphishing Link | APT42 | Links to fake login pages; LNK downloads delivering NICECURL | Mandiant 2024; Volexity |
| Initial Access | [T1566.003](https://attack.mitre.org/techniques/T1566/003/) | Spearphishing via Service | APT42 | WhatsApp lures (SpearSpecter) | INDA |
| Initial Access | [T1190](https://attack.mitre.org/techniques/T1190/) | Exploit Public-Facing Application | APT35-linked | Log4Shell, ProxyShell, Fortinet, Zoho ManageEngine, Aspera Faspex | Microsoft; CISA; Secureworks |
| Initial Access / Persistence | [T1078.004](https://attack.mitre.org/techniques/T1078/004/) | Valid Accounts: Cloud Accounts | APT42 | Logs in to victim cloud and email accounts with stolen credentials | Mandiant 2024 |
| Execution | [T1204.001](https://attack.mitre.org/techniques/T1204/001/), [T1204.002](https://attack.mitre.org/techniques/T1204/002/) | User Execution: Link; File | APT42 | Victim clicks a search-ms link and opens an LNK disguised as a PDF | INDA |
| Execution | [T1059.001](https://attack.mitre.org/techniques/T1059/001/) | Command and Scripting Interpreter: PowerShell | APT42 | TAMECAT runs PowerShell and C# | MITRE S1193 |
| Execution | [T1059.005](https://attack.mitre.org/techniques/T1059/005/) | Command and Scripting Interpreter: Visual Basic | APT42 | NICECURL backdoor; TAMECAT loader queries antivirus | MITRE |
| Execution | [T1047](https://attack.mitre.org/techniques/T1047/) | Windows Management Instrumentation | APT42 | WMI used to query installed antivirus | MITRE G1044 |
| Persistence | [T1547.001](https://attack.mitre.org/techniques/T1547/001/) | Registry Run Keys | APT42 | TAMECAT persistence (2026) | DarkAtlas |
| Defense Evasion | [T1027](https://attack.mitre.org/techniques/T1027/) | Obfuscated Files or Information | APT42 | Heavily obfuscated PowerShell loader running in memory | INDA |
| Defense Evasion | [T1070](https://attack.mitre.org/techniques/T1070/), [T1070.008](https://attack.mitre.org/techniques/T1070/008/) | Indicator Removal; Clear Mailbox Data | APT42 / Charming Kitten | NICECURL "kill" command; HYPERSCRAPE deletes Google security emails | Mandiant; Google TAG |
| Discovery | [T1518.001](https://attack.mitre.org/techniques/T1518/001/) | Security Software Discovery | APT42 | Antivirus check decides how TAMECAT launches | MITRE |
| Credential Access | [T1056.003](https://attack.mitre.org/techniques/T1056/003/) | Web Portal Capture | APT42 | Fake Google, Microsoft, and Yahoo login pages | Google TAG; Check Point |
| Credential Access | [T1111](https://attack.mitre.org/techniques/T1111/) | Multi-Factor Authentication Interception | APT42 | Phishing kits capture MFA codes; operators check the target's second factor in advance | Google TAG; Check Point |
| Credential Access | [T1539](https://attack.mitre.org/techniques/T1539/) | Steal Web Session Cookie | APT42 | TAMECAT (2026) harvests browser session cookies via Edge remote debugging | DarkAtlas |
| Credential Access | [T1555.003](https://attack.mitre.org/techniques/T1555/003/) | Credentials from Web Browsers | APT42 | TAMECAT steals saved browser credentials | INDA |
| Collection | [T1114.002](https://attack.mitre.org/techniques/T1114/002/) | Remote Email Collection | APT42 / Charming Kitten | HYPERSCRAPE inbox downloads; access to cloud mailboxes | Google TAG; Mandiant |
| Collection | [T1114.001](https://attack.mitre.org/techniques/T1114/001/) | Local Email Collection | APT42 | Outlook OST file theft | INDA |
| Collection | [T1113](https://attack.mitre.org/techniques/T1113/) | Screen Capture | APT42 | TAMECAT screenshots | INDA; DarkAtlas |
| Command and Control | [T1102](https://attack.mitre.org/techniques/T1102/) | Web Service | APT42; APT35-linked | Telegram and Discord C2 (TAMECAT); GitHub dead-drop resolver (Drokbk, T1102.001) | INDA; Secureworks |
| Command and Control | [T1573.001](https://attack.mitre.org/techniques/T1573/001/) | Encrypted Channel: Symmetric Cryptography | APT42 | AES-encrypted C2 | MITRE S1193 |
| Exfiltration | [T1041](https://attack.mitre.org/techniques/T1041/) | Exfiltration Over C2 Channel | APT42 | Encrypted exfiltration through TAMECAT | INDA |
| Impact | [T1486](https://attack.mitre.org/techniques/T1486/) | Data Encrypted for Impact | IRGC-affiliated (APT35-linked) | BitLocker and DiskCryptor ransomware | Microsoft; Secureworks; CISA |

## 6. Indicators of Compromise (IOCs)

The following indicators are drawn from publicly available threat intelligence reporting and are provided for defensive use by security practitioners. These indicators represent historically documented Charming Kitten infrastructure.

> **IMPORTANT NOTICE FOR SECURITY PRACTITIONERS**
>
> These IOCs reflect historically documented Charming Kitten infrastructure. Iranian APT actors regularly rotate domains and IP addresses. Do not treat absence of these indicators as absence of threat. Use for retrospective hunting, signature development, and baselining. Always cross-reference against current threat feeds before actioning.
>
> NON-TECHNICAL READERS: This section contains technical reference data used by cybersecurity professionals to detect Charming Kitten activity. It is included for completeness. If you are assessing personal risk, skip ahead to Section 7 (Defensive Recommendations).

### 6.1 Malicious Domains (Documented Impersonation Infrastructure)

| Type | Indicator | Cluster | First Seen | Context | Source |
|---|---|---|---|---|---|
| Domain | washinqtonpost[.]press | APT42 | 2021–24 | Typosquat of The Washington Post; redirects to fake Google login | Mandiant 2024 |
| Domain | ksview[.]top | APT42 | Mar 2023 | Redirector to a fake Gmail page targeting a freelance journalist | Mandiant 2024 |
| Domain | honest-halcyon-fresher[.]buzz | APT42 | Mar 2023 | Fake Gmail login page | Mandiant 2024 |
| Domain | nterview[.]site | APT42 | Feb 2024 | Redirector; women's rights activist targeted | Mandiant 2024 |
| Domain | admin-stable-right[.]top | APT42 | Feb 2024 | Fake Gmail login page | Mandiant 2024 |
| URL | cloudfilenow[.]online:8050/file_bgeu/document.pdf.lnk | APT42 | 2025–26 | SpearSpecter LNK staging | GBHackers, citing INDA |
| Domain | synctimenow[.]org | APT42 | 2025–26 | TAMECAT fallback domain | GBHackers, citing INDA |
| IP | 79.132.131[.]184 | APT35 (Stormshield label) | 2025 | Hosts 49 video-conferencing phishing domains | Stormshield |
| Domain | meet.go0gle[.]online, meet.video-connect[.]online | APT35 (Stormshield label) | 2025 | Fake Google Meet / video-call pages | Stormshield |
| Account | GitHub: Shinault23 | APT35-linked | 2022 | Drokbk dead-drop resolver | Secureworks |

### 6.2 Host Artifacts (APT42 Samples)

| Artifact | Cluster | Context | Source |
|---|---|---|---|
| HKCU\Software\Microsoft\Windows\CurrentVersion\Run\Renovation | APT42 | TAMECAT persistence | INDA (via reporting) |
| ALL\*.txt or FileCrawler.txt in %LOCALAPPDATA%\Caches | APT42 | TAMECAT file-crawler output | INDA |

### 6.3 Behavioral IOCs: Platform Abuse Patterns.

Charming Kitten frequently abuses legitimate platforms, making traditional domain/IP blocking ineffective. Monitor for these behavioral patterns:

- Fake Google, Microsoft, or Yahoo login pages hosted on Google Sites, including fake Google Meet landing pages

- Lures referencing OneDrive, Dropbox, or Skype file shares

- A browser launching the search-ms: protocol, followed by a WebDAV connection and an .lnk file that runs cmd.exe and curl

- Endpoint traffic to Telegram bot APIs, Discord webhooks, or unfamiliar Cloudflare Workers subdomains

- Edge started with remote debugging enabled outside developer workflows (session-cookie theft, TAMECAT 2026)

- New MFA methods or sign-ins on personal and corporate accounts shortly after a target engaged with an outside "journalist" or "researcher"

- Unsolicited interview, conference, or podcast invitations, especially when the conversation moves to WhatsApp or personal email

- Macro-enabled documents from new contacts (seen in 2024 TAMECAT delivery; less common since)

## 7. Defensive Recommendations

### 7.1 For Individuals in Targeted Professions

Charming Kitten's APT42 cluster relies on social engineering, so awareness is your most important defense.

- **Verify unexpected outreach through a separate channel.** If a journalist, researcher, or event organizer contacts you unexpectedly, especially about Iran, the Middle East, or defense policy, confirm their identity using contact details you find yourself. Be especially careful when a conversation moves to WhatsApp or personal email.

- **Expect a normal conversation first.** These operators often open with benign, substantive discussion and send a link only after days or weeks. A long, friendly exchange is not proof someone is legitimate.

- **Stop if a link opens File Explorer or a "PDF" in a folder window.** Current campaigns use links that open Windows File Explorer and show a file that looks like a PDF but is a shortcut (.lnk). A real document link opens in your browser or a viewer.

- **Don't enable macros** in documents from people you don't know.

- **Use a hardware security key or passkey,** on personal accounts too. This group steals SMS and authenticator-app codes. For personal Google accounts, enroll in Google's Advanced Protection Program.

- **Protect your family's accounts.** Recent campaigns target relatives of senior officials. Make sure family members use security keys or passkeys and know to report unusual contact.

- **If you suspect a compromise, ask your IT or security team to sign you out of all sessions,** not just change your password. Stolen session cookies can survive a password reset.

### 7.2 Detection Priorities

**Sigma rules for this report** (validated with pySigma; convert to KQL, Splunk, or other backends with `sigma convert`):

- [Microsoft Edge started headless with remote debugging port](detections/proc_creation_win_msedge_headless_remote_debugging.yml): TAMECAT session-cookie theft (T1539). A TAMECAT-tuned variant of SigmaHQ's existing rules "Browser Started with Remote Debugging" and "Potential Data Stealing Via Chromium Headless Debugging"; credited in the rule's `related` field.
- [Explorer spawns cmd running curl download](detections/proc_creation_win_explorer_cmd_curl_download.yml): SpearSpecter LNK lure from a WebDAV share (T1204.002, T1105). Original to this report.

KQL (Microsoft Defender XDR) versions: [Edge rule](detections/proc_creation_win_msedge_headless_remote_debugging.kql), [curl rule](detections/proc_creation_win_explorer_cmd_curl_download.kql).

#### APT42

1.  **search-ms → WebDAV → LNK chain:** a browser invoking search-ms, rundll32.exe loading davclnt.dll, then a remote .lnk spawning cmd.exe and curl.

2.  **Script and PowerShell egress to messaging and serverless platforms:** powershell.exe or cmd.exe contacting Telegram bot APIs, Discord webhooks, or \*.workers.dev. Don't rely on domain reputation.

3.  **Session-cookie theft:** msedge.exe started with --remote-debugging-port outside developer workflows.

4.  **TAMECAT persistence and staging:** a Run key named "Renovation"; ALL\*.txt or FileCrawler.txt in %LOCALAPPDATA%\Caches; WMI antivirus queries from wscript or cscript.

5.  **NICECURL delivery:** wscript.exe or cscript.exe launched from an .lnk in Downloads or an archive.

6.  **Identity anomalies:** new MFA methods, sign-ins from VPN exit nodes, mailbox exports, or deleted security-alert emails on high-risk users' accounts (including the pattern seen in HYPERSCRAPE).

7.  **Macro documents spawning PowerShell or cmd.exe** (2024 TAMECAT delivery; lower priority now).

#### APT35-Linked

8\. **Exploitation of internet-facing systems:** web-shell creation and unusual child processes on Exchange, VMware Horizon, Fortinet, and other edge devices.

9\. **Ransomware staging:** unexpected manage-bde or BitLocker enablement via scripts, DiskCryptor installation, and Fast Reverse Proxy or ngrok tunnels.

10\. **GitHub as dead-drop C2:** non-developer processes polling GitHub raw content.

### 7.3 Organizational Recommendations

- Require phishing-resistant MFA (FIDO2 security keys or passkeys) for staff in high-risk roles, including their personal email where possible. SMS and authenticator-app codes are not enough against this actor.

- Disable the search-ms protocol handler and block outbound WebDAV where business needs allow (INDA recommendation).

- Update incident response so a suspected account compromise triggers session and token revocation, not just a password reset.

- Run a verification process for unsolicited media and academic outreach, and extend awareness guidance to employees' families in senior or high-risk roles.

- Patch internet-facing systems quickly, prioritizing CISA Known Exploited Vulnerabilities. APT35-linked actors have exploited Exchange, Fortinet, and Log4j flaws, sometimes within days of public exploit code.

- Keep offline backups and monitor for unauthorized BitLocker or DiskCryptor use.

- Enable and actively review cloud audit and identity logs. APT42's methods leave a minimal footprint, so review these logs routinely rather than waiting for an alert.

## 8. Strategic Assessment

### 8.1 Bottom Line

We assess with **moderate confidence** that Charming Kitten activity, led by its APT42 cluster, will **very likely** continue at or above current levels through 2027. Our confidence is moderate rather than high because the most recent primary vendor reporting dates to August 2026, several recent technical details rest mainly on a single vendor's reporting, and vendors disagree on where APT42 ends and APT35 begins.

| # | Judgment | Likelihood | Confidence | Basis |
|---|---|---|---|---|
| 1a | APT42 continued operations after Operation Epic Fury. | Almost certain (observed) | High | Proofpoint (Mar 2026); INDA and DarkAtlas (Jul–Aug 2026) |
| 1b | APT42 increased its operational tempo after Operation Epic Fury. | Roughly even chance | Low | No public evidence of higher tempo; Proofpoint (Mar 2026) observed priorities maintained, not escalated |
| 2 | The core approach (long social engineering, then credential theft) is unchanged; delivery methods have evolved (WebDAV/LNK, Telegram and Discord C2, session-cookie theft). | Almost certain | High | Mandiant 2024; INDA 2025; DarkAtlas 2026 |
| 3 | AI assistance will make lures harder to spot by removing the usual quality tells. | Likely | Moderate | Check Point 2025; DarkAtlas 2026 |
| 4 | US–Iran negotiations over a permanent settlement will drive targeting of negotiators, sanctions and nuclear policy experts, and journalists covering the talks. | Likely | Moderate | Historical targeting of 2015 nuclear-deal officials (Certfa); current negotiation timeline |
| 5 | The 2025 leaks did not significantly disrupt APT42 operations. | Likely | Moderate | SpearSpecter continued into 2026 |
| 6 | If negotiations collapse, APT35-linked actors may resume exploitation, ransomware, or destructive "hacktivist" operations (e.g., Moses Staff) against US, Israeli, and Gulf targets. | Roughly even chance | Low | 2021–22 precedent (Microsoft, CISA); leak analysis linking APT35 to Moses Staff (DomainTools) |

### 8.2 Outlook

*Geopolitics.* The war has moved into an uneasy negotiation phase: an interim deal, a deadline for a permanent settlement, and repeated breakdowns since April. Negotiation phases historically increase collection against negotiators and policy experts; a breakdown would likely shift some activity toward disruptive operations.

*AI adoption.* AI-assisted research, persona building, and translation lower the cost of producing tailored, error-free lures. Training that relies on spotting "suspicious-looking" messages will become less effective.

*Target expansion.* Targeting of officials' family members is a notable tactical change. Competing explanations: (a) primary targets are better defended, so operators seek softer access points; (b) family members offer leverage over the primary target; (c) family members' devices provide access to the target's personal life and communications. Current reporting does not let us choose between them; all three point to the same defense: extend protection to personal accounts and families.

### 8.3 Key Judgments for Defenders

- The threat to US government officials, defense personnel, policy professionals, and journalists working on Iran remains active.

- Against APT42, technical controls must be paired with verification habits; its main attack vector is trust, not software flaws. Against APT35-linked actors, patching internet-facing systems remains the priority.

- High-risk organizations should confirm phishing-resistant MFA (including on personal accounts), session revocation in incident response, search-ms hardening, and awareness guidance that reaches families.

### 8.4 Indicators That Would Change This Assessment

- *Upward:* collapse of US–Iran negotiations; renewed strikes; public reporting of APT35-linked exploitation or destructive operations against US or Gulf targets.

- *Downward:* a durable settlement; sustained absence of new public reporting through mid-2027 (noting that absence of reporting is not absence of activity).

### 8.5 Intelligence Gaps

- No primary vendor reporting on Charming Kitten activity after August 2026.

- The 2026 TAMECAT capabilities rely mainly on one vendor (DarkAtlas). Pulsedive analysis (reported January 2026) partially corroborates the browser remote-debugging credential theft.

- Cluster boundaries between APT42, APT35, and affiliated contractors remain contested.

- Success rates against targets are largely unknown; most reporting describes attempts.

## 9. References and Sources

This report is based exclusively on publicly available, unclassified sources. Analytic judgments are the author's own. No information in this report derives from the author's prior government service or current employment. All sources accessed December 2026.

### Government and Intergovernmental Sources

- CISA, FBI, NSA, et al. "Iranian Islamic Revolutionary Guard Corps-Affiliated Cyber Actors Exploiting Vulnerabilities for Data Extortion and Disk Encryption for Ransom Operations." AA22-257A, Sept 14, 2022. <https://media.defense.gov/2022/Sep/14/2003076379/-1/-1/0/CSA_IRGC.PDF>

- Australian Cyber Security Centre. Joint advisory AA22-257A (Australian release). <https://www.cyber.gov.au/advisory/iranian-islamic-revolutionary-guard-corps-affiliated-cyber-actors-exploiting-vulnerabilities-for-data-extortion-and-disk-encryption-for-ransom-operations>

- US Department of the Treasury. "Treasury Sanctions IRGC-Affiliated Cyber Actors for Roles in Ransomware Activity." Sept 14, 2022. <https://home.treasury.gov/news/press-releases/jy0948>

- US Department of Justice. Indictment of three IRGC-affiliated individuals for the 2024 presidential campaign hack. Sept 27, 2024. <https://www.justice.gov/archives/opa/pr/three-irgc-cyber-actors-indicted-hack-and-leak-operation-designed-influence-2024-us>

- FBI / CISA / ODNI. Joint statements on Iranian targeting of the 2024 US election. Aug 19, 2024. https://www.fbi.gov/news/press-releases/joint-odni-fbi-and-cisa-statement-on-iranian-election-influence-efforts

- Israel National Digital Agency. "SpearSpecter." Nov 2025. <https://govextra.gov.il/national-digital-agency/cyber/research/spearspecter/>

- Singapore IMDA. "APT42's Recent Activity" (advisory). May 2024. <https://imda.gov.sg/-/media/imda/files/regulations-and-licensing/regulations/advisories/infocomm-media-cyber-security/apt42s-recent-activity.pdf>

- US Central Command. "U.S. Forces Launch Operation Epic Fury." Feb 28, 2026. <https://www.centcom.mil/MEDIA/PUBLIC-RELEASES/Article/4418396/us-forces-launch-operation-epic-fury/>

- US Central Command. "Operation Epic Fury: First 48 Hours" (fact sheet). Mar 2, 2026. <https://www.centcom.mil/Portals/6/Documents/Publications/260302-Fact%20Sheet.pdf>

### Frameworks

- MITRE ATT&CK. APT42, G1044. <https://attack.mitre.org/groups/G1044/>

- MITRE ATT&CK. Magic Hound, G0059. <https://attack.mitre.org/groups/G0059/>

- MITRE ATT&CK. TAMECAT, S1193. <https://attack.mitre.org/software/S1193/>

- MITRE ATT&CK. Security Software Discovery, T1518.001. <https://attack.mitre.org/techniques/T1518/001/>

- MITRE ATT&CK. Windows Management Instrumentation, T1047. <https://attack.mitre.org/techniques/T1047/>

### Vendor Primary Research

- Mandiant. "APT42: Crooked Charms, Cons, and Compromises." Sept 6, 2022. <https://cloud.google.com/blog/topics/threat-intelligence/apt42-charms-cons-compromises>

- Mandiant. "Uncharmed: Untangling Iran's APT42 Operations." May 1, 2024. <https://cloud.google.com/blog/topics/threat-intelligence/untangling-iran-apt42-operations>

- Google Threat Analysis Group. "New Iranian APT Data Extraction Tool" (HYPERSCRAPE). Aug 23, 2022. <https://blog.google/threat-analysis-group/new-iranian-apt-data-extraction-tool/>

- Google Threat Analysis Group. "Iranian-Backed Group Steps Up Phishing Campaigns Against Israel, U.S." Aug 14, 2024. <https://blog.google/threat-analysis-group/iranian-backed-group-steps-up-phishing-campaigns-against-israel-us/>

- Microsoft Threat Intelligence. "Profiling DEV-0270: PHOSPHORUS' Ransomware Operations." Sept 7, 2022. <https://www.microsoft.com/en-us/security/blog/2022/09/07/profiling-dev-0270-phosphorus-ransomware-operations/>

- Microsoft Threat Intelligence. "Nation-State Threat Actor Mint Sandstorm Refines Tradecraft to Attack High-Value Targets." Apr 18, 2023. <https://www.microsoft.com/en-us/security/blog/2023/04/18/nation-state-threat-actor-mint-sandstorm-refines-tradecraft-to-attack-high-value-targets/>

- Microsoft Security Insider. "Mint Sandstorm." <https://www.microsoft.com/security/security-insider/mint-sandstorm>

- Proofpoint. "Best Laid Plans: TA453 Targets Religious Figure with Fake Podcast Invite Delivering New BlackSmith Malware Toolset." Aug 20, 2024. <https://www.proofpoint.com/au/blog/threat-insight/best-laid-plans-ta453-targets-religious-figure-fake-podcast-invite-delivering>

- Proofpoint. "Crossed Wires: A Case Study of Iranian Espionage and Attribution." Nov 2025. <https://www.proofpoint.com/us/blog/threat-insight/crossed-wires-case-study-iranian-espionage-and-attribution>

- Proofpoint. TA453 medical researcher campaign (2021), <https://www.proofpoint.com/us/blog/threat-insight/badblood-ta453-targets-us-and-israeli-medical-research-personnel-credential>

- Proofpoint. nuclear-expert Mac malware campaign (2023) <https://www.proofpoint.com/us/blog/threat-insight/welcome-new-york-exploring-ta453s-foray-lnks-and-mac-malware>

- Proofpoint. US think tank phishing (Mar 2026). <https://www.proofpoint.com/us/blog/threat-insight/iran-conflict-drives-heightened-espionage-activity-against-middle-east-targets>

- Secureworks CTU. "COBALT MIRAGE Conducts Ransomware Operations in U.S." May 2022. <https://www.sophos.com/en-us/blog/cobalt-mirage-conducts-ransomware-operations-in-us>

- Secureworks CTU. "Drokbk Malware Uses GitHub as Dead Drop Resolver." Dec 2022. <https://www.sophos.com/en-us/blog/drokbk-malware-uses-github-as-dead-drop-resolver>

- Check Point Research. "Iranian Educated Manticore Targets Leading Tech Academics." June 2025. <https://research.checkpoint.com/2025/iranian-educated-manticore-targets-leading-tech-academics/>

- Check Point. "Educated Manticore Reemerges: Iranian Spear-Phishing Campaign Targeting High-Profile Figures." June 2025. <https://blog.checkpoint.com/security/educated-manticore-reemerges-iranian-spear-phishing-campaign-targeting-high-profile-figures/>

- Volexity. CharmingCypress / BASICSTAR (NICECURL) analysis. Feb 2024. <https://www.volexity.com/blog/2024/02/13/charmingcypress-innovating-persistence/>

- DarkAtlas. SpearSpecter / TAMECAT report. July 19, 2026. <https://darkatlas.io/blog/apt42-ai-assisted-phishing-tamecat-analysis>

- Pulsedive analysis of TAMECAT: "TAMECAT PowerShell Backdoor Targets Edge and Chrome: Login Credentials At Risk." Jan 30, 2026. https://blog.pulsedive.com/tamecat-analysis-of-an-iranian-powershell-based-backdoor/

- DomainTools Investigations. "Threat Intelligence Report: APT35 Internal Leak of Hacking Campaigns Against Lebanon, Kuwait, Turkey, Saudi Arabia, Korea, and Domestic Iranian Targets." Oct 2025. <https://dti.domaintools.com/threat-intelligence-report-apt35-internal-leak-of-hacking-campaigns-against-lebanon-kuwait-turkey-saudi-arabia-korea-and-domestic-iranian-targets/>

- DomainTools Investigations. "The APT35 Dump Episode 4: Leaking the Backstage Pass to an Iranian Intelligence Operation." 2025. <https://dti.domaintools.com/the-apt35-dump-episode-4-leaking-the-backstage-pass-to-an-iranian-intelligence-operation/>

- CloudSEK. "An Insider Look at the IRGC-Linked APT35 Operations." Oct 2025. <https://cloudsek.com/blog/an-insider-look-at-the-irgc-linked-apt35-operations>

- Stormshield CTI. "APT35 Plays Same Music Again." Sept 2025. <https://www.stormshield.com/news/apt35-plays-same-music-again>

- ClearSky Cyber Security. "Charming Kitten." Dec 2017. <https://www.clearskysec.com/wp-content/uploads/2017/12/Charming_Kitten_2017.pdf>

- iSIGHT Partners. "NEWSCASTER: An Iranian Threat Inside Social Media." May 29, 2014. <https://cyber-peace.org/wp-content/uploads/2014/08/NEWSCASTER-An-Iranian-Threat-Inside-Social-Media-iSIGHT-Partners.pdf>

### Vendor Profiles and Analytic Summaries

*(Secondary; used for alias mapping and context.)*

- CrowdStrike. "Charming Kitten" adversary profile. <https://www.crowdstrike.com/en-us/adversaries/charming-kitten/>

- Certfa Radar. "Mint Sandstorm" threat actor insights. Updated Oct 29, 2026. <https://radar.certfa.com/en/insights/actor/a4a31130/>

- Trellix. "The Iranian Cyber Capability 2026." 2026. <https://www.trellix.com/blogs/research/the-iranian-cyber-capability-2026/>

- Tenable. "Operation Epic Fury: Potential Iranian Cyber Counteroffensive Operations." 2026. <https://www.tenable.com/blog/operation-epic-fury-potential-iranian-cyber-counteroffensive-operations>

- KELA. "Iran's APTs and the U.S. Enterprise in 2026: APT42." 2026. <https://www.kelacyber.com/blog/irans-apts-and-the-us-enterprise-in-2026-apt42/>

- SOC Prime. "TAMECAT: Analysis of an Iranian PowerShell-Based Backdoor." <https://socprime.com/active-threats/tamecat-analysis/>

- Brandefense. "APT42" profile. Oct 10, 2026. <https://brandefense.io/knowledge-hub/apt-groups/apt42/>

- Brandefense. "APT35 Charming Kitten" profile. Updated Oct 18, 2026. <https://brandefense.io/blog/apt35-charming-kitten/>

- DeepStrike. "Iranian APT Groups: Aliases, Targets & Defenses." 2026. <https://deepstrike.io/blog/iranian-apt-groups>

- DeepStrike. "Charming Kitten (APT35): Social Engineering and Account Compromise." Aug 27, 2026. <https://deepstrike.io/blog/charming-kitten-apt35>

- NHIMG. "Charming Kitten (APT35) Threat Actor Profile." Oct 2026. <https://nhimg.org/charming-kitten-threat-actor-profile>

- KPMG. "APT42" threat report. Nov 9, 2022. <https://assets.kpmg.com/content/dam/kpmg/in/pdf/2022/11/report-apt42-09-nov-2022.pdf>

### News and Secondary Coverage

*SpearSpecter and TAMECAT*

- Tech Times. "Iranian Spies Now Use AI Lures, Telegram C2, Backdoor That Survives Password Resets." July 22, 2026. <https://www.techtimes.com/articles/321272/20260722/iranian-spies-now-use-ai-lures-telegram-c2-backdoor-that-survives-password-resets.htm>

- The Hacker News. "Iranian Hackers Launch 'SpearSpecter' Spy Operation on Defense & Government Targets." Nov 2025. <https://thehackernews.com/2025/11/iranian-hackers-launch-spearspecter-spy.html>

- Ynet News. "New Iranian Cyber Campaign Targets Israeli Officials with Deep Social Engineering." Nov 2025. <https://www.ynetnews.com/tech-and-digital/article/rkltgcswbe>

- SecurityOnline. "SpearSpecter Uses Weeks-Long WhatsApp Lures and Fileless TAMECAT Backdoor." Nov 2025. <https://securityonline.info/iran-apt-spearspecter-uses-weeks-long-whatsapp-lures-and-fileless-tamecat-backdoor-to-hit-defense/>

- TechNadu. "SpearSpecter Cyberespionage Campaign Linked to Iranian IRGC Targets High-Value Officials." Nov 2025. <https://www.technadu.com/?p=613793>

- [GBHackers. "APT42 Uses AI-Assisted Phishing" (SpearSpecter IOCs). 2026.](https://cyberwarzone.com/?p=1450) <https://gbhackers.com/apt42-uses-ai-assisted-phishing/amp/>

- Cyberpress. "SpearSpecter Targets Senior Officials and Their Families With Personalized TAMECAT Lures." July 21, 2026. <https://cyberpress.org/spearspecter-deploys-tamecat-lures/>

- Paubox. "APT42 Blends AI Research with a Stealthy Backdoor to Hit Officials." Aug 8, 2026. <https://www.paubox.com/blog/apt42-blends-ai-research-with-a-stealthy-backdoor-to-hit-officials>

- SecurityWeek. "Iranian Hackers Target Defense and Government Officials in Ongoing Campaign." <https://www.securityweek.com/iranian-hackers-target-defense-and-government-officials-in-ongoing-campaign/amp/>

*APT42 and TA453 operations (2021–2025)*

- The Hacker News. "APT42 Hackers Pose as Journalists to Harvest Credentials and Access Cloud Data." May 2024. <https://thehackernews.com/2024/05/apt42-hackers-pose-as-journalists-to.html>

- Le Monde Informatique. NICECURL LNK delivery coverage. 2024. <https://www.lemondeinformatique.fr/actualites/lire-des-pirates-affilies-a-l-iran-derobent-des-identifiants-de-compte-cloud-93671.html>

- CyberScoop. "Iranian Hackers Impersonate Journalists in Social Engineering Campaign." May 2024. <https://cyberscoop.com/iranian-hackers-impersonate-journalists-in-social-engineering-campaign/>

- The Hacker News. "Iranian APT35 Hackers Targeting Israeli Tech Experts with AI-Powered Phishing Attacks." June 2025. <https://thehackernews.com/2025/06/iranian-apt35-hackers-targeting-israeli.html>

- The Record. "Israeli Cyber and Computer Science Experts Phished by Iran-Linked APT42." June 2025. <https://therecord.media/israel-cyber-experts-computer-scientists-phished-iran>

- Security Affairs. "APT42 Impersonates Cyber Professionals to Phish Israeli Academics and Journalists." June 27, 2025. <https://securityaffairs.com/179372/apt/apt42-impersonates-cyber-professionals-to-phish-israeli-academics-and-journalists.html>

- GBHackers. "Iranian Spear-Phishing Attack Impersonates Google, Outlook, and Yahoo Domains." June 26, 2025. <https://gbhackers.com/iranian-spear-phishing-attack-impersonates-google/>

- The Hacker News. "Mysterious 'SmudgedSerpent' Hackers Target U.S. Policy Experts." Nov 2025. <https://thehackernews.com/2025/11/mysterious-smudgedserpent-hackers.html>

- The Record. "Iran-Based Hackers Targeting Nuclear Security Experts Through Mac, Windows Malware." July 2023. <https://therecord.media/iran-ta453-apt42-charming-kitten-espionage-nuclear-security-think-tanks>

- Dark Reading. "New Phishing Campaign Targets Individuals of Interest to Iran" (TA453, 2021). <https://beta.darkreading.com/attacks-breaches/new-phishing-campaign-targets-individuals-of-interest-to-iran>

- TechRepublic. "Iranian State-Aligned Threat Actor Targets New Victims in Cyberespionage and Kinetic Campaigns." Dec 2022. <https://www.techrepublic.com/article/iranian-state-threat-actor-targets-new-victims/>

- [Industrial Cyber. "Iran-Linked Cyber Espionage Surges Across Middle East as Conflict Tensions Rise, Researchers Say" (Proofpoint, Mar 2026).](https://hothardware.com/news/iranian-hacker-group-support-hostile-irgc-operations) <https://industrialcyber.co/critical-infrastructure/iran-linked-cyber-espionage-surges-across-middle-east-as-conflict-tensions-rise-researchers-say/>

- The Register. "Mandiant Links APT42 to Iranian 'Terrorist Org.'" Sept 7, 2022. <https://www.theregister.com/2022/09/07/mandiant_apt42_irgc/>

*2024 US election targeting*

- FDD. "Google Report Exposes Iranian Hacker Attacks on Israeli and U.S. Targets." Aug 15, 2024. <https://www.fdd.org/analysis/2024/08/15/google-report-exposes-iranian-hacker-attacks-on-israeli-and-u-s-targets/>

- Axios. "Trump, Biden, Harris Targeted in Iran Phishing Campaign, Google Finds." Aug 14, 2024. <https://www.axios.com/2024/08/14/google-biden-harris-trump-iran-cyberattacks>

*APT35-linked activity, ransomware, and leaks*

- BankInfoSecurity. "Iranian State Hacker Aggression Escalates, Says Microsoft." Apr 2023. <https://www.bankinfosecurity.com/iranian-state-hacker-aggression-escalates-says-microsoft-a-21707>

- HKCERT. "Microsoft: Iranian Hackers Encrypt Windows Systems Using BitLocker." Sept 2022. <https://www.hkcert.org/security-news/microsoft-iranian-hackers-encrypt-windows-systems-using-bitlocker>

- SC Media. "Microsoft: Windows Systems Targeted by Iranian Threat Operation." Sept 2022. <https://scworld.com/brief/microsoft-windows-systems-targeted-by-iranian-threat-operation>

- Security Magazine. "COBALT MIRAGE Conducts Ransomware Operations in US." May 13, 2022. <https://www.securitymagazine.com/articles/97620-cobalt-mirage-conducts-ransomware-operations-in-us>

- GBHackers. Stormshield APT35 phishing servers coverage. 2025. <https://gbhackers.com/apt35-hackers/amp/>

- CyberSecurityNews. "Charming Kitten Leak Exposes Key Personnel, Front Companies, and Thousands of Compromised Systems." Dec 11, 2025. <https://cybersecuritynews.com/charming-kitten-leak-exposes-key-personnel/>

*Historical*

- Phys.org / AFP. "Iran Cyberspies Used Fake News Website" (Newscaster). May 2014. <https://phys.org/news/2014-05-iran-cyberspies-fake-news-website.pdf>

[*Geopolitical context*](https://en.wikipedia.org/wiki/Operation_Newscaster)

- Associated Press (via Times Free Press). US–Iran interim deal and unresolved conflict. Dec 1, 2026. <https://www.timesfreepress.com/?p=510956>

- Arms Control Association. "Fighting Mars U.S.-Iranian Pledges to End War, Restart Nuclear Talks." Jul/Aug 2026. <https://www.armscontrol.org/act/2026-07/news/fighting-mars-us-iranian-pledges-end-war-restart-nuclear-talks>

- CSIS. "The Fragile U.S.-Iran Ceasefire: Issues to Watch." Apr 2026. <https://www.csis.org/analysis/fragile-us-iran-ceasefire-issues-watch>

---
*TLP:CLEAR. Open-source analysis in a personal capacity. IOCs (machine-readable): [iocs/iocs.csv](iocs/iocs.csv).*

## Revision history

| Date | Change |
|------|--------|
| 2026-12-07 | Initial publication. |
| 2026-12-08 | Added two Sigma rules and KQL conversions (Section 7.2). No analytic judgments changed. |
