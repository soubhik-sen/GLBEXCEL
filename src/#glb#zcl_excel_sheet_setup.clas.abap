CLASS /GLB/ZCL_EXCEL_SHEET_SETUP DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
*"* public components of class /GLB/ZCL_EXCEL_SHEET_SETUP
*"* do not include other source files here!!!

    DATA black_and_white TYPE flag .
    DATA cell_comments TYPE string .
    DATA copies TYPE int2 .
    CONSTANTS c_break_column TYPE /GLB/ZEXCEL_BREAK VALUE 2.     "#EC NOTEXT
    CONSTANTS c_break_none TYPE /GLB/ZEXCEL_BREAK VALUE 0.       "#EC NOTEXT
    CONSTANTS c_break_row TYPE /GLB/ZEXCEL_BREAK VALUE 1.        "#EC NOTEXT
    CONSTANTS c_cc_as_displayed TYPE string VALUE 'asDisplayed'. "#EC NOTEXT
    CONSTANTS c_cc_at_end TYPE string VALUE 'atEnd'.        "#EC NOTEXT
    CONSTANTS c_cc_none TYPE string VALUE 'none'.           "#EC NOTEXT
    CONSTANTS c_ord_downthenover TYPE string VALUE 'downThenOver'. "#EC NOTEXT
    CONSTANTS c_ord_overthendown TYPE string VALUE 'overThenDown'. "#EC NOTEXT
    CONSTANTS c_orientation_default TYPE /GLB/ZEXCEL_SHEET_ORIENATATION VALUE 'default'. "#EC NOTEXT
    CONSTANTS c_orientation_landscape TYPE /GLB/ZEXCEL_SHEET_ORIENATATION VALUE 'landscape'. "#EC NOTEXT
    CONSTANTS c_orientation_portrait TYPE /GLB/ZEXCEL_SHEET_ORIENATATION VALUE 'portrait'. "#EC NOTEXT
    CONSTANTS c_papersize_6_3_4_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 38. "#EC NOTEXT
    CONSTANTS c_papersize_a2_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 64. "#EC NOTEXT
    CONSTANTS c_papersize_a3 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 8. "#EC NOTEXT
    CONSTANTS c_papersize_a3_extra_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 61. "#EC NOTEXT
    CONSTANTS c_papersize_a3_extra_tv_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 66. "#EC NOTEXT
    CONSTANTS c_papersize_a3_tv_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 65. "#EC NOTEXT
    CONSTANTS c_papersize_a4 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 9. "#EC NOTEXT
    CONSTANTS c_papersize_a4_extra_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 51. "#EC NOTEXT
    CONSTANTS c_papersize_a4_plus_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 58. "#EC NOTEXT
    CONSTANTS c_papersize_a4_small TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 10. "#EC NOTEXT
    CONSTANTS c_papersize_a4_tv_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 53. "#EC NOTEXT
    CONSTANTS c_papersize_a5 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 11. "#EC NOTEXT
    CONSTANTS c_papersize_a5_extra_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 62. "#EC NOTEXT
    CONSTANTS c_papersize_a5_tv_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 59. "#EC NOTEXT
    CONSTANTS c_papersize_b4 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 12. "#EC NOTEXT
    CONSTANTS c_papersize_b4_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 33. "#EC NOTEXT
    CONSTANTS c_papersize_b5 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 13. "#EC NOTEXT
    CONSTANTS c_papersize_b5_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 34. "#EC NOTEXT
    CONSTANTS c_papersize_b6_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 35. "#EC NOTEXT
    CONSTANTS c_papersize_c TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 24. "#EC NOTEXT
    CONSTANTS c_papersize_c3_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 29. "#EC NOTEXT
    CONSTANTS c_papersize_c4_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 30. "#EC NOTEXT
    CONSTANTS c_papersize_c5_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 28. "#EC NOTEXT
    CONSTANTS c_papersize_c65_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 32. "#EC NOTEXT
    CONSTANTS c_papersize_c6_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 31. "#EC NOTEXT
    CONSTANTS c_papersize_d TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 25. "#EC NOTEXT
    CONSTANTS c_papersize_de_leg_fanfold TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 41. "#EC NOTEXT
    CONSTANTS c_papersize_de_std_fanfold TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 40. "#EC NOTEXT
    CONSTANTS c_papersize_dl_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 27. "#EC NOTEXT
    CONSTANTS c_papersize_e TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 26. "#EC NOTEXT
    CONSTANTS c_papersize_executive TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 7. "#EC NOTEXT
    CONSTANTS c_papersize_folio TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 14. "#EC NOTEXT
    CONSTANTS c_papersize_invite_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 47. "#EC NOTEXT
    CONSTANTS c_papersize_iso_b4 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 42. "#EC NOTEXT
    CONSTANTS c_papersize_iso_b5_extra_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 63. "#EC NOTEXT
    CONSTANTS c_papersize_italy_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 36. "#EC NOTEXT
    CONSTANTS c_papersize_jis_b5_tv_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 60. "#EC NOTEXT
    CONSTANTS c_papersize_jpn_dbl_postcard TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 43. "#EC NOTEXT
    CONSTANTS c_papersize_ledger TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 4. "#EC NOTEXT
    CONSTANTS c_papersize_legal TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 5. "#EC NOTEXT
    CONSTANTS c_papersize_legal_extra_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 49. "#EC NOTEXT
    CONSTANTS c_papersize_letter TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 1. "#EC NOTEXT
    CONSTANTS c_papersize_letter_extra_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 48. "#EC NOTEXT
    CONSTANTS c_papersize_letter_extv_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 54. "#EC NOTEXT
    CONSTANTS c_papersize_letter_plus_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 57. "#EC NOTEXT
    CONSTANTS c_papersize_letter_small TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 2. "#EC NOTEXT
    CONSTANTS c_papersize_letter_tv_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 52. "#EC NOTEXT
    CONSTANTS c_papersize_monarch_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 37. "#EC NOTEXT
    CONSTANTS c_papersize_no10_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 20. "#EC NOTEXT
    CONSTANTS c_papersize_no11_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 21. "#EC NOTEXT
    CONSTANTS c_papersize_no12_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 22. "#EC NOTEXT
    CONSTANTS c_papersize_no14_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 23. "#EC NOTEXT
    CONSTANTS c_papersize_no9_envelope TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 19. "#EC NOTEXT
    CONSTANTS c_papersize_note TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 18. "#EC NOTEXT
    CONSTANTS c_papersize_quarto TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 15. "#EC NOTEXT
    CONSTANTS c_papersize_standard_1 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 16. "#EC NOTEXT
    CONSTANTS c_papersize_standard_2 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 17. "#EC NOTEXT
    CONSTANTS c_papersize_standard_paper_1 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 44. "#EC NOTEXT
    CONSTANTS c_papersize_standard_paper_2 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 45. "#EC NOTEXT
    CONSTANTS c_papersize_standard_paper_3 TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 46. "#EC NOTEXT
    CONSTANTS c_papersize_statement TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 6. "#EC NOTEXT
    CONSTANTS c_papersize_supera_a4_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 55. "#EC NOTEXT
    CONSTANTS c_papersize_superb_a3_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 56. "#EC NOTEXT
    CONSTANTS c_papersize_tabloid TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 3. "#EC NOTEXT
    CONSTANTS c_papersize_tabl_extra_paper TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 50. "#EC NOTEXT
    CONSTANTS c_papersize_us_std_fanfold TYPE /GLB/ZEXCEL_SHEET_PAPER_SIZE VALUE 39. "#EC NOTEXT
    CONSTANTS c_pe_blank TYPE string VALUE 'blank'.         "#EC NOTEXT
    CONSTANTS c_pe_dash TYPE string VALUE 'dash'.           "#EC NOTEXT
    CONSTANTS c_pe_displayed TYPE string VALUE 'displayed'. "#EC NOTEXT
    CONSTANTS c_pe_na TYPE string VALUE 'NA'.               "#EC NOTEXT
    DATA diff_oddeven_headerfooter TYPE flag .
    DATA draft TYPE flag .
    DATA errors TYPE string .
    DATA even_footer TYPE /GLB/ZEXCEL_S_WS_HEADFOOT .
    DATA even_header TYPE /GLB/ZEXCEL_S_WS_HEADFOOT .
    DATA first_page_number TYPE int2 .
    DATA fit_to_height TYPE int2 .
    DATA fit_to_page TYPE flag .
    DATA fit_to_width TYPE int2 .
    DATA horizontal_centered TYPE flag .
    DATA horizontal_dpi TYPE int2 .
    DATA margin_bottom TYPE /GLB/ZEXCEL_DEC_8_2 .
    DATA margin_footer TYPE /GLB/ZEXCEL_DEC_8_2 .
    DATA margin_header TYPE /GLB/ZEXCEL_DEC_8_2 .
    DATA margin_left TYPE /GLB/ZEXCEL_DEC_8_2 .
    DATA margin_right TYPE /GLB/ZEXCEL_DEC_8_2 .
    DATA margin_top TYPE /GLB/ZEXCEL_DEC_8_2 .
    DATA odd_footer TYPE /GLB/ZEXCEL_S_WS_HEADFOOT .
    DATA odd_header TYPE /GLB/ZEXCEL_S_WS_HEADFOOT .
    DATA orientation TYPE /GLB/ZEXCEL_SHEET_ORIENATATION .
    DATA page_order TYPE string .
    DATA paper_height TYPE string .
    DATA paper_size TYPE int2 .
    DATA paper_width TYPE string .
    DATA scale TYPE int2 .
    DATA use_first_page_num TYPE flag .
    DATA use_printer_defaults TYPE flag .
    DATA vertical_centered TYPE flag .
    DATA vertical_dpi TYPE int2 .

    METHODS constructor .
    METHODS set_page_margins
      IMPORTING
        !ip_bottom TYPE f OPTIONAL
        !ip_footer TYPE f OPTIONAL
        !ip_header TYPE f OPTIONAL
        !ip_left   TYPE f OPTIONAL
        !ip_right  TYPE f OPTIONAL
        !ip_top    TYPE f OPTIONAL
        !ip_unit   TYPE csequence DEFAULT 'in' .
    METHODS set_header_footer
      IMPORTING
        !ip_odd_header  TYPE /GLB/ZEXCEL_S_WS_HEADFOOT OPTIONAL
        !ip_odd_footer  TYPE /GLB/ZEXCEL_S_WS_HEADFOOT OPTIONAL
        !ip_even_header TYPE /GLB/ZEXCEL_S_WS_HEADFOOT OPTIONAL
        !ip_even_footer TYPE /GLB/ZEXCEL_S_WS_HEADFOOT OPTIONAL .
    METHODS get_header_footer_string
      EXPORTING
        !ep_odd_header  TYPE string
        !ep_odd_footer  TYPE string
        !ep_even_header TYPE string
        !ep_even_footer TYPE string .
    METHODS get_header_footer
      EXPORTING
        !ep_odd_header  TYPE /GLB/ZEXCEL_S_WS_HEADFOOT
        !ep_odd_footer  TYPE /GLB/ZEXCEL_S_WS_HEADFOOT
        !ep_even_header TYPE /GLB/ZEXCEL_S_WS_HEADFOOT
        !ep_even_footer TYPE /GLB/ZEXCEL_S_WS_HEADFOOT .
  PROTECTED SECTION.

*"* protected components of class /GLB/ZCL_EXCEL_SHEET_SETUP
*"* do not include other source files here!!!
    METHODS process_header_footer
      IMPORTING
        !ip_header                 TYPE /GLB/ZEXCEL_S_WS_HEADFOOT
        !ip_side                   TYPE string
      RETURNING
        VALUE(rv_processed_string) TYPE string .
  PRIVATE SECTION.
*"* private components of class /GLB/ZCL_EXCEL_SHEET_SETUP
*"* do not include other source files here!!!
ENDCLASS.



CLASS /GLB/ZCL_EXCEL_SHEET_SETUP IMPLEMENTATION.


  METHOD constructor.
    orientation = me->c_orientation_default.

* default margins
    margin_bottom = '0.75'.
    margin_footer = '0.3'.
    margin_header = '0.3'.
    margin_left   = '0.7'.
    margin_right  = '0.7'.
    margin_top    = '0.75'.

* clear page settings
    CLEAR: black_and_white,
           cell_comments,
           copies,
           draft,
           errors,
           first_page_number,
           fit_to_page,
           fit_to_height,
           fit_to_width,
           horizontal_dpi,
           orientation,
           page_order,
           paper_height,
           paper_size,
           paper_width,
           scale,
           use_first_page_num,
           use_printer_defaults,
           vertical_dpi.
  ENDMETHOD.


  METHOD get_header_footer.

* Only Basic font/text formatting possible:
* Bold (yes / no), Font Type, Font Size
*
* usefull placeholders, which can be used in header/footer value strings
* '&P' - page number
* '&N' - total number of pages
* '&D' - Date
* '&T' - Time
* '&F' - File Name
* '&Z' - Path
* '&A' - Sheet name
* new line via class constant CL_ABAP_CHAR_UTILITIES=>newline
*
* Example Value String 'page &P of &N'
*
* DO NOT USE &L , &C or &R which automatically created as position markers

    ep_odd_header = me->odd_header.
    ep_odd_footer = me->odd_footer.
    ep_even_header = me->even_header.
    ep_even_footer = me->even_footer.

  ENDMETHOD.


  METHOD get_header_footer_string.
* ----------------------------------------------------------------------
    DATA:   lc_marker_left(2)   TYPE c VALUE '&L'
          , lc_marker_right(2)  TYPE c VALUE '&R'
          , lc_marker_center(2) TYPE c VALUE '&C'
          , lv_value            TYPE string
          .
* ----------------------------------------------------------------------
    IF ep_odd_header IS SUPPLIED.

      IF me->odd_header-left_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->odd_header ip_side = 'LEFT' ).
        CONCATENATE lc_marker_left lv_value INTO ep_odd_header.
      ENDIF.

      IF me->odd_header-center_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->odd_header ip_side = 'CENTER' ).
        CONCATENATE ep_odd_header lc_marker_center lv_value INTO ep_odd_header.
      ENDIF.

      IF me->odd_header-right_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->odd_header ip_side = 'RIGHT' ).
        CONCATENATE ep_odd_header lc_marker_right lv_value INTO ep_odd_header.
      ENDIF.

      IF me->odd_header-left_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_left lv_value INTO ep_odd_header.
      ENDIF.
      IF me->odd_header-center_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_center lv_value INTO ep_odd_header.
      ENDIF.
      IF me->odd_header-right_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_right lv_value INTO ep_odd_header.
      ENDIF.

    ENDIF.
* ----------------------------------------------------------------------
    IF ep_odd_footer IS SUPPLIED.

      IF me->odd_footer-left_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->odd_footer ip_side = 'LEFT' ).
        CONCATENATE lc_marker_left lv_value INTO ep_odd_footer.
      ENDIF.

      IF me->odd_footer-center_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->odd_footer ip_side = 'CENTER' ).
        CONCATENATE ep_odd_footer lc_marker_center lv_value INTO ep_odd_footer.
      ENDIF.

      IF me->odd_footer-right_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->odd_footer ip_side = 'RIGHT' ).
        CONCATENATE ep_odd_footer lc_marker_right lv_value INTO ep_odd_footer.
      ENDIF.

      IF me->odd_footer-left_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_left lv_value INTO ep_odd_footer.
      ENDIF.
      IF me->odd_footer-center_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_center lv_value INTO ep_odd_footer.
      ENDIF.
      IF me->odd_footer-right_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_right lv_value INTO ep_odd_footer.
      ENDIF.

    ENDIF.
* ----------------------------------------------------------------------
    IF ep_even_header IS SUPPLIED.

      IF me->even_header-left_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->even_header ip_side = 'LEFT' ).
        CONCATENATE lc_marker_left lv_value INTO ep_even_header.
      ENDIF.

      IF me->even_header-center_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->even_header ip_side = 'CENTER' ).
        CONCATENATE ep_even_header lc_marker_center lv_value INTO ep_even_header.
      ENDIF.

      IF me->even_header-right_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->even_header ip_side = 'RIGHT' ).
        CONCATENATE ep_even_header lc_marker_right lv_value INTO ep_even_header.
      ENDIF.

      IF me->even_header-left_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_left lv_value INTO ep_even_header.
      ENDIF.
      IF me->even_header-center_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_center lv_value INTO ep_even_header.
      ENDIF.
      IF me->even_header-right_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_right lv_value INTO ep_even_header.
      ENDIF.

    ENDIF.
* ----------------------------------------------------------------------
    IF ep_even_footer IS SUPPLIED.

      IF me->even_footer-left_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->even_footer ip_side = 'LEFT' ).
        CONCATENATE lc_marker_left lv_value INTO ep_even_footer.
      ENDIF.

      IF me->even_footer-center_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->even_footer ip_side = 'CENTER' ).
        CONCATENATE ep_even_footer lc_marker_center lv_value INTO ep_even_footer.
      ENDIF.

      IF me->even_footer-right_value IS NOT INITIAL.
        lv_value = me->process_header_footer( ip_header = me->even_footer ip_side = 'RIGHT' ).
        CONCATENATE ep_even_footer lc_marker_right lv_value INTO ep_even_footer.
      ENDIF.

      IF me->even_footer-left_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_left lv_value INTO ep_even_footer.
      ENDIF.
      IF me->even_footer-center_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_center lv_value INTO ep_even_footer.
      ENDIF.
      IF me->even_footer-right_image IS NOT INITIAL.
        lv_value = '&G'.
        CONCATENATE ep_odd_header lc_marker_right lv_value INTO ep_even_footer.
      ENDIF.

    ENDIF.
* ----------------------------------------------------------------------
  ENDMETHOD.


  METHOD process_header_footer.

* ----------------------------------------------------------------------
* Only Basic font/text formatting possible:
* Bold (yes / no), Font Type, Font Size

    DATA:   lv_fname(12) TYPE c
          , lv_string    TYPE string
          .

    FIELD-SYMBOLS:   <lv_value> TYPE string
                   , <ls_font>  TYPE /GLB/ZEXCEL_S_STYLE_FONT
                   .

* ----------------------------------------------------------------------
    CONCATENATE ip_side '_VALUE' INTO lv_fname.
    ASSIGN COMPONENT lv_fname OF STRUCTURE ip_header TO <lv_value>.

    CONCATENATE ip_side '_FONT' INTO lv_fname.
    ASSIGN COMPONENT lv_fname OF STRUCTURE ip_header TO <ls_font>.

    IF <ls_font> IS ASSIGNED AND <lv_value> IS ASSIGNED.

      IF <lv_value> = '&G'. "image header
        rv_processed_string = <lv_value>.
      ELSE.

        IF <ls_font>-name IS NOT INITIAL.
          CONCATENATE '&"' <ls_font>-name ',' INTO rv_processed_string.
        ELSE.
          rv_processed_string = '&"-,'.
        ENDIF.

        IF <ls_font>-bold = abap_true.
          CONCATENATE rv_processed_string 'Bold"' INTO rv_processed_string.
        ELSE.
          CONCATENATE rv_processed_string 'Standard"' INTO rv_processed_string.
        ENDIF.

        IF <ls_font>-size IS NOT INITIAL.
          lv_string = <ls_font>-size.
          CONCATENATE rv_processed_string '&' lv_string INTO rv_processed_string.
          CONDENSE rv_processed_string NO-GAPS.
        ENDIF.

        CONCATENATE rv_processed_string <lv_value> INTO rv_processed_string.
      ENDIF.
    ENDIF.
* ----------------------------------------------------------------------

  ENDMETHOD.


  METHOD set_header_footer.

* Only Basic font/text formatting possible:
* Bold (yes / no), Font Type, Font Size
*
* usefull placeholders, which can be used in header/footer value strings
* '&P' - page number
* '&N' - total number of pages
* '&D' - Date
* '&T' - Time
* '&F' - File Name
* '&Z' - Path
* '&A' - Sheet name
* new line via class constant CL_ABAP_CHAR_UTILITIES=>newline
*
* Example Value String 'page &P of &N'
*
* DO NOT USE &L , &C or &R which automatically created as position markers

    me->odd_header = ip_odd_header.
    me->odd_footer = ip_odd_footer.
    me->even_header = ip_even_header.
    me->even_footer = ip_even_footer.

    IF me->even_header IS NOT INITIAL OR me->even_footer IS NOT INITIAL.
      me->diff_oddeven_headerfooter = abap_true.
    ENDIF.


  ENDMETHOD.


  METHOD set_page_margins.
    DATA: lv_coef TYPE f,
          lv_unit TYPE string.

    lv_unit = ip_unit.
    TRANSLATE lv_unit TO UPPER CASE.

    CASE lv_unit.
      WHEN 'IN'. lv_coef = 1.
      WHEN 'CM'. lv_coef = '0.393700787'.
      WHEN 'MM'. lv_coef = '0.0393700787'.
    ENDCASE.

    IF ip_bottom IS SUPPLIED. margin_bottom = lv_coef * ip_bottom. ENDIF.
    IF ip_footer IS SUPPLIED. margin_footer = lv_coef * ip_footer. ENDIF.
    IF ip_header IS SUPPLIED. margin_header = lv_coef * ip_header. ENDIF.
    IF ip_left IS SUPPLIED.   margin_left   = lv_coef * ip_left. ENDIF.
    IF ip_right IS SUPPLIED.  margin_right  = lv_coef * ip_right. ENDIF.
    IF ip_top IS SUPPLIED.    margin_top    = lv_coef * ip_top. ENDIF.

  ENDMETHOD.
ENDCLASS.
