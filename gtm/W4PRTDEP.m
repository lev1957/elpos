W4PRTDEP(DEP,PRT,DT1,DT2) ; [ 19.07.18 19:21 ] [ 12.07.18 11:36 ] [ 11.07.18 09:37 ] 
 N (JB,%ARG,DEP,PRT,DT1,DT2)
 S PRT1="" I PRT S PRT1=$$SHEM^W4P(PRT)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 D CLOSE(1)
 S DAT1=$ZD(DT1,"DD.MM.YY")
 S DAT2=$ZD(DT2,"DD.MM.YY")
 W "<br>",!
 W "<span style=""font-size:"_$$^W3FSZ(14)_""">"
  W $$^%W1DICT("ITEMREPORT<>"_PRT_"<>"_PRT1_"<>"_DAT1_"<>"_DAT2)
 W "</span>"
 W "<br><br>",!
 ;
 W "<table id=""TblPrt"" width=""60%"" border=""1"" cellspacing=""0"" celpadding=""5px"" >",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("ORDER")_"</th>"
  W "<th>"_$$^%W1DICT("QUANT")_"</th>"
  W "<th>"_$$^%W1DICT("SUM")_"</th>"
 W "</tr>",!
 ;
 S (SQN,SSUM)=0
 F DT=DT1:1:DT2 D
 .S HZ="" F  S HZ=$O(@$$^W4MAIN("VRM")@(DT,"DEP",DEP,"PRT",PRT,HZ)) Q:HZ=""  D
 ..S A=$G(^(HZ))
 ..W "<tr style=""cursor:pointer"" onClick=""ShowOrd('"_HZ_"',this)"" >"
 .. S QN=$P(A,"\"),SUM=$P(A,"\",2)
 .. S PRT1=$$H2U^%L1FRM($$SHEM^W4P(PRT))
 .. S SQN=SQN+QN,SSUM=SSUM+SUM
 .. W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>"
 .. W "<td>"_HZ_"</td>"
 .. W "<td>"_QN_"</td>"
 .. W "<td dir=""LTR"" align=""right"">"_$J(SUM,2,2)_"</td>"
 ..W "</tr>",!
 ;
 W "<tr style=""cursor:pointer;background-color:yellow;font-size:"_$$^W3FSZ(14)_""">"
  W "<td colspan=""2"">&nbsp;</td>"
  W "<td>"_SQN_"</td>"
  W "<td dir=""LTR"" align=""right"">"_$J(SSUM,2,2)_"</td>"
 W "</tr>",!
 ;
 W "</table>",!
 W "<br>"
 D CLOSE(2)
 Q
 ;
CLOSE(N) ;
 W "<div id=""close"_N_""">",!
  D BUTS
 W "</div>",!
 Q
 ;
BUTS ; 
  D ^W4BUTTON("print","PRINT","Print()","color:blue")
  W $$NBSP^%L1FRM(5)
  D ^W4BUTTON("close","CLOSE","Close()","color:red")
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
