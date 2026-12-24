WCGETANS ; [ 08.05.23 13:04 ] [ 07.05.23 13:32 ] [ 04.05.23 15:31 ] 
 K WCM N A,COD,LN,ST,NP,I,J,RKV,ER,ST0
 S RES=0
 ;
 D USE
 S NP=$O(@$$^WCGP@(+$H,JB,9999999),-1)+1
 S (COD,LN,ST0)="",ER=0
 R *A:@$$^WCG@("TOUT") E  S ER=6 G ER
 S ST=$C(A)
 N H0 S H0=$P($H,",",2)
 N END S END=0
 F  D USE R *A:1 Q:'$T  Q:$C(A)="~"  D  Q:END  S ST=$E(ST,$L(ST)-6,$L(ST))_$C(A)
 .;;U 0 W A," "
 .I ST[$C(0,0,0,0,0) S END=1 Q
 .N H1 S H1=$P($H,",",2)
 .I H1-H0>100 S END=1 Q
 .I H1<H0,H1+(24*3600)-H0>100 S END=1 Q
 .S ST0=ST0_$C(A)
 ; 
 I $C(A)'="~" S ER=1 G ER
 F I=$L(ST):-1:1 Q:$E(ST,I)'?1N  S LN=$E(ST,I)_LN
 S @$$^WCGP@(+$H,JB,NP,"ST0")=ST0
 S @$$^WCGP@(+$H,JB,NP,"ST")=ST
 S @$$^WCGP@(+$H,JB,NP,"LN")=LN
 I I<3 S ER=2 G ER
 S COD=$E(ST,I-2,I)
 S @$$^WCGP@(+$H,JB,NP,"RCV","COD")=COD
 I COD'?3U S ER=3 G ER
 S @$$^WCGP@(+$H,JB,NP,"RCV","H")=$P($H,",",2)
 S ST="",J=0,J1=0,RKV="",DRKV="",WCM(0)=COD
 S @$$^WCGP@(+$H,JB,NP,"RCV",J1)=WCM(0)
 ;
 S PRENCR=1
CYC S J=J+1 I J>LN G EC
 R *A:1 E  S ER=4 G ER
 I $C(A)="E",PRENCR S J1=J1+1 G EC
 I $C(A)="#" S J1=J1+1,PRENCR=0 G EC
 S RKV=RKV_$C(A) G CYC
EC ;
 S @$$^WCGP@(+$H,JB,NP,"RCV0",J1)=RKV
 S DRKV=RKV
 I PRENCR S DRKV=$$^WCDCR(RKV)
 S @$$^WCGP@(+$H,JB,NP,"RCV",J1)=DRKV
 S WCM(J1)=DRKV,(RKV,DRKV)=""
 I J<LN G CYC
 S RES=WCC("OK")
 C $$^WCPORT
 U 0 Q
 ;
ER S RES=WCC("NOCON"),@$$^WCGP@(+$H,JB,NP,"ER")=RES_"\"_ER C $$^WCPORT U 0 Q
 ;
USE ;
 U $$^WCPORT:(NOWRAP:NOECHO:NOESC:NOCENABLE:PASTHRU:TERM=$C(13,10))  
 Q
 
 
 
 
 
 
 
 
