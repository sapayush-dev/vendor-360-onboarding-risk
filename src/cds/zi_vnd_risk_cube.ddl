
@EndUserText.label: 'Vendor Risk Cube'
@Analytics.dataCategory: #CUBE
define view entity ZI_VND_RISK_CUBE
  as select from ZI_VND_ONB_REQ as Onb
{
  key Onb.Country       as Country,
      @DefaultAggregation: #AVG
      Onb.RiskScore     as AvgRisk,
      @DefaultAggregation: #COUNT
      Onb.OnbUUID       as Requests
}
