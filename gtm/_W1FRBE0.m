%W1FRBEX(COD) ; [ 20.11.11 08:11 ] [ 19.11.11 21:09 ] [
 N (JB,%ARG,%REM,COD)
 D ^%L1TS
 D TMPREP^%W1FREP
 N DIR S DIR=$$DIRL
 N FL S FL=DIR_COD_JB
 I $G(TOT) S FL=FL_"S"
 S FLCSV=FL_".txt"
 N A,B,I,J,RZD
 C FLCSV:(DELETE)
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 K MRKV S PRG=0,BEGG=0,ENDG=0,MC=""
 D STRG^%W1FREPB(COD)
 N GREP S GREP="^[$$^W3MAIN]W4REP"
 S LNG=$$^%W1LNG S:LNG="" LNG="H"
 ;
 S B=""
 F J=1:1 Q:'$D(@GREP@(COD,"REP",LNG,J))  D
 .N A S A=$G(^(J))
 .S ZN=$P(A,";",2)
 .S ZN=$$SPA^%L1FRM(ZN)
 .S B=B_$TR($$INVH^%L1FRM(ZN),TS0,TS1)_$C(9)
 ;
 S B=$E(B,1,$L(B)-1) Q:B=""
 ;;U 0 W B,! H 1
 U FLCSV W B,!
 ;
 S BG="",RZD="\"
 F  S BG=$O(@$$^W4MAIN("S4B")@(BG)) Q:BG=""  Q:BG>90000  D
 .S B=""
 .N A S A=$G(^(BG))
 .N J,F S J=0,F=0
 .N N S N="" F  S N=$O(MRKV("G",N)) Q:N=""  D
 ..S J=J+1
 ..N MCF S MCF=$$SPA^%L1FRM($G(MRKV("G",N)))
 ..N FLD S FLD=0
 ..I $G(MRKV("G",N,"FLD")) S FLD=1
 ..I FLD S F=F+1
 ..I FLD D
 ...N ZN S ZN=$TR($$INVH^%L1FRM($$SPA^%L1FRM($P(A,RZD,F))),TS0,TS1)
 ...I $L(MCF),MCF["9",MCF["." D
 ....S DR=$L($P(MCF,".",2))
 ....S ZN=$J(ZN,DR,DR)
 ....S B=B_ZN_$C(9)
 .S B=$E(B,1,$L(B)-1)
 .;;U 0 W B,! H 1 ;
 .U FLCSV W B,!
 ;
 C FLCSV
 ;
 ZSY "unix2dos "_FLCSV
 ZSY "zip -j "_FL_" "_FLCSV
 Q
 ;
 ;
DIRL(STAM) ;
 N DIR S DIR=$$WEBL^W3MAIN_+$$GET^%W1PRM("MSD")_"/"
 Q DIR
 ;
DIRWEB(STAM) ;
 N DIR S DIR=$$WEB^W3MAIN_+$$GET^%W1PRM("MSD")_"/"
 Q DIR
 ;
KAVSIK(A)
 I A?1"=="."="1"*"1"=".E,A?.P Q 1
 Q 0
