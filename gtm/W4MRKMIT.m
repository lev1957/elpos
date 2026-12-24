W4MRKMIT(DT) ; [ 17.09.18 11:38 ] [ 22.08.17 07:49 ] [ 21.08.17 19:41 ] 
 N (JB,%ARG,DT)
 I $G(DT)="" W "A DATE NOT DEFINED !" Q
 ;
 S DAT=$ZD(DT,"DD.MM.YY")
 S GLP=$$^W4GL("W4MRKMAN")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 W "<br>",!
 W "<span style="""_$$^W3FSZ(14)_""">",!
  W $$^%W1DICT("MRKMANPROTIT",DAT)
 W "</span>",!
 W "<br>",!
 ;
 W "<table width=""70%"" border=""1"" cellspacing=""0"" cellpadding=""2"">",!
 W " <tr>"
 W "   <th>"
   W $$^%W1DICT("CODE")
 W "   </th>" 
 ;
 W "   <th>"
   W $$^%W1DICT("ITEMNAME")
 W "   </th>" 
 ;
 W "   <th>"
   W $$^%W1DICT("QUANTITY")
 W "   </th>" 
 ;
 W "   <th>"
   W $$^%W1DICT("SUM")
 W "   </th>" 
 W " </tr>",!
 ;
 S (SQN,SSUM,DISCIT,DISCITQ,DISCOUNT,DISCOUNTQ,DLVFEE,DLVFEEQ)=0
 S CD="" F  S CD=$O(@GLP@(DT,"P",CD)) Q:CD=""  D
 .S QN=$G(^(CD,"Q"))
 .S SUM=$G(^("S"))
 .I CD=-1 S DISCIT=DISCIT+SUM,DISCITQ=DISCITQ+1 Q
 .I CD=-2 S DISCOUNT=DISCOUNT+SUM,DISCOUNTQ=DISCOUNTQ+1 Q
 .I CD=-3 S DLVFEE=DLVFEE+SUM,DLVFEEQ=DLVFEEQ+1 Q
 .S SQN=SQN+QN
 .S SSUM=SSUM+SUM
 .W "<tr onClick=""ShowSales('"_DT_"')"">"
 . W " <td>"_CD_"</td>"
 . N NM
 . W " <td>" D  W $$H2U^%L1FRM(NM) W "</td>"
 .. I $D(@$$^W4GL("PAR")@(CD)) S NM=$$SHEM^W4P(CD) Q
 .. I CD=0 S NM="zepey" Q
 . W " <td>"_QN_"</td>"
 . W " <td>"_$J(SUM,2,2)_"</td>"
 .W "</tr>",!
 ;
 D TOT
 ;
 W "</table>",!
 W "<br><br>",!
  D ^W4BUTTON("print","PRINT","Print()","color:blue;font-size:"_$$^W3FSZ(14))
  W $$NBSP^%L1FRM(7)
  D ^W4BUTTON("close","CLOSE","Close()","color:red;font-size:"_$$^W3FSZ(14))
  W "<br><br>",!
 W "</div>",!
 Q
 ;
 ;
TOT ;
 W "<tr style=""font-weight:bold;background-color:lightyellow;color:red"" >"
  W "<td>&nbsp;</td>"
  W "<td>"_$$^%W1DICT("ITEMDISCOUNTS")_"</td>"
  W "<td>"_DISCITQ_"</td>"
  W "<td>"_$J(DISCIT,2,2)_"</td>"
 W "</tr>",!
 ;
 W "<tr style=""background-color:orange;font-weight:bold"" >"
  W "<td>&nbsp;</td>"
  W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
  W "<td>"_SQN_"</td>"
  W "<td>"_$J(SSUM+DISCIT,2,2)_"</td>"
 W "</tr>",!
 ;
 W "<tr style=""font-weight:bold;background-color:lightyellow;color:red"" >"
  W "<td>&nbsp;</td>"
  W "<td>"_$$^%W1DICT("BILLDISCOUNTS")_"</td>"
  W "<td>"_DISCOUNTQ_"</td>"
  W "<td>"_$J(DISCOUNT,2,2)_"</td>"
 W "</tr>",!
 ;
 I DLVFEE D
 .W "<tr style=""font-weight:bold;background-color:lightyellow"" >"
 . W "<td>&nbsp;</td>"
 . W "<td>"_$$^%W1DICT("TOTDLVFEE")_"</td>"
 . W "<td>"_DLVFEEQ_"</td>"
 . W "<td>"_$J(DLVFEE,2,2)_"</td>"
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"" >"
  W "<td>&nbsp;</td>"
  W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
  W "<td>"_SQN_"</td>"
  W "<td>"_$J(SSUM+DISCIT+DISCOUNT+DLVFEE,2,2)_"</td>"
 W "</tr>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
