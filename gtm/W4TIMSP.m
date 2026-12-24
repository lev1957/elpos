W4TIMSP ; [ 26.04.26 02:13 ] [ 28.01.26 11:00 ] [ 06.04.25 15:43 ] 
 N (JB,%ARG,%REM)
 S FS=14
 D ^%W1HD("DLVTIMEDAYREPORT")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
 W "<p></p>",!
 W "<table>"
  W "<tr>"
   W "<td>"
    S DT=$G(%ARG("DAT"))
    I 'DT S DT=$$^W4DZ
    S DT=$$^%L1DC(DT,3)
    D ^%W1DAT("DAT",DT,$$^%W1DICT("DATE"))
   W "</td>"
   D TDSP1
   W "<td>"
    D ROUNDBUT^%W1JS("submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22,,,"_FS)
   W "</td>"
   D TDSP1
   W "<td>"
    D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:blue","wh,22,,,"_FS)
   W "</td>"
   D TDSP1
   W "<td>"
    D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22,,,"_FS)
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 S DAT=$G(%ARG("DAT")) Q:'DAT
 S DT=$$^%L1DC(DAT,3)
 ;
 W "<p>&nbsp;</p>",!
 W "<table id=""tbtimsp"" cellpadding=""5"" style=""font-size:"_$$^W3FSZ(12)_""" width=""98%"" >",!
  W "<tr>"
   W "<th>"_$$^%W1DICT("NPP")_"</th>",!
   W "<th>"_$$^%W1DICT("ORDERNUMBER")_"</th>",!
   W "<th>"_$$^%W1DICT("ADDRESS")_"</th>",!
   W "<th>"_$$^%W1DICT("SUM")_"</th>",!
   W "<th>"_$$^%W1DICT("COURIERNUMBER")_"</th>",!
   W "<th>"_$$^%W1DICT("COURIERNAME")_"</th>",!
   W "<th>"_$$^%W1DICT("PREPIN")_"</th>",!
   W "<th>"_$$^%W1DICT("ARRIVEDTIME")_"</th>",!
   W "<th>"_$$^%W1DICT("DELIVERYTIME")_"</th>",!
   W "<th>"_$$^%W1DICT("DELIVERYTIME30")_"</th>",!
   W "<th>"_$$^%W1DICT("DELIVERYTIME30QN")_"</th>",!
  W "</tr>",!
  ;
 S (D1,D2)=DT,REST=""
 D TMP
 D FRM(DT)
 ;
 S (I,K,STIME,STIME30)=0
 S NORM=30
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 .W "<tr>"
 .S A=$G(^(N))
 .S ORD=N
 .S TIMEIN=$P(A,"\")
 .S TIMEOUT=$P(A,"\",2)
 .S TIMEDLV=$P(A,"\",3)
 .S I=I+1
 .W "<td>"_I_"</td>"
 .W "<td "
 .W $$^W4TOUCH_"=""ShowOrd('"_ORD_"')"" style=""cursor:pointer"" "
 .W ">"_ORD_"</td>"
 .W "<td>"_$$HB($$KTVM^W4HZMST(ORD))_"</td>"
 .W "<td>"_$$TSHL^W4HZMST(ORD)_"</td>"
 .S PSL=$$PSL^W4HZMST(ORD),PSL1=""
 .I PSL S PSL1=$G(@$$^W4GL("P1SL")@(PSL))
 .W "<td>"_PSL_"</td>"
 .W "<td>"_$$HB(PSL1)_"</td>"
 .W "<td>"_$$T^%L1TIME(TIMEIN)_"</td>"
 .W "<td>"_$$T^%L1TIME(TIMEOUT)_"</td>"
 .W "<td>"_TIMEDLV_"</td>"
 .W "<td>"_$S(TIMEDLV'>NORM:TIMEDLV,1:"&nbsp;")_"</td>"
 .I TIMEDLV,TIMEDLV'>NORM S K=K+1
 .W "<td align=""center"">"_$S((TIMEDLV'>NORM)&TIMEDLV:K,1:"&nbsp;")_"</td>"
 .S STIME=STIME+TIMEDLV 
 .I TIMEDLV,TIMEDLV'>NORM S STIME30=STIME30+TIMEDLV 
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">",!
  D TDSP,TDSP,TDSP,TDSP,TDSP,TDSP,TDSP,TDSP
  W "<td>"_$J(STIME,2,2)_"</td>"
  W "<td>"_$J(STIME30,2,2)_"</td>"
  D TDSP
 W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">",!
  D TDSP,TDSP,TDSP,TDSP,TDSP,TDSP,TDSP,TDSP
  W "<td>"_$$^%W1DICT("ORDQN")_" "_I_"</td>"
  W "<td>"_$$^%W1DICT("TOTORDQN30")_" "_K_"</td>"
  W "<td>"_$$^%W1DICT("PERCENT30")_" "_$S('I:"",1:$J((K/I)*100,2,2)_"%")_"</td>"
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ; 
FRM(DT) ;
 N T1,T2,DIF
 K @TMP
 N HZ S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 .I $$HZM^W4MSD(HZ) Q
 .I $$DEL^W4DEL(HZ) Q
 .I $$TAKEAWAY^W4HZMST(HZ) Q
 .I $$PAPJ^W4PRM,$$NMB^W4HZMST(HZ)=$$MPLK^W4MPCHZ!($$NMB^W4HZMST(HZ)=$$COUPLK^W4MPCHZ) Q
 .S T1=$G(@$$^W4ORD@(HZ,"FIRSTPC"))
 .S T2=$G(@$$^W4ORD@(HZ,"SUPPLIED"))
 .;;I 'T1!'T2 Q
 .I 'T1 Q
 .S DIF=$$DIF^%L1TIME(T2,T1)
 .I DIF<0 S DIF="-"
 .S @TMP@(HZ)=T1_"\"_T2_"\"_DIF
 Q
 ;
 ;
TDSP ;
 W "<td>&nbsp;</td>"
 Q 
TDSP1 ;
 W "<td width=""2%"">&nbsp;</td>"
 Q 
 ;
TMP S TMP=$$^W4MAIN("TMP")
 Q 
 ;
HB(TX) ; 
 Q $$H2U^%L1FRM(TX) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
