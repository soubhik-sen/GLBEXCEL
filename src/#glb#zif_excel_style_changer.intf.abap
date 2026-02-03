INTERFACE /GLB/ZIF_EXCEL_STYLE_CHANGER
  PUBLIC .

  METHODS apply
    IMPORTING
      ip_worksheet   TYPE REF TO /GLB/ZCL_EXCEL_WORKSHEET
      ip_column      TYPE simple
      ip_row         TYPE /GLB/ZEXCEL_CELL_ROW
    RETURNING
      VALUE(ep_guid) TYPE /GLB/ZEXCEL_CELL_STYLE
    RAISING
      /GLB/ZCX_EXCEL.
  METHODS get_guid
    RETURNING
      VALUE(result) TYPE /GLB/ZEXCEL_CELL_STYLE.
  METHODS set_complete
    IMPORTING
      ip_complete   TYPE /GLB/ZEXCEL_S_CSTYLE_COMPLETE
      ip_xcomplete  TYPE /GLB/ZEXCEL_S_CSTYLEX_COMPLETE
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_font
    IMPORTING
      ip_font       TYPE /GLB/ZEXCEL_S_CSTYLE_FONT
      ip_xfont      TYPE /GLB/ZEXCEL_S_CSTYLEX_FONT OPTIONAL
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_fill
    IMPORTING
      ip_fill       TYPE /GLB/ZEXCEL_S_CSTYLE_FILL
      ip_xfill      TYPE /GLB/ZEXCEL_S_CSTYLEX_FILL OPTIONAL
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_borders
    IMPORTING
      ip_borders    TYPE /GLB/ZEXCEL_S_CSTYLE_BORDERS
      ip_xborders   TYPE /GLB/ZEXCEL_S_CSTYLEX_BORDERS OPTIONAL
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_alignment
    IMPORTING
      ip_alignment  TYPE /GLB/ZEXCEL_S_CSTYLE_ALIGNMENT
      ip_xalignment TYPE /GLB/ZEXCEL_S_CSTYLEX_ALIGN OPTIONAL
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_protection
    IMPORTING
      ip_protection  TYPE /GLB/ZEXCEL_S_CSTYLE_PROT
      ip_xprotection TYPE /GLB/ZEXCEL_S_CSTYLEX_PROT OPTIONAL
    RETURNING
      VALUE(result)  TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_borders_all
    IMPORTING
      ip_borders_allborders  TYPE /GLB/ZEXCEL_S_CSTYLE_BORDER
      ip_xborders_allborders TYPE /GLB/ZEXCEL_S_CSTYLEX_BORDER OPTIONAL
    RETURNING
      VALUE(result)          TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_borders_diagonal
    IMPORTING
      ip_borders_diagonal  TYPE /GLB/ZEXCEL_S_CSTYLE_BORDER
      ip_xborders_diagonal TYPE /GLB/ZEXCEL_S_CSTYLEX_BORDER OPTIONAL
    RETURNING
      VALUE(result)        TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_borders_down
    IMPORTING
      ip_borders_down  TYPE /GLB/ZEXCEL_S_CSTYLE_BORDER
      ip_xborders_down TYPE /GLB/ZEXCEL_S_CSTYLEX_BORDER OPTIONAL
    RETURNING
      VALUE(result)    TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_borders_left
    IMPORTING
      ip_borders_left  TYPE /GLB/ZEXCEL_S_CSTYLE_BORDER
      ip_xborders_left TYPE /GLB/ZEXCEL_S_CSTYLEX_BORDER OPTIONAL
    RETURNING
      VALUE(result)    TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_borders_right
    IMPORTING
      ip_borders_right  TYPE /GLB/ZEXCEL_S_CSTYLE_BORDER
      ip_xborders_right TYPE /GLB/ZEXCEL_S_CSTYLEX_BORDER OPTIONAL
    RETURNING
      VALUE(result)     TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_complete_borders_top
    IMPORTING
      ip_borders_top  TYPE /GLB/ZEXCEL_S_CSTYLE_BORDER
      ip_xborders_top TYPE /GLB/ZEXCEL_S_CSTYLEX_BORDER OPTIONAL
    RETURNING
      VALUE(result)   TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_number_format
    IMPORTING
      value         TYPE /GLB/ZEXCEL_NUMBER_FORMAT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_bold
    IMPORTING
      value         TYPE flag
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_color
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_color_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_color_indexed
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_color_theme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_color_tint
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_family
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_FONT_FAMILY
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_italic
    IMPORTING
      value         TYPE flag
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_name
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_FONT_NAME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_scheme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_FONT_SCHEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_size
    IMPORTING
      value         TYPE numeric
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_strikethrough
    IMPORTING
      value         TYPE flag
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_underline
    IMPORTING
      value         TYPE flag
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_font_underline_mode
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_FONT_UL
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_filltype
    IMPORTING
      value         TYPE /GLB/ZEXCEL_FILL_TYPE
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_rotation
    IMPORTING
      value         TYPE /GLB/ZEXCEL_ROTATION
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_fgcolor
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_fgcolor_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_fgcolor_indexed
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_fgcolor_theme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_fgcolor_tint
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_bgcolor
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_bgcolor_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_bgcolor_indexed
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_bgcolor_theme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_bgcolor_tint
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_type
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-type
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_degree
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-degree
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_bottom
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-bottom
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_left
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-left
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_top
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-top
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_right
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-right
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_position1
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-position1
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_position2
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-position2
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_fill_gradtype_position3
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_GRADIENT_TYPE-position3
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_diagonal_mode
    IMPORTING
      value         TYPE /GLB/ZEXCEL_DIAGONAL
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_alignment_horizontal
    IMPORTING
      value         TYPE /GLB/ZEXCEL_ALIGNMENT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_alignment_vertical
    IMPORTING
      value         TYPE /GLB/ZEXCEL_ALIGNMENT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_alignment_textrotation
    IMPORTING
      value         TYPE /GLB/ZEXCEL_TEXT_ROTATION
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_alignment_wraptext
    IMPORTING
      value         TYPE flag
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_alignment_shrinktofit
    IMPORTING
      value         TYPE flag
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_alignment_indent
    IMPORTING
      value         TYPE /GLB/ZEXCEL_INDENT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_protection_hidden
    IMPORTING
      value         TYPE /GLB/ZEXCEL_CELL_PROTECTION
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_protection_locked
    IMPORTING
      value         TYPE /GLB/ZEXCEL_CELL_PROTECTION
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_allborders_style
    IMPORTING
      value         TYPE /GLB/ZEXCEL_BORDER
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_allborders_color
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_allbo_color_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_allbo_color_indexe
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_allbo_color_theme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_allbo_color_tint
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_diagonal_style
    IMPORTING
      value         TYPE /GLB/ZEXCEL_BORDER
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_diagonal_color
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_diagonal_color_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_diagonal_color_ind
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_diagonal_color_the
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_diagonal_color_tin
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_down_style
    IMPORTING
      value         TYPE /GLB/ZEXCEL_BORDER
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_down_color
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_down_color_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_down_color_indexed
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_down_color_theme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_down_color_tint
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_left_style
    IMPORTING
      value         TYPE /GLB/ZEXCEL_BORDER
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_left_color
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_left_color_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_left_color_indexed
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_left_color_theme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_left_color_tint
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_right_style
    IMPORTING
      value         TYPE /GLB/ZEXCEL_BORDER
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_right_color
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_right_color_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_right_color_indexe
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_right_color_theme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_right_color_tint
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_top_style
    IMPORTING
      value         TYPE /GLB/ZEXCEL_BORDER
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_top_color
    IMPORTING
      value         TYPE /GLB/ZEXCEL_S_STYLE_COLOR
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_top_color_rgb
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_ARGB
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_top_color_indexed
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_IDX
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_top_color_theme
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_THEME
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  METHODS set_borders_top_color_tint
    IMPORTING
      value         TYPE /GLB/ZEXCEL_STYLE_COLOR_TINT
    RETURNING
      VALUE(result) TYPE REF TO /GLB/ZIF_EXCEL_STYLE_CHANGER.
  DATA: complete_style  TYPE /GLB/ZEXCEL_S_CSTYLE_COMPLETE READ-ONLY,
        complete_stylex TYPE /GLB/ZEXCEL_S_CSTYLEX_COMPLETE READ-ONLY.
ENDINTERFACE.
