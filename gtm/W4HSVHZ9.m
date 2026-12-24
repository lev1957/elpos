W4HSVHZ9 ; [ 08.03.12 05:48 ] [
 W "<table id=""TblHsv"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""0"">",!
 W "<tr>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("dxey")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("dpey`x `zknq`")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("dzknq` jix`z")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("oerxtl jix`z")_"&nbsp;</th>"
  W " <th width=""20%"">&nbsp;"_$$H2U^%L1FRM("mihxt")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("daeg oeayg")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("zekf oeayg")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("daeg mekq")_"&nbsp;</th>"
  W " <th>&nbsp;"_$$H2U^%L1FRM("zekf mekq")_"&nbsp;</th>"
 W "</tr>",!
 ;
 N I F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D
 .S A=$TR($G(^(I)),TSS,TS0)
 .S HH1=$E(A,1,8) S:HH1="" HH1=" "
 .S HZ1=$E(A,9,16) S:HZ1="" HZ1=" "
 .S SH=$TR($E(A,39,50)," ","")
 .I SH,HH1'?.P S SUM(HH1,"H")=$G(SUM(HH1,"H"))+SH
 .I SH,HZ1'?.P S SUM(HZ1,"Z")=$G(SUM(HZ1,"Z"))+SH
 .S ST=I_"\"_$E(A,17,21)_"\"_$E(A,22,27)_"\"_$E(A,33,38)_"\"_$E(A,54,75)_"\"
 .S ST=ST_HH1_"\"_HZ1_"\"
 .S ST=ST_$S(HH1'?.P:$J(SH,8,2),1:"")_"\"_$S(HZ1'?.P:$J(SH,8,2),1:"")
 .
 .W "<tr>"
 .F J=1:1:$L(ST,"\") D
 ..S B=$P(ST,"\",J)
 ..I $TR(B," ","")="" S B="&nbsp;"
 ..E  I B'?."-"1N.N.".".N S B=$$H2U^%L1FRM(B)
 ..W "<td>&nbsp;"_B_"&nbsp;</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 Q
