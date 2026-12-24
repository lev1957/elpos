W4DCB ; [ 09.12.24 09:28 ] [ 08.12.24 16:03 ] [ 21.02.22 06:48 ] 
 N (JB,%ARG,%REM,%REPN) ; ---- LIFNEY QUERY !!
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$D(JB)
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 S %REPN="W4DCB"
 S @$$^%W1GLPRM@("REPN")=%REPN
 Q
 ;
 ;
CB ;
 N DT,TIME,HZ,DT1,DT2
 N DTCB,LKH,LKHNAME,MZ,CH,BN,CA,NIK,PAID
 ;
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 D ^W4CBGET(CB)
 N DTCB S DTCB=$G(W4CB("DT")) I 'DTCB S OK=0 Q
 I DTCB<DT1!(DTCB>DT2) S OK=0 Q
 S DAT=$ZD(DTCB,"DD.MM.YY")
 S LK=$G(W4CB("LKH")) I LK="" S OK=0 Q
 I LK<MELK!(LK>ADLK) S OK=0 Q
 N I F I="LKHNAME","TOT","MZ","CH","BN","CA","NIK","PAID" S @I=$G(W4CB(I))
 S LK1=LKHNAME
 S SUGL1=""
 S SUGL=$$SUGL^W4L(LK)
 I SUGL,SUGL<MESUGL!(SUGL>ADSUGL) S OK=0 Q
 S SUGL1=$$SUGL1^W4L(LK)
 S x1=TOT
 S x2=MZ
 S x3=CH
 S x4=BN
 S x5=CA
 S x6=NIK 
 S x7=TOT-PAID
 Q
 ;
LK1(LK) ; 
 I LK'["." Q $$LKH^W4L(LK)  
 S LK=$P(LK,".",2) 
 I LK=99999 Q "illk tih"
 Q $$^W4NAME(LK) 
 ;
SUGL(LK) ; 
 Q $$SUGL^W4L(LK) 
 ; 
SUGL1(LK) ; 
 Q $$SUGL1^W4L(LK) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
