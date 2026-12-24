%L1MBG1 ; INIT07/14/91 12:05 PM ] [ 06.09.05 11:12 AM ] [ 18.08.04 11:17 AM ] [ 02.07.04  2:06 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%MBG)
 N J,ZAPR
 S %MBG("LL")=78,%MBG("LR")=0
 F J=1:1 Q:'$D(%MBG("PAR",J))  S ZAPR=$P(%MBG("PAR",J),"#") D
 .S %MBG("F",$P(ZAPR," "))=J
 .S %MBG("Z",J)=$P(ZAPR,";",2)
 .S %MBG("X",J)=$P(ZAPR,";",3)
 .S %MBG("INV",J)=$P($P(ZAPR,";",3),",",3)
 .I %MBG("INV",J)'="I" K %MBG("INV",J)
 .I %MBG("X",J)>%MBG("LR") S %MBG("LR")=%MBG("X",J)
 .I %MBG("X",J)<%MBG("LL") S %MBG("LL")=%MBG("X",J)
 .S %MBG("D",J)=$P($P(ZAPR,";",4),",")
 .S %MBG("DR",J)=$P($P(ZAPR,";",4),",",2)
 .I %MBG("DR",J)="" K %MBG("DR",J)
 .S %MAXD=$S($L(%MBG("Z",J))>%MBG("D",J):$L(%MBG("Z",J)),1:%MBG("D",J))
 .I %MBG("X",J)-%MAXD<%MBG("LL") S %MBG("LL")=%MBG("X",J)-%MAXD
 .S %MBG("RGS",J)=$P(ZAPR,";",5)
 .S %MBG("S",J)=$P(ZAPR,";",6) I %MBG("S",J)="" K %MBG("S",J)
 .S %MBG("H",J)=$P(%MBG("PAR",J),"#",4) I %MBG("H",J)="" K %MBG("H",J)
 .S %MBG("O",J)=$P(%MBG("PAR",J),"#",2)
 .S %MBG("C",J)=$P(%MBG("PAR",J),"#",3) I %MBG("C",J)="" K %MBG("C",J)
 .I $E(%MBG("O",J))="""" S %MBG("O",J)=$P(%MBG("O",J),"""",2),%MBG("OU",J)="IN"
 .I $E(%MBG("O",J))="@" S %MBG("DO",J)=$E(%MBG("O",J),2,255) K %MBG("O",J)
 S %MBG("COLG")=J-1
 S:%MBG("LR")>78 %MBG("LR")=78
 S:%MBG("LL")<0 %MBG("LL")=0
 K %MBG("PAR")
 Q
