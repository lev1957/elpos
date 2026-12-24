%W1FRBEX(COD,FMT) ; [ 03.02.18 04:45 ] [ 13.05.14 11:59 ] [ 28.10.12 07:58 ] 
 N (JB,%ARG,%REM,COD,FMT)
 N $ZT S $ZT="G ER"
 D ^%L1TS S FMT=$G(FMT)
 D TMPREP^%W1FREP
 S FL=$$FL^%W1FREPX(COD,FMT)
 I $G(TOT) S FL=FL_"S"
 S FLCSV=FL_"."_$$FMT^%W1PCEX(FMT)
 S MAXHD=79
 S CODS=COD_"s"
 S GLHD=$$BG^W4SHP_"CODS)"
 ;
 N A,B,I,J,RZD
 C FLCSV:(DELETE)
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 K MRKV S PRG=0,BEGG=0,ENDG=0,MC=""
 ;
 F I=1:1 Q:'$D(@GLHD@(I))  D
 .N A S A=$G(^(I)) S B=""
 .D STR^%W1FREPB(I)
 .S RKV="" F  S RKV=$O(MRKV(I,RKV)) Q:RKV=""  D
 ..S ZN=$G(MRKV(I,RKV))
 ..I $G(MRKV(I,RKV,"FLD")) D
 ...S ZN=$G(@TMPREP@("P",+ZN))
 ..S B=B_$$RKV^%W1PCEX(ZN,FMT)
 .S B=$E(B,1,$L(B)-1) Q:B=""
 .U FLCSV W B,!
 .
 ;
 D STRG^%W1FREPB(COD)
 N GREP S GREP="^[$$^W3MAIN]W4REP"
 S LNG=$$^%W1LNG S:LNG="" LNG="H"
 ;
 S B=""
 F J=1:1 Q:'$D(@GREP@(COD,"REP",LNG,J))  D
 .N A S A=$G(^(J))
 .S ZN=$P(A,";",2)
 .S ZN=$$SPA^%L1FRM(ZN)
 .S B=B_$$RKV^%W1PCEX(ZN,FMT)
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
 .F F=1:1:$L(A,RZD)  D
 ..S ZN=$P(A,RZD,F)
 ..S B=B_$$RKV^%W1PCEX(ZN,FMT)
 .S B=$E(B,1,$L(B)-1)
 .;;U 0 W B,! H 1 ;
 .U FLCSV W B,!
 ;
 C FLCSV
 ;
 ;ZSY "unix2dos "_FLCSV
 ;ZSY "zip -j "_FL_" "_FLCSV
END ;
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
 ;
ER ;
 D SVER^%L1X
 G END
 
