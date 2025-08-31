
@EndUserText.label: 'Onboarding Request (Root)'
define root view entity ZI_VND_ONB_REQ
  as select from zt_vnd_onb_req
{
  key uuid          as OnbUUID,
      vendor_name   as VendorName,
      country       as Country,
      created_by    as CreatedBy,
      created_at    as CreatedAt,
      status        as Status,
      risk_score    as RiskScore
}
