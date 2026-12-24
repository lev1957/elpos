W4RSTGPR ; [ 04.02.26 16:39 ] [ 10.12.24 13:37 ] [ 18.06.24 13:56 ] 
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
 D INIT^W4Z
 W "<div id=""divask"" align=""center"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""80%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td width=""10%"">&nbsp;</td>"
   W " <td dir=""LTR"">"
    D ^%W1DAT("MEDAT",MEDAT,"<b>&nbsp;"_$$^%W1DICT("FROMDATE")_"&nbsp;</b>")
   W "</td>"
   W " <td dir=""LTR"">"
    D ^%W1DAT("ADDAT",ADDAT,"<b>&nbsp;"_$$^%W1DICT("TODATE")_"&nbsp;</b>")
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
 F DT=MEDT:1:ADDT D
 .D READ("DEP","deps")
 .D READ("ITM","itm")
 .D READ("WRK","wrk")
 Q
 ;
 ;
READ(SUG,sug)
 N FLIN S FLIN=$$FILEIN^W4RSTGSN(DT,sug)
 I $$^%L1ZOS(10,FLIN)<0 Q
 S @VRM@(DT,SUG,"IN")=FLIN
 C FLIN
 O FLIN:(REWIND:READONLY)
 U FLIN
 S @VRM@(DT,SUG,"IN")=FLIN
 N A,J F J=1:1 R A Q:$ZEOF  D
 .S @VRM@(DT,SUG,"IN",J)=A
 C FLIN
 ;
 N FLOU S FLOU=$$FILEOU^W4RSTGSN(DT,sug)
 ;
 I $$^%L1ZOS(10,FLOU)>-1 D
 .O FLOU:(REWIND:READONLY)
 .U FLOU
 .S @VRM@(DT,SUG,"OU")=FLOU
 .F J=1:1 R A Q:$ZEOF  D
 ..S @VRM@(DT,SUG,"OU",J)=$E(A,1,3800)
 .C FLOU
 Q
 ;
 ;
KOT ;
 W "<br>",!
 W "<table width=""80%"" >",!
  W "<tr>"
   W "<td style=""font-size:"_$$^W3FSZ(14)_";text-align:center"" >"
    W $$^%W1DICT("RSTGSENDINGPROTOCOL",MEDAT_"<>"_ADDAT)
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
  W "<table style=""width:98%"" cellpadding=0 cellspacing=0 border=""1"">"
  W " <tr>" 
   W "<th width=""6%"""_$$^%W1DICT("CSRDATE")_"</th>"
   W "<th width=""30%"">"_$$^%W1DICT("MANYSENDINGSTATUS")_"</th>"
   W "<th>"_$$^%W1DICT("ITEMSSENDINGSTATUS")_"</th>"
   W "<th>"_$$^%W1DICT("WORKERSSENDINGSTATUS")_"</th>"
   W "<th>"_$$^%W1DICT("SENDAGAIN")_"</th>"
  W " </tr>",!
  ;
  S TOP=0,DATTOP=""
  D VRM
  ;
  F DT=ADDT:-1:MEDT D
  .N NOK S NOK=0
  .W "<tr align=""center"" "
  .I $G(%ARG("DTNET")),$$^%L1DC(%ARG("DTNET"),3)=DT D
  .. W "style=""background-color:yellow"" "
  .W ">"
  . W "<td >"
  .  W $ZD(DT,"DD.MM.YY")
  . W "</td>"
  .
  . W "<td id=""DEP"_DT_""">"
  .  D VWSEND(DT,"DEP")
  . W "</td>"
  .
  . W "<td id=""ITM"_DT_""">"
  .  D VWSEND(DT,"ITM")
  . W "</td>"
  .
  . W "<td id=""WRK"_DT_""">"
  .  D VWSEND(DT,"WRK")
  . W "</td>"
  .
  .W "<td align=""center"">"
  .;;I $G(NOK) D SENDAGAIN(DT)
  . D SENDAGAIN(DT)
  .W "</td>"
 .
  .W "</tr>",!
  W "</table>",!
  W "</div>",!
  Q
  ;
VWSEND(DT,SUG) ;
 D VRM
 W "<table align=""center"">",! 
  W "<tr>"
   W "<td width=""30%"">"
     D VWTIME(DT,SUG)
   W "</td>"
   W "<td dir=""LTR"" align=""center"" >"
     D VWFILE(DT,SUG)
   W "</td>"
   W "<td width="""_$S(SUG="DEP":"25%",1:"14%")_""" >"
     D VWRES(DT,SUG)
   W "</td>"
  W "</tr>",!
 W "</table>",! 
 Q 
 ; 
 ;
VWTIME(DT,SUG) ; 
 N FLIN S FLIN=$G(@VRM@(DT,SUG,"IN")) I FLIN="" W "&nbsp;" Q
 N FLOU,A,TIME
 S FLOU="Stat"_$J
 ZSY "stat --format=%z "_FLIN_" > "_FLOU
 O FLOU:(REWIND:READONLY)
 U FLOU R A C FLOU
 S TIME=$P(A,".") I TIME="" W "&nbsp;" Q 
 W TIME
 Q 
 ; 
VWFILE(DT,SUG) 
 N FLIN S FLIN=$G(@VRM@(DT,SUG,"IN")) I FLIN="" W "&nbsp;" Q
 N COLOR S COLOR="darkblue"
 I $$RES(DT,SUG)'="OK" S COLOR="red"
 W "<span style=""color:"_COLOR_";text-decoration:underline;cursor:pointer"" onClick=""ClickIn('"_DT_"','"_SUG_"')"" >"
  W FLIN 
 W "</span>",!
 Q 
 ;
VWRES(DT,SUG) ; 
 N VL,COLOR S VL=$$RES(DT,SUG) Q:VL=""
 W "<div class=""btns"">",!
 I SUG="DEP" D
 . W "<input type=""button"" onClick=""ShowZ('"_DT_"')"" value=""Z"" />"
   
  W "<input type=""button"" id=""btnou"" "
   S COLOR="green" I $$RES(DT,SUG)'="OK" S COLOR="red",NOK=1
   W " style=""color:"_COLOR_""" " 
   W "value="""_VL_""" onClick=""ClickOut('"_DT_"','"_SUG_"')"" "
  W " />"
 W "</div>",!
 Q 
 ;
SENDAGAIN(DT) ; 
 Q:'$G(DT)
 W "<input type=""button"" id=""btnou"" "
 W " style=""color:blue"" " 
 W "value="""_$$^%W1DICT("SENDAGAIN")_""" onClick=""SendAgain('"_DT_"')"" "
 W " />"
 Q 
 ;
DAT ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 S MEDAT=$ZD(MEDT,"DD.MM.YY")
 S ADDAT=$ZD(ADDT,"DD.MM.YY")
 Q
 ;
RES(DT,SUG) ;
 N FLOU S FLOU=$G(@VRM@(DT,SUG,"OU"))
 N VL S VL="NOK"
 N A S A=$G(@VRM@(DT,SUG,"OU",1))
 I A[("""status"":""ok""")!(A[("""status"":""success""")) S VL="OK"
 Q VL
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
