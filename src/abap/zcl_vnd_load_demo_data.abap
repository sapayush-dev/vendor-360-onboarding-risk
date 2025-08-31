
CLASS zcl_vnd_load_demo_data DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_vnd_load_demo_data IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    out->write( |Loading demo onboarding requests...| ).
    " TODO: Insert demo rows via RAP saver/EML
    out->write( |Done.| ).
  ENDMETHOD.
ENDCLASS.
