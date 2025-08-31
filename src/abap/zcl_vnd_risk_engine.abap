
CLASS zcl_vnd_risk_engine DEFINITION PUBLIC FINAL.
  PUBLIC SECTION.
    CLASS-METHODS calculate_score
      IMPORTING i_country TYPE string i_docs_ok TYPE abap_bool i_bank_ok TYPE abap_bool
      RETURNING VALUE(rv_score) TYPE decfloat16.
ENDCLASS.

CLASS zcl_vnd_risk_engine IMPLEMENTATION.
  METHOD calculate_score.
    DATA(score) = 50.
    IF i_docs_ok = abap_true. score = score - 15. ENDIF.
    IF i_bank_ok = abap_true. score = score - 15. ENDIF.
    IF i_country = 'HIGH_RISK'. score = score + 20. ENDIF.
    rv_score = nmax( val1 = 0 val2 = nmin( val1 = 100 val2 = score ) ).
  ENDMETHOD.
ENDCLASS.
