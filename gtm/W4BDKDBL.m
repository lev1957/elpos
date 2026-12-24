W4BDKDBL ; [ 20.10.16 10:52 ] [ 31.01.13 18:21 ] [ 18.01.13 13:12 ] 
BDKDBLHZ(DAT1,DAT2) ;
 N DT,DT1,DT2
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 K ^BDKDBLHZ1
 F DT=DT1:1:DT2 D
 .S HZ="" F  S HZ=$O(^P1H(DT,HZ)) Q:HZ=""  D
 ..K ^BDKDBLHZ
 ..I $D(^P1HZ(HZ,"CB","V"))  D
 ...S N="" F  S N=$O(^P1HZ(HZ,"CBOLD","V",N)) Q:N=""  I N D
 ....S ST=$G(^(N))
 ....S IN=$G(^P1HZ(HZ,"CBOLD","V",N,"STRIN")) Q:IN=""
 ....S IN1=$E(IN,1,65)
 ....S OU=$G(^P1HZ(HZ,"CBOLD","V",N,"STROU"))
 ....I $E(OU,1,3)="000" D
 .....I $D(^BDKDBLHZ(IN1)) D  Q
 ......I N>1 S ^BDKDBLHZ1(IN)=HZ_"\"_N
 .....S ^BDKDBLHZ(IN1)=HZ_"\"_N
 Q
 ;
BDKDBLTR ;
 S NT1=256
 S NT2=302
 K ^BDKDBL1
 F NT=NT1:1:NT2 D BDKDBL(NT)
 Q
 ;
BDKDBL(NT) ;
 K ^BDKDBL
 S N="" F  S N=$O(^TRANL(NT,901,N)) Q:N=""  D
 .S A=$E($G(^(N)),7,77) Q:A=""
 .I $D(^BDKDBL(A)) W "NT="_NT_"  N="_N,! S ^BDKDBL1(NT,N)="" Q
 .S ^BDKDBL(A)=""
 Q
 ;
ZICGR ;
 N IN
 S IN="" F  S IN=$O(^BDKDBLHZ1(IN)) Q:IN=""  D
 .S A=$G(^(IN))
 .W $$ZIC(IN)_" "_A,!
 K ^BDKDBLHZ1
 Q
 ;
ZIC(STRIN) ;
 N STRINBIT,S21
 S STRINBIT=$$STRINBIT^W4PAYCA(STRIN)
 S A=$$INOUT^W4PAYCA(STRINBIT)
 ;
 S ER=$P(A,"~"),STA=$P(A,"~",2),S21=""
 S SOUT=$P(A,"~",4),TRAN=$P(A,"~",5)
 ;
 I STA'="000" Q ER_";"_STA_";"_TRAN
 ;
 S S21=""
 S TRAN("IN")=STRINBIT
 ;
 S S21=$$^W4TRAN(SOUT,TRAN)
 Q "OK"
 ;
BIT(NT,N) ;
 K ^TRANL(NT,901,N)
 K ^W4TRANL(NT,901,N)
 Q
 ;
DELGR ;
 N IN
 S IN="" F  S IN=$O(^BDKDBLHZ1(IN)) Q:IN=""  D
 .S A=$G(^(IN))
 .S HZ=$P(A,"\"),N=$P(A,"\",2)
 .I 'HZ!'N Q
 .D DEL(HZ,N)
 .W HZ," ",N,! H 1
 Q
 ;
 ;
DEL(HZ,N) ;
 Q:N<2
 N ST,SUM,TIP
 S ST=$G(^P1HZ(HZ,"CB","V",N)) Q:ST=""
 ;
 S SUM=$P(ST,"*",7)
 S SHUL=$P(^P1HZ(HZ),"\",12)
 S TSHL=$P(^P1HZ(HZ),"\",11)
 S TIP=$P(^P1HZ(HZ,"CB"),"\",10)
 I TIP,TIP'<SUM S TIP=TIP-SUM S $P(^P1HZ(HZ,"CB"),"\",10)=TIP
 I SHUL-TSHL'<SUM S SHUL=SHUL-SUM S $P(^P1HZ(HZ),"\",12)=SHUL
 ;;M ^P1HZDBL(HZ,"CB","V",N)=^P1HZ(HZ,"CB","V",N)
 K ^P1HZ(HZ,"CB","V",N)
 Q
 
