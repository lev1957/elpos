W4MZBIT ; [ 04.08.26 17:57 ] [ 
 I $G(JB)="" W "JB NOT DEFINED !" Q
 N VRM
 ;
 D ^%W1ARG
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN="W4MZBIT"
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 ;
 S PRTN=$$^%W1JB
 S %REPN("PRTN")=PRTN
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLREP@("MIUN","PROG")="TRH^W4MZBIT"
 D PUT^%W1PRM("HRFREP","w4mzbit.jsp?JB="_JB_"&REPN="_%REPN)
 S @$$^%W1GLPRM@("BEGIN")=1
 Q
 ;
 ;
TRH
 D ^%W1PCVRM K @VRM
 N MEDATH,ADDATH,DT,HZM
 S MEDATH=$$^%L1DC(MEDAT,3)
 S ADDATH=$$^%L1DC(ADDAT,3)
 ;
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 ;
 F DT=MEDATH:1:ADDATH D
 .I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) Q
 .S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..N OK S OK=0,MZB=0
 ..N N S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","MZ",N)) Q:N=""  D:N
 ...I $G(^(N))<0 S OK=1,MZB=MZB-$G(^(N))
 ..Q:'OK
 ..S SHAA=$P($$DATCB^W4HZMST(HZ),"  ",2)
 ..S MAZMIN=$$MAZMIN^W4HZMST(HZ)
 ..S TEL=$$TELB^W4HZMST(HZ)
 ..S @VRM@(DT,HZ)=SHAA_"*"_MAZMIN_"*"_TEL_"*"_MZB
 ;
 S %L1PC("CONTINUE")=""
 Q
 ;
 ;
DT ;
 I DT<$$^%L1DC(MEDAT,3) S OK=0 Q
 I DT>$$^%L1DC(ADDAT,3) S OK=2 Q
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) S OK=0 Q
 S DAT=$ZD(DT,"DD.MM.YY")
 Q
 ;
HZ ; 
 I HZ<MEHZ S OK=0 Q
 I HZ>ADHZ S OK=2 Q
 S x1=$P($G(@GLOB),"*",1)
 S x2=$P($G(@GLOB),"*",2)
 S x3=$P($G(@GLOB),"*",3)
 S x4=$P($G(@GLOB),"*",4)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
