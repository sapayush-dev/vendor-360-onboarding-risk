
CLASS zcl_vnd_job_reassess DEFINITION PUBLIC FINAL.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PRIVATE SECTION.
    CLASS-METHODS run_core.
ENDCLASS.

CLASS zcl_vnd_job_reassess IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    run_core( ).
    out->write( |Reassessment run finished.| ).
  ENDMETHOD.

  METHOD run_core.
    " TODO: Select active onboardings and create risk entries via EML
  ENDMETHOD.
ENDCLASS.
