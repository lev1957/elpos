W1SCRSHP(%SCRN,%COLS) ; SCR --> SHP [ 26.02.26 10:55 ] [ 25.04.13 12:28 ] [ 001/19/00  3:12 PM ]
 N A,%ST,%I,%I1,%SHP,%FLDR,SMB1,SMB2,%ENGLISH
 S %SHP=%SCRN_"s"
 N %GLSCR S %GLSCR=$$^W4GL("SCR")
 N %GLSHP S %GLSHP=$$^W4GL("SHP")
 K @%GLSHP@(%SHP) S %FLDLR=0,%I1=0
 S A=$G(@%GLSCR@(%SCRN))
 S %ENGLISH=(A="E")
 ;
 F %I=1:1 Q:'$D(@%GLSCR@(%SCRN,%I))  D
 .S %ST=@%GLSCR@(%SCRN,%I)
 .I %ST["$" S %FLDLR='%FLDLR S (SMB1,SMB2)="$" D FIG Q
 .I %ST[":" I %FLDLR S SMB1=":" S %JJJ1=0 D:$G(@%GLSCR@(%SCRN,%I+1))[":" WW D:$G(@%GLSCR@(%SCRN,%I+1))'[":" KOT D  D:$G(@%GLSCR@(%SCRN,%I+1))'[":" FP Q
 ..I @%GLSCR@(%SCRN,%I+1)["\" S %I=%I+1 S %ST=^(%I) S SMB1="\" D KOT Q
 .I %ST'["{",%ST'["}",%ST'["[",%ST'["]" D W Q
 .S SMB1="{",SMB2="}" D FIG1
 .S SMB1="[",SMB2="]" D FIG
 .D W
 .Q
 Q
 ;
 ;
W S %I1=%I1+1 S @%GLSHP@(%SHP,%I1)=%ST
 Q
 ;
WW N %STO S %STO=%ST
 S %STK=":"_$P(%ST,":",2,$L(%ST,":")-1)_":"
 S (KAV,%ST)=$J("",$L($P(%STO,":")))_$TR($J("",$L(%STK))," ","-") D W
 S %ST=$TR(%STO,":","|") D W
 Q
 ;
FIG N P1,P2,P3
 F  S P1=$F(%ST,SMB1) S:'P1 P1=1000 S P2=$F(%ST,SMB2) S:'P2 P2=1000 Q:P1+P2=2000  D
 .I P1<P2 S $E(%ST,P1-1,P1+1)="   " Q
 .S $E(%ST,P2-3,P2-1)="   "
 Q
 ;
FIG1 N P1,P2,%SMBN1,%SMBN2
 S P1=0,P2=0
 F  S P1=$F(%ST,SMB1,P1) S:'P1 P1=1000 S P2=$F(%ST,SMB2,P2) S:'P2 P2=1000 Q:P1+P2=2000  D
 .S %SMBN1=$E(%ST,P1,P1+1) S %SMBN2=$TR($E(%ST,P2-3,P2-2)," ",0)
 .I P1<P2 D  Q
 ..I P2=1000,$D(@%GLSCR@(%SCRN,"P",+%SMBN1,"CRD")) S $E(%ST,P1-1)="&" N P10 S P10=$P(@%GLSCR@(%SCRN,"P",+%SMBN1,"CRD"),",",4) S:P1-2+P10>(P1+2) $E(%ST,P1-2+P10)=">" Q
 ..I %SMBN1 S $E(%ST,P1-1)="&",$E(%ST,P2-1)=">" Q
 ..I %SMBN2 S $E(%ST,P2-3,P2-1)="  >",$E(%ST,P1-1,P1+$L(%SMBN2)-1)="&"_%SMBN2 Q
 .I %SMBN2 S $E(%ST,P2-3,P2-1)=">"
 .I %SMBN2 S P3=P2-$P(@%GLSCR@(%SCRN,"P",+%SMBN2,"CRD"),",",4)-1 S $E(%ST,P3,P3+$L(%SMBN2)-1)="&"_%SMBN2
 Q
 ;
KOT ;
 S %ST=$TR(%ST,"\",":")
 S %STO=%ST
 S %STK=":"_$P(%ST,":",2,$L(%ST,":")-1)_":"
 I SMB1=":",$G(@%GLSCR@(%SCRN,%I-1))'[":" S (KAV,%ST)=$J("",$L($P(%STO,":")))_$TR($J("",$L(%STK))," ","-") D W
 I SMB1=":" S %ST=%STO,%KG=$L(%ST,":"),%ST=$TR(%ST,":","|") D W I @%GLSCR@(%SCRN,%I+1)["\" S %ST=$TR(^(%I+1),"\","|") D W
 I SMB1=":" S %ST=KAV D W
 S %STB=$P(%STO,":")_$S(SMB1="\":" ",1:"$")
 S %ST=""
 I '%ENGLISH F %JJJ=$L(%STK,":")-1:-1:2 D CRD
 I %ENGLISH F %JJJ=2:1:$L(%STK,":")-1 D CRD
 I $E(%ST)=":" S %ST=$E(%ST,2,255)
 I $E(%ST,$L(%ST))'=":" S %ST=%ST_":"
 S %ST=%STB_%ST_$S(SMB1="\":2,1:"1")
 D W
 Q
 ;
FP S %ST=""
 F %JJJ=1:1:%COLS-2 D W
 S %ST=$J("",$L($P(%STO,":")))_$J("",$L(%STK)) S $E(%ST,$L(%ST)-1)="$" D W
 S %ST=$G(KAV) D W
 Q
 ;
CRD ;
 S %JJJ1=%JJJ1+1 S CRD=@%GLSCR@(%SCRN,"G",%JJJ1,"CRD"),LMAX=@%GLSCR@(%SCRN,"G",%JJJ1,"LMAX")
 I $P(CRD,",",3)="H"!($P(CRD,",",3)="E") S %ST=$$ST($TR($J("",LMAX)," ","T"),%ST) Q
 I $P(CRD,",",5)>0 S %ST=$$ST($J($TR($J("",$P(CRD,",",4)-$P(CRD,",",5)-1)," ",9)_"."_$TR($J("",$P(CRD,",",5))," ",9),LMAX),%ST) Q
 S %ST=$$ST($J($TR($J("",$P(CRD,",",4))," ",9),LMAX),%ST) Q
 Q
 ;
ST(ST2,ST1) I %ENGLISH Q ST1_":"_ST2
 Q ST2_":"_ST1
 
 
 
 
 
 
