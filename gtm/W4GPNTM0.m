W4GAPNTM ; [ 19.05.24 09:25 ] [ 05.10.21 16:56 ] [ 24.08.21 17:32 ] 
 I $G(JB)="" W "JB NOT DEFINED !" Q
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
 I 'MSDR 
 S TMP=$$^W4MAIN("TMP") K @TMP
 M @TMP=^|$$^W3MAIN|W4GAPNET(MSDR)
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
 ;;S ^AA("W4GAPNTM","GLOB",DT,MSD)=GLOB
 ;;S ^AA("W4GAPNTM","GLOB",DT,MSD,"@GLOB")=$G(@GLOB)
 N A S A=$G(@GLOB)
 N DLM S DLM=","
 N J,SETMKR,QN,SUM
 ;
 S M(12)=1
 S M(18)=3
 S M(10)=5
 ;
 F J=25:1:$L(A,",") D
 .S SETMKR=$P(A,",",J)
 .S MKR=$P(SETMKR,"~")
 .S QN=$P(SETMKR,"~",2)
 .S SUM=$P(SETMKR,"~",3) Q:'MKR  Q:'$D(M(MKR))
 .S @("x"_M(MKR))=QN
 .S @("x"_(M(MKR)+1))=$$RKV(SUM)
 Q
 ;
RKV(VL) 
 Q $$RKV^W4GAPNTD(VL) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
