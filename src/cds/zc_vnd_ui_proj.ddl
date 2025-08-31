
@EndUserText.label: 'Projections for UI'
define root view entity ZC_VND_ONB_REQ
  as projection on ZI_VND_ONB_REQ
{
  key OnbUUID,
      VendorName,
      Country,
      CreatedBy,
      CreatedAt,
      Status,
      RiskScore
}

define view entity ZC_VND_DOC
  as projection on ZI_VND_DOC
{
  key DocUUID,
      OnbUUID,
      DocType,
      DocStatus,
      Notes
}

define view entity ZC_VND_BANK
  as projection on ZI_VND_BANK
{
  key BankUUID,
      OnbUUID,
      IBAN,
      BankName,
      Verified
}

define view entity ZC_VND_RISK
  as projection on ZI_VND_RISK
{
  key RiskUUID,
      OnbUUID,
      AssessedAt,
      Score,
      Reason
}
