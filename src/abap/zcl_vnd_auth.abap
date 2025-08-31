
CLASS zcl_vnd_auth DEFINITION PUBLIC FINAL.
  PUBLIC SECTION.
    CLASS-METHODS is_approver IMPORTING i_user TYPE syuname RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_vnd_auth IMPLEMENTATION.
  METHOD is_approver.
    rv_ok = xsdbool( i_user CP 'A*' ).
  ENDMETHOD.
ENDCLASS.
