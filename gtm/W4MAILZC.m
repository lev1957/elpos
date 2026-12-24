W4MAILZC(DT) ; HAZAGAT TLUSHEY MATANA BE DOH SGIRAT YOM [ 16.03.16 10:49 ] [ 10.03.16 07:14 ] [ 07.03.16 10:21 ] 
 N (JB,%REM,%ARG,DT)
 D ^W4IN,^%L1TS D ^W4MDPPC S SM=5
 D CRVRM
 ;
 W "<div align=""center"" dir=""RTL"">",!
 W $$H2U^%L1FRM($$^%L1DC(DT,1)_" - l mipetew yenin g""ec")
 W "<table>",!
 W "<tr>",!
 W " <th>"
  W $$H2U^%L1FRM("dpnfd 'qn")
 W " </th>"
 W " <th>"
  W $$H2U^%L1FRM("oetew 'qn")
 W " </th>"
 W " <th>"
  W $$H2U^%L1FRM("mekq")
 W " </th>"
 W "</tr>",!
 D KAV
 ;
 S HZM="" F  S HZM=$O(@VRM@(HZM)) Q:HZM=""  D
 .S TL="" F  S TL=$O(@VRM@(HZM,TL)) Q:TL=""  D
 ..S A=$G(^(TL)),TL1=TL
 ..I TL<0  S TL1="'vig "_$J(-TL,7)
 ..W "<tr>"
 ..W " <td>"_$P(A,"\")_"</td>"
 ..W " <td>"_$$H2U^%L1FRM(TL1)_"</td>",!
 ..W " <td>"_$P(A,"\",2)_"</td>",!
 ..W "</tr>",!
 D KAV
 W "<tr>"
  W "<td>"_$$H2U^%L1FRM(" mipetew k""dq ")_"</td>"
  W "<td>"_COL_"</td>"
  W "<td>"_$J(SUM,7,2)_"</td>"
 W "</tr>"
 W "</table>",!
 W "</div>",!
 K @VRM
 Q
 ;
CRVRM ;
 D CRVRM^W4DTLM
 Q
 ;
KAV ;
 W "<tr><td colspan=""3""><hr></td></tr>",!
 Q
 
 
 
 
 
