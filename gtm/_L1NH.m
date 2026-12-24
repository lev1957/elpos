%L1NH ;HELP %L1NU [ 12/27/97  1:32 PM ] [ 07/05/96  4:59 AM ]
 ;INPUT PARAMETERS: NAME GLOBAL WITH INDEX (MAC)
 ;                    %L1("EU") - LAST LEVEL (DEFAULT - 99)
 ;                               = 98
 ;                    %L1("REV") - SHOW INDEXES IN REVERS
 ;                    %L1("PRINT") - ASK : "PRINT - 99"
 ;                            %L1NPRNT("SM") - SHIFT FROM LEFT WHEN PRINT
 ;                    %L1("DO") - MUMPS COMMAND FOR EXECUTION AFTER CHOICE
 ;                    %L1("DO",VARIAB)=... - PARAMETERS FOR %L1("DO")
 ;                    %L1("IND") - CURSOR NA STROKE %L1("IND") ;
 ;                    %L1("BE",%UROV) - WINDOW TOP (DFLT - 0)
 ;                    %L1("LEFT") - WINDOW LEFT BOUNDARY (DFLT - CENTR)
 ;                    %L1("WD") - WINDOW WIDTH
 ;
 ;                    %L1("TX",%UROV)- TEXT IN BEG LINE( ----------  )
 ;                    %L1("TXT1",%UROV)- TEXT OF LINE $P(...)<>4,1,H\/....
 ;                    %L1("TXT",%UROV) - COMMAND MUMPS FOR TYPE TEXT
 ;
 ;                    %L1("T1",%UROV) - HEADER TEXT
 ;                    %L1("T2",%UROV) - COMMAND FOR TYPE HEADER
 ;                    %L1("T3",%UROV) - COMMAND FOR TYPE HEADER (PRINT)
 ;
 ;                    %L1("CD") - CODE TYPE FLAG (NO DEF-LAST. LEVEL.; "" - IND1+IND2+...," " - NO TYPE IND.,"I" - INDEX ONLY)
 ;                    %L1("SS",%UROV)- DELIMITER
 ;                    %L1("NR",%UROV) - NUMBER POLE SS ( ---""---   - 1)
 ;
 ;                    %L1("SET",%UROV) - COMMAND MUMPS FOR INIT VALUE
 ;                    %L1("US0",%UROV) - ---"---
 ;                    %L1("US",%UROV) - ---"--- FOR CHOOSE MENU (%NXN - INDEX,%NXS - DATA
 ;                    %L1("US1",%UROV) - ---"---,AFTER INPUT NUMBER IN MENU
 ;                    %L1("FIRST",%UROV) - START VALUE FOR MENU
 ;                    %L1("LAST",%UROV)  - USL END MENU
 ;
 ;                    %L1("BU",%UROV) - NUMBER START LEVEL
 ;                    %L1(1)         -  IF 1 NOAD IN MENU -> NEXT LEVEL
 ;                    %L1(",")       - MUCH NUMBERS FOR CHOOSE
 ;                    %L1("NOM",%UROV) - IF DEF,NO TYPE LINES NUMBERS
 ;                    %L1("ND") - IF DEF - NO PRINT "NO DATA"
 ;                    %L1("LOOK") - VIEW ONLY
 ;                    %L1NPRNT("PORT") - PORT NUMBER FOR PRINTER
 ;
 ;OUTPUT   - FULL REF (MAC)
 ;           OR ARRAY INDEX %MM
 ;           INDEX ( LAST IN MAC)
 ;           FLAG  (FLAG)
