CLASS /GLB/ZCL_EXCEL_WORKSHEETS DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

*"* public components of class /GLB/ZCL_EXCEL_WORKSHEETS
*"* do not include other source files here!!!
  PUBLIC SECTION.

    DATA active_worksheet TYPE /GLB/ZEXCEL_ACTIVE_WORKSHEET VALUE 1. "#EC NOTEXT .  .  .  .  .  .  .  .  . " .
    DATA name TYPE /GLB/ZEXCEL_WORKSHEETS_NAME VALUE 'Worksheets'. "#EC NOTEXT .  .  .  .  .  .  .  .  . " .

    METHODS add
      IMPORTING
        !ip_worksheet TYPE REF TO /GLB/ZCL_EXCEL_WORKSHEET .
    METHODS clear .
    METHODS constructor .
    METHODS get
      IMPORTING
        !ip_index           TYPE /GLB/ZEXCEL_ACTIVE_WORKSHEET
      RETURNING
        VALUE(eo_worksheet) TYPE REF TO /GLB/ZCL_EXCEL_WORKSHEET .
    METHODS get_iterator
      RETURNING
        VALUE(eo_iterator) TYPE REF TO /GLB/ZCL_EXCEL_COLL_ITER .
    METHODS is_empty
      RETURNING
        VALUE(is_empty) TYPE flag .
    METHODS remove
      IMPORTING
        !ip_worksheet TYPE REF TO /GLB/ZCL_EXCEL_WORKSHEET .
    METHODS size
      RETURNING
        VALUE(ep_size) TYPE i .
*"* protected components of class /GLB/ZCL_EXCEL_WORKSHEETS
*"* do not include other source files here!!!
  PROTECTED SECTION.
*"* private components of class /GLB/ZCL_EXCEL_WORKSHEETS
*"* do not include other source files here!!!
  PRIVATE SECTION.

    DATA worksheets TYPE REF TO /GLB/ZCL_EXCEL_COLLECTION .
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_WORKSHEETS IMPLEMENTATION.


  METHOD add.

    worksheets->add( ip_worksheet ).

  ENDMETHOD.


  METHOD clear.

    worksheets->clear( ).

  ENDMETHOD.


  METHOD constructor.

    CREATE OBJECT worksheets.

  ENDMETHOD.


  METHOD get.

    DATA lv_index TYPE i.
    lv_index = ip_index.
    eo_worksheet ?= worksheets->get( lv_index ).

  ENDMETHOD.


  METHOD get_iterator.

    eo_iterator ?= worksheets->get_iterator( ).

  ENDMETHOD.


  METHOD is_empty.

    is_empty = worksheets->is_empty( ).

  ENDMETHOD.


  METHOD remove.

    worksheets->remove( ip_worksheet ).

  ENDMETHOD.


  METHOD size.

    ep_size = worksheets->size( ).

  ENDMETHOD.
ENDCLASS.
