# 🛡️ Rehoboam Security Lab

**Multi-Engine AppSec Audits & Code Hardening for AI / Vibe-Coded MVPs, SaaS, APIs & Bots.**

Founded by **Jesús Urribarri** — combining automated multi-engine static analysis with manual human triage to eliminate false positives and deliver production-ready fixes in 24–48 hours.

---

## 🔍 Why Founders Audit Before Scaling

Apps built rapidly with Cursor, Lovable, Bolt, Replit, or Claude Code often ship with critical blind spots that standard linters miss:
- **Leaked API keys in Git history** (even after deleting `.env`).
- **Missing authorization / BOLA / IDOR** on mutable endpoints.
- **Injection & traversal sinks** (SQLi, Command Injection, Path Traversal, Prototype Pollution, XSS).
- **Vulnerable dependencies** with active public CVEs.

---

## ⚙️ Multi-Engine Audit Architecture

Every audit runs a deterministic local pipeline followed by manual code-slice verification (**0% raw-scanner noise**):

1. **AST & Cross-File Taint Analysis** (Python, JavaScript/TypeScript via Tree-Sitter, Kotlin/Android)
2. **Semgrep + Bandit + Ruff-Sec Consensus** (cross-engine severity validation)
3. **Software Composition Analysis (SCA)** via live OSV.dev CVE database
4. **Git History Secret Forensics** (commit-level credential & high-entropy secret hunting)
5. **Business Logic & Attack Chain Reconstruction** (BOLA/IDOR, auth bypass, chained exploit paths)
6. **Human Verification & Executive Reporting** (SHA-256 sealed PDF report with redacted secrets and exact line-by-line remediation)

---

## 📊 Proof of Work (Before & After Samples)

> *Synthetic benchmark & hardening samples demonstrating the executive deliverable you receive (full PDF reports available upon request).*

| Case Study | Risk Score | Grade | Critical | High | Medium | Low | CVEs (OSV) | Attack Chains |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **VibeApp Corp (Before — Vulnerable Benchmark)** | `100/100` | **F (Blocked)** | 5 | 29 | 11 | 4 | 6 | 2 |
| **PulseIsland v0.5.3 (After — Hardened Release)** | `0/100` | **A+ (Approved)** | 0 | 0 | 0 | 0 | 0 | 0 |

### Before Audit (Grade F — Blocked)
<img width="1125" height="523" alt="Captura de pantalla 2026-12-01 a la(s) 10 11 36 p  m" src="https://github.com/user-attachments/assets/00da1617-aa93-4b4d-b572-55ab0cc59646" />


### After Hardening (Grade A+ — Approved)
<img width="1121" height="520" alt="Captura de pantalla 2026-12-01 a la(s) 10 12 04 p  m" src="https://github.com/user-attachments/assets/2f7eabfa-8d52-442f-a39d-7ec72cf34f8d" />



## 🔬 December 2026 Open-Source Starter Kit Risk Snapshot

Before pitching agencies, we ran **Rehoboam's multi-engine pipeline** (Tree-Sitter AST + OSV live SCA + Git history forensics + manual human triage) against 4 of the most cloned official SaaS & AI starter templates:

| Repository (Commit) | Verified Active CVEs / GHSAs | Highest-Impact Verified Findings | Raw Noise Filtered Out (Human Triage) |
| :--- | :---: | :--- | :--- |
| **`vercel/ai-chatbot`** (`a8989b5`) | **4 verified** *(1 Crit, 3 High)* | **`GHSA-2464-fhr4-w9xw` (CRITICAL):** Unauthenticated RCE in `next@16.2.10` Image Optimization API · `CVE-2026-104847` (`prosemirror-view` XSS) · `CVE-2026-103923` (`katex` prototype pollution) · `CVE-2023-54404` (`zod` DoS) | Non-exploitable linter flags |
| **`vercel/nextjs-subscription-payments`** (`bdd0813`) | **1 verified** *(1 Crit)* | **`GHSA-2464-fhr4-w9xw` (CRITICAL):** Unauthenticated RCE in `next@14.2.3` Image Optimization API (Supabase + Stripe starter) | Example placeholders & parser edge cases |
| **`nextjs/saas-starter`** (`6e33e58`) | **4 verified** *(3 High, 1 Med)* | **`CVE-2026-39356` (HIGH):** SQL Injection in `drizzle-orm@0.43.1` · `CVE-2026-45623` (`postcss` arbitrary file read) · `CVE-2023-54404` (`zod` DoS) · `CVE-2025-59472` (`next` PPR memory exhaustion) | Local CLI `setup.ts` file writes & example Postgres URI |
| **`fastapi/full-stack-fastapi-template`** (`f8c6c14`) | **0 active CVEs** *(37 deps clean)* | Clean dependency tree after verification | 170+ Bandit `assert` test-suite alerts |

> **Why human triage matters:** Raw scanners flagged nearly 200 alerts on FastAPI (mostly `pytest` asserts) and local setup scripts in `saas-starter`. Every Rehoboam client report strips out scanner noise and delivers only exploitable, verifiable risks + a pre-deploy build bundle audit (`.next` / `dist` secrets & exposed `.js.map` check).
---

## 💼 Services & Turnaround

| Package | What's Included | Turnaround | Price |
| :--- | :--- | :---: | :---: |
| **Express Security Audit** | Full multi-engine scan + manual false-positive removal + SHA-256 Executive PDF Report + prioritized remediation plan | 24 hours | **$99 USD** |
| **Audit + Hardening PR** | Everything above + clean Pull Request patching all `CRITICAL` & `HIGH` issues + final **Grade A+** verification certificate | 48 hours | **$249 USD** |

* **Supported Stacks:** Python (FastAPI, Flask, Django, Telegram/AI Bots), JavaScript/TypeScript (Node.js, React, Next.js, Supabase/Stripe), Android/Kotlin.
* **Confidentiality:** Strict privacy & formal **NDA** available prior to repository access.
* **Payment Rails:** US Bank Transfer (ACH), PayPal, USDT (Binance Pay / Polygon / TRC20).

---

## 📩 Contact

- **Founder:** Jesús Urribarri
- **Email:** `urriz065@gmail.com`
- **X (Twitter):** [@jesusurribarri1](https://x.com/jesusurribarri1)
- **Languages:** English / Español
