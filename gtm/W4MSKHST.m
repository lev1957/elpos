W4MSKHST ; [ 17.12.23 12:50 ] [ 30.11.23 08:16 ] [ 
 N (JB,%ARG,%REM)
 S FSZ=22
 S DV=$$^W4MYDVN
 S GL=$$^W4GL("W4TMP")
 S GLREF=$$^W4GL("W4TMPREF")
 S NMB=$$GETP^%W1PRM("NMB")
 ;
 I $G(%ARG("DAT")) S DZ=$$^%L1DC(%ARG("DAT"),3)
 I '$G(%ARG("DAT")) S DZ=$$^W4DZ
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<p style=""font-size:"_$$^W3FSZ(FSZ)_";color:brown"">"
  W $$^%W1DICT("WEIGHTORDERLIST",NMB) 
  W $$NBSP^%L1FRM(5)
  D ^W4BCK
 W "</p>",!
 ;
 W "<table id=""TblMsk"" border=""1"" cellpadding=""10"" cellspacing=""1"" "
  W "style=""font-size:"_$$^W3FSZ(FSZ)_""" " 
 W ">",! 
  W "<tr>"
   W "<th>"_$$^%W1DICT("ORDERNUMBER")_"</th>"
   W "<th>"_$$^%W1DICT("ISSUETIME")_"</th>"
   W "<th>"_$$^%W1DICT("POS")_"</th>"
   W "<th>"_$$^%W1DICT("WORKER")_"</th>"
   W "<th>"_$$^%W1DICT("SUM")_"</th>"
   W "<th>"_$$^%W1DICT("CSRORDNUMBER")_"</th>"
  W "</tr>",!
 
 S N="" F  S N=$O(@GLREF@(DZ,N)) Q:N=""  D
 .S A=$G(^(N)) 
 .I $P(A,"\")'=NMB Q
 .I $D(@GL@(N,"ZMANI")) Q
 .
 .S HZKUP=$$HZKUP^W4POSMSK(A)
 .
 .W "<tr "
 .I HZKUP W "style=""background-color:white;color:grey"" "
 .W ">",! 
 . W "<td "_$$CLICK(N)_" >"
 .  W N
 . W "</td>"
 .
 . W "<td align=""center"" "_$$CLICK(N)_" >"
 .  W $P($$TIME^W4POSMSK(A)," ",2)
 . W "</td>"
 .
 . W "<td "_$$CLICK(N)_" >"
 .  W $$POS^W4POSMSK(A)
 . W "</td>"
 .
 . W "<td "_$$CLICK(N)_" >"
 .  W $$H2U^%L1FRM($$^W4NAME($$OVED^W4POSMSK(A)))
 . W "</td>"
 .
 . W "<td "_$$CLICK(N)_">"
 .  W $J($$SUM^W4POSMSK(A),2,2)
 . W "</td>"
 .
 . ;;W "<td "_$$CLICKHZKUP(HZKUP)_" >"
 . W "<td "_$$CLICK(N)_" >"
 .  W HZKUP
 . W "</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
CLICK(N) ;
 N ST S ST=$$^W4TOUCH_"=""ShowHzmMsk('"_N_"')"" "
 Q ST 
 ;
CLICKHZKUP(HZKUP) ;
 N ST S ST=$$^W4TOUCH_"=""ShowHzKup('"_HZKUP_"')"" "
 Q ST 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
