W4KAKA1(KOT,GROUP,STATUS,TOP,HG) ; [ 05.03.17 03:32 ] [ 04.03.17 23:17 ] [ 22.01.17 20:48 ] 
 N I,J,TOPABS
 ;;D PUT^%W3DEB("W4SHEET","KOT=KOT & GROUP=GROUP & STATUS=STATUS & TOP=TOP & HG=HG")
 ; -------------- KOT
 D NOSELECT^%W1JS
 D CLEARSEL^%W1JS
 ;;W "<div align=""center"" "_$$^W4TOUCH_"=""clearSelection()"""
 W "<div align=""center"" height=""99%"" "
 W "  style=""background-image:url('w4bgbody.jpg')""",!
 W " >",!
 N HGB S HGB=100 I $G(TOP) S HGB=HGB-(TOP*5)
 I $L($G(KOT)) D KOT(.KOT) S HGB=HGB-8
 I $D(MFUNC) S HGB=HGB-$G(%ARG("HGFUNC"),15)
 I $G(HG) S HGB=HG
 ;
 I $G(TOP),TOP'["px" F I=1:1:TOP W "<br />"
 ;;W "HGB="_HGB,!
 W !,"<table id=""TblSheet""  height="""_HGB_"%"" width=""100%"" "
 W "border=""0"" dir="""_$$^%W1DIR_""" padding=""0px"" "
 W "style=""text-align:center"
 ;
 W """>",!
 W "<tr>",!
 ;
 I $D(MGROUP),$G(MGROUP)=1 D GROUP
 ;
 I $G(COLX),$G(COLY) D
 .D BODY(COLX,COLY,$S($D(MGROUP):$S($$^W4SMALL:"82%",1:"85%"),1:"100%"))
 ;
 I $D(MGROUP),$G(MGROUP)'=1 D GROUP
 ;
 W "</tr></table>",!
 ;
 ;;W "MFUNC:",! ZWR MFUNC
 ;--------------- VIEW FUNCTIONS
 I $D(MFUNC) D FUNCTIONS
 ;
 W "</div>",!
 Q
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
 ;;W "  style=""background-image:url('w4bgbody.jpg')""",!
 W ">",!
 W " <tr"
 W " >"
  W "<td>"
  W "<table width=""100%"" hight=""100%"" "
   W " style=""border:solid;border-style:ridge;color:lightgrey"" "
   W " dir="""_$$^%W1DIR_""" ",!
  W ">",!
   W "<tr><td width=""90%"" class=""sheetheader"" style=""text-align:"_$S($D(KOT("ALIGN")):KOT("ALIGN"),1:"center")_";padding:2px"">"
    W KOT
    I $D(KOT(1)) W "<br>"_KOT(1),!
   W "</td>",!
   ;
   I '$$^W4SMALL,'$D(KOT("NOTIME")) D
   .W "<td id=""curtime"" class=""sheetheader"" "
   . W " style=""font-size:"_$$^W3FSZ(12)_""">"
   .W "</td>"
   W "</tr>"
   ;
  W "</tr>"
  W "</table>",!
 W "</td></tr>",!
 I $D(KOT("MRQ")),'$$^W4SMALL D KOTMRQ
 W "</table>",!
 Q
 ;
KOTMSD ;
 W !,"<table width=""100%"" style=""position:absolute;top:0px;left:0px"" "
 W " cellspacing=""0"" cellpadding=""3px"" border=""0"" dir="""_$$^%W1DIR_""" ",!
 W ">"
 W !,"<tr "
 W ">"
  W "<td style=""background-color:#990000;color:yellow;text-align:center;font-weight:bold;font-size:"_$$^W3FSZ(12)_";border-bottom:ridge 3px lightgrey"">"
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
 W "  </marquee>",!
 W "</tr>",!
 Q
 ;
BODY(COLX,COLY,WD) ;
  W "<td width="""_WD_""" >"
   W "<table id=""TblBody"" cellpadding=""3"" width=""100%"" height=""100%"" "
    W " class=""sheetbody"" border=""0"" "
    W " cellspacing=""5px"""
   W ">",!
   ;
   N I,I
   F I=1:1:COLY W "<tr height="""_$$HGBD(COLY)_""">" D  W "</tr>",!
   .F J=1:1:COLX D
   ..W "<td width="""_$$WDBD(COLX)_""" >",!
   .. D DIV(.MTXT)
   ..W "</td>",!
   W "</table>",!
  W "</td>",!
 Q
 ;
 ;
DIV(MTXT) ;
 W "<div ",!
  W " class=""divsheet"" "
  ;
  I '$D(MTXT(I,J)) W " onMouseDown=""ifrHide('MUST')"" >&nbsp;</div>" Q
  ;
  I '$D(MTXT(I,J,"TO")) D
  .I '$D(MTXT(I,J,"BG")),'$D(MTXT(I,J,"FG")) Q
  .W " style="""
  .I $D(MTXT(I,J,"BG")) W "background-color:"_MTXT(I,J,"BG")
  .I $D(MTXT(I,J,"FG")) W ";color:"_MTXT(I,J,"FG")
  .I $D(MTXT(I,J,"BORDER")) W ";border:"_MTXT(I,J,"BORDER")
  .W """"
  
  I $D(MTXT(I,J,"ID")) W " id="""_MTXT(I,J,"ID")_""" "
  
  I $D(MTXT(I,J,"TO")) D
  .N ACT S ACT=""_$$^W4TOUCH_""
  .I $D(MTXT(I,J,"TO","ACT")) S ACT=MTXT(I,J,"TO","ACT")
  .W " "_ACT_"="""_MTXT(I,J,"TO")_""" style=""cursor:pointer"
  .I $D(MTXT(I,J,"BG")) W ";background-color:"_MTXT(I,J,"BG")
  .I $D(MTXT(I,J,"FG")) W ";color:"_MTXT(I,J,"FG")
  .I $D(MTXT(I,J,"BORDER")) W ";border:"_MTXT(I,J,"BORDER")
  .W ";text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")
  .W """"
  .W " onMouseDown=""this.style.backgroundColor='gray'"""
  ;
  I $D(MTXT(I,J,"ASK")),'$$^W4SMALL D
  .N CD S CD=$G(MTXT(I,J,"I"))
  .I $D(MTXT(I,J,"PAR")),CD,$$DESC^W4P(CD)?.P W "&nbsp;&nbsp;" Q
  .W "<img src=""w3ask2.png"" "
  .W " onMouseOver=""openDesc('"_CD_"')"""
  .W " onMouseOut=""closeDesc('"_CD_"')"""
  ;
  W ">"
   W "<table width=""100%"" height=""100%"" ",!
     W "cellpadding=""10px"" "
   W ">",!
    W "<tr>"
     W "<td>" 
      W $G(MTXT(I,J))
     W "</td>"
    W "</tr>",!
   W "</table>",!
  W "</div>",!
 Q
 ;
HGBD(COLY)
 I $G(MTXT("HG")) Q MTXT("HG")
 I '$G(COLY) Q "15%"
 Q (100\COLY)_"%"
WDBD(COLX)
 I $G(MTXT("WD")) Q MTXT("WD")
 I '$G(COLX) Q "15%"
 Q (100\COLX)_"%"
 ;
GROUP ;
  N COLGR S COLGR=$O(MGROUP(99),-1)
  I $G(COLY),COLGR<COLY S COLGR=COLY
  I '$G(COLY) S COLY=COLGR
  W "<td valign=""top"">"
  W " <table width=""100%"" id=""TblGr"" "
  W "  height="""_$S($D(MGROUP("HG")):MGROUP("HG"),1:"100%")_""" "
  W " cellpadding=""3"" "
  W " border=""1"" class=""sheetgroups"" >",!
  ;
  N COLOR S COLOR=0
  F I=1:1:COLGR D
  .I $L($G(MGROUP(I,"BG"))),MGROUP(I,"BG")'="FFFFFF" S COLOR=1 Q
  .I $L($G(MGROUP(I,"FG"))),MGROUP(I,"FG")'="000000" S COLOR=1 Q
  ;
  F I=1:1:COLGR W "<tr height="""_(100\COLGR)_"%"">" D  W "</tr>",!
   .S COLOR=0
   .D
   ..I $L($G(MGROUP(I,"BG"))),MGROUP(I,"BG")'="FFFFFF" S COLOR=1 Q
   ..I $L($G(MGROUP(I,"FG"))),MGROUP(I,"FG")'="000000" S COLOR=1 Q
   .W "<td "
   .I '$D(MGROUP(I)) W ">&nbsp;</td>" Q
   .
   .I $D(MGROUP(I,"TO")) D
   ..W " "_$$^W4TOUCH_"="""_MGROUP(I,"TO")_""""
   ..W " style=""cursor:pointer"
   ..
   ..I $G(MGROUP)["CENTER"!$$^W4SMALL W ";text-align:center"
   ..I $G(MGROUP)["FSZ" W ";font-size:"_$$^W3FSZ($P($P(MGROUP,"FSZ",2),":"))
   ..
   ..I $G(MGROUP(I,"I"))=GROUP,'COLOR D
   ...W ";color:"_$$GRCURFG^W4CSS
   ...W ";background-color:"_$$GRCURBG^W4CSS
   ..
   ..I COLOR D
   ...W ";color:"_$G(MGROUP(I,"FG"))
   ...W ";background-color:"_$G(MGROUP(I,"BG"))
   ...I $G(MGROUP(I,"I"))=GROUP W ";text-decoration:underline;"
   ...
   ..W """"
   .W " >",!
   .;;W "&nbsp;"_$$H2U^%L1FRM(MGROUP(I))
   .W "&nbsp;"_MGROUP(I)
   .W "</td>",!
  W "</table></td>",!
 Q
HGGR(COLY)
 I $G(MGROUP("HG")) Q MGROUP("HG")
 I '$G(COLY) Q "15%"
 Q (100\COLY)_"%"
 ;
FUNC(WD) ;
 N COLFN S COLFN=$O(MFUNC(99),-1)
 I $G(COLX),COLFN<COLX,COLFN S COLFN=COLX
 ;
 W "<td width="""_WD_""">"
 ;
 I 'COLFN W "&nbsp;</td>" Q
 ;
 W !,"<table width=""100%"" id=""TblFnc"" height=""100%"" border=""1"" class=""sheetfunctions"">",!
 W "<tr>" D  W "</tr>",!
 .I 'COLFN W "<td style=""background-color:"_$$BGCOLOR^W4CSS_""">&nbsp;</td>" Q
 .F J=1:1:COLFN D
 ..W "<td width="""_$$WDFN(COLFN,J)_""" "
 ..I '$D(MFUNC(J)) W ">&nbsp;</td>" Q
 ..I $D(MFUNC(J,"TO")) D
 ...W " "_$$^W4TOUCH_"="""_MFUNC(J,"TO")_""" style=""cursor:pointer"
 ...I $G(MFUNC)["CENTER" W ";text-align:center"
 ...I $G(MFUNC)["FSZ" W ";font-size:"_$$^W3FSZ($P($P(MGROUP,"FSZ",2),":"))
 ...I $L($G(STATUS)),$G(MFUNC(J,"I"))=STATUS D
 ....W ";background-color:"_$$GRCURFG^W4CSS
 ....W ";color:"_$$GRCURBG^W4CSS
 ....W """"
 ...I '$L($G(STATUS))!($G(MFUNC(J,"I"))'=STATUS) D
 ....I $D(MFUNC(J,"BG")) W ";background-color:"_MFUNC(J,"BG")
 ....I $D(MFUNC(J,"FG")) W ";color:"_MFUNC(J,"FG")
 ....W """"
 ..W ">"
 ..;;W $$H2U^%L1FRM(MFUNC(J))
 ..W MFUNC(J)
 ..W "</td>",!
 W "</table></td>",!
 Q
 ;
WDFN(COL,J)
 I $G(J),$G(MFUNC(J,"WD")) Q +MFUNC(J,"WD")_"%"
 I $G(MFUNC("WD")) Q +MFUNC("WD")_"%"
 I $G(COL) Q (100\COL)_"%"
 Q "15%"
 ;
EXIT(WD) ;
 W "<td>",! ;;  width="""_WD_""">"
 W !,"<table width=""100%"" height=""100%"" border=""1"">",!
 W "<tr><td "
 I '$D(MFUNC("EXIT","TO")) W ""_$$^W4TOUCH_"=""Exit()"" "
 I $D(MFUNC("EXIT","TO")) W ""_$$^W4TOUCH_"="""_MFUNC("EXIT","TO")_""""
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
 W "<tr>",!
 N WDFN S WDFN="85%"
 I $$^W4SMALL S WDFN="82%"
 I '$D(MFUNC("INV")) D
 .D FUNC(WDFN)
 .D EXIT("100%")
 I $D(MFUNC("INV")) D
 .D EXIT("100%")
 .D FUNC(WDFN)
 W "</tr></table>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
