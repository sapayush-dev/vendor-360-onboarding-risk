
@EndUserText.label: 'Vendor Risk Query'
@Analytics.query: true
define view entity ZC_VND_RISK_QUERY
  as projection on ZI_VND_RISK_CUBE
{
  Country,
  AvgRisk,
  Requests
}
