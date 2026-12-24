W4MNREP ; [ 05.08.26 15:45 ] [ 21.05.26 09:26 ] [ 03.03.26 02:43 ] 
  ;;M ^AA("W4MNREP","ARG")=%ARG
  S MEDAT=$G(%ARG("MEDAT"))
  S ADDAT=$G(%ARG("ADDAT"))
  N MEMM S MEMM=$E($TR(MEDAT,"./",""),3,4)
  N ADMM S ADMM=$E($TR(ADDAT,"./",""),3,4)
  I MEMM'=ADMM Q
  ;
  I MEDAT=ADDAT D ^W4ANLZ 
  ;
  W "<div id=""mnrep"" dir="""_$$^%W1DIR_""" align=""center"">",!
  W "<table cellspacing=""3px"" cellpadding=""3px"" >",!
   W "<tr>",!
    I $G(%ARG("MAAZ")) D 
    .W "<td "_$$^W4TOUCH_"=""ManyReport('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
    . W $$^%W1DICT("MANYREPORT")
    .W "</td>"
    ;
    I '$G(%ARG("MAAZ")) D 
    .W "<td "_$$^W4TOUCH_"=""MonthGraph()"" style=""border:double 3px brown;cursor:pointer"">"
    . W $$^%W1DICT("MONTHPROFITGRAPH")
    .W "</td>"
    ;
    D
    .N MEDAT1 S MEDAT1=MEDAT
    .I MEDAT=ADDAT,ADDAT S MEDAT1="01."_$P(ADDAT,".",2,3)
    .W "<td "_$$^W4TOUCH_"=""MonthZ('"_MEDAT1_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
    . W $$^%W1DICT("MONTHZ")
    .W "</td>"
    ;
    W "<td "_$$^W4TOUCH_"=""DetailReport('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
     W $$^%W1DICT("DETAILREPORT")
    W "</td>"
    ;
    W "<td "_$$^W4TOUCH_"=""CredCardReport('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
     W $$^%W1DICT("HZCAREPORT")
    W "</td>"
    ;
    I $$MSL^W4PRM D
    .W "<td "_$$^W4TOUCH_"=""WideReport('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
    . W $$^%W1DICT("GAPZREPORT")
    .W "</td>"
    .
    .W "<td "_$$^W4TOUCH_"=""CouriersReport('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
    . W $$^%W1DICT("COURIERSMANYREPORT")
    .W "</td>"
    .;
    .W "<td "_$$^W4TOUCH_"=""RestReport('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
    . W $$^%W1DICT("RESTSALES")
    .W "</td>"
    ;
    W "<td "_$$^W4TOUCH_"=""ItemsReport('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
     W $$^%W1DICT("ITEMSSALEREPORT")
    W "</td>"
    ;
    I MEDAT=ADDAT D
    .W "<td "_$$^W4TOUCH_"=""Analize('"_MEDAT_"','"_ADDAT_"')"" style=""border:double 3px brown;cursor:pointer"">"
    . W $$^%W1DICT("SHORTANALIZE")
    .W "</td>"
    ;
   W "</tr>",!
  W "</table>",! 
 W "</div>",!
 Q
 ;
 ;
DETAIL(PRM) ;
 D KILL^%W1PRM("MANYREPS")
 D PUT^%W1PRM("NOBACK2BO",1)
 N MEDAT,ADDAT
 ;;S ^AA("W4MNREP-DETAIL","PRM")=PRM
 S %ARG("REPN")="W4DPAY"
 S %ARG("PROG")="W4DPAY"
 S %ARG("PRM")=PRM
 S %REPN=%ARG("REPN")
 ;
 D INIT^W4REP
 ;
 S PRM=%ARG("PRM")
 S MEDAT=$P(PRM,";")
 S ADDAT=$P(PRM,";",2)
 ;
 S %REPN("METRHT")=$$^%L1DC(MEDAT,3)
 S %REPN("METRHT","VIEW")=""
 S %REPN("ADTRHT")=$$^%L1DC(ADDAT,3)
 S %REPN("ADTRHT","VIEW")=""
 M %ARG("REPN")=%REPN
 ;
 ;;M ^AA("W4MNREP-DETAIL","REPN",%REPN)=%REPN
 N PROG S PROG="^"_%ARG("PROG")
 D @PROG
 Q
 ;
 ;
COURIERS(PRM) ;
 D KILL^%W1PRM("MANYREPS")
 D PUT^%W1PRM("NOBACK2BO",1)
 N MEDAT,ADDAT
 ;;S ^AA("W4MNREP-DETAIL","PRM")=PRM
 S %ARG("REPN")="DPAYD"
 S %ARG("PROG")="W4DPAYD"
 S %ARG("PRM")=PRM
 S %REPN=%ARG("REPN")
 ;
 D INIT^W4REP
 ;
 S PRM=%ARG("PRM")
 S MEDAT=$P(PRM,";")
 S ADDAT=$P(PRM,";",2)
 ;
 S %REPN("METRH")=$$^%L1DC(MEDAT,3)
 S %REPN("METRH","VIEW")=""
 S %REPN("ADTRH")=$$^%L1DC(ADDAT,3)
 S %REPN("ADTRH","VIEW")=""
 M %ARG("REPN")=%REPN
 ;
 ;;M ^AA("W4MNREP-DETAIL","REPN",%REPN)=%REPN
 N PROG S PROG="^"_%ARG("PROG")
 D @PROG
 Q
 ;
 ; 
RESTREP(PRM) ; 
 D KILL^%W1PRM("MANYREPS")
 D PUT^%W1PRM("NOBACK2BO",1)
 N MEDAT,ADDAT
 ;;S ^AA("W4MNREP-DETAIL","PRM")=PRM
 S %ARG("REPN")="DPAYM"
 S %ARG("PROG")="W4DPAYM"
 S %ARG("PRM")=PRM
 S %REPN=%ARG("REPN")
 ;
 D INIT^W4REP
 ;
 S PRM=%ARG("PRM")
 S MEDAT=$P(PRM,";")
 S ADDAT=$P(PRM,";",2)
 ;
 S %REPN("METRHT")=$$^%L1DC(MEDAT,3)
 S %REPN("METRHT","VIEW")=""
 S %REPN("ADTRHT")=$$^%L1DC(ADDAT,3)
 S %REPN("ADTRHT","VIEW")=""
 M %ARG("REPN")=%REPN
 ;
 ;;M ^AA("W4MNREP-DETAIL","REPN",%REPN)=%REPN
 N PROG S PROG="^"_%ARG("PROG")
 D @PROG
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
