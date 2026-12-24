W4KBABC ; [ 31.03.25 21:45 ] [ 06.11.23 12:11 ] [ 15.06.23 11:28 ] 
 N (JB,%ARG,%REM)
 N SZ S SZ="36"
 N FSZ S FSZ=12
 ;
 D KBABC("H")
 D KBABC("E1")
 D KBABC("E0")
 ;
 Q
 ;
 ;
KBABC(LNG) ;
 N CAPS S CAPS=$E(LNG,2),LNG=$E(LNG)
 D DEF(LNG,CAPS)
 W "<style>",!
 W "   div[id^=""kbid""] td {",!
 W "      padding: 5px;",!
 W "  }",!
 W "</style>",!
 ;
 W "<div align=""center"" id=""kbid"_LNG_CAPS_""" dir="""_$$^%W1DIR_""""
  W " style=""position:fixed;width:99%;display:none;background-color:grey;"_$$RAD^W3CSM_""" "
 W ">",! 
  N CELLSPC S CELLSPC=$S($$1024^W4WDSCR:3,1:5)
  ;;I $G(%ARG("CELLSPC")) S CELLSPC=$G(%ARG("CELLSPC"))
  I $$^W4SMALL!($$^W4TABLET=1&'$G(@$$^W4PRM@("TABLETABC"))!($$^W4TABLET=2)) Q
  ;
  W "<table align=""center"" border=""0"" dir="""_$$^%W1DIR_""" width=""98%"">",!
  W "<tr >"
   ;
   I $$HB D
   .W "<td width=""30%"">"
   . D KBNMB
   .W "</td>"
   ; 
   W "<td align=""center"" >"
    W "<table border=""0"" align=""center"" dir="""_$$^%W1DIR_""" ",!
     W " width=""100%"" "
     W " cellspacing="""_$$^W4KF(CELLSPC)_""" "
    W ">",!
     S K=0,W4ABC=""
     ;
     F I=1:1:4 D
     .W "<tr "_$$HEIGHT(HGTR)_" >",!
     .F J=1:1:10 D
     ..S K=K+1
     ..
     ..I I=4 D  S J=10 Q
     ...I '$$HB D  Q
     ....S SPAN=3 D DIGIT(" ") K SPAN
     ....D DIGIT("<"),DIGIT(">"),DIGIT(""""),DIGIT(":"),DIGIT(";"),DIGIT(","),DIGIT("Del","red")
     ...
     ...I $$HB D  Q
     ....I LNG="E" D  Q
     .....D DEL
     .....D DIGIT(","),DIGIT(";")
     .....S SPAN=2 D DIGIT(" ") K SPAN
     .....D DIGIT(":"),DIGIT(""""),DIGIT(">"),DIGIT("<")
     .....S SPAN=2 D DIGIT("Hebrew","green") K SPAN 
     ....; --- LNG="H"
     ....D DEL
     ....D DIGIT(","),DIGIT(";")
     ....S SPAN=2 D DIGIT(" ") K SPAN
     ....D DIGIT(":"),DIGIT(""""),DIGIT(">"),DIGIT("<")
     ....S SPAN=2 D DIGIT("English","green") K SPAN
     .. ;; --- END I=4
     ..
     ..I '$$HB,I=2,J=1 D DIGIT("Tab","darkblue") Q
     ..I '$$HB,I=3,J=1 D DIGIT("Caps","darkblue") Q
     ..I $$HB,I=1,J=10,LNG="H" D DIGIT("Tab","darkblue") Q
     ..I $$HB,I=2,J=10,LNG="E" D DIGIT("Tab","darkblue") Q
     ..I $$HB,I=3,J=10,LNG="E" D DIGIT("Caps","darkblue") Q
     ..
     ..D LETTER(K)
     .W "</tr>",!
    ;
    W "</table>",!
   W "</td>"
   ;
   I '$$HB D
   .W "<td width=""30%"">"
   . D KBNMB
   .W "</td>"
   ; 
  W "</tr>",!
  ;
  W "</table>",!  
 W "</div>",!
 ;
 D KBVIS
 Q
 ;
 ;
LETTER(K,PRDIG,COLOR) ;
 N VL
 I $G(PRDIG) S VL=K
 I '$G(PRDIG) S VL=$G(ABC(K))
 S COLOR=$G(COLOR)
 ;
 W "<td class=""digit"" "
 D STYLE(COLOR)
 I VL="" W ">&nbsp;</td>" Q
 N PROC
 S PROC="ClickLet('"_VL_"')"
 I $G(PRDIG) D
 .I VL="Tab" S PROC="ClickTab()" Q
 .I VL="Caps" S PROC="Caps()" Q
 .I VL="Del" S PROC="DelLet()" Q
 .I VL="C",$G(COLOR)="RED" S PROC="ClearInputText()" Q
 .I VL="English" S PROC="ToEnglish()" Q
 .I VL="Hebrew" S PROC="ToHebrew()" Q
 .I VL="UpDn" S PROC="VRTUpDn()" Q
 .D
 ..I VL["""" S PROC="ClickLet('&quot','1')" Q
 ..S PROC="ClickLet('"_VL_"','1')"
 ;
 I $G(SPAN) W " colspan="""_SPAN_""""
 W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
 W " onMouseDown=""this.style.backgroundColor='gray'"""
 W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaa';"
 W PROC_""""
 W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
 W ">"
 D
 .I $G(PRDIG) D  Q
 ..I VL="UpDn"!(VL="English")!(VL="Hebrew") W VL Q
 ..W "&nbsp;&nbsp;"_VL_"&nbsp;&nbsp;" Q
 .N SPC S SPC=$$NBSP^%L1FRM(2)
 .I $$1024^W4WDSCR S SPC="&nbsp;"
 .W SPC_"&#"_VL_";"_SPC
 W "</td>"
 Q
 ;
DIGIT(K,COLOR) ;
 D LETTER(K,1,$G(COLOR))
 Q
 ;
STYLE(COLOR) ;
 S COLOR=$G(COLOR)
 W "style=""" 
 D
 .I COLOR'="" W "color:"_$G(COLOR)_";"
 .I $$^W4SMALL W "font-size:"_$$^W3FSZ Q
 .I $$^W4TABLET W "font-size:"_$$^W3FSZ(22) Q
 .W "font-size:"_$$^W3FSZ(20) Q
 W """"
 Q
 ;
INIT D ^W4CSS
 I $G(%ARG("FIRST")) D KILL,CHKENG
 Q
 ;
KILL ;
 D KILL^%W1PRM("ABC")
 D KILL^%W1PRM("W4ABC")
 D KILL^%W1PRM("ABCLNG")
 D KILL^%W1PRM("ABCCAPS")
 Q
 ;
 ;
DEF(LNG,CAPS) ;
 K ABC
 S HGTR=40
 ;;S CAPS=0
 ;;I $$GET^%W1PRM("ABCCAPS") S CAPS=1
 ;;I $$^%W1LNG="H",LNG="E" S CAPS=1
 ;
 I $G(@$$^W4PRM@("ABC")) D
 .I LNG="E",'CAPS D
 ..F I=97:1:122 S ABC(I-96)=I
 .I LNG="E",CAPS D
 ..F I=65:1:90 S ABC(I-64)=I
 .I LNG="H" D
 ..F I=1488:1:1514 S ABC(I-1487)=I
 .I LNG="R" D
 ..F I=1135:1:1166 S ABC(I-1134)=I
 ;
 I '$G(@$$^W4PRM@("ABC")) D
 .N I
 .I '$$HB D  Q
 ..I 'CAPS D 
 ...N ST S ST="qwertyuiop"
 ...S ST=ST_" asdfghjkl"
 ...S ST=ST_" zxcvbnm@!"
 ...F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 ..I CAPS D 
 ...N ST S ST="QWERTYUIOP"
 ...S ST=ST_" ASDFGHJKL"
 ...S ST=ST_" ZXCVBNM@!"
 ...F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 .; ---------------- END '$$HB ---
 .
 .I LNG="E",'CAPS D
 ..N ST S ST="poiuytrewq"
 ..S ST=ST_"lkjhgfdsa "
 ..S ST=ST_"mnbvcxz@!"
 ..F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 . 
 .I LNG="E",CAPS D
 ..N ST S ST="POIUYTREWQ"
 ..S ST=ST_"LKJHGFDSA "
 ..S ST=ST_"MNBVCXZ@!"
 ..F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 .
 .I LNG="H" D
 ..S ST="tmoeh`xw! "
 ..S ST=ST_"sjlgirkbcy"
 ..S ST=ST_"uzvnpdaqf@"
 ..F I=1:1:$L(ST) D
 ...I $E(ST,I)=" " S ABC(I)=32 Q 
 ...I $E(ST,I)="@" S ABC(I)=64 Q 
 ...I $E(ST,I)="!" S ABC(I)=33 Q 
 ...S ABC(I)=1392+$A(ST,I)
 ;
 S MAXLETTERS=$O(ABC(999),-1)
 Q
 ;
 ;
CHKENG ;
 I $$ABCENG^W4PRM D ^W4SETENG
 Q
 ;
HB(STAM) ; 
 I $$^%W1LNG="H" Q 1 
 Q 0 
 ;
DEL ; 
  W "<td class=""digit"" "
  D STYLE("RED")
  W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
  W " onMouseDown=""this.style.backgroundColor='gray'"""
  W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';DelLet()"""
  W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
  W " >Del</td>"
 Q
 ;
STLBUT(STAM) ; 
 Q "width:100%;height:100%;border:2px ridge lightgrey"
 ;
HEIGHT(HGTR) ; 
 I '$G(HGTR) S HGTR=40
 Q "height="""_$$^W4KF(HGTR)_""" " 
 ;
KBNMB ;
  W "<table border=""0"" dir=""LTR"" ",!
   W " width=""100%"" "
   W " cellspacing="""_$$^W4KF(CELLSPC)_""" "
  W ">",!
   W "<tr>",!
    F J=1:1:3 D DIGIT(J)
    D DIGIT("-"),DIGIT("+")
   W "</tr>",!
 ;
   W "<tr>",!
    F J=4:1:6 D DIGIT(J)
    D DIGIT("*"),DIGIT("/")
   W "</tr>",!
 ;
   W "<tr>",!
    F J=7:1:9 D DIGIT(J)
    D DIGIT("("),DIGIT(")")
   W "</tr>",!
   W "<tr>",!
    N UPDN S UPDN="UpDn" ;;
    D DIGIT(0),DIGIT("."),DIGIT("C","RED"),DIGIT("%"),DIGIT(UPDN,"green")
   W "</tr>",!
  W "</table>",!
 Q  ;
 ;
 ;
KBVIS ;
 W "<div id=""vrtkbvis"" "
  N LF S LF=$$^W4WDSCR-62
  W "style=""position:fixed;text-align:center;font-size:"_$$^W3FSZ(22)
   W ";width:60px;height:40px;left:"_LF_";"_$$RAD^W3CSM
   W ";display:none;cursor:pointer;background-color:white;color:blue;opacity:0.6"" "
  W " "_$$^W4TOUCH_"=""VRTHide()"" "
 W ">",!
  W "Kb"
 W "</div>",!
 Q
 ;
 ;
GETPRM() ; 
 N LNG,CAPS,TOP
 S LNG=$$GETP^%W1PRM("ABCLNG") 
 I LNG="" S LNG=$$^%W1LNG
 S CAPS=$$GETP^%W1PRM("ABCCAPS") 
 I CAPS="" S CAPS=1 
 S TOP=$$GETP^%W1PRM("ABCTOP") 
 I TOP="" S TOP=$$TOPDN
 D PUT^%W1PRM("ABCTOP",TOP)
 I LNG="H" S CAPS=""
 Q LNG_";"_CAPS_";"_TOP
 ;
TOP() ; 
 Q $$GETP^%W1PRM("ABCTOP") 
 ;
TOPDN() ; 
 I $$GETP^%W1PRM("ABCTOPDN") Q $$GETP^%W1PRM("ABCTOPDN") 
 Q $S($$1024^W4WDSCR:535,1:660)
 ;
TOPUP() ; 
 Q 0
 ;
SETTOP(TOP) ; 
 S TOP=+$G(TOP)
 D PUT^%W1PRM("ABCTOP",TOP) 
 Q 
 ;
TOPDNKBVIS() ; 
 I $$GETP^%W1PRM("ABCTOPDNVIS") Q $$GETP^%W1PRM("ABCTOPDNVIS") 
 Q $S($$1024^W4WDSCR:690,1:850)
 ;
TOPUPKBVIS() ; 
 Q 2
 ;
SETTOPVIS(TOP) ; 
 S TOP=+$G(TOP)
 D PUT^%W1PRM("ABCTOPDNVIS",TOP) 
 Q 
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
