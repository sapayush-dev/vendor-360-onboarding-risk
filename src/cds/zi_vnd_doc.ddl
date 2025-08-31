
@EndUserText.label: 'KYC Document (Child)'
define view entity ZI_VND_DOC
  as select from zt_vnd_doc
{
  key uuid         as DocUUID,
      onb_uuid     as OnbUUID,
      doc_type     as DocType,
      doc_status   as DocStatus,
      notes        as Notes
}
association to parent ZI_VND_ONB_REQ as _Onboarding on _Onboarding.OnbUUID = ZI_VND_DOC.OnbUUID;
