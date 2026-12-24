W4DZIC ; -- DOH LEFI SUGEY TASHLUM ; [ 16.09.26 12:16 ] [ 28.05.26 12:43 ] [ 27.05.26 17:29 ] 
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 M @$$^%W1GLPRM@("REPN")=%ARG("REPN")
 Q
 ;
 ;
TRH I DT<METRH S OK=0 Q
 I DT>ADTRH S OK=2 Q
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) S OK=0 Q
 ;
 S TRH=$$^%L1DC(DT,1)
 Q
 ;
 ;
NOM ;
 I SUGT'="",MESUGT?1U.U,ADSUGT?1U.U,SUGT'=MESUGT,SUGT'=ADSUGT S OK=0 Q
 I MEHZM,HZM<MEHZM S OK=0 Q
 I ADHZM,HZM>ADHZM S OK=0 Q
 N A S A=$G(@GLOB)
 S OKZIC=$P(A,"\")
 I MEOKZIC,OKZIC<MEOKZIC S OK=0 Q
 I ADOKZIC,OKZIC>ADOKZIC S OK=0 Q
 S MNL=$P(A,"\",8)
 I MEMNL,MNL<MEMNL S OK=0 Q
 I ADMNL,MNL>ADMNL S OK=0 Q
 ;;S NAME=$P(A,"\",9)
 S x1=$P(A,"\",3) ; -- NCA
 S x2=$P(A,"\",4) ; -- TRID
 S x3=$P(A,"\",7) ; -- TREFID
 S x4=$ZD($P(A,"\",11),"DD.MM.YY 24:60") ; -- ZMAN ZICUY
 S x5=$P(A,"\",2) ; -- SUM
 S x6=$P(A,"\",10) ; -- SIBA
 ;;S x7=$P(A,"\",5) ; -- ER
 S x7=$P(A,"\",6) ; -- ER1
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
