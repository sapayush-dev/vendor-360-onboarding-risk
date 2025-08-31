
# API Integration (KYC Provider)

Destination: `KYC_V360`

- `ZCL_VND_HTTP_KYC` posts vendor data to the provider and receives a verification response.
- On success, system updates doc statuses and risk score via the risk engine.
- Replace with your real provider schema; class is scaffolded and testable.
