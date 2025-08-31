
@EndUserText.label: 'Risk Assessment (Child)'
define view entity ZI_VND_RISK
  as select from zt_vnd_risk
{
  key uuid        as RiskUUID,
      onb_uuid    as OnbUUID,
      assessed_at as AssessedAt,
      score       as Score,
      reason      as Reason
}
association to parent ZI_VND_ONB_REQ as _Onboarding on _Onboarding.OnbUUID = ZI_VND_RISK.OnbUUID;
