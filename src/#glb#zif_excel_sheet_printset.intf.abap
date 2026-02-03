INTERFACE /GLB/ZIF_EXCEL_SHEET_PRINTSET
  PUBLIC .


  CONSTANTS gcv_print_title_name TYPE string VALUE '_xlnm.Print_Titles'. "#EC NOTEXT

  METHODS set_print_repeat_columns
    IMPORTING
      !iv_columns_from TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA
      !iv_columns_to   TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA
    RAISING
      /GLB/ZCX_EXCEL .
  METHODS set_print_repeat_rows
    IMPORTING
      !iv_rows_from TYPE /GLB/ZEXCEL_CELL_ROW
      !iv_rows_to   TYPE /GLB/ZEXCEL_CELL_ROW
    RAISING
      /GLB/ZCX_EXCEL .
  METHODS get_print_repeat_columns
    EXPORTING
      !ev_columns_from TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA
      !ev_columns_to   TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA .
  METHODS get_print_repeat_rows
    EXPORTING
      !ev_rows_from TYPE /GLB/ZEXCEL_CELL_ROW
      !ev_rows_to   TYPE /GLB/ZEXCEL_CELL_ROW .
  METHODS clear_print_repeat_columns .
  METHODS clear_print_repeat_rows .
ENDINTERFACE.
