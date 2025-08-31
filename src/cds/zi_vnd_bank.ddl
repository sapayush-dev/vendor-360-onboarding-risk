
@EndUserText.label: 'Bank Account (Child)'
define view entity ZI_VND_BANK
  as select from zt_vnd_bank
{
  key uuid        as BankUUID,
      onb_uuid    as OnbUUID,
      iban        as IBAN,
      bank_name   as BankName,
      verified    as Verified
}
association to parent ZI_VND_ONB_REQ as _Onboarding on _Onboarding.OnbUUID = ZI_VND_BANK.OnbUUID;
