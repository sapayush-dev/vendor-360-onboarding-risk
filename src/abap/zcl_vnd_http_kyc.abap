
CLASS zcl_vnd_http_kyc DEFINITION PUBLIC FINAL.
  PUBLIC SECTION.
    CONSTANTS c_dest TYPE string VALUE 'KYC_V360'.
    CLASS-METHODS verify_vendor
      IMPORTING i_onb_uuid TYPE sysuuid_x16
      RETURNING VALUE(rv_ok) TYPE abap_bool.
  PRIVATE SECTION.
    CLASS-METHODS get_client RETURNING VALUE(ro_client) TYPE REF TO if_web_http_client.
ENDCLASS.

CLASS zcl_vnd_http_kyc IMPLEMENTATION.
  METHOD get_client.
    ro_client = cl_web_http_client_manager=>create_by_http_destination( i_destination = c_dest ).
  ENDMETHOD.

  METHOD verify_vendor.
    DATA(lo_client) = get_client( ).
    DATA(lo_req) = lo_client->get_http_request( ).
    lo_req->set_header_field( i_name = 'Content-Type' i_value = 'application/json' ).
    lo_req->set_text( |{{"onb_uuid":"{ i_onb_uuid }"}}| ).
    DATA(lo_resp) = lo_client->execute( if_web_http_client=>post ).
    rv_ok = xsdbool( lo_resp->get_status( ) < 300 ).
  ENDMETHOD.
ENDCLASS.
