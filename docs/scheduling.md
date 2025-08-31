
# Scheduling Risk Reassessment

**Manual**: Run `ZCL_VND_JOB_REASSESS` (IF_OO_ADT_CLASSRUN).

**APJ** (recommended):
1. Implement runtime interface supported by your release (e.g., IF_APJ_RT_EXECUTE) in `ZCL_VND_JOB_REASSESS`.
2. Add to job catalog if required.
3. Use Fiori **Schedule Jobs** to run daily at 02:00.
4. Job logic calls risk engine and creates a new RiskAssessment entry per vendor when thresholds change.
