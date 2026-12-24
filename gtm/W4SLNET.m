W4SLNET ;  [ 29.05.25 16:14 ] [ 30.10.23 09:47 ] [ 29.10.23 10:25 ] 
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 I $G(JB)="" W "JB NOT DEFINED !" Q
 ;
 N W3MSDR,TMP,TMPSN
 ;;S %ARG("MSDR")=10222
 S MSDR=$G(%ARG("MSDR"))
 S W3MSDR="^|$$^W3MAIN|W3MSDR"
 I MSDR="" W "MSDR NOT DEFINED !" Q
 ;
 S GLMSD=$$^W4GL("TMPMSD") K @GLMSD
 N N S N="" F  S N=$O(@W3MSDR@(MSDR,N)) Q:N=""  D
 .S @GLMSD@(N)=$G(^|$$^W3MAIN|W3MSD(N))
 ;
 D ^%W1ARG
 D ^W4IN K %L1PC S SHL=""
 S NP1=0
 ;
 K %L1PC
 S %REPN="W4SLNET"
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("MSDR")=MSDR
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLPRM@("BEGIN")=1
 Q
 ;
 ;
DT ;
 W "DT="_DT_" MEDAT="_MEDAT_" ADDAT="_ADDAT
 I DT<MEDAT S OK=0 Q
 I DT>ADDAT S OK=2 Q
 S DAT=$ZD(DT,"DD.MM.YY")
 D PUT^%W1PRM("PCPDAT",DAT)
 Q
 ;
HZ ;
 S OK=1
 N A S A=$G(@GLOB)
 S SL1=$P(A,"*",3) 
 S x1=$P(A,"*",4)
 F J=2:1:4 X "S x"_J_"=$J($P(A,""*"","_(J+4)_"),1,1)"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
