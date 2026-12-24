W4GAPNTD ; [ 31.08.26 09:03 ] [ 02.08.26 15:19 ] [ 27.07.26 08:03 ] 
 I $G(JB)="" W "JB NOT DEFINED !" Q
 K @$$^W4MAIN("TMPPROT")
 N MSDR,W3MSDR,TMP,TMPSN
 S MSDR=$G(%ARG("MSDR"))
 S W3MSDR="^|$$^W3MAIN|W3MSDR"
 I MSDR="" W "MSDR NOT DEFINED !" Q
 N TMPPROT S TMPPROT=$$^W4MAIN("TMPPROT") K @TMPPROT
 K %L1PC
 D ^%W1ARG
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 S %REPN="W4GAPNTD"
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
 ;
 S MSDR=+$G(MSDR)
 Q
 ;
 ;
DAT ;
 S DAT=$ZD(DT,"DD.MM.YY")
 I DT<$G(MEDAT) S OK=0 Q
 I DT>$G(ADDAT) S OK=2 Q
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) S OK=0 Q
 ;
 N MSD S MSD="" F  S MSD=$O(^|$$^W3MAIN|W3MSDR(MSDR,MSD)) Q:MSD=""  I $G(^(MSD)),'$D(^|$$^W3MAIN|W4GAPNET(MSDR,DT,MSD)) D
 .I MSDR=10222,MSD=10299 Q
 .N SH S SH=$O(@$$^W4MAIN("TMPPROT")@(99999),-1)+1
 .S @$$^W4MAIN("TMPPROT")@(SH)="[ "_$$HBR^%L1FRM($$MSD^W3R(MSD),20)_" ] ! mipezp oi` - "_$ZD(DT,"DD.MM.YY")_" jix`z "_MSD_" dcrqn"
 D PUT^%W1PRM("PCPDAT",DAT)
 ;
 Q
 ;
 ;
MSD ;
 I $G(MSD),'$D(^|$$^W3MAIN|W3MSDR(MSDR,MSD)) S OK=0 Q
 I MSDR=10222,MSD=10299 S OK=0 Q
 ;
 N GAPNET S GAPNET=$$GAPNET^W4MNYALL(DT,MSD)
 N MNYALL S MNYALL=$G(^|$$^W3MAIN|W4MNYALL(DT,MSD))
 N PD1 S PD1=$P(MNYALL,"\")
 N CR1 S CR1=$P(MNYALL,"\",2)
 N TOT S TOT=PD1+CR1
 ;
 N MSD1 S MSD1=$G(^|$$^W3MAIN|W3MSD(MSD))
 ;;S ^AA("W4GAPNTD","GLOB",DT,MSD)=GLOB
 ;;S ^AA("W4GAPNTD","GLOB",DT,MSD,"@GLOB")=$G(@GLOB)
 N A,DLM S A=$G(@GLOB)
 S DLM=","
 S x1=$$RKV($P(A,DLM,18)) ; -- BRUTTO
 S x2=$$RKV($P(A,DLM,4))  ; -- MHIROT
 S x3=$$RKV($P(A,DLM,5))  ; -- WEB SUM
 S x4=$$RKV($P(A,DLM,7)-$P(A,DLM,20));--  DLV SUM
 S x5=$$RKV($P(A,DLM,8))  ; -- REST SUM
 S x6=$$RKV($P(A,DLM,20)) ; -- TAW SUM
 S x7=$P(A,DLM,11) ; -- ORDQ
 S x8=$P(A,DLM,13); -- WEBQ
 S x9=$P(A,DLM,12)-$P(A,DLM,22) ; -- DLVQ 
 ;;S x10=$P(A,DLM,27) ; -- FICTIV 
 S x10=$P(A,DLM,15) ; -- RESTQ
 S x11=$P(A,DLM,22) ; -- TAWQ
 S x12=$$RKV($P(A,DLM,10)) ; -- BIT
 S x13=$$RKV($P(A,DLM,19)) ; -- HNH
 S x14=$$RKV($P(A,DLM,25)) ; -- ZIC
 S x15=$$RKV($P(A,DLM,26)) ; -- TIP
 N OKX S OKX=0
 N J F J=1:1:15 I $G(@("x"_J)) S OKX=1
 I 'OKX D
 .N SH S SH=$O(@$$^W4MAIN("TMPPROT")@(99999),-1)+1
 .S @$$^W4MAIN("TMPPROT")@(SH)="[ "_$$HBR^%L1FRM($$MSD^W3R(MSD),20)_" ] ! mipezp oi` - "_$ZD(DT,"DD.MM.YY")_" jix`z "_MSD_" dcrqn"
 Q
 ;
RKV(VL) ;
 Q VL  ; --- 04/10/22
 ;
 N DT S DT=$G(@$$^%W1GLPRM@("VAL","MEDAT"))
 I DT,$$LMAM D
 .N MAM S MAM=$$MAMD^W4L(DT)
 .S VL=VL*100/(100+MAM)
 Q VL
 ;
LMAM(STAM)  
 Q $$GETP^%W1PRM("PCLMAM")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
