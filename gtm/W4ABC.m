W4ABC(TXT) ; [ 07.04.26 04:34 ] [ 23.03.26 15:16 ] [ 22.03.26 01:52 ] 
 N (JB,%ARG,%REM,TXT)
 D PUT^%W3DEB("W4ABC","%ARG=[%ARG & TXT=TXT")
 D DEF
 ;
 ;;I $$CSRMOUSE^W4PRM,'$$INPCODE^W4PRM D PUT^%W1PRM("VIRTKB",1)
 I $$CSRMOUSE^W4PRM D PUT^%W1PRM("VIRTKB",1)
 ;
 S VL=$$CNWEB^%L1FRM($G(%ARG("VL")))
 I $$NOCAPS S %ARG("CAPS")=1 D PUT^%W1PRM("ABCCAPS",1)
 I $G(%ARG("CAPS")),$$GETP^%W1PRM("ABCCAPS") S VL=VL_" "
 I VL["[CL]" D
 .S VL=$$RPL^%L1FRM(VL,"[CL]","")
 .S VL=$$INVH^%L1FRM(VL)
 ;
 I VL="",$G(%ARG("SHID"))["LV0",$P(TXT,"~")=0 D
 .N STID,TXT1 S STID=%ARG("SHID")
 .S TXT1=$$TXTNEXT^W4HZORD(STID)
 .I $P(TXT1,"~",2)["-C" S VL=$P(TXT1,"~",3,3)
 ;
 I '$G(%ARG("CAPS")),$G(%ARG("TXT"))?1N1"~"1N.E,$G(%ARG("SHID"))["LV",VL'="" D
 .I $E(VL)'=";" D
 ..I $$HB S VL=" ; "_VL Q
 ..S VL=VL_" ; "
 ;
 S VL=$$H2U^%L1FRM(VL)
 ;
 S TXT=$$CNWEB^%L1FRM(TXT)
 S HD=$P(TXT,"~",3)
 I $E(HD)="<" S HD=$$^%W1DICT($E(HD,2,50))
 ;
 I HD="",$P(TXT,"~",2) D
 .N PAR S PAR=$P(TXT,"~",2)
 .S HD=$$SHEM^W4P(PAR)
 ;
 I HD="" S HD=$$^%W1DICT("COMMENT")
 ;
 D KB(MAXL,VL)
 Q
 ;
 ;
KB(MAXL,VL) ;
 D PUT^%W3DEB("W4ABC","MAXL=MAXL & VL = VL")
 D NOSELECT^%W1JS
 N SZ S SZ="36"
 I $G(%ARG("SZ")) S SZ=$G(%ARG("SZ"))
 N FSZ S FSZ=12+($$1700^W4WDSCR*6)
 I $G(%ARG("FSZ")) S FSZ=$G(%ARG("FSZ"))
 W "<div align=""center"" id=""kbid"" dir="""_$$^%W1DIR_""">",!
 ;
 I $G(%ARG("TAW")) D TAWBUT
 ;
 W "<table dir="""_$$^%W1DIR_""" width="""_(75+($$1700^W4WDSCR*12))_"%"">",!
  W "<tr><td align=""center"" class=""rkvhd"" >"_$$H2U^%L1FRM($G(HD))_"</td></tr>"
  W "<tr>"
   W "<td>"
    W "<input type=""text"" class=""rkv"" id=""rkvid"""
      W " dir="""_$$^%W1DIR_""""
      W " size="""_SZ_""" maxlength="""_MAXL_""""
      W " value="""_$G(VL)_""""
      W " onKeyUp=""KeyLetter(event)"" "
      W " onclick=""ClickRkv(this)"" "
      I $$^W4TBTABC D
      .W " readonly=""readonly"" "
      W " style=""font-size:"_$$^W3FSZ(FSZ)
      W """"
      W " />"
   W "</td>"
  W "</tr>",!
  ;
  I $$^W4TABLET'=1 W "<tr><td>&nbsp;</td></tr>",!
  ;
  N SZ S SZ=50 I $$^W4TABLET=2 S SZ=60
  W "<tr "_$$HEIGHT(HGTR)_" >"
   W "<td align=""center"">"
   ; 
   W "<table dir="""_$$^%W1DIR_""" cellspacing=""0"" width=""100%"" height=""100%"" ><tr>"
   D
    .W "<td>"
    . W "<input type=""button"" class=""rkvhd"" style=""color:green;"_$$STLBUT_""" value="""_$$^%W1DICT("SUBMIT")_""" "_$$^W4TOUCH_"=""Sbm()"" >"
    .W "</td>"
   ;
    W "<td align=""center"">"
     W "<input type=""button"" width=""100%"" class=""rkvhd"" style=""color:red;"_$$STLBUT_"""  value="""_$$^%W1DICT("ERASETXT")_""" "_$$^W4TOUCH_"=""EraseTxt()"" >"
    W "</td>"
   ; 
    I '$G(%ARG("NOBACK")) D
    .W "<td>&nbsp;</td>",!
    .W "<td align=""center"">"
    . W "<input type=""button"" class=""rkvhd"" style=""color:red;"_$$STLBUT_""" value="""_$$^%W1DICT("BACK")_""" "_$$^W4TOUCH_"=""Cnc()"" >"
    .W "</td>"
    ;
    W "</tr></table>"
   W "</td>"
  W "</tr>",!
  ;
  ;;W "<tr><td>&nbsp;</td></tr>",!
  ;
  D KBABC
  ;
  W "</table>",!
  W "</div>",!
  Q
  ;
  ;
KBABC ;
  N CELLSPC S CELLSPC=$S($$1024^W4WDSCR:3,1:7)
  I $G(%ARG("CELLSPC")) S CELLSPC=$G(%ARG("CELLSPC"))
  I $$^W4SMALL!($$^W4TABLET=1&'$G(@$$^W4PRM@("TABLETABC")))!($$^W4TABLET=2) Q
  I $$W1^W6ARG,'$G(%ARG("ABC")) D  Q
  .W "<tr>"
  . W "<td style=""text-align:center;color:red;font-weight:bold"" >"
  .  W $$^%W1DICT("TOVIEWVIRTKBPRESSONFIELD")
  . W "</td>"
  .W "</tr>",! 
  ;
  W "<tr >"
   W "<td align=""center"">"
    W "<table border=""0"" dir="""_$$^%W1DIR_""" ",!
     W " width=""100%"" "
     ;;W " cellpadding="""_$$^W4KF(CELLSPC)_""" "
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
     ...I '$$HB D
     ....I $$NOCAPS D 
     .....S SPAN=8 D DIGIT^W4KB(" ")
     .....S SPAN=1 D DIGIT^W4KB("C","","red","ClearDisplay()")
     ....I '$$NOCAPS D 
     .....S SPAN=3 D DIGIT^W4KB("CapsLock",1,"darkblue","CapsLock()")
     .....K SPAN S J=J+2
     .....S SPAN=6 D DIGIT^W4KB(" ")
     ....K SPAN S J=10 D DEL
     ...
     ...I $$HB D
     ....I LNG="E" D  Q
     .....D DEL
     .....I '$$NOCAPS D 
     ......S SPAN=2 D DIGIT^W4KB("Hebrew",1,"green","ToHebrew()")
     ......S SPAN=5 D DIGIT(" ") K SPAN
     .....I $$NOCAPS D 
     ......S SPAN=7 D DIGIT(" ") K SPAN
     .....D DIGIT("!")
     .....D DIGIT("'") S J=10
     ....; --- LNG="H"
     ....D DEL
     ....S SPAN=1 D DIGIT^W4KB("C","","red","ClearDisplay()")
     ....I '$$NOCAPS D 
     .....S SPAN=2 D DIGIT^W4KB("English",1,"green","ToEnglish()")
     .....S SPAN=4 D DIGIT(" ") K SPAN
     ....I $$NOCAPS D 
     .....S SPAN=6 D DIGIT(" ") K SPAN
     ....D DIGIT("!")
     ....D DIGIT("'") S J=10
     ..
     ..D LETTER(K,MAXL)
     .W "</tr>",!
    ;
     K SPAN
     I '$G(%ARG("NODIGIT")) D
     .W "<tr "_$$HEIGHT(HGTR)_" >"
     .I $$HB F J=9:-1:0 D
     ..D DIGIT(J)
     .I '$$HB F J=0:1:9 D
     ..D DIGIT(J)
     .W "</tr>",!
     .;
     .W "<tr "_$$HEIGHT(HGTR)_" >"
     .;;D DEL
     .;
     .D DIGIT("."),DIGIT(","),DIGIT("-"),DIGIT("/")
     .D DIGIT("("),DIGIT(")"),DIGIT("*"),DIGIT("%")
     .D DIGIT(":"),DIGIT(";")
     W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
 Q
 ;
 ;
LETTER(K,MAXL) ;
 W "<td class=""digit"" "
 D STYLE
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
 D DIGIT^W4KB(K)
 Q
 ;
STYLE(COLOR) ;
 S COLOR=$G(COLOR)
 W "style=""" 
 D
 .N FSZ S FSZ=$S($$^W4SMALL:+$$^W3FSZ,$$^W4TABLET:22,1:20)
 .I $$1024^W4WDSCR S FSZ=FSZ-2
 .I $$GETP^%W1PRM("ABCLNG")="E" S FSZ=FSZ-2
 .I COLOR'="" W "color:"_$G(COLOR)_";"
 .W "font-size:"_FSZ_"pt"
 W """"
 Q
 ;
SBM(CMNT) ; -- CMNT = CMNT^SHID^LV^PRT
 D PUT^%W3DEB("W4ABC-SBM","CMNT=CMNT")
 N OK S OK=0
 N SHID S SHID=$P(CMNT,"^",2)
 I SHID="SRCH" Q 9
 ;
 N LV S LV=$P(CMNT,"^",3)
 N PRT S PRT=$P(CMNT,"^",4)
 S CMNT=$$INVH^%L1FRM($$CNWEB^%L1FRM($P(CMNT,"^")))
 ;
 I SHID="CMHD" D  Q "CMHD"
 .D PUT^W3HZMST(JB,"CMHD",CMNT)
 ;
 N TMPORD D TMPORD^W4HZORD
 N LI
 I SHID["LV",$$SPA^%L1FRM(CMNT)="" S CMNT="[]"
 ;
 I $$GET^%W1PRM("SMALLHD"),SHID["LV0" D  Q "SMALLHD"
 .N LI S LI=+$P(SHID,"LV0",2)
 .N STLI S STLI=$G(@TMPORD@(LI)) Q:$P(STLI,"~")'=0
 .Q:'$L(CMNT)
 .N PRT S PRT=$P(STLI,"~",2)
 .I $D(@TMPORD@(LI+1)) D
 ..D ADD^%L1GSEQ(TMPORD,LI+1,"",1)
 .S @TMPORD@(LI+1)="1~"_PRT_"-C0~"_CMNT
 ;
 Q $$SETCMNT^W4CMNT("CMNT",CMNT,0,SHID,LV,PRT) ;
 ;
 ;
INIT D ^W4CSS
 I $G(%ARG("FIRST")) D KILL,CHKENG
 Q
KILL ;
 D KILL^%W1PRM("ABC")
 D KILL^%W1PRM("W4ABC")
 D KILL^%W1PRM("ABCLNG")
 D KILL^%W1PRM("ABCCAPS")
 Q
 ;
DEF ;
 K ABC
 S HGTR=40
 I $G(%ARG("HGTR")) S HGTR=%ARG("HGTR")
 S LNG=$$GETP^%W1PRM("ABCLNG")
 I LNG="" S LNG=$$^%W1LNG
 S CAPS=0
 I $$GET^%W1PRM("ABCCAPS") S CAPS=1
 I $$^%W1LNG="H",LNG="E" S CAPS=1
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
 ...S ST=ST_"asdfghjkl "
 ...S ST=ST_"zxcvbnm   "
 ...F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 ..I CAPS D 
 ...N ST S ST="QWERTYUIOP"
 ...S ST=ST_"ASDFGHJKL "
 ...S ST=ST_"ZXCVBNM  "
 ...F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 ..
 .I LNG="E",'CAPS D
 ..N ST S ST="poiuytrewq"
 ..S ST=ST_" lkjhgfdsa"
 ..S ST=ST_"   mnbvcxz"
 ..F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
 .I LNG="E",CAPS D
 ..N ST S ST="POIUYTREWQ"
 ..S ST=ST_" LKJHGFDSA"
 ..S ST=ST_"   MNBVCXZ"
 ..F I=1:1:$L(ST) S ABC(I)=$A(ST,I)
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
 ;
TAWBUT ;
 I $$^W4AIN Q
 N NMB S NMB=$$GETP^%W1PRM("NMB") Q:NMB=""
 I $$TAW^W4DLPK(NMB) Q
 N UR S UR=$P(TXT,"~") I UR Q
 N CD S CD=$P(TXT,"~",2) Q:CD=""
 I '$G(@$$^W4GL("PARTA")@(CD)) Q
 N STID S STID=$G(%ARG("SHID"))
 N NST S NST=+$P(STID,"LV0",2)
 N TAWCMNT,FLAG S TAWCMNT=$$^%W1DICT("TAWCMNT"),FLAG=1
 I $$CMST^W3HZMST(JB,NST)[$$TAWCMNT D
 .S TAWCMNT=$$^%W1DICT("NOTAWCMNT"),FLAG=0
 W "<input type=""button"" id=""tawbut"" value="""_TAWCMNT_"""  "
 W " "_$$^W4TOUCH_"=""TakeAway('"_STID_"','"_FLAG_"')"" "
 W "style=""color:green;font-size:"_$$^W3FSZ(16)_""" "
 W ">",!
 Q
 ;
TAWSET(PRM) ;
 N STID,ACT,NST
 D PUT^%W3DEB("W4ABC-TAWSET","PRM=PRM")
 S STID=$P(PRM,";") I STID'["LV0" Q
 S ACT=$P(PRM,";",2)
 S NST=+$P(STID,"LV0",2) Q:'NST
 N NMB S NMB=$$NMB^W3HZMST(JB)
 ;
 N LKHN,ZMANK S LKHN=$$LKHN^W3HZMST(JB)
 S ZMANK=$$DATCB^W3HZMST(JB)
 N PRMHNMB S PRMHNMB=NMB
 ;
 N CD S CD=$$CDST^W3HZMST(JB,NST)
 N LV S LV=$$LVST^W3HZMST(JB,NST)
 ;
 I ACT,$G(@$$^W4GL("PARTA")@(CD)) D  Q
 .N TAWABC S TAWABC=1
 .S $P(@$$^W4TMPORD@(NST),"~",4)=$$MH^W4P(CD)
 .S $P(@$$^W4TMPORD@(NST),"~",7)=$$TAWCMNT
 .
 .I '$$^W4EZAT(CD)!LV D
 ..N K F K=NST+1:1 Q:'$D(@$$^W4TMPORD(K))  Q:'$$LVST^W3HZMST(JB,K)  D
 ...N CDT S CDT=$$CDST^W3HZMST(JB,K) Q:'$$ISNUM^%L1FRM(CDT)
 ...S $P(@$$^W4TMPORD@(K),"~",4)=$$MH^W4P(CDT)
 ;
 I 'ACT D  Q
 .S $P(@$$^W4TMPORD@(NST),"~",4)=$$MH^W4P(CD)
 .S $P(@$$^W4TMPORD@(NST),"~",7)=""
 .I '$$^W4EZAT(CD)!LV D
 ..N K F K=NST+1:1 Q:'$D(@$$^W4TMPORD(K))  Q:'$$LVST^W3HZMST(JB,K)  D
 ...N CDT S CDT=$$CDST^W3HZMST(JB,K) Q:'$$ISNUM^%L1FRM(CDT)
 ...S $P(@$$^W4TMPORD@(K),"~",4)=$$MH^W4P(CDT)
 Q
 ;
 ;
TAWCMNT(STAM) ;
 I $G(@$$^W4PRM@("SHEML")) Q "[ TAKE AWAY ]"
 Q "["_$$TV^%W1DICT($$^%W1LNG,"TAWCMNT")_"]"
 ;
CHKENG ;
 I $$ABCENG^W4PRM D ^W4SETENG
 Q
CHECKER(TXT) ; 
 N (JB,%ARG,TXT)
 S HZM=$$GETP^%W1PRM("HZM") Q:'HZM
 S LAST=$O(@$$^W4ORD@(HZM,99999),-1)+1 
 S CD=$$CHECKERCD^W4PRM Q:'CD
 S NM=$$SHEM^W4P(CD)
 S @$$^W4ORD@(HZM,LAST)=CD_"\\"_NM_"\\1\\\"_TXT
 D ^W4HZM(HZM,JB)
 Q  
 ;
HB(STAM) ; 
 I $$^%W1LNG="H" Q 1 
 Q 0 
 ;
DEL ; 
  W "<td class=""digit"" "
  D STYLE("RED")
  W " "_$$^W4TOUCH_"=""DelLetter()"""
  W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
  W " onMouseDown=""this.style.backgroundColor='gray'"""
  W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';DelDigit()"""
  W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
  W " >Del</td>"
 Q
 ;
STLBUT(STAM) ; 
 Q "width:100%;height:100%;border:2px ridge lightgrey"
 ;
HEIGHT(HGTR) ; 
 I '$G(HGTR) S HGTR=40
 I $$^W4TABLET=1 S HGTR=HGTR-5
 Q "height="""_$$^W4KF(HGTR)_""" " 
 ;
NOCAPS() ; 
 Q $G(%ARG("NOCAPS")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
