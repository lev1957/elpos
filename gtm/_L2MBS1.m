%L2MBS1 ; INIT07/14/91 12:05 PM ] [ 11/24/91  2:51 PM ]
 N ZAPR,I
 S LZ=0,LT=24,LB=0,LL=80,LR=0,LX=0
 F I=1:1 Q:'$D(%MBS("PAR",I))  S ZAPR=$P(%MBS("PAR",I),"#") D
 .S %MBS("Z",I)=$P(ZAPR,";",2) I $L(%MBS("Z",I))>LZ S LZ=$L(%MBS("Z",I))
 .S %MBS("Y",I)=$P($P(ZAPR,";",3),","),%MBS("X",I)=$P($P(ZAPR,";",3),",",2)
 .S %MBS("INV",I)=$P($P(ZAPR,";",3),",",3) I %MBS("INV",I)'="I" K %MBS("INV",I)
 .I %MBS("Y",I)>LB S LB=%MBS("Y",I)
 .I %MBS("Y",I)<LT S LT=%MBS("Y",I)
 .I %MBS("X",I)>LX S LX=%MBS("X",I)
 .S %MBS("D",I,1)=$P($P(ZAPR,";",4),",")
 .S %MBS("DR",I)=$P($P(ZAPR,";",4),",",2)
 .I %MBS("X",I)-%MBS("D",I,1)<LL S LL=%MBS("X",I)-%MBS("D",I,1)
 .S %MBS("RGS",I)=$P(ZAPR,";",5)
 .S %MBS("S",I)=$P(ZAPR,";",6)
 .S %MBS("C",I)=$P(%MBS("PAR",I),"#",3) I %MBS("C",I)="" K %MBS("C",I)
 .S %MBS("H",I)=$P(%MBS("PAR",I),"#",4) I %MBS("H",I)="" K %MBS("H",I)
 .S %MBS("O",I)=$P(%MBS("PAR",I),"#",2)
 .I $E(%MBS("O",I))="""" S %MBS("O",I)=$P(%MBS("O",I),"""",2),%MBS("OU",I)="IN"
 .I $E(%MBS("O",I))="@" S %MBS("DO",I)=$E(%MBS("O",I),2,255) K %MBS("O",I)
 S COLS=I-1
 S LB=LB+2 S:LB>23 LB=23
 S LT=LT-1 S:LT<0 LT=0
 S:LZ>70 LZ=70
 S LR=LX+4 S:LR>80 LR=80
 S:LL<0 LL=0
 Q
