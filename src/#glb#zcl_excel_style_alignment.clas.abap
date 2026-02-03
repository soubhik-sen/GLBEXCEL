CLASS /GLB/ZCL_EXCEL_STYLE_ALIGNMENT DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

*"* public components of class /GLB/ZCL_EXCEL_STYLE_ALIGNMENT
*"* do not include other source files here!!!
  PUBLIC SECTION.

    CONSTANTS c_horizontal_general TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'general'. "#EC NOTEXT
    CONSTANTS c_horizontal_left TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'left'. "#EC NOTEXT
    CONSTANTS c_horizontal_right TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'right'. "#EC NOTEXT
    CONSTANTS c_horizontal_center TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'center'. "#EC NOTEXT
    CONSTANTS c_horizontal_center_continuous TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'centerContinuous'. "#EC NOTEXT
    CONSTANTS c_horizontal_justify TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'justify'. "#EC NOTEXT
    CONSTANTS c_vertical_bottom TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'bottom'. "#EC NOTEXT
    CONSTANTS c_vertical_top TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'top'. "#EC NOTEXT
    CONSTANTS c_vertical_center TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'center'. "#EC NOTEXT
    CONSTANTS c_vertical_justify TYPE /GLB/ZEXCEL_ALIGNMENT VALUE 'justify'. "#EC NOTEXT
    DATA horizontal TYPE /GLB/ZEXCEL_ALIGNMENT .
    DATA vertical TYPE /GLB/ZEXCEL_ALIGNMENT .
    DATA textrotation TYPE /GLB/ZEXCEL_TEXT_ROTATION VALUE 0. "#EC NOTEXT .  .  .  .  .  .  .  .  .  . " .
    DATA wraptext TYPE flag .
    DATA shrinktofit TYPE flag .
    DATA indent TYPE /GLB/ZEXCEL_INDENT VALUE 0. "#EC NOTEXT .  .  .  .  .  .  .  .  .  . " .

    METHODS constructor .
    METHODS get_structure
      RETURNING
        VALUE(es_alignment) TYPE /GLB/ZEXCEL_S_STYLE_ALIGNMENT .
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
  PROTECTED SECTION.
*"* private components of class /GLB/ZCL_EXCEL_STYLE_ALIGNMENT
*"* do not include other source files here!!!
  PRIVATE SECTION.
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_STYLE_ALIGNMENT IMPLEMENTATION.


  METHOD constructor.
    horizontal  = me->c_horizontal_general.
    vertical    = me->c_vertical_bottom.
    wraptext    = abap_false.
    shrinktofit = abap_false.
  ENDMETHOD.


  METHOD get_structure.

    es_alignment-horizontal   = me->horizontal.
    es_alignment-vertical     = me->vertical.
    es_alignment-textrotation = me->textrotation.
    es_alignment-wraptext     = me->wraptext.
    es_alignment-shrinktofit  = me->shrinktofit.
    es_alignment-indent       = me->indent.

  ENDMETHOD.
ENDCLASS.
