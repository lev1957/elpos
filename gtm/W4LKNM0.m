W4LKNM ; [ 24.08.12 14:02 ] [ 19.08.12 13:05 ] [ 18.08.12 07:50 ]
 N (JB,%ARG,%REM)
 D DEF^W4ABC
 ;
 S HD=$$^%W1DICT("CUSTOMNAME")
 S VL=""
 D KB(MAXL,VL)
 Q
 ;
KB(MAXL,VL) ;
 D NOSELECT^%W1JS
 W "<div align=""center"" id=""kbid"" >",!
 W "<table dir="""_$$^%W1DIR_""" >",!
  W "<tr><td align=""center"" class=""rkvhd"" >"_$G(HD)_"</td></tr>"
  W "<tr>"
   W "<td align=""center"">"
    W "<input type=""text"" class=""rkv"" id=""rkvid"""
      W " dir="""_$$^%W1DIR_""""
      W " size=""18"" maxlength="""_MAXL_""""
      W " value="""_$G(VL)_""""
      W " onKeyPress=""OnKeyPress(event)"" "
      W " style=""font-size:"_$$^W3FSZ(12)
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
     W "<input type=""button"" class=""rkvhd"" style=""color:green;width:100%;height:100%"" value="""_$$^%W1DICT("SUBMIT")_""" onMouseUp=""Sbm()"" >"
    W "</td>"
    W "<td align=""center"">"
     W "<input type=""button"" class=""rkvhd"" style=""color:red;width:100%;height:100%"" value="""_$$^%W1DICT("BACK")_""" onMouseUp=""Cnc()"" >"
    W "</td>"
    W "<td align=""center"">"
     ;;W "<input type=""button"" width=""100%"" class=""rkvhd"" style=""color:red;width:100%;height:100%"" value="""_$$^%W1DICT("ERASETXT")_""" onMouseUp=""Sbm('NO')"" >"
     W "<input type=""button"" width=""100%"" class=""rkvhd"" style=""color:red;width:100%;height:100%"" value="""_$$^%W1DICT("ERASETXT")_""" onMouseUp=""EraseTxt()"" >"
    W "</td>"
    W "</tr></table>"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""1"" dir="""_$$^%W1DIR_""" >",!
     S K=0
     F I=1:1:4 D
     .W "<tr>",!
     .F J=1:1:10 D
     ..S K=K+1
     ..I K<36 D LETTER(K)
     ..;;I K=36 D DIGIT("'")
     ..;;I K=37 D DIGIT("""")
     ..I K=36 S SPAN=5 D DIGIT(" ") K SPAN
     .W "</tr>",!
     ;;D DIGIT(".") D DIGIT(0)
     ;
     W "<tr>"
     S K=0
     F J=1:1:10 D
     .D DIGIT(K)
     .S K=K+1
     ;
     W "</tr>",!
     W "<tr>"
     W "<td class=""digit"" onMouseUp=""DelLetter()"""
     W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
     W " onMouseDown=""this.style.backgroundColor='gray'"""
     W " onMouseUp=""this.style.backgroundColor='#eaeaea';DelDigit()"""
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
 W " onMouseUp=""this.style.backgroundColor='#eaeaea';ClickLetter('"_ABC(K)_"')"""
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
SBM(NAME) ;
 N HZM S HZM=$$GET^%W1PRM("HZM")
 N OK S OK=0
 S NAME=$$INVH^%L1FRM($$CLEAR^%L1FRM(NAME))
 D PUT^W4RMPANS(12,"NAME",NAME)
 Q 1
 ;
NONAME(NAME)
 I NAME="NO"!(NAME="") Q 1
 Q 0
