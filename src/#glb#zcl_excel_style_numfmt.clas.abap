CLASS /GLB/ZCL_EXCEL_STYLE_NUMFMT DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES:
      BEGIN OF t_num_format,
        id     TYPE string,
        format TYPE REF TO /GLB/ZCL_EXCEL_STYLE_NUMFMT,
      END OF t_num_format .
    TYPES:
      t_num_formats TYPE HASHED TABLE OF t_num_format WITH UNIQUE KEY id .

*"* public components of class /GLB/ZCL_EXCEL_STYLE_NUMFMT
*"* do not include other source files here!!!
    CONSTANTS c_format_numc_std TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'STD_NDEC'. "#EC NOTEXT
    CONSTANTS c_format_date_std TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'STD_DATE'. "#EC NOTEXT
    CONSTANTS c_format_currency_eur_simple TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '[$EUR ]#,##0.00_-'. "#EC NOTEXT
    CONSTANTS c_format_currency_usd TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '$#,##0_-'. "#EC NOTEXT
    CONSTANTS c_format_currency_usd_simple TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '"$"#,##0.00_-'. "#EC NOTEXT
    CONSTANTS c_format_currency_simple TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '$#,##0_);($#,##0)'. "#EC NOTEXT
    CONSTANTS c_format_currency_simple_red TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '$#,##0_);[Red]($#,##0)'. "#EC NOTEXT
    CONSTANTS c_format_currency_simple2 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '$#,##0.00_);($#,##0.00)'. "#EC NOTEXT
    CONSTANTS c_format_currency_simple_red2 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '$#,##0.00_);[Red]($#,##0.00)'. "#EC NOTEXT
    CONSTANTS c_format_date_datetime TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'd/m/y h:mm'. "#EC NOTEXT
    "! Deprecated. Do not use this one, its value is dd/mm/yy, instead use the constant *_ddmmyyyy_new
    CONSTANTS c_format_date_ddmmyyyy TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'dd/mm/yy'. "#EC NOTEXT
    CONSTANTS c_format_date_ddmmyyyy_new TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'dd/mm/yyyy'. "#EC NOTEXT
    CONSTANTS c_format_date_ddmmyy TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'dd/mm/yy'. "#EC NOTEXT
    CONSTANTS c_format_date_ddmmyyyydot TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'dd\.mm\.yyyy'. "#EC NOTEXT
    CONSTANTS c_format_date_dmminus TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'd-m'. "#EC NOTEXT
    CONSTANTS c_format_date_dmyminus TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'd-m-y'. "#EC NOTEXT
    CONSTANTS c_format_date_dmyslash TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'd/m/y'. "#EC NOTEXT
    CONSTANTS c_format_date_myminus TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'm-y'. "#EC NOTEXT
    CONSTANTS c_format_date_time1 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'h:mm AM/PM'. "#EC NOTEXT
    CONSTANTS c_format_date_time2 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'h:mm:ss AM/PM'. "#EC NOTEXT
    CONSTANTS c_format_date_time3 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'h:mm'. "#EC NOTEXT
    CONSTANTS c_format_date_time4 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'h:mm:ss'. "#EC NOTEXT
    CONSTANTS c_format_date_time5 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'mm:ss'. "#EC NOTEXT
    CONSTANTS c_format_date_time6 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'h:mm:ss'. "#EC NOTEXT
    CONSTANTS c_format_date_time7 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'i:s.S'. "#EC NOTEXT
    CONSTANTS c_format_date_time8 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'h:mm:ss@'. "#EC NOTEXT
    CONSTANTS c_format_date_xlsx14 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'mm-dd-yy'. "#EC NOTEXT
    CONSTANTS c_format_date_xlsx15 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'd-mmm-yy'. "#EC NOTEXT
    CONSTANTS c_format_date_xlsx16 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'd-mmm'. "#EC NOTEXT
    CONSTANTS c_format_date_xlsx17 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'mmm-yy'. "#EC NOTEXT
    CONSTANTS c_format_date_xlsx22 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'm/d/yy h:mm'. "#EC NOTEXT
    CONSTANTS c_format_date_yymmdd TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'yymmdd'. "#EC NOTEXT
    CONSTANTS c_format_date_yymmddminus TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'yy-mm-dd'. "#EC NOTEXT
    CONSTANTS c_format_date_yymmddslash TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'yy/mm/dd'. "#EC NOTEXT
    CONSTANTS c_format_date_yyyymmdd TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'yyyymmdd'. "#EC NOTEXT
    CONSTANTS c_format_date_yyyymmddminus TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'yyyy-mm-dd'. "#EC NOTEXT
    CONSTANTS c_format_date_yyyymmddslash TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'yyyy/mm/dd'. "#EC NOTEXT
    CONSTANTS c_format_date_xlsx45 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'mm:ss'. "#EC NOTEXT
    CONSTANTS c_format_date_xlsx46 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '[h]:mm:ss'. "#EC NOTEXT
    CONSTANTS c_format_date_xlsx47 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE 'mm:ss.0'. "#EC NOTEXT
    CONSTANTS c_format_general TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE ''. "#EC NOTEXT
    CONSTANTS c_format_number TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '0'. "#EC NOTEXT
    CONSTANTS c_format_number_00 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '0.00'. "#EC NOTEXT
    CONSTANTS c_format_number_comma_sep0 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '#,##0'. "#EC NOTEXT
    CONSTANTS c_format_number_comma_sep1 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '#,##0.00'. "#EC NOTEXT
    CONSTANTS c_format_number_comma_sep2 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '#,##0.00_-'. "#EC NOTEXT
    CONSTANTS c_format_percentage TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '0%'. "#EC NOTEXT
    CONSTANTS c_format_percentage_00 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '0.00%'. "#EC NOTEXT
    CONSTANTS c_format_text TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '@'. "#EC NOTEXT
    CONSTANTS c_format_fraction_1 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '# ?/?'. "#EC NOTEXT
    CONSTANTS c_format_fraction_2 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '# ??/??'. "#EC NOTEXT
    CONSTANTS c_format_scientific TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '0.00E+00'. "#EC NOTEXT
    CONSTANTS c_format_special_01 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '##0.0E+0'. "#EC NOTEXT
    DATA format_code TYPE /GLB/ZEXCEL_NUMBER_FORMAT .
    CLASS-DATA mt_built_in_num_formats TYPE t_num_formats READ-ONLY .
    CONSTANTS c_format_xlsx37 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '#,##0_);(#,##0)'. "#EC NOTEXT
    CONSTANTS c_format_xlsx38 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '#,##0_);[Red](#,##0)'. "#EC NOTEXT
    CONSTANTS c_format_xlsx39 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '#,##0.00_);(#,##0.00)'. "#EC NOTEXT
    CONSTANTS c_format_xlsx40 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '#,##0.00_);[Red](#,##0.00)'. "#EC NOTEXT
    CONSTANTS c_format_xlsx41 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '_(* #,##0_);_(* (#,##0);_(* "-"_);_(@_)'. "#EC NOTEXT
    CONSTANTS c_format_xlsx42 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '_($* #,##0_);_($* (#,##0);_($* "-"_);_(@_)'. "#EC NOTEXT
    CONSTANTS c_format_xlsx43 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '_(* #,##0.00_);_(* (#,##0.00);_(* "-"??_);_(@_)'. "#EC NOTEXT
    CONSTANTS c_format_xlsx44 TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '_($* #,##0.00_);_($* (#,##0.00);_($* "-"??_);_(@_)'. "#EC NOTEXT
    CONSTANTS c_format_currency_gbp_simple TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '[$£-809]#,##0.00'. "#EC NOTEXT
    CONSTANTS c_format_currency_pln_simple TYPE /GLB/ZEXCEL_NUMBER_FORMAT VALUE '#,##0.00\ "zł"'. "#EC NOTEXT

    CLASS-METHODS class_constructor .
    METHODS constructor .
    METHODS get_structure
      RETURNING
        VALUE(ep_number_format) TYPE /GLB/ZEXCEL_S_STYLE_NUMFMT .
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS add_format
      IMPORTING
        id   TYPE string
        code TYPE /GLB/ZEXCEL_NUMBER_FORMAT.
*"* private components of class /GLB/ZCL_EXCEL_STYLE_NUMFMT
*"* do not include other source files here!!!
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_STYLE_NUMFMT IMPLEMENTATION.

  METHOD add_format.
    DATA ls_num_format LIKE LINE OF mt_built_in_num_formats.
    ls_num_format-id                  = id.
    CREATE OBJECT ls_num_format-format.
    ls_num_format-format->format_code = code.
    INSERT ls_num_format INTO TABLE mt_built_in_num_formats.
  ENDMETHOD.

  METHOD class_constructor.

    CLEAR mt_built_in_num_formats.

    add_format( id = '1' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_number ).               " '0'.
    add_format( id = '2' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_number_00 ).            " '0.00'.
    add_format( id = '3' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_number_comma_sep0 ).    " '#,##0'.
    add_format( id = '4' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_number_comma_sep1 ).    " '#,##0.00'.
    add_format( id = '5' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_currency_simple ).      " '$#,##0_);($#,##0)'.
    add_format( id = '6' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_currency_simple_red ).  " '$#,##0_);[Red]($#,##0)'.
    add_format( id = '7' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_currency_simple2 ).     " '$#,##0.00_);($#,##0.00)'.
    add_format( id = '8' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_currency_simple_red2 ). " '$#,##0.00_);[Red]($#,##0.00)'.
    add_format( id = '9' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_percentage ).           " '0%'.
    add_format( id = '10' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_percentage_00 ).        " '0.00%'.
    add_format( id = '11' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_scientific ).           " '0.00E+00'.
    add_format( id = '12' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_fraction_1 ).           " '# ?/?'.
    add_format( id = '13' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_fraction_2 ).           " '# ??/??'.
    add_format( id = '14' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_xlsx14 ).          "'m/d/yyyy'.  <--  should have been 'mm-dd-yy' like constant in /GLB/ZCL_EXCEL_STYLE_NUMFMT
    add_format( id = '15' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_xlsx15 ).          "'d-mmm-yy'.
    add_format( id = '16' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_xlsx16 ).          "'d-mmm'.
    add_format( id = '17' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_xlsx17 ).          "'mmm-yy'.
    add_format( id = '18' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_time1 ).           " 'h:mm AM/PM'.
    add_format( id = '19' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_time2 ).           " 'h:mm:ss AM/PM'.
    add_format( id = '20' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_time3 ).           " 'h:mm'.
    add_format( id = '21' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_time4 ).           " 'h:mm:ss'.
    add_format( id = '22' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_xlsx22 ).          " 'm/d/yyyy h:mm'.


    add_format( id = '37' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_xlsx37 ).               " '#,##0_);(#,##0)'.
    add_format( id = '38' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_xlsx38 ).               " '#,##0_);[Red](#,##0)'.
    add_format( id = '39' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_xlsx39 ).               " '#,##0.00_);(#,##0.00)'.
    add_format( id = '40' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_xlsx40 ).               " '#,##0.00_);[Red](#,##0.00)'.
    add_format( id = '41' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_xlsx41 ).               " '_(* #,##0_);_(* (#,##0);_(* "-"_);_(@_)'.
    add_format( id = '42' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_xlsx42 ).               " '_($* #,##0_);_($* (#,##0);_($* "-"_);_(@_)'.
    add_format( id = '43' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_xlsx43 ).               " '_(* #,##0.00_);_(* (#,##0.00);_(* "-"??_);_(@_)'.
    add_format( id = '44' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_xlsx44 ).               " '_($* #,##0.00_);_($* (#,##0.00);_($* "-"??_);_(@_)'.
    add_format( id = '45' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_xlsx45 ).          " 'mm:ss'.
    add_format( id = '46' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_xlsx46 ).          " '[h]:mm:ss'.
    add_format( id = '47' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_date_xlsx47 ).          "  'mm:ss.0'.
    add_format( id = '48' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_special_01 ).           " '##0.0E+0'.
    add_format( id = '49' code = /GLB/ZCL_EXCEL_STYLE_NUMFMT=>c_format_text ).                 " '@'.

  ENDMETHOD.


  METHOD constructor.
    format_code = me->c_format_general.
  ENDMETHOD.


  METHOD get_structure.
    ep_number_format-numfmt = me->format_code.
  ENDMETHOD.
ENDCLASS.
