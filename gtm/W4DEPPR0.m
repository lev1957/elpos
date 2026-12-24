W4DEPPRT(DEP,DT1,DT2) ; [ 11.07.18 09:37 ] [ 25.04.17 17:54 ] [ 23.04.17 14:54 ] 
 N (JB,%ARG,DEP,DT1,DT2)
 S DEP1="" I DEP S DEP1=$G(@$$^W4GL("DEP")@(DEP))
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 D CLOSE
 S DAT1=$ZD(DT1,"DD.MM.YY")
 S DAT2=$ZD(DT2,"DD.MM.YY")
 W "<br>",!
  W $$^%W1DICT("ITEMSDEPREPORT<>"_DEP1_"<>"_DAT1_"<>"_DAT2)
 W "<br><br>",!
 ;
 W "<table id=""TblPrt"" width=""80%"" border=""1"" cellspacing=""0"" celpadding=""5px"" >",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th>"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th>"_$$^%W1DICT("ORDER")_"</th>"
  W "<th>"_$$^%W1DICT("QUANT")_"</th>"
  W "<th>"_$$^%W1DICT("SUM")_"</th>"
 W "</tr>",!
 ;
 S (SQN,SSUM)=0
 F DT=DT1:1:DT2 D
 .S PRT="" F  S PRT=$O(@$$^W4MAIN("VRM")@(DT,"DEP",DEP,"PRT",PRT)) Q:PRT=""  D
 ..S HZ="" F  S HZ=$O(@$$^W4MAIN("VRM")@(DT,"DEP",DEP,"PRT",PRT,HZ)) Q:HZ=""  D
 ...S A=$G(^(HZ))
 ...W "<tr style=""cursor:pointer"" onClick=""ShowOrd('"_HZ_"',this)"" >"
 ... S QN=$P(A,"\"),SUM=$P(A,"\",2)
 ... S PRT1=$$H2U^%L1FRM($$SHEM^W4P(PRT))
 ... S SQN=SQN+QN,SSUM=SSUM+SUM
 ... W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>"
 ... W "<td>"_PRT_"</td>"
 ... W "<td>"_PRT1_"</td>"
 ... W "<td>"_HZ_"</td>"
 ... W "<td>"_QN_"</td>"
 ... W "<td>"_$J(SUM,2,2)_"</td>"
 ...W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-size:"_$$^W3FSZ(14)_""" >"
  W "<td colspan=""4"">&nbsp;</td>"
  W "<td>"_SQN_"</td>"
  W "<td>"_$J(SSUM,2,2)_"</td>"
 W "</tr>",!
 W "</table>",!
 W "<br>"
 D CLOSE
 Q
 ;
CLOSE ;
 W "<br>"
  D ^W4BUTTON("close","CLOSE","Close()","color:red")
 W "<br>",!
 Q
 
 
 
 
 
 
 
 
 
