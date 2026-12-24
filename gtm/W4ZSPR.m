W4ZSPR(DAT) ; [ 02.10.23 09:12 ] [ 07.09.23 14:05 ] [ 30.08.23 19:09 ] 
 N (JB,%ARG,DAT) D ^%L1C
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(JB)="" W "JB NOT DEFINED !" Q
 I $G(DAT)="" S DAT=+$H
 ;
 W "<table border=""1"" bordercolor=""lightgrey"" "
 W "style=""border-collapse:collapse"" cellpadding=""5"" cellspacing=""0"" >",!
 S DT=$$^%L1DC(DAT,3)
 S GL=$$^W4GL("W4ZSTRPR")
 S SH="" F  S SH=$O(@GL@(DT,SH)) Q:SH=""  D
 .S IND="" F  S IND=$O(@GL@(DT,SH,IND)) Q:IND=""  D
 ..N A S A=$G(^(IND))
 ..W "<tr><td>"_IND_"</td><td>"_A_"</td></tr>",!
 W "</table>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
