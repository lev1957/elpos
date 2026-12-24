%L1MBS1 ; INIT07/14/91 12:05 PM ]        [ 15.11.01  2:05 PM ] [ 07.11.01  4:42 PM ] [ 24.10.01 12:34 PM ]
 N ZAPR,I
 S LZ=0,LT=24,LB=0,LL=80,LR=0,LX=0
 F I=1:1 Q:'$D(%MBS("PAR",I))  S ZAPR=%MBS("PAR",I) D
 .S %MBS("Z",I)=$P(ZAPR,";",2) I $L(%MBS("Z",I))>LZ S LZ=$L(%MBS("Z",I))
 .S %MBS("CY",I)=$P($P(ZAPR,";",3),","),%MBS("CX",I)=$P($P(ZAPR,";",3),",",2)
 .S %MBS("INV",I)=$P($P(ZAPR,";",3),",",3) I %MBS("INV",I)'="I" K %MBS("INV",I)
 .I %MBS("CY",I)>LB S LB=%MBS("CY",I)
 .I %MBS("CY",I)<LT S LT=%MBS("CY",I)
 .I %MBS("CX",I)>LX S LX=%MBS("CX",I)
 .S %MBS("D",I,1)=$P($P(ZAPR,";",4),",")
 .S %MBS("DR",I)=$P($P(ZAPR,";",4),",",2) I +%MBS("DR",I)=0 K %MBS("DR",I)
 .I %MBS("CX",I)-%MBS("D",I,1)<LL S LL=%MBS("CX",I)-%MBS("D",I,1)
 .S %MBS("DO",I)=$P(%MBS("PAR",I),"#",2) I %MBS("DO",I)?.P K %MBS("DO",I)
 .S %MBS("C",I)=$P(%MBS("PAR",I),"#",3) I %MBS("C",I)?.P K %MBS("C",I)
 .S %MBS("H",I)=$P(%MBS("PAR",I),"#",4) I %MBS("H",I)="" K %MBS("H",I)
 .S %MBS("RGS",I)=$P($P(ZAPR,";",5),"#")
 .S %MBS("S",I)=$P(ZAPR,";",6)
 .I '($D(%MBS("O",I))#2) D
 ..S %MBS("O",I)=" "_$$SPA^%L1FRM($P(ZAPR,";"))
 ..I $E(%MBS("O",I),2)="<" S %MBS("C",I)=$E(%MBS("O",I),3,255) S:$E(%MBS("C",I),$L(%MBS("C",I)))=">" %MBS("OU",I)="" K %MBS("O",I) Q
 ..I $E(%MBS("O",I),2)="""" S %MBS("O",I)=$P(%MBS("O",I),"""",2),%MBS("OU",I)=""
 ..I $E(%MBS("O",I),2)="@" X $E(%MBS("O",I),3,255)
 S COLS=I-1
 S LB=LB+2 S:LB>24 LB=24
 S LT=LT-1 S:LT<0 LT=0
 S:LZ>70 LZ=70
 S LR=LX+LZ+3 S:LR>80 LR=80
 S:LL<0 LL=0
 I %ENGLISH S LL=80-LL+3,LR=80-LR+3 I LL>LR N LLL S LLL=LR,LR=LL,LL=LLL
 Q
