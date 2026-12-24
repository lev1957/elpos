W4DKC(MEDAT,ADDAT) ; DOCH HAZMANOT;   [ 23.04.25 14:13 ] [ 21.02.22 07:36 ] [ 03.09.20 07:40 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT,%REPN)
 D ^W4IN,^%W1PCVRM K @VRM
 S D1=$$^%L1DC(MEDAT,3),D2=$$^%L1DC(ADDAT,3)
 ;
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 ;
 F DT=D1:1:D2 D
 .I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) Q
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"CB","CH")) D
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","CH",N)) Q:N=""  D
 ...N A S A=$G(^(N))
 ...I '$$KC^W4KC(A) Q
 ...D ^W4GTVCH(A,"CH")
 ...S SH=$O(@VRM@(DT,HZ,999),-1)+1
 ...S @VRM@(DT,HZ,SH)=$ZD(TIME,"DD.MM.YY 24:60")_"*"_$J(CHS,2,2) 
 ;
 S %REPN="W4DKC"
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("METRH")=D1,%REPN("ADTRH")=D2
 S %REPN("METRH","VIEW")=1,%REPN("ADTRH","VIEW")=1
 S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 ;
 D PUT^%W1PRM("HRFREP","w4dkc.jsp?JB="_JB)
END Q
 ;
HZ ;
 S x1=$P($G(@GLOB),"*")
 S x2=$J($P($G(@GLOB),"*",2),2,2)
 Q
 
 
 
 
 
 
 
 
 
 
