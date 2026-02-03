CLASS /GLB/ZCL_EXCEL_STYLE_PROT DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

*"* public components of class /GLB/ZCL_EXCEL_STYLE_PROT
*"* do not include other source files here!!!
  PUBLIC SECTION.

    CONSTANTS c_protection_hidden TYPE /GLB/ZEXCEL_CELL_PROTECTION VALUE '1'. "#EC NOTEXT
    CONSTANTS c_protection_locked TYPE /GLB/ZEXCEL_CELL_PROTECTION VALUE '1'. "#EC NOTEXT
    CONSTANTS c_protection_unhidden TYPE /GLB/ZEXCEL_CELL_PROTECTION VALUE '0'. "#EC NOTEXT
    CONSTANTS c_protection_unlocked TYPE /GLB/ZEXCEL_CELL_PROTECTION VALUE '0'. "#EC NOTEXT
    DATA hidden TYPE /GLB/ZEXCEL_CELL_PROTECTION .
    DATA locked TYPE /GLB/ZEXCEL_CELL_PROTECTION .

    METHODS constructor .
    METHODS get_structure
      RETURNING
        VALUE(ep_protection) TYPE /GLB/ZEXCEL_S_STYLE_PROTECTION .
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
*"* protected components of class ZABAP_EXCEL_STYLE_FONT
*"* do not include other source files here!!!
  PROTECTED SECTION.
*"* private components of class /GLB/ZCL_EXCEL_STYLE_PROT
*"* do not include other source files here!!!
  PRIVATE SECTION.
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_STYLE_PROT IMPLEMENTATION.


  METHOD constructor.
    locked = me->c_protection_locked.
    hidden = me->c_protection_unhidden.
  ENDMETHOD.


  METHOD get_structure.
    ep_protection-locked = me->locked.
    ep_protection-hidden = me->hidden.
  ENDMETHOD.
ENDCLASS.
