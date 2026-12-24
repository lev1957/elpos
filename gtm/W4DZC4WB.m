W4DZC4WB ; -- DOH ZICUIM RESHTI MI ATAR LE KUPA  [ 22.09.26 12:53 ] [ 
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 K %L1PC
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("MSDR")=$G(%ARG("MSDR"))
 ;
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 M @$$^%W1GLPRM@("REPN")=%ARG("REPN")
 M @$$^%W1GLPRM@("VAL","MSDR")=%ARG("MSDR")
 ;
 Q
 ;
 ;
TRH ;
 I DT<METRH S OK=0 Q
 I DT>ADTRH S OK=2 Q
 ;
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) S OK=0 Q
 ;
 S TRH=$$^%L1DC(DT,1)
 Q
 ;
 ;
NOM ;
 I MEMSD,MSD<MEMSD S OK=0 Q
 I ADMSD,MSD>ADMSD S OK=0 Q
 I SUGT'="",MESUGT?1U.U,ADSUGT?1U.U,SUGT'=MESUGT,SUGT'=ADSUGT S OK=0 Q
 I MEHZM,HZM<MEHZM S OK=0 Q
 I ADHZM,HZM>ADHZM S OK=0 Q
 N A S A=$G(@GLOB)
 S OKZIC=$P(A,"\")
 I MEOKZIC,OKZIC<MEOKZIC S OK=0 Q
 I ADOKZIC,OKZIC>ADOKZIC S OK=0 Q
 ;;S NAME=$P(A,"\",9)
 S x1=$P(A,"\",6) ; -- HZMBIT
 S x2=$P(A,"\",3) ; -- TRID
 S x3=$P(A,"\",2) ; -- SUM
 S x4=$P(A,"\",5) ; -- ER1
 Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
