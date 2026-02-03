*"* use this source file for any type declarations (class
*"* definitions, interfaces or data types) you need for method
*"* implementation or private method's signature

TYPES ty_style_type TYPE c LENGTH 1.

TYPES: BEGIN OF ts_alv_types,
         seoclass TYPE seoclsname,
         clsname  TYPE seoclsname,
       END OF ts_alv_types,
       tt_alv_types TYPE HASHED TABLE OF ts_alv_types WITH UNIQUE KEY seoclass.

TYPES: BEGIN OF ts_sort_values,
         fieldname    TYPE fieldname,
         row_int      TYPE /GLB/ZEXCEL_CELL_ROW,
         value        TYPE REF TO data,
         new          TYPE flag,
         sort_level   TYPE int4,
         is_collapsed TYPE flag,
       END OF ts_sort_values,

       tt_sort_values TYPE HASHED TABLE OF ts_sort_values WITH UNIQUE KEY primary_key COMPONENTS fieldname
                                                          WITH NON-UNIQUE SORTED KEY collapsed COMPONENTS is_collapsed fieldname
                                                          ##TABKEY[PRIMARY_KEY][COLLAPSED].
TYPES: BEGIN OF ts_subtotal_rows,
         row_int       TYPE /GLB/ZEXCEL_CELL_ROW,
         row_int_start TYPE /GLB/ZEXCEL_CELL_ROW,
         columnname    TYPE fieldname,
       END OF ts_subtotal_rows,

       tt_subtotal_rows TYPE HASHED TABLE OF ts_subtotal_rows WITH UNIQUE KEY row_int.

TYPES: BEGIN OF ts_styles,
         type      TYPE ty_style_type,
         alignment TYPE /GLB/ZEXCEL_ALIGNMENT,
         inttype   TYPE abap_typekind,
         decimals  TYPE int1,
         style     TYPE REF TO /GLB/ZCL_EXCEL_STYLE,
         guid      TYPE /GLB/ZEXCEL_CELL_STYLE,
       END OF ts_styles,
       tt_styles TYPE HASHED TABLE OF ts_styles WITH UNIQUE KEY primary_key COMPONENTS type alignment inttype decimals
                                                WITH NON-UNIQUE SORTED KEY guid COMPONENTS guid .

TYPES: BEGIN OF ts_color_styles,
         guid_old  TYPE /GLB/ZEXCEL_CELL_STYLE,
         fontcolor TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB,
         fillcolor TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB,
         style_new TYPE REF TO /GLB/ZCL_EXCEL_STYLE,
       END OF ts_color_styles,

       tt_color_styles TYPE HASHED TABLE OF ts_color_styles  WITH UNIQUE KEY guid_old fontcolor fillcolor.
