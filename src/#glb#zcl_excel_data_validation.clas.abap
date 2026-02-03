CLASS /GLB/ZCL_EXCEL_DATA_VALIDATION DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
*"* public components of class /GLB/ZCL_EXCEL_DATA_VALIDATION
*"* do not include other source files here!!!

    DATA errorstyle TYPE /GLB/ZEXCEL_DATA_VAL_ERR_STYLE .
    DATA operator TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR .
    DATA allowblank TYPE flag VALUE 'X'. "#EC NOTEXT .  .  .  .  .  .  .  .  .  . " .
    DATA cell_column TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA .
    DATA cell_column_to TYPE /GLB/ZEXCEL_CELL_COLUMN_ALPHA .
    DATA cell_row TYPE /GLB/ZEXCEL_CELL_ROW .
    DATA cell_row_to TYPE /GLB/ZEXCEL_CELL_ROW .
    CONSTANTS c_type_custom TYPE /GLB/ZEXCEL_DATA_VAL_TYPE VALUE 'custom'. "#EC NOTEXT
    CONSTANTS c_type_list TYPE /GLB/ZEXCEL_DATA_VAL_TYPE VALUE 'list'. "#EC NOTEXT
    DATA showerrormessage TYPE abap_bool VALUE 'X'. "#EC NOTEXT .  .  .  .  .  .  .  .  .  . " .
    DATA showinputmessage TYPE abap_bool VALUE 'X'. "#EC NOTEXT .  .  .  .  .  .  .  .  .  . " .
    DATA type TYPE /GLB/ZEXCEL_DATA_VAL_TYPE .
    DATA formula1 TYPE /GLB/ZEXCEL_VAL_FORMULA1 .
    DATA formula2 TYPE /GLB/ZEXCEL_VAL_FORMULA1 .
    CONSTANTS c_type_none TYPE /GLB/ZEXCEL_DATA_VAL_TYPE VALUE 'none'. "#EC NOTEXT
    CONSTANTS c_type_date TYPE /GLB/ZEXCEL_DATA_VAL_TYPE VALUE 'date'. "#EC NOTEXT
    CONSTANTS c_type_decimal TYPE /GLB/ZEXCEL_DATA_VAL_TYPE VALUE 'decimal'. "#EC NOTEXT
    CONSTANTS c_type_textlength TYPE /GLB/ZEXCEL_DATA_VAL_TYPE VALUE 'textLength'. "#EC NOTEXT
    CONSTANTS c_type_time TYPE /GLB/ZEXCEL_DATA_VAL_TYPE VALUE 'time'. "#EC NOTEXT
    CONSTANTS c_type_whole TYPE /GLB/ZEXCEL_DATA_VAL_TYPE VALUE 'whole'. "#EC NOTEXT
    CONSTANTS c_style_stop TYPE /GLB/ZEXCEL_DATA_VAL_ERR_STYLE VALUE 'stop'. "#EC NOTEXT
    CONSTANTS c_style_warning TYPE /GLB/ZEXCEL_DATA_VAL_ERR_STYLE VALUE 'warning'. "#EC NOTEXT
    CONSTANTS c_style_information TYPE /GLB/ZEXCEL_DATA_VAL_ERR_STYLE VALUE 'information'. "#EC NOTEXT
    CONSTANTS c_operator_between TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR VALUE 'between'. "#EC NOTEXT
    CONSTANTS c_operator_equal TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR VALUE 'equal'. "#EC NOTEXT
    CONSTANTS c_operator_greaterthan TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR VALUE 'greaterThan'. "#EC NOTEXT
    CONSTANTS c_operator_greaterthanorequal TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR VALUE 'greaterThanOrEqual'. "#EC NOTEXT
    CONSTANTS c_operator_lessthan TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR VALUE 'lessThan'. "#EC NOTEXT
    CONSTANTS c_operator_lessthanorequal TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR VALUE 'lessThanOrEqual'. "#EC NOTEXT
    CONSTANTS c_operator_notbetween TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR VALUE 'notBetween'. "#EC NOTEXT
    CONSTANTS c_operator_notequal TYPE /GLB/ZEXCEL_DATA_VAL_OPERATOR VALUE 'notEqual'. "#EC NOTEXT
    DATA showdropdown TYPE abap_bool .
    DATA errortitle TYPE string .
    DATA error TYPE string .
    DATA prompttitle TYPE string .
    DATA prompt TYPE string .

    METHODS constructor .
*"* protected components of class /GLB/ZCL_EXCEL_DATA_VALIDATION
*"* do not include other source files here!!!
*"* protected components of class /GLB/ZCL_EXCEL_DATA_VALIDATION
*"* do not include other source files here!!!
  PROTECTED SECTION.
  PRIVATE SECTION.
*"* private components of class /GLB/ZCL_EXCEL_DATA_VALIDATION
*"* do not include other source files here!!!
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_DATA_VALIDATION IMPLEMENTATION.


  METHOD constructor.
    " Initialise instance variables
    formula1          = ''.
    formula2          = ''.
    type              = me->c_type_none.
    errorstyle        = me->c_style_stop.
    operator          = ''.
    allowblank        = abap_false.
    showdropdown      = abap_false.
    showinputmessage  = abap_true.
    showerrormessage  = abap_true.
    errortitle        = ''.
    error             = ''.
    prompttitle       = ''.
    prompt            = ''.
* inizialize dimension range
    cell_row     = 1.
    cell_column  = 'A'.
  ENDMETHOD.
ENDCLASS.
