W4SHEET(KOT,GROUP,STATUS,TOP,HG,HGDIV,SHEETBG) ; [ 13.04.26 10:07 ] [ 24.06.25 14:24 ] [ 13.05.25 14:24 ] 
 ;
 N I,J,TOPABS
 ;;D PUT^%W3DEB("W4SHEET","KOT=KOT & GROUP=GROUP & STATUS=STATUS & TOP=TOP & HG=HG")
 ; -------------- KOT
 D NOSELECT^%W1JS
 D CLEARSEL^%W1JS
 ;
 I '$G(HGDIV) S HGDIV="99%"
 D
 .W "<div align=""center"" height="""_HGDIV_""" "
 .I $$^W4SMALL!$$^W4TABLET W " class=""noselect"" "
 .D
 ..W "  style=""overflow-x:hidden;"
 ..D
 ...I $G(SHEETBG)="",'$$SHOWRCPT W $$BG^W4BGBODY Q
 ...I $G(SHEETBG)="",$$SHOWRCPT,$$PAPJ^W4PRM W "background-color:black" Q
 ...W $$RAD^W3CSM(6)_";border:2px white ridge;background-color:"_SHEETBG,!
 ..W """ "
 .W " >",!
 ;
 I $D(MFUNC),$D(MFUNC("TOP")) D FUNCTIONS
 ;
 N HGB S HGB=100 I $G(TOP) S HGB=HGB-(TOP*5)
 I $L($G(KOT)) D KOT(.KOT) S HGB=HGB-8
 I $D(MFUNC) S HGB=HGB-$G(%ARG("HGFUNC"),15)
 I $G(HG) S HGB=HG
 ;
 I $G(TOP),TOP'["px" F I=1:1:TOP W "<br />"
 ;;W "HGB="_HGB,!
 ;
 W !
 W "<table id=""TblSheet""  height="""_(HGB-2)_"%"" width=""100%"" "
 W "  border=""0"" dir="""_$$^%W1DIR_""" "
 W "  style=""text-align:center"
 I $$1024^W4WDSCR W ";margin-top:0px"
 W """>",!
 W " <tr>",!
 ;
 I $D(MGROUP),+$G(MGROUP)=1 D GROUP
 ;
 I $G(COLX),$G(COLY) D
 .D BODY(COLX,COLY,$S($D(MGROUP):$S($$^W4SMALL:"82%",1:"85%"),1:"100%"))
 ;
 I $D(MGROUP),+$G(MGROUP)'=1 D GROUP
 ;
 W "</tr></table>",!
 ;
 ;;W "MFUNC:",! ZWR MFUNC
 ;--------------- VIEW FUNCTIONS
 I $D(MFUNC),'$D(MFUNC("TOP")) D FUNCTIONS
 ;
 W "</div>",!
 Q
 ;
 ;
KOT(KOT) ;
 N SHID,CMNT S SHID="",CMNT=""
 ;
 I KOT["<ALGN=" D
 .S KOT("ALIGN")=$P(KOT,"<ALGN=",2)
 .I KOT("ALIGN")["<" S KOT("ALIGN")=$P(KOT("ALIGN"),"<")
 .S KOT=$P(KOT,"<ALGN=")
 ;
 I KOT["<CP-",KOT["<span" D
 .S SHID=$P(KOT,"<CP-",2)
 .S KOT=$P(KOT,"<CP-")
 ;
 I $D(KOT("MSD")),'$$^W4SMALL D KOTMSD
 ;
 W !,"<table width=""100%"" "
 W ">",!
 W " <tr"
 W " >"
  W "<td align=""center"" "
  W ">"
  D
  .N WDT S WDT="100"
  .I $G(KOT("WDT")) S WDT=KOT("WDT")+1
  .W "<table height=""100%"" "
  . W " class=""divsheet"" ",!
  . W " style=""width:"_WDT_"%;border:3px ridge lightgrey;background-color:yellow;font-weight:bold"" "
  . W " dir="""_$$^%W1DIR_""" ",!
  .W ">",!
   W "<tr>"
    W " <td width=""90%"" "
     W " style=""font-size:"_$$^W3FSZ(10)_";text-align:"_$S($D(KOT("ALIGN")):KOT("ALIGN"),1:"center")_";padding:2px"" "
    W " >"
     ;
     W KOT
     I $D(KOT(1)) W "<br>"_KOT(1),!
 
   W "  </td>",!
   ;
   I '$$^W4SMALL,'$D(KOT("NOTIME")) D
   .W "<td id=""curtime"" " ;;class=""sheetheader"" "
   . W " style=""font-size:"_$$^W3FSZ(12)_";text-align:center"">"
   .W "</td>"
   ;
  W "</tr>"
  W "</table>",!
 W "</td></tr>",!
 I $D(KOT("MRQ")),'$$^W4SMALL D KOTMRQ
 W "</table>",!
 Q
 ;
 ;
GRADYELLOW(STAM) ;
 Q $$GRAD1^W3CSM("#FFFF00","#FFFF80")
 ;
KOTMSD ;
 N HOV S HOV=$G(@$$GLHOV^W4HZGMLZ)
 I HOV,HOV-$$^W4DZ<14 Q
 W !,"<table width=""100%"" style=""position:absolute;top:0px;left:0px"" "
 W " cellspacing=""0"" border=""0"" "
  W " dir="""_$$^%W1DIR_""" ",!
 W ">"
 W !,"<tr "
 W ">"
  ;;W "<td style=""background-color:#990000;color:yellow;text-align:center;font-weight:bold;font-size:"_$$^W3FSZ(12)_";border-bottom:ridge "_$$^W4KF(3)_"px lightgrey"">"
  W "<td style=""background-color:"_$$BGHD^W4BGBODY_";color:"_$$FGHD^W4BGBODY_";text-align:center;font-weight:bold;font-size:"_$$^W3FSZ(12)_";border-bottom:ridge "_$$^W4KF(3)_"px lightgrey"">"
   S MSD=$$GETP^%W1PRM("MSD") I MSD D
   .W $$H2U^%L1FRM($$^W3MSDG(MSD))
  W "</td>",!
 W "</tr>",!
 W "</table>",!
 W "<br>",!
 Q
 ;
KOTMRQ ;
 W "<tr><td dir="""_$$^%W1DIR_""">"
 W "  <marquee id=""msgbrd"" style=""font-size:"_$$^W3FSZ(11)_""" direction="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
  W KOT("MRQ")
 W "  </marquee>",!
 W "</tr>",!
 Q
 ;
BODY(COLX,COLY,WD) ;
  ;;M ^AA("W4SHEET","MTXT")=MTXT
  W "<td width="""_WD_""" >"
   W "<table id=""TblBody"" cellpadding=""3"" width=""100%"" height=""100%"" "
    W " class=""sheetbody"" border=""0"" "
    W " cellspacing=""8px"""
   W ">",!
   ;
   N I,J
   F I=1:1:COLY W "<tr height="""_$$HGBD(COLY)_""">" D  W "</tr>",!
   .F J=1:1:COLX D
   ..N CDI S CDI=$G(MTXT(I,J,"I"))
   ..I $E(CDI,1,2)="<>" D
   ...S MTXT(I,J,"BG")="#FF6A00<>#FFF960"
   ...S MTXT(I,J,"FG")="#000000"
   ...N CD S CD=$P(CDI,"<>",2) Q:CD=""
   ...N MH S MH=$$MH^W4P(CD)
   ...S MTXT(I,J)=$$H2U^%L1FRM($$SHEM^W4P(CD))_" <br>"_$J(MH,2,2)
   ...;;M ^AA("W4SHEET","MTXT")=MTXT
   ..
   ..W "<td width="""_$$WDBD(COLX)_""" ",!
   .. W " class=""tdsheet"" "
   .. D DIV(.MTXT)
   ..W "</td>",!
   ;
   W "</table>",!
  W "</td>",!
 Q
 ;
 ;
DIV(MTXT) ;
  N FSZ S FSZ=12
  I $$1700^W4WDSCR S FSZ=FSZ+1
  ;
  I $D(MTXT(I,J,"ID")) W " id="""_MTXT(I,J,"ID")_""" "
  ;
  W " style="""
   I '$$SHOWRCPT D 
   .I $D(MTXT(I,J,"BG")) D BGBODY(MTXT(I,J,"BG"))
   .I '$D(MTXT(I,J,"BG")),$D(%ARG("GRAD")) D BGBODY(%ARG("GRAD"))
   .I $D(MTXT(I,J,"FG")) W ";color:"_MTXT(I,J,"FG")
   .I $D(MTXT(I,J,"BORDER")) W ";border:"_MTXT(I,J,"BORDER")
 .
   .W ";text-align:center"
   .W ";word-break:break-word;overflow-wrap:break-word"
   .W ";font-size:"_$$^W3FSZ(FSZ)
   .I $D(MTXT(I,J,"TO")) W ";cursor:pointer"
   .I $D(MTXT(I,J,"PIC")) D
   ..W ";background-image:url('./"_MTXT(I,J,"PIC")_"');background-size:cover;"
   ..W "vertical-align:bottom"
   ;
   I $$SHOWRCPT D 
   .W ";text-align:center"
   .W ";font-size:"_$$^W3FSZ(FSZ)
   .I $D(MTXT(I,J,"TO")) W ";cursor:pointer"
  W """ "
  ;
  I '$D(MTXT(I,J)) W " onMouseDown=""ifrHide('MUST')"" >&nbsp;" Q
  ;
  I $D(MTXT(I,J,"TO")) D
  .N ACT S ACT=$$^W4TOUCH
  .I $D(MTXT(I,J,"TO","ACT")) S ACT=MTXT(I,J,"TO","ACT")
  .W " "_ACT_"="""_MTXT(I,J,"TO")_""" "
  .W " onMouseDown=""this.style.backgroundColor='lightgray';CurrentBorder(this)"""
  ;
  I $D(MTXT(I,J,"ASK")),'$$^W4SMALL D
  .N CD S CD=$G(MTXT(I,J,"I"))
  .I '$$SHOWRCPT,$D(MTXT(I,J,"PAR")),CD,$$DESC^W4P(CD)?.P W ">&nbsp;&nbsp;" Q
  .
  .W "><img src=""w3ask2.png"" "
  .W " onMouseOver=""openDesc('"_CD_"')"""
  .W " onMouseOut=""closeDesc('"_CD_"')"""
  .W " />"
  ;
  I $D(MTXT(I,J,"RCPT")) D
  .W "><img src=""w4rcpt.png"" class=""right-corner-image"" "
  ;
  I '$D(MTXT(I,J,"ASK"))!$$^W4SMALL D
  .W ">"
   ;
   W $G(MTXT(I,J))
 Q
 ;
 ;
HGBD(COLY)
 I $G(MTXT("HG")) Q MTXT("HG")
 I '$G(COLY) Q "15%"
 Q (100\COLY)_"%"
 ;
WDBD(COLX)
 I $G(MTXT("WD")) Q MTXT("WD")
 I '$G(COLX) Q "15%"
 Q (100\COLX)_"%"
 ;
BGBODY(BGCOLOR) ;
 I BGCOLOR["<>" D  Q
 .N GRAD1,GRAD2
 .S GRAD1=$P(BGCOLOR,"<>")
 .S GRAD2=$P(BGCOLOR,"<>",2)
 .W $$GRAD1^W3CSM(GRAD1,GRAD2)_";"
 ;
 W "background-color:"_BGCOLOR
 Q 
 ;
GROUP ;
  N COLGR S COLGR=$O(MGROUP(99),-1)
  I $G(COLY),COLGR<COLY S COLGR=COLY
  I '$G(COLY) S COLY=COLGR
  ;
  D
  .I COLGR>13,$G(MGROUP)'["FSZ" S MGROUP=$G(MGROUP)_";FSZ11" Q
  .I COLGR>10,$G(MGROUP)'["FSZ" S MGROUP=$G(MGROUP)_";FSZ12" Q
  ;
  W "<td valign=""top"">"
  ;
  W " <table width=""100%"" id=""TblGr"" "
  W "   height="""_$S($D(MGROUP("HG")):MGROUP("HG"),1:"100%")_""" "
  W "   cellpadding=""5"" "
  W "   cellspacing=""4"" "
  W "   border=""0"" class=""sheetgroups"" ",!
  W ">",!
  ;
  F I=1:1:COLGR W "<tr height="""_(100\COLGR)_"%"">" D  W "</tr>",!
   .W "<td class=""tdgroup"" " D  W "</td>",!
   ..
   ..S COLOR=0
   ..D
   ...I $L($G(MGROUP(I,"BG"))),MGROUP(I,"BG")'="FFFFFF" S COLOR=1 Q
   ...I $L($G(MGROUP(I,"FG"))),MGROUP(I,"FG")'="000000" S COLOR=1 Q
   ..
   ..I '$D(MGROUP(I)) W ">&nbsp;" Q
   ..
   ..I $D(MGROUP(I,"TO")) D
   ...W " "_$$^W4TOUCH_"="""_MGROUP(I,"TO")_""""
   ...
   ...W " style=""cursor:pointer"
   ...W " ;font-weight:bold"
   ...
   ...I $G(MGROUP)["CENTER"!$$^W4SMALL W ";text-align:center"
   ... 
   ...I $G(MGROUP)["FSZ" D
   ....N FSZ S FSZ=+$P(MGROUP,"FSZ",2) Q:FSZ<9
   ....I $$1700^W4WDSCR S FSZ=FSZ+2
   ....W ";font-size:"_$$^W3FSZ(FSZ)
   ...
   ...I $G(MGROUP(I,"I"))=GROUP,'COLOR D
   ....W ";color:"_$$GRCURFG^W4CSS
   ....W ";background-color:"_$$GRCURBG^W4CSS
   ...
   ...I COLOR D
   ....W ";color:"_$G(MGROUP(I,"FG"))
   ....W ";background-color:"_$G(MGROUP(I,"BG"))
   ....I $G(MGROUP(I,"I"))=GROUP W ";text-decoration:underline;"
   ....
   ...I $D(MGROUP(I,"IMG")) D
   ....W ";background-image:url('"_MGROUP(I,"IMG")_"');background-repeat:no-repeat"
   ...W """"
   ..W " >",!
   .. W "&nbsp;"_MGROUP(I)
   ;
  W "</table></td>",!
 Q
 ;
HGGR(COLY)
 I $G(MGROUP("HG")) Q MGROUP("HG")
 I '$G(COLY) Q "15%"
 Q (100\COLY)_"%"
 ;
 ;
FUNC(WD) ;
 N COLFN S COLFN=$O(MFUNC(99),-1)
 I $G(COLX),COLFN<COLX,COLFN S COLFN=COLX
 ;
 W "<td width="""_WD_""">"
 ;
 I 'COLFN W "&nbsp;</td>" Q
 ;
 W !,"<table width=""100%"" id=""TblFnc"" height="""_$$HGFUNC_""" border=""0"" "
  I $$^W4SMALL W " class=""noselect"" "
  W " cellspacing=""5"" cellpadding=""3"" "
 W ">",!
 ;
 W "<tr>" D  W "</tr>",!
 .I 'COLFN W "<td style=""background-color:"_$$BGCOLOR^W4CSS_""">&nbsp;</td>" Q
 .
 .F J=1:1:COLFN D
 ..W "<td width="""_$$WDFN(COLFN,J)_""" "
 .. W " class=""sheetfunctions"" "
 .. W " style="""
 ..
 .. I $D(MFUNC(J,"TO")) D
 ... W ";cursor:pointer"
 ... I $G(MFUNC)["CENTER" W ";text-align:center"
 ... N FSZ S FSZ=+$P($G(MFUNC),"FSZ",2); -- WAS MGROUP
 ... I $G(MFUNC(J,"FSZ")) S FSZ=MFUNC(J,"FSZ")
 ...
 ... I 'FSZ S FSZ=14
 ... I $$1024^W4WDSCR,FSZ>10 S FSZ=FSZ-2
 ... ;;I $$1700^W4WDSCR,FSZ>10 S FSZ=FSZ+1
 ...
 ... I FSZ W ";font-size:"_$$^W3FSZ(FSZ)
 ...
 ... I $L($G(STATUS)),$G(MFUNC(J,"I"))=STATUS D
 .... W ";background-color:"_$$GRCURFG^W4CSS
 .... W ";color:"_$$GRCURBG^W4CSS
 ...
 ... I '$L($G(STATUS))!($G(MFUNC(J,"I"))'=STATUS) D
 .... I $D(MFUNC(J,"BG")) W ";background-color:"_MFUNC(J,"BG")
 .... I $D(MFUNC(J,"FG")) W ";color:"_MFUNC(J,"FG")
 ...
 ... I $D(MFUNC(J,"IMG")) D
 .... W ";background-image:url('"_MFUNC(J,"IMG")_"');background-repeat:no-repeat"
 ... W """"
 ...
 ... W " "_$$^W4TOUCH_"="""_MFUNC(J,"TO")_""" "
 ..
 .. I '$D(MFUNC(J,"TO")) W """"
 ..
 .. W ">" ; -- END TD
 ..
 ..D
 ...I '$D(MFUNC(J)) W "&nbsp;" Q
 ...W $G(MFUNC(J))
 .. 
 ..W "</td>",!
 ;
 W "</table></td>",!
 Q
 ;
 ;
WDFN(COL,J)
 I $G(J),$G(MFUNC(J,"WD")) Q +MFUNC(J,"WD")_"%"
 I $G(MFUNC("WD")) Q +MFUNC("WD")_"%"
 I $G(COL) Q (100\COL)_"%"
 Q "15%"
 ;
EXIT(WD) ;
 Q:$D(MFUNC("NOEXIT"))
 W "<td width="""_WD_""">"
 W !,"<table width=""100%"" height="""_$$HGFUNC_""" border=""0"" cellspacing=""5"" ",!
  W "style="""_$$RAD_""" "
 W ">"
 W "<tr><td "
 I '$D(MFUNC("EXIT","TO")) W $$^W4TOUCH_"=""Exit()"" "
 I $D(MFUNC("EXIT","TO")) W $$^W4TOUCH_"="""_MFUNC("EXIT","TO")_""""
 W " class=""sheetexit"" "
 W " style="""
 I $D(MFUNC("EXIT","BG")) W "background-color:"_MFUNC("EXIT","BG")_";"
 I $D(MFUNC("EXIT","FG")) W "color:"_MFUNC("EXIT","FG")_";"
 W """"
 W ">"
 I '$D(MFUNC("EXIT")) W $$H2U^%L1FRM($$^%W1DICT("EXIT"))
 I $D(MFUNC("EXIT")) W $$^%W1DICT(MFUNC("EXIT"))
 W "</td></tr>",!
 W "</table></td>",!
 Q
 ;
FUNCTIONS ;
 W !,"<table width=""100%"" height="""_$S($D(HZGULM):6,1:12)_"%"" "
  W " style=""text-align:center"
  ;
  W """ "
  W "border=""0"" dir="""_$$^%W1DIR_""" "
 W ">",!
 W "<tr >",!
 N WDFN S WDFN="90%"
 I $$^W4SMALL S WDFN="85%"
 I '$D(MFUNC("INV")) D
 .D FUNC(WDFN)
 .D EXIT("100%")
 I $D(MFUNC("INV")) D
 .D EXIT("100%")
 .D FUNC(WDFN)
 W "</tr></table>",!
 Q
 ;
RAD(STAM) ; 
 Q $$RAD^W3CSM
 ;
HGFUNC(STAM) ; 
 ;;I $$1024^W4WDSCR&'$$INPCODE^W4PRM Q "80%"
 Q "100%"
 ;
SHOWRCPT()
 Q +$$GETP^%W1PRM("SHOWRCPT")
 
 
