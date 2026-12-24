W4ABCN(TXT) ; [ 16.04.26 11:29 ] [ 06.03.26 07:56 ] [ 05.03.26 14:10 ] 
 N (JB,%ARG,%REM,TXT)
 D PUT^%W3DEB("W4ABCN","%ARG=[%ARG & TXT=TXT")
 D ^%W1ARG
 S TYPKB=$G(TYPKB)
 I TYPKB="E" D ^W4SETENG
 D DEF
 ;
 S VL=$$CNWEB^%L1FRM($G(%ARG("VL")))
 I VL["[CL]" D
 .S VL=$$RPL^%L1FRM(VL,"[CL]","")
 .S VL=$$INVH^%L1FRM(VL)
 ;
 S VL=$$H2U^%L1FRM(VL)
 ;
 S TXT=$$CNWEB^%L1FRM(TXT)
 ;
 D KB(MAXL,VL)
 Q
 ;
 ;
KB(MAXL,VL) ;
 D PUT^%W3DEB("W4ABC","MAXL=MAXL & VL = VL")
 D NOSELECT^%W1JS
 N SZ S SZ="18"
 W "<div align=""center"" id=""kbid"" >",!
  ;
 W "<table dir="""_$$^%W1DIR_""" >",!
  ;
  I $G(TYPKB)'="N" D
  .D KBABC
  ;
  I $G(TYPKB)="N" D KBNUM
  ;
  W "</table>",!
  W "</div>",!
  Q
  ;
  ;
KBABC ;
  Q:$$^W4SMALL
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""1"" dir="""_$$^%W1DIR_""" >",!
     S K=0,W4ABC=""
     F I=1:1:3 D
     .W "<tr>",!
     .F J=1:1:10 D
     ..S K=K+1
     ..I I=1,J=9 D CLOSE(2) Q
     ..I I=1,J=10 Q
     ..D LETTER(K,MAXL,SZF)
     .W "</tr>",!
     ;
     D BOTLINE($G(TYPKB))
    W "</table>",!
   W "</td>"
  W "</tr>",!
 Q
 ;
KBNUM ;
  Q:$$^W4SMALL
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""1"" dir=""LTR"" >",!
     W "<tr>",!
     F J=1:1:10 D
     .S K=J#10
     .D DIGIT(K)
     W "</tr>",!
     ;
     W "<tr>"
      F K="?","@","$","%","/","&","*","(",")","-" D
      .D DIGIT(K)
     W "</tr>",!
     ;
     W "<tr>"
      F K=".",",",";",":","[","]","'","!","+","=" D
      .D DIGIT(K)
     W "</tr>",!
     ;
     W "<tr style=""background:lightblue;height:"_HG_"px"">"
      D DIGIT^W4KB($$H2U^%L1FRM("ba`"),1,"green","ToHebrew()",SZF)
      D
      .N SPAN S SPAN=2
      .D DIGIT^W4KB("ABC",1,"green","ToEnglish('1')",SZF)
      
      I $$^%W1LNG'="H" D
      .D DIGIT^W4KB("abc",1,"green","ToEnglish('0')",SZF)
      .D SPACE(1)
      ;
      D
      .N SPAN S SPAN=1
      .I $$NOUPDN S SPAN=SPAN+2
      .D CLOSE(SPAN)
      ;
 S SPAN=3
      D DIGIT^W4KB(" ",1,"","ClickLetter('32')")
      D DEL
      I '$$NOUPDN D
      .D UP
      .D DOWN
     W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
  ;
 Q
 ;
 ;
LETTER(K,MAXL,FSZ) ;
 I '$G(FSZ) S FSZ=22 I $$1024^W4WDSCR S FSZ=16
 W "<td class=""digit"" "
 I $$^W4SMALL W "style=""font-size:"_$$^W3FSZ_""" "
 I '$$^W4SMALL W "style=""font-size:"_$$^W3FSZ(FSZ)_""" "
 I '$D(ABC(K)) W ">&nbsp;</td>" Q
 I $G(SPAN) W " colspan="""_SPAN_""""
 W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
 W " onMouseDown=""this.style.backgroundColor='gray'"""
 W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';ClickLetter('"_ABC(K)_"',"_+$G(MAXL)_")"""
 W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
 W ">"
 W "&nbsp;&nbsp;&#"_ABC(K)_";&nbsp;&nbsp;"
 W "</td>"
 Q
 ;
DIGIT(K) ;
 N W4ABC S W4ABC=""
 D DIGIT^W4KB(K,"","","",SZF)
 Q
 ;
DEL ;
  W "<td class=""digit"" "
   W "style=""font-size:"_$$^W4KF(22)_"pt;color:red"" "
  W " "_$$^W4TOUCH_"=""DelLetter()"""
  W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
  W " onMouseDown=""this.style.backgroundColor='gray'"""
  W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';DelDigit()"""
  W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
  W " style=""color:red"""
  W " >Del</td>"
 Q
 ;
UP ;
 D DIGIT^W4KB("Up",1,"","ABCNUp('"_$G(%ARG("K"))_"','"_$G(%ARG("SCRN"))_"')")
 Q
 ;
DOWN ;
 D DIGIT^W4KB("Down",1,"","ABCNDown('"_$G(%ARG("K"))_"','"_$G(%ARG("SCRN"))_"')")
 Q
 ;
CLR ;
 D DIGIT^W4KB("C",1,"red","ClearDisplay()")
 Q
 ;
SPACE(SPAN) ;
 I '$G(SPAN) S SPAN=2
 D DIGIT(" ")
 Q
 ;
CLOSE(SPAN) ;
 D DIGIT^W4KB($$^%W1DICT("CLOSE"),1,"red","Close()",SZF)
 Q
 ;
REG ;
 N SPAN
 I LNG'="E" D  Q
 .;;D DIGIT^W4KB("abc",1,"green","ToEnglish('0')",SZF) ; *** 01.11.22
 .;;N SPAN S SPAN=2; *** 01.11.22
 .D DIGIT^W4KB("ABC",1,"green","ToEnglish('1')",SZF)
 ;
 I $$^%W1LNG="H" D
 .D DIGIT^W4KB($$H2U^%L1FRM("ba`"),1,"green","ToHebrew()",SZF)
 ; 
 I $$^%W1LNG'="H" D
 .I '$$GETP^%W1PRM("ABCCAPS") D
 ..N SPAN S SPAN=2
 ..D DIGIT^W4KB("ABC",1,"green","ToEnglish('1')",SZF)
 .I $$GETP^%W1PRM("ABCCAPS") D DIGIT^W4KB("abc",1,"green","ToEnglish('0')",SZF)
 Q
 ;
INIT ;
 I $G(%ARG("FIRST")) D KILL
 D CHKENG^W4ABC
 Q
KILL ;
 D KILL^%W1PRM("ABCN")
 D KILL^%W1PRM("ABCLNG")
 D KILL^%W1PRM("ABCCAPS")
 D KILL^%W1PRM("ABCSEL")
 D KILL^%W1PRM("TYPKB")
 Q
 ;
DEF ;
 K ABC
 S LNG=$$GETP^%W1PRM("ABCLNG")
 I LNG="" S LNG=$$^%W1LNG
 S SZF=26
 I $$1024^W4WDSCR S SZF=$S(LNG="E":18,1:20)
 S HG=52
 I $$1024^W4WDSCR S HG=40
 S CAPS=0
 I $$GETP^%W1PRM("ABCCAPS") S CAPS=1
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
 .I LNG="E",'CAPS D
 ..N ST S ST="poiuytrewq"
 ..S ST=ST_" lkjhgfdsa"
 ..S ST=ST_"   mnbvcxz"
 ..F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 .
 .I LNG="E",CAPS D
 ..N ST S ST="POIUYTREWQ"
 ..S ST=ST_" LKJHGFDSA"
 ..S ST=ST_"   MNBVCXZ"
 ..F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 .
 .I LNG="H" D
 ..S ST="tmoeh`xw  "
 ..S ST=ST_"sjlgirkbcy"
 ..S ST=ST_"uzvnpdaqf "
 ..F I=1:1:$L(ST) S ABC(I)=$S($E(ST,I)=" ":32,1:1392+$A(ST,I))
 ;
 S MAXLETTERS=$O(ABC(999),-1)
 S MAXL=36
 I $G(%ARG("MAXL")) S MAXL=%ARG("MAXL")
 Q
 ;
BOTLINE(TYPKB) ;
 W "<tr dir=""RTL"" style=""background-color:lightblue;height:"_HG_"px"" >"
  I '$$NOUPDN D
  .D UP
  .D DOWN
  D DEL
  D CLR
  N SPAN I $$^%W1LNG'="H" S SPAN=1+$$GETP^%W1PRM("ABCCAPS")
  I $$^%W1LNG="H" S SPAN=3
  I $$NOUPDN S SPAN=SPAN+2
  D DIGIT^W4KB(" ",1,"","ClickLetter('32')")
  D SWITCH
  D REG
 W "</tr>",!
 Q
 ;
SWITCH ;
 N SPAN
 S SPAN=2
 D DIGIT^W4KB("123;:!",1,"green","ToNumbers()",SZF)
 Q
 ;
NOUPDN() ; 
 Q ($G(%ARG("K"))="-")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
