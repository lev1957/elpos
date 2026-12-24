%L3MBG1 ; INIT07/14/91 12:05 PM ] [ 08/18/2000  8:07 AM ] [ 07/23/93 11:27 AM ]
 N J,ZAPR
 I '$D(%MBG("LL")) S %MBG("LL")=78
 I '$D(%MBG("LR")) S %MBG("LR")=0
 F J=1:1 Q:'$D(%MBG("PAR",J))  S ZAPR=$P(%MBG("PAR",J),"#") D
 .S $P(%MBG("Z"),"\",J)=$P(ZAPR,";",2)
 .S $P(%MBG("X"),"\",J)=$P(ZAPR,";",3)
 .S $P(%MBG("INV"),"\",J)=$P($P(ZAPR,";",3),",",3)
 .I $P(%MBG("X"),"\",J)>%MBG("LR") S %MBG("LR")=$P(%MBG("X"),"\",J)
 .I $P(%MBG("X"),"\",J)<%MBG("LL") S %MBG("LL")=$P(%MBG("X"),"\",J)
 .S $P(%MBG("D"),"\",J)=$P($P(ZAPR,";",4),",")
 .S $P(%MBG("DR"),"\",J)=$P($P(ZAPR,";",4),",",2)
 .S %MAXD=$S($L($P(%MBG("Z"),"\",J))>$P(%MBG("D"),"\",J):$L($P(%MBG("Z"),"\",J)),1:$P(%MBG("D"),"\",J))
 .I $P(%MBG("X"),"\",J)-%MAXD<%MBG("LL") S %MBG("LL")=$P(%MBG("X"),"\",J)-%MAXD
 .S $P(%MBG("RGS"),"\",J)=$P(ZAPR,";",5)
 .S $P(%MBG("S"),"\",J)=$P(ZAPR,";",6)
 .S $P(%MBG("H"),"\",J)=$P(%MBG("PAR",J),"#",4)
 .S %MBGD=$P(%MBG("PAR",J),"#",2) I $E(%MBGD)="@" S $P(%MBG("DO"),"\",J)=$E(%MBGD,2,255) K %MBGD
 .;S $P(%MBG("C"),"\",J)=$P(%MBG("PAR",J),"#",3) I $P(%MBG("C"),"\",J)="" K $P(%MBG("C"),"\",J)
 S %MBG("COLG")=J-1
 S:%MBG("LR")>80 %MBG("LR")=80
 S:%MBG("LL")<0 %MBG("LL")=0
 K %MBG("PAR")
 Q
