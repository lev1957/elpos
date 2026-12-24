%L1OPSCR(TXT) ; OPEN BEGIN SCREEN [ 12.06.03 09:58 ] [ 25.01.01 10:48 AM ] [ 05/23/99  5:18 PM ]
 N CV,%CVET
 D ^%L1C S CV=0
 D ^%L1CH
 N %L1RBCL S %L1RBCL=%CV("BCB")
 I %CVET S %CVET=0 X %XCL S CV=1
 D TV^%L1RBUA(3,6,22,72)
 ;;W $C(27),"[3;6;22;72W"
 X %LIGHT S %SAY=" n""ra zeipexhwl` zekxrn .c.y.x ++4,56,HH++AA,"_$S(%TYPCRT="PC":"BF",1:"CF")_" L" X %XMSG
 X %LIGHT S %SAY=" 03-5225075 'lh   `""z 22 fed ac ++5,56,HH++AA,"_$S(%TYPCRT="PC":"BF",1:"CF")_" L" X %XMSG
 X %LIGHT S %SAY="oiihypiit  al : zpkzn++7,50,HH++AA,"_$S(%TYPCRT="PC":"BF",1:"CF")_" L" X %XMSG
 S %L1BKV("MIL")=TXT I CV W %CV("MF")
 D 1^%L1BKV
 Q
