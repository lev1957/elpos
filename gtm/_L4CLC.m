%L4CLC(%S) ; CALCCULATOR ONE-LINE   [ 25.07.15 12:51 ] [ 13.08.11 13:59 ] [ 30.11.01 11:19 PM ]
 N (%S)
 N $ZT S $ZT="ZG "_$ZL_":ER"
 S %S=$$SPA^%L1FRM(%S)
 S %IGUL=0
 I %S["<>" S %IGUL=$P(%S,"<>",2),%S=$P(%S,"<>")
M0 ;
 S %L1BT=%S
 S %S=$TR(%S,"X:|[]{},","*//()().")
 I $L(%S,"(")'=$L(%S,")") Q "!PARENTHESISNUMBERISWRONG"
 S I=1,S=%S,UR=1 K ZN,V
BEG ;
 I $E(S,I)="" D VC G EN
 I $E(S,I)="(" S ZN(UR)=$E(S,I-1) S:ZN(UR)="" ZN(UR)="+" S:ZN(UR)=")"!(ZN(UR)?1N) ZN(UR)="*" S UR=UR+1 G ADI
 I $E(S,I)=")" D VC S UR=UR-1 G:UR<1 ER S VUR=$G(V(UR)) S V(UR)=VUR_$S("+-*/"[$E(VUR,$L(VUR)):"",1:ZN(UR))_V G ADI
 S V(UR)=$G(V(UR))_$E(S,I)
ADI S I=I+1 G BEG
 ;
VC S S2=V(UR),ZN="",S4="",V=0,J1=1,JOLD=1 D  X "S V="_S4 K V(UR) Q
C .S S3=""
C1 .F J=J1:1:$L(S2) Q:"+-*/"[$E(S2,J)  S S3=S3_$E(S2,J)
 .I S3="",J<$L(S2) S S3=$E(S2,J) S J1=J+1 G C1
 .I J'<$L(S2),$L(ZN),$L(S3) D:S3["%" PRCNT Q:S3["%"  S @("S4="_S4_ZN_S3) Q
 .I J'<$L(S2) S:S4="" S4=S3 Q
 .S ZN1=$E(S2,J),S31="",JOLD=J
C2 .F J2=J+1:1:$L(S2) Q:"+-*/"[$E(S2,J2)  S S31=S31_$E(S2,J2)
 .S ZN2="" I J2<$L(S2),S31="" S S31=$E(S2,J2),J=J2 G C2
 .I J2<$L(S2) S ZN2=$E(S2,J2)
 .;;W !,"S4=",S4,"  ZN=",ZN,"  S3=",S3,"  ZN1=",ZN1,"  S31=",S31,"   ZN2=",ZN2 H 2
 .;--------  +,- & *,/
 .I ZN="",ZN1="+"!(ZN1="-"),ZN2="*"!(ZN2="/"),S31'["%" S:S31["%" S31=S31*.01 S S32="" D  S @("S30="_S31_ZN2_S32) S @("S4="_S4_ZN_S3_ZN1_S30) S ZN=$E(S2,J3),J1=J3+1,ZN1="",ZN2="" Q:J1>$L(S2)  G C
 ..F J3=J2+1:1:$L(S2) Q:"+-"[$E(S2,J3)&("+-*/"'[$E(S2,J3-1))  S S32=S32_$S($E(S2,J3)'="%":$E(S2,J3),1:"*.01")
 ..S @("S32="_S32)
 .I ZN="+"!(ZN="-"),ZN1="*"!(ZN1="/"),S3'["%" S J3=J2 D:ZN2'=""  S @("S30="_S3_ZN1_S31) S @("S4="_S4_ZN_S30) S ZN=$E(S2,J3),ZN1="",ZN2="",J1=J3+1 Q:J1>$L(S2)  G C
 ..F J3=J2:1:$L(S2) Q:"+-"[$E(S2,J3)&("+-*/"'[$E(S2,J3-1))  S S31=S31_$S($E(S2,J3)'="%":$E(S2,J3),1:"*.01")
 ..S @("S31="_S31)
 .I S3["%",ZN="" D PRCNT S ZN=ZN2,(ZN1,ZN2)="" S J1=J2+1 Q:J1>$L(S2)  G C
 .I S3["%",ZN'="" D PRCNT S ZN=ZN1 S (ZN1,ZN2)="" S J1=JOLD+1 Q:J1>$L(S2)  G C
 .S @("S4="_S4_ZN_S3) S ZN=ZN1 S (ZN1,ZN2)="" S J1=JOLD+1 Q:J1>$L(S2)  G C
 Q
PRCNT ;
 I ZN="+"!(ZN="-") S @("S4="_S4_"*("_100_ZN_+S3_")*.01")
 I ZN="*"!(ZN="/") S @("S4="_S4_ZN_+S3_"*.01")
 Q
 ;
EN ;
 N %RES S %RES=$J($G(V),2,2)
 I $G(%IGUL) S %RES=$$SUM^W4IGUL(%RES,%IGUL)
 Q %RES
 ;
ER Q "!ERROR"
