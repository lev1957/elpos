W4ABCHNH ; [ 01.04.25 15:22 ] [ 22.03.21 08:53 ] [ 10.08.17 17:54 ] 
 N (JB,%ARG,%REM)
 D DEF^W4ABC
 ;
 S HD=$$^%W1DICT("COMMENT")
 S VL=""
 D KB(MAXL,VL)
 Q
 ;
KB(MAXL,VL) ;
 D NOSELECT^%W1JS
 W "<div align=""center"" id=""kbid"" >",!
 W "<table dir="""_$$^%W1DIR_""" width=""80%"" >",!
  W "<tr><td align=""center"" class=""rkvhd"" >"_$G(HD)_"</td></tr>"
  W "<tr>"
   W "<td align=""center"">"
    W "<input type=""text"" class=""rkv"" id=""rkvid"""
      W " dir="""_$$^%W1DIR_""""
      W " size=""36"" maxlength="""_MAXL_""""
      W " value="""_$G(VL)_""""
      W " onKeyPress=""OnKeyPress(event)"" "
      W " style=""font-size:"_$$^W3FSZ(14)
      W """"
      W " />"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr><td>&nbsp;</td></tr>",!
  ;
  W "<tr>"
   W "<td align=""center"">"
   W "<table dir="""_$$^%W1DIR_""" width=""100%""><tr>"
    W "<td>"
     W "<input type=""button"" class=""rkvhd"" style=""color:green;width:100%;height:100%"" value="""_$$^%W1DICT("SUBMIT")_""" "_$$^W4TOUCH_"=""Sbm()"" >"
    W "</td>"
    W "<td>&nbsp;</td>"
    W "<td align=""center"">"
     W "<input type=""button"" class=""rkvhd"" style=""color:red;width:100%;height:100%"" value="""_$$^%W1DICT("BACK")_""" "_$$^W4TOUCH_"=""Cnc()"" >"
    W "</td>"
    W "<td>&nbsp;</td>"
    W "<td align=""center"">"
     ;;W "<input type=""button"" width=""100%"" class=""rkvhd"" style=""color:red;width:100%;height:100%"" value="""_$$^%W1DICT("ERASETXT")_""" "_$$^W4TOUCH_"=""Sbm('NO')"" >"
     W "<input type=""button"" width=""100%"" class=""rkvhd"" style=""color:red;width:100%;height:100%"" value="""_$$^%W1DICT("ERASETXT")_""" "_$$^W4TOUCH_"=""EraseTxt()"" >"
    W "</td>"
    W "</tr></table>"
   W "</td>"
  W "</tr>",!
  ; 
  I $$^W4SMALL!($$^W4TABLET=2!($$^W4TABLET=1&'$G(@$$^W4PRM@("TABLETABC")))) G EKB
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""0"" dir="""_$$^%W1DIR_""" cellpadding="""_$$^W4KF(3)_""" width=""100%"" >",!
     S K=0
     F I=1:1:4 D
     .W "<tr "_$$HEIGHT_" >",!
     .F J=1:1:10 D
     ..S K=K+1
     ..I K<36 D LETTER(K)
     ..;;I K=36 D DIGIT("'")
     ..;;I K=37 D DIGIT("""")
     ..I K=36 S SPAN=5 D DIGIT(" ") K SPAN
     .W "</tr>",!
     ;;D DIGIT(".") D DIGIT(0)
     ;
     W "<tr "_$$HEIGHT_""">"
     S K=0
     F J=1:1:10 D
     .D DIGIT(K)
     .S K=K+1
     ;
     W "</tr>",!
     W "<tr "_$$HEIGHT_" >"
     W "<td class=""digit"" "_$$^W4TOUCH_"=""DelLetter()"""
     W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
     W " onMouseDown=""this.style.backgroundColor='gray'"""
     W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';DelDigit()"""
     W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
     W " style=""color:red"""
     W " >Del</td>"
     D DIGIT("."),DIGIT(","),DIGIT("-"),DIGIT("/")
     D DIGIT("("),DIGIT(")"),DIGIT("*"),DIGIT("%")
     D DIGIT(":")
     W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
 ;
  ;
EKB ;
 W "</table>",!
 W "</div>",!
 Q
 ;
LETTER(K) ;
 W "<td class=""digit"""
 I '$D(ABC(K)) W ">&nbsp;</td>" Q
 I $G(SPAN) W " colspan="""_SPAN_""""
 W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
 W " onMouseDown=""this.style.backgroundColor='gray'"""
 W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';ClickLetter('"_ABC(K)_"')"""
 W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
 W ">"
 W "&nbsp;&nbsp;&#"_ABC(K)_";&nbsp;&nbsp;"
 W "</td>"
 Q
 ;
DIGIT(K) ;
 D DIGIT^W4KB(K)
 Q
 ;
SBM(CMNT) ;
 N HZM S HZM=$$GET^%W1PRM("HZM")
 N OK S OK=0
 S CMNT=$$INVH^%L1FRM($$CLEAR^%L1FRM(CMNT))
 D SETCMHN^W4CMNHNH(HZM,CMNT)
 Q 1
 ;
NOCMNT(CMNT)
 I CMNT="NO"!(CMNT="") Q 1
 Q 0
 ;
HEIGHT(STAM) ; 
 Q " height="""_$$^W4KF(40)_""" " 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
