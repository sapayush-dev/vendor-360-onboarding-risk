
# Architecture

## Domain
- OnboardingRequest (root): requester, vendor basic, status, risk score
- Documents (child): KYC docs, statuses
- BankAccount (child): account/iban, validation status
- RiskAssessment (child): timestamped score + reasons
- Vendor (lookup/projection): core vendor data
- Task (child): tracked actions during onboarding

## Behavior (Managed + Draft)
- Actions: Submit, Approve, Reject, RequestChanges, ReassessRisk
- Determinations: derive risk score; set initial status; timestamps
- Validations: required fields, document completeness, bank checksum stub

## Services
- Single OData V4 UI service exposing multiple projections for Worklist, Vendor 360, Docs, Bank, Risk
- Metadata extensions for multi-facet Object Page and List Reports

## Integration
- HTTP destination `KYC_V360` for external verification (stub class included)

## Analytics
- Risk cube/query for visualizations
