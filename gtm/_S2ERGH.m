%S2ERGH ; [ 06/15/98 11:20 AM ] [ 05/16/98 11:01 AM ] [ 05/15/98  8:18 PM ]
 ; FOR PROPERLY WORK OF EDITOR YOU NEED TO DO SETTINGS IN MANAGER UCI :
 ; S ^%TYPCRT(+$G(@$$^W4DEVI@($P)))="PC" - FOR CONSOLE OR WINDOW
 ; S ^%TYPCRT(+$G(@$$^W4DEVI@($P)))="VT520" - FOR TERMINALS FROM VT420 OR BETTER
 ; S ^%TYPCRT(+$G(@$$^W4DEVI@($P)))="VT220" - FOR TERMINALS VT220,VT320
 ; FOR COLORS MONITOR SET ^%CVET($P)=1
 ; SET GLOBAL PROTECTION FOR GLOBAL ^%ERGS TO "RWD" (SYSTEM,WORLD,GROUP,USER)
 =========================== CURSOR MOVING COMMANDS ==========================
 ;
 UP, DOWN, LEFT, RIGHT ARROWS , <PGUP> , <PGDN> - USUAL
 <CTRL>+"^" = <PGUP>
 <CTRL>+"N" = <PGDN>
 MOVE CURSOR TO END OF SCREEN LINE         : <END> OR <CTRL>+"]"
 MOVE CURSOR TO BEGIN OF SCREEN LINE       : <ENTER> + <UP ARROW>
 MOVE CURSOR TO BEGIN OF LINE              : <HOME>
 \R\MOVE CURSOR TO LABEL OR
 \R\               LABEL+OFFSET,LABEL-OFFSET  : <CTRL>+"G"
 \G\MOVE CURSOR TO LINE #N                    : <CTRL>+"G" AND #N
 TEN CHARACTERS TO RIGHT                   : <TAB>
 TEN CHARACTERS TO LEFT                    : <SHIFT>+<TAB>
 60 CHARACTERS TO RIGHT                    : <CTRL>+"P"
 60 CHARACTERS TO LEFT                     : <CTRL>+"L"
 END OF SCREEN                             : <CTRL>+"T"
 LAST SCREEN                               : <CTRL>+<END>
                                           :
 FIRST SCREEN                              : <CTRL>+"G" AND <ENTER>
                                           :
 FIND A STRING                             : <F8> (OR <CTRL>+"F") + STRING
                                             IF STRING="" - REPEAT LAST FIND
 TAB-SEARCH                                : <CTRL>+<->+<STRING>
                                              SEARCHING FORWARD - <TAB>
                                              SEARCHING BACKWARD-<SHIFT>+<TAB>
                                              IF STRING="" - CANCEL TAB-SEARCH
                                           :
 ADD BOOK-MARK                             : <CTRL>+"R" THEN "1"
 BACK TO BOOK-MARK                         : <CTRL>+"R" THEN "G"
 ;
 ============================== EDITING COMMANDS =============================
 ;
 OPEN A NEW LINE                           : <F5> OR <CTRL>+<V>
 INSERT/OVERLAY EDITING MODE               : <INSERT>
 INSERT SPACE                              : <CTRL>+"W"
 EDIT A ENTIRE LINE                        : <F7> OR <CTRL>+<K>
 UPDATE STRING TO ANOTHER                  : <CTRL>+"E"
 INSERT MACRO-STRING                       : <CTRL>+"R" THEN "M" AND LABEL FROM
                                                       ROUTINE %S2ERGM
 RESTORE A MODIFIED LINE                   : <F3>
 \R\INSERT MULTI-LEVEL LOOP WITH GLOBAL       : <CTRL>+"R" THEN "L"
 ;
 ============================== DELETE COMMANDS ==============================
 ;
 DELETE A LINE                             : <F6> OR <CTRL>+<U>
 DELETE A SYMBOL                           : <BS> OR <DEL>
 ERASE FROM CURSOR TO END OF LINE          : <F1> OR <CTRL>+"\"
 DELETE GROUP OF LINES                     : <F2>
 ;
 ============================== COPY/PASTE COMMANDS ==========================
 ;
 SAVE GROUP OF LINES                       : <F9> OR <CTRL>+"Z"
 RESTORE GROUP OF LINES                    : <F10>(OR <CTRL>+"R")
                                         + <DOWN ARROW> - UNDER CURRENT LINE
                                         + <RIGHT ARROW> - TO END OF LINES
                                         + <UP ARROW>    - TO CURSOR PLACE
 ;
 ============================= MISCELLANEOUS COMMANDS ========================
 ;
 TURN ON/OFF AT INDICATION
 IN FORM <LINE:LENGTH:POSITION:Y:X>        : <F4>
 BUILT-IN MSM-SHELL (FULL VERSION ONLY)    : <CTRL>+"X"
 \R\BUILT-IN PROGRAMM MANAGER (FULL VERSION
 \R\ONLY)                                     : IN "ROUTINE NAME" FIELD
                                             ENTER "*" OR PART OF ROUTINE NAME
                                             AND "*" OR "?"
 \R\VIEW OTHER PROGRAMMS  (FULL VERSION ONLY) : IN BUILT-IN MSM-SHELL ENTER "V"
 =============================================================================
 EXIT FROM EDITOR                          : <ESC> OR <CTRL>+"Y"
