W4TBLBUT(MBUT,KIND,CSP,STYLE) ; [ 31.12.25 12:43 ] [ 08.04.17 19:07 ] [ 04.04.17 12:17 ] 
 N (JB,%ARG,MBUT,KIND,CSP,STYLE)
 ;
 W "<div align=""center"" id=""divtblbut"" dir="""_$$^%W1DIR_""">",!
 I $G(KIND)="V" W "<br>",!
 ;
 I $D(MBUT("HEADER"))#2 D
 .N A S A=MBUT("HEADER")
 .W "<span style=""font-size:"_$$^W3FSZ(16)_";color:red;"_$$FONTFM^W3CSS_""">",! 
 . D
 . .I $E(A)="!" W $E(A,2,600),! Q
 . . W $$^%W1DICT(A),!
 .W "</span>",!
 .W "<br>",!
 ;
 W "<table id=""TblBut"" class=""tblbut"" "
 I '$G(CSP),$G(KIND)="V" S CSP="10px"
 I $G(CSP) W " cellspacing="""_CSP_""" "
 I $G(STYLE)'="" W " style="""_STYLE_""" "
 W ">",!
 ;
 I $G(KIND)'="V" W "<tr>",!
 S N="" F  S N=$O(MBUT(N)) Q:N=""  I N D
 .D PARSE(N)
 .I $G(KIND)="V" D
 ..W "<tr>"
 .. D TD
 ..W "</tr>",!
 .I $G(KIND)'="V" D TD
 I $G(KIND)'="V" W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 
PARSE(N) ;
 N A
 S A=MBUT(N)
 S VL=$P(A,";")
 S PROC=$P(A,";",2)
 S BG=$P(A,";",3) S:BG="" BG="white"
 S FG=$P(A,";",4) S:FG="" FG="blue"
 Q
 ;
TD ;
 W "<td style=""background-color:"_BG_";color:"_FG_";cursor:pointer"" "
  W " onMouseUp="""_PROC_""" "
 W ">"
  W " "_$$^%W1DICT(VL)_" "
 W "</td>"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
