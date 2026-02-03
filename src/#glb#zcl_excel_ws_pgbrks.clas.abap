CLASS /GLB/ZCL_EXCEL_WS_PGBRKS DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES:
      BEGIN OF ts_pagebreak_at ,
        cell_row    TYPE /GLB/ZEXCEL_CELL_ROW,
        cell_column TYPE /GLB/ZEXCEL_CELL_COLUMN,
      END OF ts_pagebreak_at .
    TYPES:
      tt_pagebreak_at TYPE HASHED TABLE OF  ts_pagebreak_at WITH UNIQUE KEY cell_row cell_column .

    METHODS add_pagebreak
      IMPORTING
        !ip_column TYPE simple
        !ip_row    TYPE /GLB/ZEXCEL_CELL_ROW
      RAISING
        /GLB/ZCX_EXCEL .
    METHODS get_all_pagebreaks
      RETURNING
        VALUE(rt_pagebreaks) TYPE tt_pagebreak_at .
  PROTECTED SECTION.

    DATA mt_pagebreaks TYPE tt_pagebreak_at .
  PRIVATE SECTION.
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_WS_PGBRKS IMPLEMENTATION.


  METHOD add_pagebreak.
    DATA: ls_pagebreak      LIKE LINE OF me->mt_pagebreaks.

    ls_pagebreak-cell_row    = ip_row.
    ls_pagebreak-cell_column = /GLB/ZCL_EXCEL_COMMON=>convert_column2int( ip_column ).

    INSERT ls_pagebreak INTO TABLE me->mt_pagebreaks.


  ENDMETHOD.


  METHOD get_all_pagebreaks.
    rt_pagebreaks = me->mt_pagebreaks.
  ENDMETHOD.
ENDCLASS.
