CLASS /GLB/ZCL_EXCEL_STYLE_BORDER DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

*"* public components of class /GLB/ZCL_EXCEL_STYLE_BORDER
*"* do not include other source files here!!!
    DATA border_style TYPE /GLB/ZEXCEL_BORDER .
    DATA border_color TYPE /GLB/ZEXCEL_S_STYLE_COLOR .
    CONSTANTS c_border_none TYPE /GLB/ZEXCEL_BORDER VALUE 'none'. "#EC NOTEXT
    CONSTANTS c_border_dashdot TYPE /GLB/ZEXCEL_BORDER VALUE 'dashDot'. "#EC NOTEXT
    CONSTANTS c_border_dashdotdot TYPE /GLB/ZEXCEL_BORDER VALUE 'dashDotDot'. "#EC NOTEXT
    CONSTANTS c_border_dashed TYPE /GLB/ZEXCEL_BORDER VALUE 'dashed'. "#EC NOTEXT
    CONSTANTS c_border_dotted TYPE /GLB/ZEXCEL_BORDER VALUE 'dotted'. "#EC NOTEXT
    CONSTANTS c_border_double TYPE /GLB/ZEXCEL_BORDER VALUE 'double'. "#EC NOTEXT
    CONSTANTS c_border_hair TYPE /GLB/ZEXCEL_BORDER VALUE 'hair'. "#EC NOTEXT
    CONSTANTS c_border_medium TYPE /GLB/ZEXCEL_BORDER VALUE 'medium'. "#EC NOTEXT
    CONSTANTS c_border_mediumdashdot TYPE /GLB/ZEXCEL_BORDER VALUE 'mediumDashDot'. "#EC NOTEXT
    CONSTANTS c_border_mediumdashdotdot TYPE /GLB/ZEXCEL_BORDER VALUE 'mediumDashDotDot'. "#EC NOTEXT
    CONSTANTS c_border_mediumdashed TYPE /GLB/ZEXCEL_BORDER VALUE 'mediumDashed'. "#EC NOTEXT
    CONSTANTS c_border_slantdashdot TYPE /GLB/ZEXCEL_BORDER VALUE 'slantDashDot'. "#EC NOTEXT
    CONSTANTS c_border_thick TYPE /GLB/ZEXCEL_BORDER VALUE 'thick'. "#EC NOTEXT
    CONSTANTS c_border_thin TYPE /GLB/ZEXCEL_BORDER VALUE 'thin'. "#EC NOTEXT

    METHODS constructor .
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
  PROTECTED SECTION.
*"* private components of class /GLB/ZCL_EXCEL_STYLE_BORDER
*"* do not include other source files here!!!
  PRIVATE SECTION.
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_STYLE_BORDER IMPLEMENTATION.


  METHOD constructor.
    border_style = /GLB/ZCL_EXCEL_STYLE_BORDER=>c_border_none.
    border_color-theme     = /GLB/ZCL_EXCEL_STYLE_COLOR=>c_theme_not_set.
    border_color-indexed   = /GLB/ZCL_EXCEL_STYLE_COLOR=>c_indexed_not_set.
  ENDMETHOD.
ENDCLASS.
