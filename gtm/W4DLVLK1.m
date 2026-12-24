W4DLVLK1(LKH,DAT1,DAT2) ; [ 19.01.18 18:50 ] [ 18.01.18 21:14 ] [ 
 N (JB,%ARG,%REM,LKH,DAT1,DAT2)
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  ;
 W "<div align=""center"" id=""divbtn"" dir="""_$$^%W1DIR_""">",!
  D ^W4BTN("PRINT","Print()","blue")
  W $$NBSP^%L1FRM(5)
  D ^W4BTN("CLOSE","Close()","red")
 W "</div>",!
 ;
 W "<br>",!
  ;
  W "<span style=""font-size:"_$$^W3FSZ(16)_""">",!
   W LKH_" "_$$H2U^%L1FRM($$LKH^W4L(LKH))
  W "</span>",! 
  W "<br>"
  W "<span style=""font-size:"_$$^W3FSZ(11)_""">",!
   W $$H2U^%L1FRM($$KTVM^W4L(LKH))
   W "<br>"
   W $$^%W1DICT("TEL")_" : "_$$TEL^W4L(LKH)
   I $$PELE^W4L(LKH) W " , "_$$PELE^W4L(LKH)
   I $L($$EMAIL^W4L(LKH)) D
   .W "<br>"
   .W $$^%W1DICT("EMAIL")_" : "_$$EMAIL^W4L(LKH)
  W "</span>",!
  W "<br><br>"
  ;
  W "<table width=""50%"" border=""1"" cellspacing=""0"" >"
   W "<tr>"
    W "<th>"_$$^%W1DICT("DATE")_"</th>"
    W "<th>"_$$^%W1DICT("ORDER")_"</th>"
    W "<th>"_$$^%W1DICT("SUM")_"</th>"
   W "</tr>",!
   ;
   S VRM=$$^W4MAIN("VRM")
   N SQN,SSUM S (SQN,SSUM)=0
   S DT=DT1-1 F  S DT=$O(@VRM@(LKH,DT)) Q:DT=""  D
   .S HZ=""  F  S HZ=$O(@VRM@(LKH,DT,HZ)) Q:HZ=""  D
   ..W "<tr>"
   ..W " <td> "_$ZD(DT,"DD.MM.YY")_" </td>"
   ..W " <td style=""cursor:pointer"" onClick=""ShowOrd('"_HZ_"',this)""> "_HZ_" </td>"
   ..S TS=$$TSHL^W4HZMST(HZ)
   ..W " <td> "_$J(TS,2,2)_" </td>"
   ..W "</tr>",!
   ..S SQN=SQN+1,SSUM=SSUM+TS
   ;
   W "<tr style=""background-color:yellow;font-weight:bold"">",!
    W "<td>&nbsp;</td>"
    W "<td> "_$$^%W1DICT("TOTALORDERS")_" : "_SQN_" </td>"
    W "<td> "_$J(SSUM,2,2)_" </td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",! 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
