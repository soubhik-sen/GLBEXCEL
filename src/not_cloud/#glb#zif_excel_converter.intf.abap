INTERFACE /GLB/ZIF_EXCEL_CONVERTER
  PUBLIC .


  METHODS can_convert_object
    IMPORTING
      !io_object TYPE REF TO object
    RAISING
      /GLB/ZCX_EXCEL .
  METHODS create_fieldcatalog
    IMPORTING
      !is_option       TYPE /GLB/ZEXCEL_S_CONVERTER_OPTION
      !io_object       TYPE REF TO object
      !it_table        TYPE STANDARD TABLE
    EXPORTING
      !es_layout       TYPE /GLB/ZEXCEL_S_CONVERTER_LAYO
      !et_fieldcatalog TYPE /GLB/ZEXCEL_T_CONVERTER_FCAT
      !eo_table        TYPE REF TO data
      !et_colors       TYPE /GLB/ZEXCEL_T_CONVERTER_COL
      !et_filter       TYPE /GLB/ZEXCEL_T_CONVERTER_FIL
    RAISING
      /GLB/ZCX_EXCEL .

   METHODS get_supported_class
     RETURNING VALUE(rv_supported_class) TYPE seoclsname.
ENDINTERFACE.
