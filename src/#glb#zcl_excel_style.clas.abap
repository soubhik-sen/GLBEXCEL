CLASS /GLB/ZCL_EXCEL_STYLE DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

*"* public components of class /GLB/ZCL_EXCEL_STYLE
*"* do not include other source files here!!!
  PUBLIC SECTION.

    DATA font TYPE REF TO /GLB/ZCL_EXCEL_STYLE_FONT .
    DATA fill TYPE REF TO /GLB/ZCL_EXCEL_STYLE_FILL .
    DATA borders TYPE REF TO /GLB/ZCL_EXCEL_STYLE_BORDERS .
    DATA alignment TYPE REF TO /GLB/ZCL_EXCEL_STYLE_ALIGNMENT .
    DATA number_format TYPE REF TO /GLB/ZCL_EXCEL_STYLE_NUMFMT .
    DATA protection TYPE REF TO /GLB/ZCL_EXCEL_STYLE_PROT .

    METHODS constructor
      IMPORTING
        !ip_guid     TYPE /GLB/ZEXCEL_CELL_STYLE OPTIONAL
        !io_clone_of TYPE REF TO /GLB/ZCL_EXCEL_STYLE OPTIONAL .
    METHODS get_guid
      RETURNING
        VALUE(ep_guid) TYPE /GLB/ZEXCEL_CELL_STYLE .
*"* protected components of class ZABAP_EXCEL_STYLE
*"* do not include other source files here!!!
  PROTECTED SECTION.
*"* private components of class /GLB/ZCL_EXCEL_STYLE
*"* do not include other source files here!!!
  PRIVATE SECTION.

    DATA guid TYPE /GLB/ZEXCEL_CELL_STYLE .
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_STYLE IMPLEMENTATION.


  METHOD constructor.


    CREATE OBJECT font.
    CREATE OBJECT fill.
    CREATE OBJECT borders.
    CREATE OBJECT alignment.
    CREATE OBJECT number_format.
    CREATE OBJECT protection.

    IF ip_guid IS NOT INITIAL.
      me->guid = ip_guid.
    ELSE.
      me->guid = /GLB/ZCL_EXCEL_OBSOLETE_FWRAP=>guid_create( ).
    ENDIF.

    IF io_clone_of IS BOUND.

      font->bold                 = io_clone_of->font->bold.
      font->color                = io_clone_of->font->color.
      font->family               = io_clone_of->font->family.
      font->italic               = io_clone_of->font->italic.
      font->name                 = io_clone_of->font->name.
      font->scheme               = io_clone_of->font->scheme.
      font->size                 = io_clone_of->font->size.
      font->strikethrough        = io_clone_of->font->strikethrough.
      font->underline            = io_clone_of->font->underline.
      font->underline_mode       = io_clone_of->font->underline_mode.

      fill->gradtype             = io_clone_of->fill->gradtype.
      fill->filltype             = io_clone_of->fill->filltype.
      fill->rotation             = io_clone_of->fill->rotation.
      fill->fgcolor              = io_clone_of->fill->fgcolor.
      fill->bgcolor              = io_clone_of->fill->bgcolor.

      borders->allborders        = io_clone_of->borders->allborders.
      borders->diagonal          = io_clone_of->borders->diagonal.
      borders->diagonal_mode     = io_clone_of->borders->diagonal_mode.
      borders->down              = io_clone_of->borders->down.
      borders->left              = io_clone_of->borders->left.
      borders->right             = io_clone_of->borders->right.
      borders->top               = io_clone_of->borders->top.

      alignment->horizontal      = io_clone_of->alignment->horizontal.
      alignment->vertical        = io_clone_of->alignment->vertical.
      alignment->textrotation    = io_clone_of->alignment->textrotation.
      alignment->wraptext        = io_clone_of->alignment->wraptext.
      alignment->shrinktofit     = io_clone_of->alignment->shrinktofit.
      alignment->indent          = io_clone_of->alignment->indent.

      number_format->format_code = io_clone_of->number_format->format_code.

      protection->hidden         = io_clone_of->protection->hidden.
      protection->locked         = io_clone_of->protection->locked.

    ENDIF.

  ENDMETHOD.


  METHOD get_guid.


    ep_guid = me->guid.
  ENDMETHOD.
ENDCLASS.
