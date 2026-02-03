CLASS /GLB/ZCL_EXCEL_STYLE_FONT DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
*"* public components of class /GLB/ZCL_EXCEL_STYLE_FONT
*"* do not include other source files here!!!

    DATA bold TYPE flag .
    DATA color TYPE /GLB/ZEXCEL_S_STYLE_COLOR .
    CONSTANTS c_family_decorative TYPE /GLB/ZEXCEL_STYLE_FONT_FAMILY VALUE 5. "#EC NOTEXT
    CONSTANTS c_family_modern TYPE /GLB/ZEXCEL_STYLE_FONT_FAMILY VALUE 3. "#EC NOTEXT
    CONSTANTS c_family_none TYPE /GLB/ZEXCEL_STYLE_FONT_FAMILY VALUE 0. "#EC NOTEXT
    CONSTANTS c_family_roman TYPE /GLB/ZEXCEL_STYLE_FONT_FAMILY VALUE 1. "#EC NOTEXT
    CONSTANTS c_family_script TYPE /GLB/ZEXCEL_STYLE_FONT_FAMILY VALUE 4. "#EC NOTEXT
    CONSTANTS c_family_swiss TYPE /GLB/ZEXCEL_STYLE_FONT_FAMILY VALUE 2. "#EC NOTEXT
    CONSTANTS c_name_arial TYPE /GLB/ZEXCEL_STYLE_FONT_NAME VALUE 'Arial'. "#EC NOTEXT
    CONSTANTS c_name_calibri TYPE /GLB/ZEXCEL_STYLE_FONT_NAME VALUE 'Calibri'. "#EC NOTEXT
    CONSTANTS c_name_cambria TYPE /GLB/ZEXCEL_STYLE_FONT_NAME VALUE 'Cambria'. "#EC NOTEXT
    CONSTANTS c_name_roman TYPE /GLB/ZEXCEL_STYLE_FONT_NAME VALUE 'Times New Roman'. "#EC NOTEXT
    CONSTANTS c_scheme_major TYPE /GLB/ZEXCEL_STYLE_FONT_SCHEME VALUE 'major'. "#EC NOTEXT
    CONSTANTS c_scheme_none TYPE /GLB/ZEXCEL_STYLE_FONT_SCHEME VALUE ''. "#EC NOTEXT
    CONSTANTS c_scheme_minor TYPE /GLB/ZEXCEL_STYLE_FONT_SCHEME VALUE 'minor'. "#EC NOTEXT
    CONSTANTS c_underline_double TYPE /GLB/ZEXCEL_STYLE_FONT_UL VALUE 'double'. "#EC NOTEXT
    CONSTANTS c_underline_doubleaccounting TYPE /GLB/ZEXCEL_STYLE_FONT_UL VALUE 'doubleAccounting'. "#EC NOTEXT
    CONSTANTS c_underline_none TYPE /GLB/ZEXCEL_STYLE_FONT_UL VALUE 'none'. "#EC NOTEXT
    CONSTANTS c_underline_single TYPE /GLB/ZEXCEL_STYLE_FONT_UL VALUE 'single'. "#EC NOTEXT
    CONSTANTS c_underline_singleaccounting TYPE /GLB/ZEXCEL_STYLE_FONT_UL VALUE 'singleAccounting'. "#EC NOTEXT
    DATA family TYPE /GLB/ZEXCEL_STYLE_FONT_FAMILY VALUE 2. "#EC NOTEXT .  .  .  .  .  .  .  .  .  .  .  . " .
    DATA italic TYPE flag .
    DATA name TYPE /GLB/ZEXCEL_STYLE_FONT_NAME VALUE 'Calibri'. "#EC NOTEXT .  .  .  .  .  .  .  .  .  .  .  . " .
    DATA scheme TYPE /GLB/ZEXCEL_STYLE_FONT_SCHEME VALUE 'minor'. "#EC NOTEXT .  .  .  .  .  .  .  .  .  .  .  . " .
    DATA size TYPE /GLB/ZEXCEL_STYLE_FONT_SIZE VALUE 11. "#EC NOTEXT .  .  .  .  .  .  .  .  .  .  .  . " .
    DATA strikethrough TYPE flag .
    DATA underline TYPE flag .
    DATA underline_mode TYPE /GLB/ZEXCEL_STYLE_FONT_UL .

    METHODS constructor .
    METHODS get_structure
      RETURNING
        VALUE(es_font) TYPE /GLB/ZEXCEL_S_STYLE_FONT .
    METHODS calculate_text_width
      IMPORTING
        !i_text        TYPE /GLB/ZEXCEL_CELL_VALUE
      RETURNING
        VALUE(r_width) TYPE i .
*"* protected components of class /GLB/ZCL_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
*"* protected components of class /GLB/ZCL_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
  PROTECTED SECTION.
  PRIVATE SECTION.
*"* private components of class /GLB/ZCL_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_STYLE_FONT IMPLEMENTATION.


  METHOD calculate_text_width.
    " Addition to solve issue #120, contribution by Stefan Schmoecker
    r_width = strlen( i_text ).
    " use scale factor based on default 11
    " ( don't know where defaultsetting is stored currently )
    r_width = r_width * me->size / 11.
  ENDMETHOD.


  METHOD constructor.
    me->color-rgb       = /GLB/ZCL_EXCEL_STYLE_COLOR=>c_black.
    me->color-theme     = /GLB/ZCL_EXCEL_STYLE_COLOR=>c_theme_not_set.
    me->color-indexed   = /GLB/ZCL_EXCEL_STYLE_COLOR=>c_indexed_not_set.
    me->scheme          = /GLB/ZCL_EXCEL_STYLE_FONT=>c_scheme_minor.
    me->underline_mode  = /GLB/ZCL_EXCEL_STYLE_FONT=>c_underline_single.
  ENDMETHOD.


  METHOD get_structure.

    es_font-bold            = me->bold.
    es_font-italic          = me->italic.
    es_font-underline       = me->underline.
    es_font-underline_mode  = me->underline_mode.
    es_font-strikethrough   = me->strikethrough.
    es_font-size            = me->size.
    es_font-color           = me->color.
    es_font-name            = me->name.
    es_font-family          = me->family.
    es_font-scheme          = me->scheme.

  ENDMETHOD.
ENDCLASS.
