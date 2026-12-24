W4DPMM1(PAR,MEDT,ADDT) ;  [ 17.09.18 07:14 ] [ 13.09.17 18:25 ] [ 12.10.14 10:55 ] [
 N (JB,%ARG,%REM,PAR,MEDT,ADDT) ;
 I $G(PAR)="" W "ITEM NOT DEFINED",! Q 
 ;
 D CLOSE^W4FIND
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 S VRM=$$^W4MAIN("VRM")
 S PAR1=$$SHEM^W4P(PAR)
 W "<span style=""font-weight:bold"">"
  W PAR_" "_$$H2U^%L1FRM(PAR1)
 W "</span>",!
 ;
 W "<br><br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""70%"" cellspacing=""0"" cellpadding=""2"" >",!
  W "<tr>"
   W "<th>"_$$^%W1DICT("DATE")_"</th>",!
   W "<th>"_$$^%W1DICT("QUANT")_"</th>",!
   W "<th>"_$$^%W1DICT("SUM")_"</th>",!
  W "</tr>"
  ;
  S (SQN,SSUM)=0
  F DT=MEDT:1:ADDT D
  .I $G(%ARG("DAYS")),'$E($G(%ARG("DAYS")),$$^%L1DC(DT,8)) Q
  .W "<tr>"
  .W " <td>"_$ZD(DT,"DD.MM.YY")_" "_$$H2U^%L1FRM($$^%L1DC(DT,9))_"</td>",!
  .S QN=$G(@VRM@(PAR,DT,"QN")),SQN=SQN+QN
  .S SUM=$G(@VRM@(PAR,DT,"SUM")),SSUM=SSUM+SUM
  .D RKV(QN)
  .D RKV($J(SUM,2,2))
  .W "</tr>"
  ;
   W "<tr style=""background-color:yellow;font-weight:bold"">"
    W "<td>&nbsp;</td>"
    D RKV(SQN)
    D RKV($J(SSUM,2,2))
   W "</tr>"
  ;
  W "</table>",!
  W "</div>",!
 Q
 ;
RKV(VL) ;
 D RKV^W4DPARMM(VL)
 Q
 
 
 
 
 
 
 
 
 
