W4LKTN ;  [ 17.06.24 12:08 ] [ 13.06.23 16:58 ] [ 04.06.23 18:01 ] 
 I $G(JB)="" W "JB NOT DEFINED !" Q
 N MSDR,W3MSDR,TMP,TMPSN
 S MSDR=$G(%ARG("MSDR"))
 S W3MSDR="^|$$^W3MAIN|W3MSDR"
 I MSDR="" W "MSDR NOT DEFINED !" Q
 ;
 D
 .N UCI,MSDF
 .S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 .S UCI=$G(^[$$^W3MAIN]UCI(+MSDF))
 .N N S N=999 F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  D
 ..N NM S NM=$G(^(N)) 
 ..I NM'="",$G(^|$$^W3MAIN|W4LK(N))="" S ^|$$^W3MAIN|W4LK(N)=NM
 ;
 S GLMSD=$$^W4MAIN("TMPMSD") K @GLMSD
 N N S N="" F  S N=$O(@W3MSDR@(MSDR,N)) Q:N=""  D
 .S @GLMSD@(N)=$G(^|$$^W3MAIN|W3MSD(N))
 ;
 D ^%W1ARG
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN="W4LKTN"
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("MSDR")=MSDR
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLPRM@("BEGIN")=1
 Q
 ;
 ;
MSDR ;
 Q
 ;
DT ;
 I DT<METRH S OK=0 Q
 I DT>ADTRH S OK=2 Q
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) S OK=0 Q
 S TRH=$ZD(DT,"DD.MM.YY")
 Q
 ;
MSD ;
 S MSD1=$$MSD^W3R(+MSD)
 ;;S ^AA("W4LKTN-MSD")=MSD
 I MSD<MEMSD S OK=0 Q
 I MSD>ADMSD S OK=2 Q
 Q
 ;
 ;
LKR ;
 I LKR<MELKR S OK=0 Q
 I LKR>ADLKR S OK=2 Q
 ;;S ^AA("W4LKTN-LKR")=LKR
 ;;S ^AA("W4LKTN-LKR",LKR,"MSD")=$G(MSD)
 S LKR1=$$LK1(LKR,$G(MSD))
 Q
 ;
LK ;
 ;;I LK=LKR S LK="",LK1="" Q
 I LK<MELK S OK=0 Q
 I LK>ADLK S OK=2 Q
 ;;S ^AA("W4LKTN-LK")=LK
 S LK1=$$LK1(LK,$G(MSD))
 Q
 ;
 ;
HZ ; 
 I HZ<MEHZ S OK=0 Q
 I HZ>ADHZ S OK=2 Q
 ;;S ^AA("W4LKTN-HZ")=HZ
 S x1=$P($G(@GLOB),"*")
 S x2=$$H2U^%L1FRM($P($G(@GLOB),"*",2))
 S x3=$P($G(@GLOB),"*",3)
 D
 .I x3["-" Q 
 .I $E(x3)="5" S x3="0"_$E(x3,1,2)_"-"_$E(x3,3,20) Q
 .I $E(x3,1,2)="05" S x3=$E(x3,1,3)_"-"_$E(x3,4,20) Q
 Q 
 ;
 ;
LK1(LK,MSD) ;
 N LK1
 D
 .I $G(MSD),$G(^|$$^W3MAIN|W4LK(LK,MSD))'?.P S LK1=$G(^(MSD)) Q
 .S LK1=$G(^|$$^W3MAIN|W4LK(LK))
 Q LK1 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
