%W3DEB(%W3PROG,%W3PRM) ; [ 14.03.16 15:25 ] [ 11.02.15 18:29 ] [ 15.07.14 12:45 ] 
 G PUT1
PUT(%W3PROG,%W3PRM)
PUT1 I $G(%W3PROG)="" Q
 N $ZT S $ZT="ZG "_$ZL_":END"
 ;
 S JB=+$G(JB)
 I $G(@$$^W3GL("NODEBA")) Q
 ;
 N %IND
 I $D(@$$^W3GL("DEBAJ")) D
 .S %IND=$O(^[$$^W3MAIN]TMPAJ(+$H,JB,99999999),-1)+1
 .N %NMB S %NMB=$$GETP^%W1PRM("NMB")
 .S ^[$$^W3MAIN]TMPAJ(+$H,JB,%IND,%W3PROG)=%NMB_"\"_$P($H,",",2)_"\"_$J
 .S ^[$$^W3MAIN]TMPPOSJB(+$H,$J,"PROG")=%W3PROG_"\"_JB_"\"_$P($H,",",2)
 ;
 I '$D(@$$^W3GL("DEBA")) Q
 ;
 N %W3GL S %W3GL=$$GLDEB
 S @%W3GL=$ZD($H,"DD.MM.YY  24:60")_"\"_$J
 S %W3PRM=$TR(%W3PRM," ","")
 ;
 N %W3I F %W3I=1:1:$L(%W3PRM,"&") D
 .N %W3ITEM S %W3ITEM=$P(%W3PRM,"&",%W3I)
 .N %W3NM,%W3VL S %W3NM=$P(%W3ITEM,"="),%W3VL=$P(%W3ITEM,"=",2)
 .;;I %W3NM'?1A.AN Q
 .S %W3NM=$E(%W3NM,1,240)
 .I %W3NM=""!(%W3PROG="") Q
 .I $E(%W3VL)="[" M @%W3GL@(%W3PROG,%W3NM)=@$E(%W3VL,2,200) Q
 .I $E(%W3VL)="^" M @%W3GL@(%W3PROG,%W3NM)=@%W3VL Q
 .S @%W3GL@(%W3PROG,%W3NM)=$E($G(@%W3VL,"<UNDEF>"),1,400)
 ;
END Q
 ;
KILL(%W3PROG) ;
 N %W3GL S %W3GL=$$GLDEB
 I %W3PROG="*" K @%W3GL Q
 K @%W3GL@(%W3PROG)
 Q
 ;
GLDEB(STAM) ;
 ;;Q "^[$$^W3MAIN]A(+$G(JB))"
 N %IND S %IND=$O(^[$$^W3MAIN]A(+$H,+$G(JB),9999999),-1)+1
 Q "^[$$^W3MAIN]A(+$H,+$G(JB),"_%IND_")"
 ;
ASC(TXT) ;
 N OU S OU=""
 U 0 N I F I=1:1:$L(TXT) S OU=OU_$A(TXT,I)_" "
 Q OU
 
