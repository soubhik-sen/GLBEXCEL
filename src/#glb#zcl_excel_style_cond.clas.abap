CLASS /GLB/ZCL_EXCEL_STYLE_COND DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    CLASS zcl_excel_style_conditional DEFINITION LOAD .

*"* public components of class /GLB/ZCL_EXCEL_STYLE_COND
*"* do not include other source files here!!!
    TYPES tv_conditional_show_value TYPE c LENGTH 1.
    TYPES tv_textfunction TYPE string.
    TYPES: BEGIN OF ts_conditional_textfunction,
             text         TYPE string,
             textfunction TYPE tv_textfunction,
             cell_style   TYPE /GLB/ZEXCEL_CELL_STYLE,
           END OF ts_conditional_textfunction.
    CONSTANTS c_cfvo_type_formula TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE VALUE 'formula'. "#EC NOTEXT
    CONSTANTS c_cfvo_type_max TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE VALUE 'max'. "#EC NOTEXT
    CONSTANTS c_cfvo_type_min TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE VALUE 'min'. "#EC NOTEXT
    CONSTANTS c_cfvo_type_number TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE VALUE 'num'. "#EC NOTEXT
    CONSTANTS c_cfvo_type_percent TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE VALUE 'percent'. "#EC NOTEXT
    CONSTANTS c_cfvo_type_percentile TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE VALUE 'percentile'. "#EC NOTEXT
    CONSTANTS c_iconset_3arrows TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '3Arrows'. "#EC NOTEXT
    CONSTANTS c_iconset_3arrowsgray TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '3ArrowsGray'. "#EC NOTEXT
    CONSTANTS c_iconset_3flags TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '3Flags'. "#EC NOTEXT
    CONSTANTS c_iconset_3signs TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '3Signs'. "#EC NOTEXT
    CONSTANTS c_iconset_3symbols TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '3Symbols'. "#EC NOTEXT
    CONSTANTS c_iconset_3symbols2 TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '3Symbols2'. "#EC NOTEXT
    CONSTANTS c_iconset_3trafficlights TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE ''. "#EC NOTEXT
    CONSTANTS c_iconset_3trafficlights2 TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '3TrafficLights2'. "#EC NOTEXT
    CONSTANTS c_iconset_4arrows TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '4Arrows'. "#EC NOTEXT
    CONSTANTS c_iconset_4arrowsgray TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '4ArrowsGray'. "#EC NOTEXT
    CONSTANTS c_iconset_4rating TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '4Rating'. "#EC NOTEXT
    CONSTANTS c_iconset_4redtoblack TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '4RedToBlack'. "#EC NOTEXT
    CONSTANTS c_iconset_4trafficlights TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '4TrafficLights'. "#EC NOTEXT
    CONSTANTS c_iconset_5arrows TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '5Arrows'. "#EC NOTEXT
    CONSTANTS c_iconset_5arrowsgray TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '5ArrowsGray'. "#EC NOTEXT
    CONSTANTS c_iconset_5quarters TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '5Quarters'. "#EC NOTEXT
    CONSTANTS c_iconset_5rating TYPE /GLB/ZEXCEL_COND_RULE_ICONSET VALUE '5Rating'. "#EC NOTEXT
    CONSTANTS c_operator_beginswith TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'beginsWith'. "#EC NOTEXT
    CONSTANTS c_operator_between TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'between'. "#EC NOTEXT
    CONSTANTS c_operator_containstext TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'containsText'. "#EC NOTEXT
    CONSTANTS c_operator_endswith TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'endsWith'. "#EC NOTEXT
    CONSTANTS c_operator_equal TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'equal'. "#EC NOTEXT
    CONSTANTS c_operator_greaterthan TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'greaterThan'. "#EC NOTEXT
    CONSTANTS c_operator_greaterthanorequal TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'greaterThanOrEqual'. "#EC NOTEXT
    CONSTANTS c_operator_lessthan TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'lessThan'. "#EC NOTEXT
    CONSTANTS c_operator_lessthanorequal TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'lessThanOrEqual'. "#EC NOTEXT
    CONSTANTS c_operator_none TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE ''. "#EC NOTEXT
    CONSTANTS c_operator_notcontains TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'notContains'. "#EC NOTEXT
    CONSTANTS c_operator_notequal TYPE /GLB/ZEXCEL_CONDITION_OPERATOR VALUE 'notEqual'. "#EC NOTEXT
    CONSTANTS c_textfunction_beginswith TYPE tv_textfunction VALUE 'beginsWith'. "#EC NOTEXT
    CONSTANTS c_textfunction_containstext TYPE tv_textfunction VALUE 'containsText'. "#EC NOTEXT
    CONSTANTS c_textfunction_endswith TYPE tv_textfunction VALUE 'endsWith'. "#EC NOTEXT
    CONSTANTS c_textfunction_notcontains TYPE tv_textfunction VALUE 'notContains'. "#EC NOTEXT
    CONSTANTS c_rule_cellis TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'cellIs'. "#EC NOTEXT
    CONSTANTS c_rule_containstext TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'containsText'. "#EC NOTEXT
    CONSTANTS c_rule_databar TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'dataBar'. "#EC NOTEXT
    CONSTANTS c_rule_expression TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'expression'. "#EC NOTEXT
    CONSTANTS c_rule_iconset TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'iconSet'. "#EC NOTEXT
    CONSTANTS c_rule_colorscale TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'colorScale'. "#EC NOTEXT
    CONSTANTS c_rule_none TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'none'. "#EC NOTEXT
    CONSTANTS c_rule_textfunction TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE '<textfunction>'. "#EC NOTEXT
    CONSTANTS c_rule_top10 TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'top10'. "#EC NOTEXT
    CONSTANTS c_rule_above_average TYPE /GLB/ZEXCEL_CONDITION_RULE VALUE 'aboveAverage'. "#EC NOTEXT
    CONSTANTS c_showvalue_false TYPE tv_conditional_show_value VALUE 0. "#EC NOTEXT
    CONSTANTS c_showvalue_true TYPE tv_conditional_show_value VALUE 1. "#EC NOTEXT
    DATA mode_cellis TYPE /GLB/ZEXCEL_CONDITIONAL_CELLIS .
    DATA mode_textfunction TYPE ts_conditional_textfunction .
    DATA mode_colorscale TYPE /GLB/ZEXCEL_COND_COLORSCL .
    DATA mode_databar TYPE /GLB/ZEXCEL_COND_DATABAR .
    DATA mode_expression TYPE /GLB/ZEXCEL_COND_EXPR .
    DATA mode_iconset TYPE /GLB/ZEXCEL_COND_ICONSET .
    DATA mode_top10 TYPE /GLB/ZEXCEL_CONDITIONAL_TOP10 .
    DATA mode_above_average TYPE /GLB/ZEXCEL_COND_ABOVE_AVG .
    DATA priority TYPE /GLB/ZEXCEL_STYLE_PRIORITY VALUE 1. "#EC NOTEXT .  .  .  .  .  .  .  .  .  .  .  .  .  .  .  .  .  .  .  . " .
    DATA rule TYPE /GLB/ZEXCEL_CONDITION_RULE .

    METHODS constructor
      IMPORTING
        !ip_guid            TYPE /GLB/ZEXCEL_CELL_STYLE OPTIONAL
        !ip_dimension_range TYPE string.
    METHODS get_dimension_range
      RETURNING
        VALUE(ep_dimension_range) TYPE string .
    METHODS set_range
      IMPORTING
        !ip_start_row    TYPE /GLB/ZEXCEL_CELL_ROW
        !ip_start_column TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA
        !ip_stop_row     TYPE /GLB/ZEXCEL_CELL_ROW
        !ip_stop_column  TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA
      RAISING
        /GLB/ZCX_EXCEL .
    METHODS add_range
      IMPORTING
        !ip_start_row    TYPE /GLB/ZEXCEL_CELL_ROW
        !ip_start_column TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA
        !ip_stop_row     TYPE /GLB/ZEXCEL_CELL_ROW
        !ip_stop_column  TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA
      RAISING
        /GLB/ZCX_EXCEL .
    CLASS-METHODS factory_cond_style_iconset
      IMPORTING
        !io_worksheet        TYPE REF TO /GLB/ZCL_EXCEL_WORKSHEET
        !iv_icon_type        TYPE /GLB/ZEXCEL_COND_RULE_ICONSET DEFAULT c_iconset_3trafficlights2
        !iv_cfvo1_type       TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE DEFAULT c_cfvo_type_percent
        !iv_cfvo1_value      TYPE /GLB/ZEXCEL_CONDITIONAL_VALUE OPTIONAL
        !iv_cfvo2_type       TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE DEFAULT c_cfvo_type_percent
        !iv_cfvo2_value      TYPE /GLB/ZEXCEL_CONDITIONAL_VALUE OPTIONAL
        !iv_cfvo3_type       TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE DEFAULT c_cfvo_type_percent
        !iv_cfvo3_value      TYPE /GLB/ZEXCEL_CONDITIONAL_VALUE OPTIONAL
        !iv_cfvo4_type       TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE DEFAULT c_cfvo_type_percent
        !iv_cfvo4_value      TYPE /GLB/ZEXCEL_CONDITIONAL_VALUE OPTIONAL
        !iv_cfvo5_type       TYPE /GLB/ZEXCEL_CONDITIONAL_TYPE DEFAULT c_cfvo_type_percent
        !iv_cfvo5_value      TYPE /GLB/ZEXCEL_CONDITIONAL_VALUE OPTIONAL
        !iv_showvalue        TYPE tv_conditional_show_value DEFAULT /GLB/ZCL_EXCEL_STYLE_COND=>c_showvalue_true
      RETURNING
        VALUE(eo_style_cond) TYPE REF TO /GLB/ZCL_EXCEL_STYLE_COND .
    METHODS get_guid
      RETURNING
        VALUE(ep_guid) TYPE /GLB/ZEXCEL_CELL_STYLE .
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA mv_rule_range TYPE string .
    DATA guid TYPE /GLB/ZEXCEL_CELL_STYLE .
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_STYLE_COND IMPLEMENTATION.


  METHOD add_range.
    DATA: lv_column    TYPE /GLB/ZEXCEL_CELL_COLUMN,
          lv_row_alpha TYPE string,
          lv_col_alpha TYPE string,
          lv_coords1   TYPE string,
          lv_coords2   TYPE string.


    lv_column = /GLB/ZCL_EXCEL_COMMON=>convert_column2int( ip_start_column ).

    lv_col_alpha = ip_start_column.
    lv_row_alpha = ip_start_row.
    SHIFT lv_row_alpha RIGHT DELETING TRAILING space.
    SHIFT lv_row_alpha LEFT DELETING LEADING space.
    CONCATENATE lv_col_alpha lv_row_alpha INTO lv_coords1.

    IF ip_stop_column IS NOT INITIAL.
      lv_column = /GLB/ZCL_EXCEL_COMMON=>convert_column2int( ip_stop_column ).
    ELSE.
      lv_column = /GLB/ZCL_EXCEL_COMMON=>convert_column2int( ip_start_column ).
    ENDIF.

    IF ip_stop_row IS NOT INITIAL. " If we don't get explicitly a stop column use start column
      lv_row_alpha = ip_stop_row.
    ELSE.
      lv_row_alpha = ip_start_row.
    ENDIF.
    IF ip_stop_column IS NOT INITIAL. " If we don't get explicitly a stop column use start column
      lv_col_alpha = ip_stop_column.
    ELSE.
      lv_col_alpha = ip_start_column.
    ENDIF.
    SHIFT lv_row_alpha RIGHT DELETING TRAILING space.
    SHIFT lv_row_alpha LEFT DELETING LEADING space.
    CONCATENATE lv_col_alpha lv_row_alpha INTO lv_coords2.
    IF lv_coords2 IS NOT INITIAL AND lv_coords2 <> lv_coords1.
      CONCATENATE me->mv_rule_range ` ` lv_coords1 ':' lv_coords2 INTO me->mv_rule_range.
    ELSE.
      CONCATENATE me->mv_rule_range ` ` lv_coords1  INTO me->mv_rule_range.
    ENDIF.
    SHIFT me->mv_rule_range LEFT DELETING LEADING space.

  ENDMETHOD.


  METHOD constructor.

    DATA: ls_iconset TYPE /GLB/ZEXCEL_COND_ICONSET.
    ls_iconset-iconset     = /GLB/ZCL_EXCEL_STYLE_COND=>c_iconset_3trafficlights.
    ls_iconset-cfvo1_type  = /GLB/ZCL_EXCEL_STYLE_COND=>c_cfvo_type_percent.
    ls_iconset-cfvo1_value = '0'.
    ls_iconset-cfvo2_type  = /GLB/ZCL_EXCEL_STYLE_COND=>c_cfvo_type_percent.
    ls_iconset-cfvo2_value = '20'.
    ls_iconset-cfvo3_type  = /GLB/ZCL_EXCEL_STYLE_COND=>c_cfvo_type_percent.
    ls_iconset-cfvo3_value = '40'.
    ls_iconset-cfvo4_type  = /GLB/ZCL_EXCEL_STYLE_COND=>c_cfvo_type_percent.
    ls_iconset-cfvo4_value = '60'.
    ls_iconset-cfvo5_type  = /GLB/ZCL_EXCEL_STYLE_COND=>c_cfvo_type_percent.
    ls_iconset-cfvo5_value = '80'.


    me->rule          = /GLB/ZCL_EXCEL_STYLE_COND=>c_rule_none.
    me->mode_iconset  = ls_iconset.
    me->priority      = 1.

* inizialize dimension range
    me->mv_rule_range     = ip_dimension_range.

    IF ip_guid IS NOT INITIAL.
      me->guid = ip_guid.
    ELSE.
      me->guid = /GLB/ZCL_EXCEL_OBSOLETE_FWRAP=>guid_create( ).
    ENDIF.

  ENDMETHOD.


  METHOD factory_cond_style_iconset.

  ENDMETHOD.


  METHOD get_dimension_range.

    ep_dimension_range = me->mv_rule_range.

  ENDMETHOD.


  METHOD get_guid.
    ep_guid = me->guid.
  ENDMETHOD.


  METHOD set_range.

    CLEAR: me->mv_rule_range.

    me->add_range( ip_start_row    = ip_start_row
                   ip_start_column = ip_start_column
                   ip_stop_row     = ip_stop_row
                   ip_stop_column  = ip_stop_column ).

  ENDMETHOD.
ENDCLASS.
