INTERFACE /GLB/ZIF_EXCEL_BOOK_PROPERTIES
  PUBLIC .

  TYPES tv_excel_appversion TYPE c LENGTH 7.

  DATA creator TYPE /GLB/ZEXCEL_CREATOR .
  DATA lastmodifiedby TYPE /GLB/ZEXCEL_CREATOR .
  DATA created TYPE timestampl .
  DATA modified TYPE timestampl .
  DATA title TYPE /GLB/ZEXCEL_TITLE .
  DATA subject TYPE /GLB/ZEXCEL_SUBJECT .
  DATA description TYPE /GLB/ZEXCEL_DESCRIPTION .
  DATA keywords TYPE /GLB/ZEXCEL_KEYWORDS .
  DATA category TYPE /GLB/ZEXCEL_CATEGORY .
  DATA company TYPE /GLB/ZEXCEL_COMPANY .
  DATA application TYPE /GLB/ZEXCEL_APPLICATION .
  DATA docsecurity TYPE /GLB/ZEXCEL_DOCSECURITY .
  DATA scalecrop TYPE /GLB/ZEXCEL_SCALECROP .
  DATA linksuptodate TYPE flag .
  DATA shareddoc TYPE flag .
  DATA hyperlinkschanged TYPE flag .
  DATA appversion TYPE tv_excel_appversion .

  METHODS initialize .
ENDINTERFACE.
