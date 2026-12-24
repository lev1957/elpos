W4NETZIC ; -- DOH ZICUIM MI ATAR [ 23.09.26 08:58 ] [ 12.07.26 16:57 ] [ 28.05.26 12:11 ] 
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 I $G(JB)="" W "JB NOT DEFINED !" Q
 N MSDR,W3MSDR,TMP,TMPSN
 S MSDR=$G(%ARG("MSDR"))
 S W3MSDR="^|$$^W3MAIN|W3MSDR"
 I MSDR="" W "MSDR NOT DEFINED !" Q
 N TMPPR S TMPPR=$$^W4MAIN("TMPPR") K @TMPPR
 K %L1PC
 D ^%W1ARG
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 S %REPN="W4NETZIC"
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("MSDR")=MSDR
 S TMPSN="^|$$^W3MAIN|TMPSN" K @TMPSN
 ;
 S N="" F  S N=$O(@W3MSDR@(MSDR,N)) Q:N=""  D
 .S @TMPSN@(N)=$$MSD^W3R(N)
 ;
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLPRM@("VAL","MSDR")=MSDR
 ;
 S MSDR=+$G(MSDR)
 ;;S TMP=$$^W4MAIN("TMP") K @TMP
 ;;M @TMP=^|$$^W3MAIN|W4NETZIC(MSDR)
 Q
 ;
 ;
TRH ;
 ;;U 0 W "DT="_DT,! ; ***
 I DT<METRH!(DT>ADTRH) S OK=0 Q
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) S OK=0 Q
 ;
 S TRH=$$^%L1DC(DT,1)
 Q
 ;
 ;
MSD ;
 I MSD<MEMSD S OK=0 Q
 I MSD>ADMSD S OK=0 Q
 S MSD1=$$^W3R(MSD)
 Q
 ;
SUGT ;
 S SUGT1=""
 I SUGT="V" S SUGT1="i`xy` qihxk"
 I SUGT="MZ" S SUGT1="onefn"
 Q
 ;
 ;
NOM ;
 ;;U 0 W "GLOB="_GLOB_" HZM="_$G(HZM)_" SUGT="_$G(SUGT),! ; ***
 I MEHZM,HZM<MEHZM S OK=0 Q
 I ADHZM,HZM>ADHZM S OK=0 Q
 I SUGT'="",MESUGT?1U.U,ADSUGT?1U.U,SUGT'=MESUGT,SUGT'=ADSUGT S OK=0 Q
 N A S A=$G(@GLOB)
 S OKZIC=$P(A,"\")
 ;;U 0 W "OK="_OK_" A="_A,! ; ***
 I MEOKZIC,OKZIC<MEOKZIC Q
 I ADOKZIC,OKZIC>ADOKZIC Q
 D OKZIC
 S NAME=$P(A,"\",9)
 ;
 S x1=$P(A,"\",3) ; -- NCA
 S x2=$P(A,"\",4) ; -- TRID
 S x3=$P(A,"\",7) ; -- TREFID
 S x4=$ZD($P(A,"\",11),"DD.MM.YY 24:60") ; -- ZMAN ZICUY
 S x5=$P(A,"\",2) ; -- SUM
 S x6=$P(A,"\",10) ; -- SIBA
 S x7=NAME
 S x8=$P(A,"\",6) ; -- ER1
 Q
 ;
 ; 
OKZIC ;
 S OKZIC1=""
 I OKZIC=0 S OKZIC1="NOK"
 E  S OKZIC1="OK" 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
