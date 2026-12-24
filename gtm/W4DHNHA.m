W4DHNHA ; [ 12.11.15 12:27 ] [ 15.05.15 11:55 ] [ 14.05.15 14:09 ]
 N (JB,%ARG,%REM) ; ---- LIFNEY QUERY !!
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^W4IN K %L1PC S SHL=""
 ;
 D SETGL^W4SPIDK
 ;
 K %L1PC
 S %REPN="W4DHNA"
 S %REPN("HZSCR")=HZSCR
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLREP@("MIUN","PROG")="TRH^W4DHNHA"
 D PUT^%W1PRM("HRFREP","w4reports.jsp?JB="_JB_"&FIRST=1")
 ;
 Q
 ;
 ;
TRH ;
 D TRH^W4DPHNH
 ;
 N VRM1,VH1 S VRM1=$$^W4MAIN("VRM1")
 K @VRM1
 ;
 N DT,WHO,HZM,VH,NST,SIBA,SIBA1,VH1,ST,SUM,IND
 ;
 S DT="" F  S DT=$O(@VRM@(DT)) Q:DT=""  D
 .S WHO="" F  S WHO=$O(@VRM@(DT,WHO)) Q:WHO=""  D
 ..S HZM="" F  S HZM=$O(@VRM@(DT,WHO,HZM)) Q:HZM=""  D
 ...S VH="" F  S VH=$O(@VRM@(DT,WHO,HZM,VH)) Q:VH=""  D
 ....S NST="" F  S NST=$O(@VRM@(DT,WHO,HZM,VH,NST)) Q:NST=""  D
 .....S SIBA="" F  S SIBA=$O(@VRM@(DT,WHO,HZM,VH,NST,SIBA)) Q:SIBA=""  D
 ......S SIBA1="" F  S SIBA1=$O(@VRM@(DT,WHO,HZM,VH,NST,SIBA,SIBA1)) Q:SIBA1=""  D
 .......S SUM=$P($G(^(SIBA1)),"*",3)
 .......S ST=$G(@VRM1@(DT,SIBA,SIBA1,HZM))
 .......S IND=$S(VH>4:1,1:2)
 .......S $P(ST,"*",IND)=$P(ST,"*",IND)+SUM
 .......I '$P(ST,"*"),'$P(ST,"*",2) K @VRM1@(DT,SIBA,SIBA1,HZM),ST Q
 .......S @VRM1@(DT,SIBA,SIBA1,HZM)=ST
 ;
 K @VRM
 Q
 ;
 ;
PRI N I F I="DT","SIBA","SIBA1","HZM" D
 .I $G(@I)="" S @I=" - "
 .I $G(@I)["*" S @I=$TR(@I,"*","X")
 Q
 ;
SUGH ;
 Q
 ;
HZM ;
 S x1=$P($G(@GLOB),"*")
 S x2=$P($G(@GLOB),"*",2)
 S x3=x1+x2
 Q
 ;
FNDSIB(SIBA1) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("P1SHNH")@(N)) Q:N=""  D  Q:OK
 .I $$SPA^%L1FRM($G(^(N)))=$$SPA^%L1FRM(SIBA1) S OK=N
 Q OK
 ;
HNHSHAA(A) ;
 I $P(A,"\",8)["dry itl dgpd" Q 1
 Q 0
