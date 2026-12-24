W4LEVD ; [ 06.10.26 09:32 ] [ 17.02.26 13:24 ] [ 03.06.25 12:33 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 S DT1=$$^%L1DC(%ARG("MEDAT"),3)
 S DT2=$$^%L1DC(%ARG("ADDAT"),3)
 D PREP(DT1,DT2)
 D SETPRM
 Q
 ;
 ;
PREP(DT1,DT2,PR) ;
 ;
 S PRTN=$$^%W1JB
 K ^|$$^W3MAIN|TEMP(PRTN) S L="",DT3I=""
 I $G(PR) K ^|$$^W3MAIN|TEMP1(PRTN)
 N SUGOV
 S STRING="" F  S STRING=$O(@$$^W4GL("FILE")@(STRING)) Q:STRING=""  I $E(STRING,1,2)'=99 D
 .S I=0,L="",A=""
 .S SUGOV=$$SUG^W4LEVSUG(STRING)
 .N OV S OV=+STRING
 .S DAT="" F  S DAT=$O(@$$^W4GL("FILE")@(STRING,DAT)) Q:DAT=""  S DT3=$$^%L1DC($$^%L1DC(DAT,1),3) I DT3'<DT1,DT3'>(DT2+1) D  Q:ENDD
 ..I DT3<DT1!(DT3>(DT2+1)) Q
 ..S TM="",ENDD=0 F  S TM=$O(@$$^W4GL("FILE")@(STRING,DAT,TM)) Q:TM=""  D  S L=$G(@$$^W4GL("FILE")@(STRING,DAT,TM)) Q:ENDD
 ...S TMV=$G(^(TM))
 ...I TMV="I",DT3>DT2,$$T^%L1TIME(TM)>($$SHAAZ^W4PRM-1) S ENDD=1 Q
 ...I TMV="I",DT3<DT1 Q
 ...
 ...I TMV="I" D  S DT3I=DT3 Q
 ....S I=I+1,A=""
 ....S $P(A,"*",1)=$$^%L1DC(DAT,1)
 ....S $P(A,"*",2)=$$^%L1DC($$^%L1DC($$^%L1DC(DAT,1),3),9)
 ....S $P(A,"*",3)=$$T^%L1TIME(TM)
 ....S ^|$$^W3MAIN|TEMP(PRTN,+SUGOV,OV,I)=A
 ....I $G(PR) S ^|$$^W3MAIN|TEMP1(DT3,PRTN,+SUGOV,OV,I)=A
 ....;;I $G(PR) S ^|$$^W3MAIN|TEMP1(DT3,PRTN,+SUGOV,OV)=$$^W4NAME(OV)_"\"_$$GET1^W4LEVPR(OV,"TZ")
 ...
 ...I TMV="O" D
 ....I DT3>(DT2+1),L="O"!($P(A,"*",2)="") Q  ; -- DT3 - CURRENT DATE, DT2 - LAST DATE
 ....I DT3>(DT3I+1) Q
 ....I DT3=DT1,$P(A,"*"),$$^%L1DC($P(A,"*",1),3)<DT1,TM<($$ZSHAA*3600) Q
 ....I L="O"!($P(A,"*",2)="") S I=I+1 ; -- WAS L'="I" -- 04/09/18
 ....S A=$G(^|$$^W3MAIN|TEMP(PRTN,+SUGOV,OV,I)) Q:A=""
 ....S $P(A,"*",4)=$$^%L1DC(DAT,1)
 ....S $P(A,"*",5)=$$^%L1DC($$^%L1DC($$^%L1DC(DAT,1),3),9)
 ....S $P(A,"*",6)=$$T^%L1TIME(TM)
 ....S ^|$$^W3MAIN|TEMP(PRTN,+SUGOV,OV,I)=A
 ....S ^|$$^W3MAIN|TEMP(PRTN,+SUGOV,OV)=$$^W4NAME(OV)_"\"_$$GET1^W4LEVPR(OV,"TEL")
 ....I $G(@$$^W4GL("FILE")@(STRING,DAT,TM,"SGOVD")) D
 .....S ^|$$^W3MAIN|TEMP(PRTN,+SUGOV,+STRING,I,"SGOVD")=@$$^W4GL("FILE")@(STRING,DAT,TM,"SGOVD")
 ....I $G(PR) M ^|$$^W3MAIN|TEMP1(DT3,PRTN,+SUGOV,+STRING,I)=^|$$^W3MAIN|TEMP(PRTN,+SUGOV,+STRING,I)
 Q
 ;
KV ;
 I $G(MESUG)!$G(ADSUG),KV<$G(MESUG)!(KV>$G(ADSUG)) S OK=0
 Q
 ;
OV ;
 S OV=$$DOP^W4NAME(STRING)
 I $G(MEOV),OV<$G(MEOV) S OK=0 Q
 I $G(ADOV),OV>$G(ADOV) S OK=0 Q
 S SUGOV=$$SUG^W4LEVSUG(STRING)
 I $G(MESUG)!$G(ADSUG),SUGOV<$G(MESUG)!(SUGOV>$G(ADSUG)) S OK=0 Q
 Q
 ;
TM ;
 N I
 F I=1:1:7 S @("x"_I)=$P($G(@GLOB),"*",I)
 S x61=x6
 I $$^%L1DC(x4,3)=($$^%L1DC(x1,3)+1) D
 .S x61=x6+24_":"_$P(x6,":",2)
 ;
 S x7=$J(x61*60+$P(x61,":",2)-(x3*60+$P(x3,":",2))/60,2,2)
 I x3=""!(x6="") S x7=""
 I x7'<24 S x7="?"
 Q
 ;
ZSHAA(STAM) ;
 Q 6
 ;
INIT ;
 D ^W3CSS,INIT^%W1PC
 I $L($G(%ARG("REPN"))) D PUT^%W1PRM("REPN",%ARG("REPN"))
 I $L($G(%ARG("REPNAME"))) D PUT^%W1PRM("REPNAME",%ARG("REPNAME"))
 S %REPN=$$REPN
 S %REPNAME=$$REPNAME
 D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 D KILL^%W1PRM("DECHOUR")
 Q 
 ;
REPN(STAM) ;
 Q $$REPN^W4REP
 ;
REPNAME(STAM) ; 
 Q $$REPNAME^W4REP
 ;
 ;
SETPRM ; 
 K %L1PC
 S %REPN=$$REPN
 S %REPN("MEDAT")=%ARG("MEDAT"),%REPN("ADDAT")=%ARG("ADDAT")
 S %REPN("MEDAT","VIEW")="",%REPN("ADDAT","VIEW")=""
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 S @$$^%W1GLPRM@("BEGIN")=1
 M @$$^%W1GLPRM@("REPN")=%REPN
 ;
 D PUT^%W1PRM("HRFREP","w4levd.jsp?JB="_JB_"&REPN="_%REPN_"&REPNAME="_$$REPNAME_"&FIRST=1")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
