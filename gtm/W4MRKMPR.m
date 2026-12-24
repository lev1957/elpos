W4MRKMPR(DAT1,DAT2) ; [ 21.08.17 19:18 ] [ 20.08.17 09:00 ] [ 19.08.17 19:32 ] 
 N (JB,%ARG,DAT1,DAT2)
 ;
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 S GLP=$$^W4GL("W4MRKMAN")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 W "<span style="""_$$^W3FSZ(14)_""">",!
  W $$^%W1DICT("MRKMANPROT",DAT1_" - "_DAT2)
 W "</span>",!
 ;
 W "<table width=""70%"">",!
 W " <tr>"
 W "   <th>"
   W $$^%W1DICT("DATE")
 W "   </th>" 
 ;
 W "   <th>"
   W $$^%W1DICT("SENDNMB")
 W "   </th>" 
 ;
 W "   <th>"
   W $$^%W1DICT("SENDTIME")
 W "   </th>" 
 ;
 W "   <th>"
   W $$^%W1DICT("RESULT")
 W "   </th>" 
 W " </tr>",!
 ;
 F DT=DT1:1:DT2 D
 .S IND="" F  S IND=$O(@GLP@(DT,IND)) Q:IND=""  I IND D
 ..S A=$G(^(IND))
 ..W "<tr align=""center"" onClick=""ShowSales('"_DT_"',this)"" style=""cursor:pointer"">"
 .. W " <td>"_$ZD(DT,"DD.MM.YY")_"</td>"
 .. W " <td>"_IND_"</td>"
 .. W " <td>"_$P(A,"\",3)_"</td>"
 .. S TXP="" I $P(A,"\")="true" S TXP="OK"
 .. E  S TXP=$P(A,"\",2)
 .. W " <td>"_TXP_"</td>"
 ..W "</tr>",!
 ;
 W "</table>",!
 W "<br><br>",!
  D ^W4BUTTON("print","PRINT","Print()","color:blue;font-size:"_$$^W3FSZ(14))
  W $$NBSP^%L1FRM(7)
  D ^W4BUTTON("close","CLOSE","Close()","color:red;font-size:"_$$^W3FSZ(14))
  W "<br><br>",!
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
