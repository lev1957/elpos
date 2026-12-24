W4DPHNH ; [ 12.01.25 08:00 ] [ 20.02.22 10:42 ] [ 26.10.21 12:56 ] 
 N (JB,%ARG,%REM) ; ---- LIFNEY QUERY !!
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^W4IN K %L1PC S SHL=""
 ;
 D SETGL^W4SPIDK
 ;
 K %L1PC
 S %REPN="W4DHNH"
 S %REPN("HZSCR")=HZSCR
 S %REPN("TRH","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLREP@("MIUN","PROG")="TRH^W4DPHNH"
 D PUT^%W1PRM("HRFREP","w4reports.jsp?JB="_JB_"&FIRST=1")
 ;
 ;D ^%W1ARG
 ;D TRH
 Q
 ;
TRH
 D ^%W1PCVRM K @VRM
 S MEDATH=$$^%L1DC(METRH,3)
 S ADDATH=$$^%L1DC(ADTRH,3)
 S:'$G(MESIBA) MESIBA=0 S:'$G(ADSIBA) ADSIBA=99999
 ;
 N DT,HZM,N,A,WHO,SIBA,SIBA1,SUMHN,TOTHN,VH,AH,AHNHP
 ;
 N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
 F DT=MEDATH:1:ADDATH S HZM=$G(MEHZM)-1 S:HZM<0 HZM="" D
 .I REPDAYS,'$E(REPDAYS,$$^%L1DC(DT,8)) Q
 .F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  Q:$G(ADHZM)&(HZM>$G(ADHZM))  I $D(@$$^W4ORD@(HZM)) D
 ..Q:$$^W4HZMH(HZM)
 ..Q:$$I^W4PIZUL(HZM)
 ..I $D(@$$^W4ORD@(HZM,"CB","HNH1")) D
 ...S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","HNH1",N)) Q:N=""  D  ; NIS DISC
 ....S A=$G(^(N)) Q:A=""
 ....S TOTHN=$$TOTHN^W4HZMST(HZM)
 ....S WHO=$P(A,"*",3)
 ....S VH=1
 ....I WHO["MVC1-" S WHO=$P($P(WHO,"-",1,2),"MVC",2)_"rvan",VH=9
 ....I WHO="" S WHO="00000"
 ....S SUMHN=$P(A,"*",1)
 ....S SIBA1=$P(A,"*",5)
 ....S SIBA=$P(A,"*",6)
 ....I 'SIBA S SIBA=$$FNDSIB(SIBA1)
 ....I SIBA="" S SIBA=0
 ....I SIBA1="" S SIBA1=" "
 ....I 'SUMHN Q
 ....S @VRM@(DT,WHO,HZM,VH,"H"_N,SIBA,SIBA1)=$J(TOTHN,2,2)_"*0*"_$J(SUMHN,2,2)
 ..
 ..I $D(@$$^W4ORD@(HZM,"CB","ASR")) D  ; -- CUST DISC
 ...S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","ASR",N)) Q:N=""  D
 ....S A=$G(^(N)) Q:A=""
 ....S TOTHN=$P(A,"*",4)
 ....S WHO=$$MKBL^W4HZMST(HZM)
 ....I WHO="" S WHO="00000"
 ....S AH=$P(A,"*",2)
 ....S SUMHN=$P(A,"*",3)
 ....S SIBA1="gewll dgpd"
 ....S SIBA=$$FNDSIB(SIBA1)
 ....I SIBA="" S SIBA=0
 ....I SIBA1="" S SIBA1=" "
 ....I 'AH,'SUMHN Q
 ....S @VRM@(DT,WHO,HZM,3,"L"_N,SIBA,SIBA1)=$J(TOTHN+SUMHN,2,2)_"*"_AH_"*"_$J(SUMHN,2,2)
 ..
 ..S HNH2=$$HNH2^W4HZMST(HZM) ;  -- AROUND
 ..I HNH2 D
 ...S TOTHN=$$TSHL^W4HZMST(HZM)
 ...S WHO=$$MKBL^W4HZMST(HZM)
 ...I WHO="" S WHO="00000"
 ...S SUMHN=HNH2
 ...S SIBA1="oeayg lebir"
 ...S SIBA=0
 ...I 'HNH2 Q
 ...S @VRM@(DT,WHO,HZM,4,0,SIBA,SIBA1)=$J(TOTHN,2,2)_"*0*"_$J(HNH2,2,2)
 ..;
 ..N HNHAH S HNHAH=$$HNHAH^W4HZMST(HZM)
 ..I HNHAH,'($D(@$$^W4ORD@(HZM,"HNH"))#2) D
 ...S SIBA=0,SIBA1="reci `l"
 ...I +HNHAH=100 D
 ....S SIBA1="OTH"
 ....N N S N=""  F  S N=$O(@$$^W4GL("P1SHNH")@(N)) Q:N=""  D
 .....I $TR($G(^(N)),".","")["OTH" S SIBA=N
 ...S @$$^W4ORD@(HZM,"HNH")=HNHAH_"*"_$$LASTMLZ^W4HZMST(HZM)_"*"_SIBA_"*"_SIBA1
 ..
 ..I $D(@$$^W4ORD@(HZM,"HNH"))#2 D  ;--- % DISC
 ...S A=$G(^("HNH")) Q:A=""
 ...S A=$G(^("HNH")),TOTHN=$$TOTHN^W4HZMST(HZM) Q:'TOTHN
 ...S WHO=$P(A,"*",2) S:WHO="" WHO="00000"
 ...S SIBA=+$P(A,"*",3)
 ...S SIBA1=$P(A,"*",4)
 ...I SIBA1="" S SIBA1=" "
 ...I 'A Q
 ...S @VRM@(DT,WHO,HZM,2,0,SIBA,SIBA1)=$J(TOTHN,2,2)_"*"_+A_"*"_$J(TOTHN*A*.01,2,2)
 ..
 ..N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  S A=$G(^(I)) I $$ISHNHP^W4HZMST($P(A,"\")) D
 ...S WHO=$$WHOHNH^W4HZMST(HZM,I)
 ...I WHO?.P S WHO=$$MKBL^W4HZMST(HZM) S:WHO="" WHO="00000"
 ...S SIBA=+$$SIBHNH^W4HZMST(HZM,I)
 ...S SIBA1=$$SIBHNH1^W4HZMST(HZM,I)
 ...I SIBA1="" S SIBA1=$TR($$SPA^%L1FRM($P(A,"\",8)),">","")
 ...I SIBA1="" S SIBA1=" "
 ...S NST=I
 ...I $G(@$$^W4ORD@(HZM,I,"O2T")) S NST=^("O2T")
 ...S AHNHP=-A Q:'AHNHP&'$$SUM^W4HZMST(HZM,I)
 ...S VH=5
 ...I +AHNHP=100 S VH=6
 ...I $$HNHSHAA(A) S VH=7
 ...S @VRM@(DT,WHO,HZM,VH,NST,SIBA,SIBA1)=$$SUM^W4HZMST(HZM,I-1)_"*"_AHNHP_"*"_-$$SUM^W4HZMST(HZM,I)
 ;
 S %L1PC("CONTINUE")=""
 Q
 ;
 ;
PRI N I F I="DT","WHO","SIBA","SIBA1","HZM","NST" D
 .I $G(@I)="" S @I=" - "
 .I $G(@I)["*" S @I=$TR(@I,"*","X")
 Q
 ;
NAME(WHO) ;
 N MVC
 I WHO?1N.N Q $$^W4NAME(WHO)
 I $E(WHO,1,2)="1-" S MVC=+$P(WHO,"-",2) I MVC Q $G(@$$^W4GL("W4MVC1")@(MVC))
 Q ""
 ;
SUGH ;
 Q
 ;
ST ;
 S x1=$P($G(@GLOB),"*")
 S x2=$P($G(@GLOB),"*",2)
 S x3=$P($G(@GLOB),"*",3)
 I $G(SUGH)>4 S x4=x3
 E  S x5=x3
 Q
 ;
FNDSIB(SIBA1) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("P1SHNH")@(N)) Q:N=""  D  Q:OK
 .I $$SPA^%L1FRM($G(^(N)))=$$SPA^%L1FRM(SIBA1) S OK=N
 Q OK
 ;
HNHSHAA(A) ;
 I $P(A,"\",8)["dry itl dgpd" Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
