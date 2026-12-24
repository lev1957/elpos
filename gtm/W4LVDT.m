W4LVDT ; [ 06.10.26 09:36 ] [ 02.05.19 19:15 ] [ 13.03.18 09:16 ] 
 N (JB,%ARG,%REM)
 Q:'$G(JB)
 S DT1=$$^%L1DC(%ARG("MEDAT"),3)
 S DT2=$$^%L1DC(%ARG("ADDAT"),3)
 D ^%W1ARG
 ;
 S PRTN=$$^%W1JB
 K ^TEMP(PRTN) S L="",DT3I=""
 N SUGOV
 S STRING="" F  S STRING=$O(@$$^W4GL("FILE")@(STRING)) Q:STRING=""  I $E(STRING,1,2)'=99 D
 .S I=0,L=""
 .
 .S DAT="" F  S DAT=$O(@$$^W4GL("FILE")@(STRING,DAT)) Q:DAT=""  S DT3=$$^%L1DC($$^%L1DC(DAT,1),3) I DT3'<DT1,DT3'>(DT2+1) D  Q:ENDD
 ..I DT3<DT1!(DT3>(DT2+1)) Q
 ..S TM="",ENDD=0 F  S TM=$O(@$$^W4GL("FILE")@(STRING,DAT,TM)) Q:TM=""  D  S L=$G(@$$^W4GL("FILE")@(STRING,DAT,TM)) Q:ENDD
 ...S TMV=$G(^(TM))
 ...I TMV="I",DT3>DT2,$$T^%L1TIME(TM)>($$SHAAZ^W4PRM-1) S ENDD=1 Q
 ...I TMV="I",DT3<DT1!(DT3>DT2) Q
 ...
 ...I TMV="I" D  S DT3I=DT3 Q
 ....S I=I+1,A=""
 ....S $P(A,"*",1)=$$^%L1DC(DT3,9)
 ....S $P(A,"*",2)=$$T^%L1TIME(TM)
 ....S ^TEMP(PRTN,DT3,+STRING,I)=A
 ...
 ...I TMV="O" D
 ....I DT3>DT2,L'="I" Q
 ....I '$G(DT3I) S DT3I=DT3
 ....I DT3>(DT3I+1) Q
 ....I DT3=DT1,TM<($$ZSHAA*3600) Q
 ....I DT3>DT2,L'="I" Q
 ....I L'="I" S I=I+1
 ....S A=$G(^TEMP(PRTN,DT3I,+STRING,I))
 ....S $P(A,"*",3)=$$^%L1DC(DT3,1)
 ....S $P(A,"*",4)=$$^%L1DC(DT3,9)
 ....S $P(A,"*",5)=$$T^%L1TIME(TM)
 ....D
 .....N (STRING,DT3I,JB,%ARG,STSH)
 .....S DAT=$ZD(DT3I,"YYMMDD"),STSH=0,FLSLR=1
 .....S COMPUT="" D TV^W4LEVTYP(STRING,DAT,DAT)
 .....;
 .....S STSH=+SUMKSF
 ....S $P(A,"*",7)=STSH
 ....S ^TEMP(PRTN,DT3I,+STRING,I)=A
 ;
 D SETPRM^W4LEVD
 Q
 ;
DT ;
 S DAT=$ZD(DT,"DD.MM.YY")
 Q
 ;
OV ;
 S OV=$$DOP^W4NAME(STRING)
 I $G(MEOV),OV<$G(MEOV) S OK=0 Q
 I $G(ADOV),OV>$G(ADOV) S OK=0 Q
 Q
 ;
TM ;
 N I,x51
 F I=1:1:6 S @("x"_I)=$P($G(@GLOB),"*",I)
 S x51=x5
 I $$^%L1DC(x3,3)=($$^%L1DC(DAT,3)+1) D
 .S x51=x5+24_":"_$P(x5,":",2)
 ;
 S x6=$J(x51*60+$P(x51,":",2)-(x2*60+$P(x2,":",2))/60,2,2)
 I x2=""!(x5="") S x6=""
 I x6'<24 S x6="?"
 S x7=0
 N FLSLR S FLSLR=+$$GETP^%W1PRM("FLSLR"),x7=0
 I FLSLR S x7=$P($G(@GLOB),"*",7)
 Q
 ;
ZSHAA(STAM) ;
 Q $$SHAAZ^W4PRM
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
