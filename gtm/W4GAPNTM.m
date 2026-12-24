W4GAPNTM ; [ 26.03.26 12:27 ] [ 19.05.24 11:01 ] [ 05.10.21 16:56 ] 
 I $G(JB)="" W "JB NOT DEFINED !" Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N MSDR,W3MSDR,TMP,TMPSN
 K %L1PC
 D ^%W1ARG
 I $G(MSDR)="" W "MSDR NOT DEFINED !" Q
 S W3MSDR="^|$$^W3MAIN|W3MSDR"
 ;
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 S %REPN="W4GAPNTM"
 S %REPN("PRTN")=$$^%W1JB
 ;
 S TMPSN="^|$$^W3MAIN|TMPSN" K @TMPSN
 N N S N="" F  S N=$O(@W3MSDR@(MSDR,N)) Q:N=""  D
 .S @TMPSN@(N)=$$MSD^W3R(N)
 ;
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 M @$$^%W1GLPRM@("REPN")=%REPN
 ;
 S MSDR=+$G(MSDR)
 S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 N MEDT,ADDT
 S MEDT=$O(^|$$^W3MAIN|W4GAPNET(MSDR,""))
 S ADDT=+$H
 ;
 N DT F DT=MEDT:1:ADDT D
 .N MSD S MSD="" F  S MSD=$O(^|$$^W3MAIN|W4GAPNET(MSDR,DT,MSD)) Q:MSD=""  D
 ..S A=$G(^(MSD))
 ..N J,B,MKR,QN,SUM
 ..F J=31:1:$L(A,",") D
 ...S B=$P(A,",",J)
 ...S MKR=$P(B,"~") Q:'MKR
 ...S QN=$P(B,"~",2)
 ...S SUM=$P(B,"~",3)
 ...S @TMP@(DT,MSD,MKR)=QN_"*"_SUM
 Q
 ;
 ;
DAT ;
 S DAT=$ZD(DT,"DD.MM.YY")
 I DT<$G(MEDAT) S OK=0 Q
 I DT>$G(ADDAT) S OK=2 Q
 Q
 ;
MSD ;
 N MSD1 S MSD1=$G(^|$$^W3MAIN|W3MSD(MSD))
 Q
 ;
MKR ;
 S MKR1=$G(^|$$^W3MAIN|W3MKR(MKR))
 S x1=$P($G(@GLOB),"*")
 S x2=$P($G(@GLOB),"*",2)
 Q 
 ;
RKV(VL) 
 Q $$RKV^W4GAPNTD(VL) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
