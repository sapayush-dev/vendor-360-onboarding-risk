
# Security

- RAP behavior: `authorization master ( instance )` on root entity for instance-based checks.
- `ZCL_VND_AUTH` determines permissions:
  - Requester: edit draft, submit
  - Approver: approve/reject/reassess
  - Admin: manage lookups
- Map system users to IAM roles; evaluate in action implementations.
