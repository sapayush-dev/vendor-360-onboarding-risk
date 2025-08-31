
CLASS zcl_vnd_rules_test DEFINITION PUBLIC FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS test_risk_calc FOR TESTING.
ENDCLASS.

CLASS zcl_vnd_rules_test IMPLEMENTATION.
  METHOD test_risk_calc.
    DATA(score) = zcl_vnd_risk_engine=>calculate_score(
      i_country = 'LOW' i_docs_ok = abap_true i_bank_ok = abap_true ).
    cl_abap_unit_assert=>assert_true( act = xsdbool( score < 50 ) ).
  ENDMETHOD.
ENDCLASS.
