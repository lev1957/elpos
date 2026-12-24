W4TIKHZ(HZW) ; [ 06.01.22 15:40 ] [ 02.11.16 18:04 ] [ 30.10.16 18:50 ] 
 N (HZW,%ARG,%REM)
 N ER S ER=0
 S TMP="^[$$^W3MAIN]TMPTIK(HZW)"
 D TMPORD
 ;
 S MAIN=""
 I $E($P($G(@TMPORD@(HZW,1)),"~",2))="A" D  I MAIN="" Q
 .S N=1 F  S N=$O(@TMPORD@(HZW,N)) Q:N=""  S A=$G(^(N)) I N,$$LV(A)=0,$$MAIN(A)["^" S MAIN=$$MAIN(A) Q
 .S ER=1
 ;
 I 'ER D
 .S N="" F  S N=$O(@TMPORD@(HZW,N)) Q:N=""  I N D  Q:ER
 ..S A=$G(^(N))
 ..I $$MAIN(A)["^",$$LV(A)=0 S ER=2
 ;
 Q:'ER
 ;
 K @TMP  S K=0 S PRTIK=0
 ;
 S MANA=0
 I ER>1 S MANA=1
 ;
 S N="" F  S N=$O(@TMPORD@(HZW,N)) Q:N=""  I N D
 .S A=$G(^(N))
 .
 .I $$LV(A)=0,$$CD(A),ER>1 S MAIN=$$MAIN(A)
 .I $$LV(A)=0,$E($$CD(A))="A",ER>1 S MAIN=$$FNDMAIN(N)
 .
 .I ER>1,$$LV(A)=0,$$CD(A),$$MAIN(A)'["^" D  Q
 ..S K=K+1 M @TMP@(K)=@TMPORD@(HZW,N)
 ..S PRTIK=0
 .
 .I ER=1,$E($$CD(A))="A" S MANA=$$MANA(N,MAIN)
 .
 .I $$LV(A)=0,MAIN?1"0^".E,'PRTIK D  Q
 ..S K=K+1
 ..S @TMP@(K)=$TR(MAIN,"^","~")
 ..S K=K+1
 ..S @TMP@(K)="1~"_$P(A,"~",2,30)
 ..I $E($$CD(A))="A" S MANA=$$MANA(N,MAIN)
 ..I $$CD(A),MANA="",MAIN,$$^W4EZAT(MAIN) D
 ...S MANA=$$FNDMANA(MAIN,$$CD(A))
 ..D DOP(N,K)
 ..S PRTIK=1
 .;
 .I PRTIK D
 ..S K=K+1
 ..S UR=$$LV(A)+1
 ..S @TMP@(K)=UR_"~"_$P(A,"~",2,20)
 ..D DOP(N,K)
 .
 .I ER>1,'PRTIK D  Q
 ..I $$LV(A)=0,$E($$CD(A))="A" Q
 ..S K=K+1 M @TMP@(K)=@TMPORD@(HZW,N)
 ;
 S N="" F  S N=$O(@TMPORD@(HZW,N)) Q:N=""  I N K ^(N)
 ;
 S K=0
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  I N S K=K+1 M @TMPORD@(HZW,K)=@TMP@(N)
 S @TMPORD@(HZW,"W4TIKHZ")=$ZD($H,"DD.MM.YY  24:60")
 ;
 K @TMP
 Q
 ;
 ;
DOP(N,K) ;
 N MANAK
 S MANAK=$G(@TMPORD@(N,"MANA")) I 'MANAK,$G(MANA) S MANAK=MANA
 I MANAK S @TMP@(K,"MANA")=MANAK
 I $L($G(@TMPORD@(N,"GLIST"))) S @TMP@(K,"GLIST")=@TMPORD@(N,"GLIST")
 Q
 ;
MAIN(A) ;
 Q $P(A,"~",15)
 ;
LV(A) ;
 Q $P(A,"~",1)
 ;
CD(A) ;
 Q $P(A,"~",2)
 ;
FNDMAIN(SH) ;
 N A,N,MAIN S N=$O(@TMPORD@(HZW,SH)) Q:N=""
 S MAIN=""
 S A=$G(^(N)) I N,$$LV(A)=0,$$MAIN(A)["^" S MAIN=$$MAIN(A)
 Q MAIN
 ;
MANA(SH,MAIN)
 N MANA S MANA=""
 D TMPORD
 N A S A=$G(@TMPORD@(HZW,SH))
 I $G(MAIN)="" S MAIN=$$FNDMAIN(SH) I MAIN="" Q ""
 N CD S CD=$$CD(A)
 N CDMAIN S CDMAIN=$P(MAIN,"^",2) I CDMAIN="" Q ""
 I $E(CD)="A" D
 .I $$DD^W4EZA(CDMAIN) S MANA=$G(@$$^W4GL("P1EZA")@(CDMAIN,CD)) Q
 .I $$DD^W4EZT(CDMAIN) S MANA=$G(@$$^W4GL("P1EZT")@(CDMAIN,CD)) Q
 Q MANA
 ;
TMPORD ;
 S TMPORD=$$^W3TMPORD
 Q
 ;
FNDMANA(MAIN,CD) ;
 I $G(MAIN)=""!($G(CD)="") Q ""
 N GL S GL=$$^W4GL("P1EZA")
 N MANA S MANA=""
 I $D(@GL@(MAIN))<10 S GL=$$^W4GL("P1EZT")
 N SET S SET="" F  S SET=$O(@GL@(MAIN,SET)) Q:SET=""  D  Q:MANA
 .N NS S NS=$E(SET,2,10) Q:NS=""
 .I $D(@$$^W4GL("P1SETA")@(NS,CD)) S MANA=$G(@GL@(MAIN,SET))
 Q MANA
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
