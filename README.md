![Build](https://img.shields.io/badge/build-passing-brightgreen)
![Tests](https://img.shields.io/badge/tests-ABAP%20Unit-green)
![License](https://img.shields.io/badge/license-MIT-blue)
[![Demo Video](https://img.shields.io/badge/demo-Loom-orange)](https://www.loom.com/share/YOUR_VIDEO_ID)

# Vendor 360 Onboarding & Risk (RAP, OData V4, Fiori Elements)

An **end-to-end RAP application** for intelligent vendor onboarding and continuous risk monitoring.
- Draft-enabled onboarding requests (KYC, bank verification, document checklist)
- Actions: *Submit*, *Approve*, *Reject*, *RequestChanges*, *ReassessRisk*
- Validations & determinations (auto risk score, completeness, IBAN check stub)
- **Multiple Fiori screens**: Worklist, Vendor 360 Object Page, Documents, Bank Accounts, Risk timeline, Admin Settings
- Analytics CDS **Risk Cube & Query** for dashboards
- Jobs for periodic re-assessment
- Optional outbound HTTP integration (KYC provider destination `KYC_V360`)

## Quick Start
1. Create a transportable package `ZPKG_VND360` in ABAP Env (BTP).
2. Create DDIC tables (demo) matching CDS field names (see `src/cds/*`).
3. Copy & activate artifacts in order: CDS → BDEF → Impl → Service Definition → Service Binding (UI).
4. Run **demo data** via `ZCL_VND_LOAD_DEMO_DATA`.
5. Open Fiori preview (Service Binding) → explore Worklist, Vendor 360, Risk/Docs/Bank tabs.
6. (Optional) Create HTTP destination `KYC_V360`; test class `ZCL_VND_HTTP_KYC`.

## Demo
- See inline GIF below or watch the Loom video (replace the placeholder link).
- Scripts to narrate your demo are in `docs/demo-script.md`.

![Inline Demo](docs/images/demo-vendor-360.gif)

## Security
Instance-based authorization checks (creator vs approver vs admin) using a check class (`ZCL_VND_AUTH`). In production, wire to **IAM roles** to restrict actions and sensitive fields.

## Stretch Highlights
- **Analytics**: `ZI_VND_RISK_CUBE` + `ZC_VND_RISK_QUERY`
- **Jobs**: `ZCL_VND_JOB_REASSESS` for periodic risk updates
- **Integration**: `ZCL_VND_HTTP_KYC` to call external KYC provider

