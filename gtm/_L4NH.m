%L4NH ;HELP %L4NU
 ;INPUT PARAMETERS: NAME GLOBAL WITH INDEX (MAC)
 ;                    L4("EU") -
 ;                               = 98
 ;                    L4("TX",%UROV)- TEXT IN BEG LINE( ----------  )
 ;                    L4("T1",%UROV) - HEADER TEXT
 ;                    L4("T2",%UROV) - COMMAND FOR TYPE HEADER
 ;                    L4("CD") - SIGN TYPE CODE (NO DEF-LAST. LEVEL.; "" - IND2_...INDn.," " - NO TYPE IND.,"I" - INDEX ONLY)
 ;                    L4("SS",%UROV)-LIMIT-SIMBOL
 ;                    L4("NR",%UROV) - NUMBER POLE SS ( ---""---   - 1)
 ;                    L4("SET",%UROV) - COMMAND MUMPS FOR INIT VALUE
 ;                    L4("US0",%UROV) - ---"---
 ;                    L4("US",%UROV) - ---"--- FOR CHOOSE MENU (%NXN - INDEX,^(%NN) - DATA
 ;                    L4("US1",%UROV) - ---"---,AFTER INPUT NUMBER IN MENU
 ;                    L4("TXT",%UROV) - COMMAND MUMPS FOR TYPE TEXT
 ;                    L4("FIRST",%UROV) - START VALUE FOR MENU
 ;                    L4("LAST",%UROV)  - USL END MENU
 ;                    L4("BE",%UROV) - LINE-TOP MENU
 ;                    L4("BU",%UROV) - NUMBER START LEVEL
 ;                    L4(1)         -  IF 1 NOAD IN MENU -> NEXT LEVEL
 ;                    L4(",")       - MUCH NUMBERS FOR CHOOSE
 ;                    L4("NOM",%UROV) - IF DEF,NO TYPE LINE'S NUMBERS
 ;OUTPUT   - FULL REF (MAC)
 ;           OR ARRAY INDEX %MM
 ;           FLAG  (FLAG)
