W3P1IR ; [ 06.01.08 12:16 ] [ 29.12.07 11:49 ] [ 09.12.07 06:52 ]
 M ^P1IRO=^P1IR
 K ^P1IR0,^P1IR1
 M ^P1IR0(1)=^P1IR(1)
 M ^P1IR0(2)=^P1IR(2)
 S N="" F I=1:1  S N=$O(^P1IR(N)) Q:N=""  D
 .I I>2 M ^P1IR1($$INV^%L1FRM(^P1IR(N)))=^P1IR(N)
 ;
 K ^P1IR
 M ^P1IR(1)=^P1IR0(1)
 M ^P1IR(2)=^P1IR0(2)
 S N="" F I=1:1 S N=$O(^P1IR1(N)) Q:N=""  D
 .M ^P1IR(I+2)=^P1IR1(N)
 ;
IRSTR ;
 S GL="^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM)"
 S IR="" F  S IR=$O(@GL@(IR)) Q:IR=""  D
 .S IR1=^(IR)
 .S N="" F  S N=$O(^P1IR(N)) Q:N=""  D
 ..S IR2=^(N)
 ..I $TR(IR2,"i- ","")=$TR(IR1,"i- ","") D
 ...W "IR2:"_IR2_" = IR1:"_IR1,!
 ...S ^P1IR(N)=IR1
 Q
