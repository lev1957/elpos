W4CIBPR ; [ 11.12.25 12:12 ] [ 02.08.23 10:14 ] [ 27.07.23 18:25 ] 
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
 F DT=MEDT:1:ADDT D READ(DT)
 Q
 ;
 ;
READ(DT)
 N FLIN S FLIN=$$FILEIN(DT)
 I '$$DB^W4CIBPRT S FLIN=FLIN_".w" 
 I $$^%L1ZOS(10,FLIN)<0 Q
 S @VRM@(DT,"IN")=FLIN
 O FLIN:(REWIND:READONLY)
 U FLIN
 S @VRM@(DT,"IN")=FLIN
 N A,J F J=1:1 R A Q:$ZEOF  D
 .S @VRM@(DT,"IN",J)=A
 C FLIN
 ;
 N FLOU S FLOU=$$FILEOU(DT)
 ;
 I $$^%L1ZOS(10,FLOU)>-1 D
 .O FLOU:(REWIND:READONLY)
 .U FLOU
 .S @VRM@(DT,"OU")=FLOU
 .F J=1:1 R A Q:$ZEOF  D
 ..S @VRM@(DT,"OU",J)=$E(A,1,3800)
 .C FLOU
 Q
 ;
 ;
KOT ;
 W "<br>",!
 W "<table width=""55%"" >",!
  W "<tr>"
   W "<td style=""font-size:"_$$^W3FSZ(14)_";text-align:center"" >"
    W $$^%W1DICT("SND2CIBPROTOCOL",MEDAT_"<>"_ADDAT)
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
  W "<table style=""width:50%"" cellpadding=0 cellspacing=0 border=""1"">"
  W " <tr>" 
   W "<th>"_$$^%W1DICT("CSRDATE")_"</th>"
   W "<th>"_$$^%W1DICT("ITEMMENUSENDFILES")_"</th>"
  W " </tr>",!
  ;
  S TOP=0,DATTOP=""
  D VRM
  ;
  F DT=ADDT:-1:MEDT D
  .N NOK S NOK=0
  .W "<tr align=""center"" "
  .W ">"
  . W "<td >"
  .  W $ZD(DT,"DD.MM.YY")
  . W "</td>"
  .
  . W "<td id=""ITM"_DT_""">"
  .  D VWSEND(DT)
  . W "</td>"
  .
  .W "</tr>",!
  W "</table>",!
  W "</div>",!
  Q
  ;
  ;
VWSEND(DT) ;
 D VRM
 W "<table align=""center"">",! 
  W "<tr>"
   W "<td width=""30%"">"
     D VWTIME(DT)
   W "</td>"
   W "<td width=""60%"" dir=""LTR"" align=""center"" >"
     D VWFILE(DT)
   W "</td>"
   W "<td>"
     D VWRES(DT)
   W "</td>"
  W "</tr>",!
 W "</table>",! 
 Q 
 ; 
 ;
VWTIME(DT) ; 
 N FLIN S FLIN=$G(@VRM@(DT,"IN")) I FLIN="" W "&nbsp;" Q
 N FLOU,A,TIME
 S FLOU="Stat"_$J
 ZSY "stat --format=%z "_FLIN_" > "_FLOU
 O FLOU:(REWIND:READONLY)
 U FLOU R A C FLOU
 S TIME=$P(A,".") I TIME="" W "&nbsp;" Q 
 W TIME
 Q 
 ; 
VWFILE(DT) 
 N FLIN S FLIN=$G(@VRM@(DT,"IN")) I FLIN="" W "&nbsp;" Q
 N COLOR S COLOR="darkblue"
 I $$RES(DT)'="OK" S COLOR="red"
 W "<span style=""color:"_COLOR_";text-decoration:underline;cursor:pointer"" onClick=""ClickIn('"_DT_"')"" >"
  W FLIN 
 W "</span>",!
 Q 
 ;
VWRES(DT) ; 
 N VL,COLOR S VL=$$RES(DT) Q:VL=""
 W "<input type=""button"" id=""btnou"" "
 S COLOR="green" I $$RES(DT)'="OK" S COLOR="red",NOK=1
 W " style=""color:"_COLOR_""" " 
 W "value="""_VL_""" onClick=""ClickOut('"_DT_"')"" "
 W " />"
 Q 
 ;
DAT ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 Q
 ;
RES(DT) ;
 N FLOU S FLOU=$G(@VRM@(DT,"OU"))
 N VL S VL="NOK"
 N A S A=$G(@VRM@(DT,"OU",1))
 I A[("""status"":""ok""")!(A[("""status"":""success""")) S VL="OK"
 Q VL
 ;
FILEIN(DT) ;
 Q $$FILEIN^W4CIBPRT(DT)
 ;
FILEOU(DT) ;
 Q $$FILEOU^W4CIBPRT(DT)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
