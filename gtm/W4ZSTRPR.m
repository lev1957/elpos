W4ZSTRPR ; [ 03.10.23 19:52 ] [ 02.10.23 14:18 ] [ 22.09.23 06:11 ] 
 ;--- INPUT - DAT1,DAT2
 N (JB,%ARG,%REM)
 ;
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) D ASK Q
 ;
 D DAT
 ;
 D FRM(MEDT,ADDT)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
  D DIVBUT
  D KOT
  D VW
  ;;D DIVBUT
 W "</div>",!
 ;
 Q
 ;
 ;
ASK ;
 W "<div id=""divask"" align=""center"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""80%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td width=""10%"">&nbsp;</td>"
   W " <td dir=""LTR"">"
    D ^%W1DAT("MEDAT",+$H,"<b>&nbsp;"_$$^%W1DICT("FROMDATE")_"&nbsp;</b>")
   W "</td>"
   W " <td dir=""LTR"">"
    D ^%W1DAT("ADDAT",+$H,"<b>&nbsp;"_$$^%W1DICT("TODATE")_"&nbsp;</b>")
   W "</td>"
   W "<td width=""2%"">&nbsp;</td>",!
   W " <td>"
    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
VRM S VRM=$$^W4MAIN("VRM")
 Q
 ;
 ;
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
 ;
DIVBUT ;
 W "<div id=""divbut"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
FRM(MEDT,ADDT) ;
 N (JB,%ARG,MEDT,ADDT)
 D VRM K @VRM
 S DIR="/tmp/"
 ;
 S IND=0
 S GLZ=$$^W4GL("Z")
 ;
 F DT=MEDT:1:ADDT D
 .S NZ="" F  S NZ=$O(@GLZ@(DT,NZ)) Q:NZ=""  D
 ..D READ(DT,NZ,"TOT","ztot")
 ..D READ(DT,NZ,"PAR","zpar")
 Q
 ;
 ;
READ(DT,NZ,SUG,sug)
 N FLIN S FLIN=$$FILEIN^W4ZSTR(DT,NZ,sug)
 I $$^%L1ZOS(10,FLIN)<0 Q
 S @VRM@(DT,NZ,SUG,"IN")=FLIN
 ;
 O FLIN:(REWIND:READONLY)
 U FLIN
 S @VRM@(DT,NZ,SUG,"IN")=FLIN
 N A,J F J=1:1 R A Q:$ZEOF  D
 .S @VRM@(DT,NZ,SUG,"IN",J)=A
 C FLIN
 ;
 N FLOU S FLOU=$$FILEOU^W4ZSTR(DT,NZ,sug)
 ;
 I $$^%L1ZOS(10,FLOU)>-1 D
 .O FLOU:(REWIND:READONLY)
 .U FLOU
 .S @VRM@(DT,NZ,SUG,"OU")=FLOU
 .F J=1:1 R A Q:$ZEOF  D
 ..S @VRM@(DT,NZ,SUG,"OU",J)=$E(A,1,3800)
 .C FLOU
 Q
 ;
 ;
KOT ;
 W "<br>",!
 W "<table width=""80%"" >",!
  W "<tr>"
   W "<td style=""font-size:"_$$^W3FSZ(14)_";text-align:center"" >"
    W $$^%W1DICT("ZSTRSENDINGPROTOCOL",MEDAT_"<>"_ADDAT)
   W "</td>",!
  W "</tr>",!
  W "</table>",!
 W "<br>",!
 Q
 ;
 ;
VW ;
 N (JB,%ARG,%REM)
  D DAT
  ;
  W "<table style=""width:80%"" cellpadding=0 cellspacing=0 border=""1"">"
  W " <tr>" 
   W "<th>"_$$^%W1DICT("CSRDATE")_"</th>"
   W "<th>"_$$^%W1DICT("ZNUMBER")_"</th>"
   W "<th>"_$$^%W1DICT("MANYSENDINGSTATUS")_"</th>"
   W "<th>"_$$^%W1DICT("ITEMSSENDINGSTATUS")_"</th>"
   W "<th>"_$$^%W1DICT("SENDAGAIN")_"</th>"
  W " </tr>",!
  ;
  S TOP=0,DATTOP=""
  D VRM
  ;
  S GLZ=$$^W4GL("Z")
  ;
  F DT=ADDT:-1:MEDT D
  .S NZ="" F  S NZ=$O(@GLZ@(DT,NZ)) Q:NZ=""  D
  ..N NOK S NOK=0
  ..W "<tr align=""center"" "
  ..W ">"
  .. W "<td >"
  ..  W $ZD(DT,"DD.MM.YY")
  .. W "</td>"
  ..
  .. W "<td >"
  ..  W NZ
  .. W "</td>"
  ..
  .. W "<td id=""tot"_DT_"_"_NZ_""">"
  ..  D VWSEND(DT,NZ,"TOT")
  .. W "</td>"
  ..
  .. W "<td id=""par"_DT_"_"_NZ_""">"
  ..  D VWSEND(DT,NZ,"PAR")
  .. W "</td>"
  ..
  ..W "<td align=""center"">"
  .. D SENDAGAIN(DT,NZ)
  ..W "</td>"
  ..
  ..W "</tr>",!
  ;
  W "</table>",!
  W "</div>",!
  Q
  ;
  ;
VWSEND(DT,NZ,SUG) ;
 D VRM
 W "<table align=""center"">",! 
  W "<tr>"
   W "<td width=""30%"">"
     D VWTIME(DT,NZ,SUG)
   W "</td>"
   W "<td width=""60%"" dir=""LTR"" align=""center"" >"
     D VWFILE(DT,NZ,SUG)
   W "</td>"
   W "<td>"
     D VWRES(DT,NZ,SUG)
   W "</td>"
  W "</tr>",!
 W "</table>",! 
 Q 
 ; 
 ;
VWTIME(DT,NZ,SUG) ; 
 N FLIN S FLIN=$G(@VRM@(DT,NZ,SUG,"IN")) I FLIN="" W "&nbsp;" Q
 N FLOU,A,TIME
 S FLOU="Stat"_$J
 ZSY "stat --format=%z "_FLIN_" > "_FLOU
 O FLOU:(REWIND:READONLY)
 U FLOU R A C FLOU
 S TIME=$P(A,".") I TIME="" W "&nbsp;" Q 
 W TIME
 Q 
 ; 
 ;
VWFILE(DT,NZ,SUG) 
 N FLIN S FLIN=$G(@VRM@(DT,NZ,SUG,"IN")) I FLIN="" W "&nbsp;" Q
 N COLOR S COLOR="darkblue"
 I $$RES(DT,NZ,SUG)'="OK" S COLOR="red"
 W "<span style=""color:"_COLOR_";text-decoration:underline;cursor:pointer"" onClick=""ClickIn('"_DT_"','"_NZ_"','"_SUG_"')"" >"
  W FLIN 
 W "</span>",!
 Q 
 ;
 ;
VWRES(DT,NZ,SUG) ; 
 N VL,COLOR S VL=$$RES(DT,NZ,SUG) Q:VL=""
 W "<input type=""button"" id=""btnou"" "
 S COLOR="green" I $$RES(DT,NZ,SUG)'="OK" S COLOR="red",NOK=1
 W " style=""color:"_COLOR_""" " 
 W "value="""_VL_""" onClick=""ClickOut('"_DT_"','"_NZ_"','"_SUG_"')"" "
 W " />"
 Q 
 ;
 ;
SENDAGAIN(DT,NZ) ; 
 Q:'$G(DT)
 W "<input type=""button"" id=""btnou"" "
 W " style=""color:blue"" " 
 W "value="""_$$^%W1DICT("SENDAGAIN")_""" onClick=""SendAgain('"_DT_"','"_NZ_"')"" "
 W " />"
 Q 
 ;
 ;
DAT ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 Q
 ;
RES(DT,NZ,SUG) ;
 N FLOU S FLOU=$G(@VRM@(DT,NZ,SUG,"OU"))
 N VL S VL="NOK"
 N A S A=$G(@VRM@(DT,NZ,SUG,"OU",1))
 I A=200 S VL="OK"
 Q VL
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
