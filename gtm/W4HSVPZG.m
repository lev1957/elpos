W4HSVPZG(DT1,DT2) ; [ 15.06.15 13:16 ] [ 22.02.15 15:24 ] [
 S DT=DT2
 S DAT1=$$^%L1DC(DT1,1)
 S DAT2=$$^%L1DC(DT2,1)
 ;
 W "<table id=""TblHsv"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""0"">",!
 W "<tr>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("dxey")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("jix`z")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("hixt cew")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("hixt my")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("zenk")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("xign")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("n""rn")_"&nbsp;</th>"
 W "</tr>",!
 ;
 N I F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D
 .S A=$G(^(I))
 .S ST=I_"\"_$E(A,7,14)_"\"_$TR($E(A,19,30)," ","")_"\"_$$SPA^%L1FRM($E(A,32,56))_"\"
 .S ST=ST_$$NUM($E(A,58,67),8,2)_"\"_$$NUM($E(A,69,78),8,2)_"\"_$$NUM($E(A,80,84),5,2)
 .
 .W "<tr>"
 .N J,B
 .F J=1:1:$L(ST,"\") D
 ..S B=$P(ST,"\",J)
 ..I $TR(B," ","")="" S B="&nbsp;"
 ..E  I B'?."-"1N.N.".".N S B=$$H2U^%L1FRM(B)
 ..W "<td>&nbsp;"_B_"&nbsp;</td>"
 .W "</tr>",!
 W "</table>",!
 ;
TOT ;
 W "<br>",!
 ;
 D DIVBUT^W4HSVHZG
 ;
END Q
 ;
 ;
SBM(STAM) ;
 I $G(%ARG("SBM")) Q 1
 Q 0
 ;
NUM(TX,N1,N2) ;
 Q $J($TR(TX," ",""),N1,N2)
