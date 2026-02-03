CLASS /GLB/ZCL_EXCEL_STYLE_COLOR DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

*"* public components of class /GLB/ZCL_EXCEL_STYLE_COLOR
*"* do not include other source files here!!!
    CONSTANTS c_black TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FF000000'. "#EC NOTEXT
    CONSTANTS c_blue TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FF0000FF'. "#EC NOTEXT
    CONSTANTS c_darkblue TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FF000080'. "#EC NOTEXT
    CONSTANTS c_darkgreen TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FF008000'. "#EC NOTEXT
    CONSTANTS c_darkred TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FF800000'. "#EC NOTEXT
    CONSTANTS c_darkyellow TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FF808000'. "#EC NOTEXT
    CONSTANTS c_gray TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FFCCCCCC'. "#EC NOTEXT
    CONSTANTS c_green TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FF00FF00'. "#EC NOTEXT
    CONSTANTS c_red TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FFFF0000'. "#EC NOTEXT
    CONSTANTS c_white TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FFFFFFFF'. "#EC NOTEXT
    CONSTANTS c_yellow TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB VALUE 'FFFFFF00'. "#EC NOTEXT
    CONSTANTS c_theme_dark1 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 0. "#EC NOTEXT
    CONSTANTS c_theme_light1 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 1. "#EC NOTEXT
    CONSTANTS c_theme_dark2 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 2. "#EC NOTEXT
    CONSTANTS c_theme_light2 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 3. "#EC NOTEXT
    CONSTANTS c_theme_accent1 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 4. "#EC NOTEXT
    CONSTANTS c_theme_accent2 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 5. "#EC NOTEXT
    CONSTANTS c_theme_accent3 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 6. "#EC NOTEXT
    CONSTANTS c_theme_accent4 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 7. "#EC NOTEXT
    CONSTANTS c_theme_accent5 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 8. "#EC NOTEXT
    CONSTANTS c_theme_accent6 TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 9. "#EC NOTEXT
    CONSTANTS c_theme_hyperlink TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 10. "#EC NOTEXT
    CONSTANTS c_theme_hyperlink_followed TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE 11. "#EC NOTEXT
    CONSTANTS c_theme_not_set TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME VALUE -1. "#EC NOTEXT
    CONSTANTS c_indexed_not_set TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX VALUE -1. "#EC NOTEXT
    CONSTANTS c_indexed_sys_foreground TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX VALUE 64. "#EC NOTEXT

    CLASS-METHODS create_new_argb
      IMPORTING
        !ip_red              TYPE /GLB/ZEXCEL_STYLE_COLOR_COMP
        !ip_green            TYPE /GLB/ZEXCEL_STYLE_COLOR_COMP
        !ip_blu              TYPE /GLB/ZEXCEL_STYLE_COLOR_COMP
      RETURNING
        VALUE(ep_color_argb) TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB .
    CLASS-METHODS create_new_arbg_int
      IMPORTING
        !iv_red              TYPE numeric
        !iv_green            TYPE numeric
        !iv_blue             TYPE numeric
      RETURNING
        VALUE(rv_color_argb) TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB .
*"* protected components of class /GLB/ZCL_EXCEL_STYLE_COLOR
*"* do not include other source files here!!!
*"* protected components of class /GLB/ZCL_EXCEL_STYLE_COLOR
*"* do not include other source files here!!!
  PROTECTED SECTION.
  PRIVATE SECTION.

*"* private components of class /GLB/ZCL_EXCEL_STYLE_COLOR
*"* do not include other source files here!!!
    CONSTANTS c_alpha TYPE c LENGTH 2 VALUE 'FF'.           "#EC NOTEXT
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_STYLE_COLOR IMPLEMENTATION.


  METHOD create_new_arbg_int.
    DATA: lv_red        TYPE int1,
          lv_green      TYPE int1,
          lv_blue       TYPE int1,
          lv_hex        TYPE x,
          lv_char_red   TYPE /GLB/ZEXCEL_STYLE_COLOR_COMP,
          lv_char_green TYPE /GLB/ZEXCEL_STYLE_COLOR_COMP,
          lv_char_blue  TYPE /GLB/ZEXCEL_STYLE_COLOR_COMP.

    lv_red    = iv_red MOD 256.
    lv_green  = iv_green MOD 256.
    lv_blue   = iv_blue  MOD 256.

    lv_hex        = lv_red.
    lv_char_red   = lv_hex.

    lv_hex        = lv_green.
    lv_char_green = lv_hex.

    lv_hex        = lv_blue.
    lv_char_blue  = lv_hex.


    CONCATENATE /GLB/ZCL_EXCEL_STYLE_COLOR=>c_alpha lv_char_red lv_char_green lv_char_blue INTO rv_color_argb.


  ENDMETHOD.


  METHOD create_new_argb.

    CONCATENATE /GLB/ZCL_EXCEL_STYLE_COLOR=>c_alpha ip_red ip_green ip_blu INTO ep_color_argb.

  ENDMETHOD.
ENDCLASS.
