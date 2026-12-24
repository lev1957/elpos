%W1PCEX(%REPN,FMT) ; [ 08.07.26 13:17 ] [ 03.11.25 16:54 ] [ 04.06.25 16:11 ] 
 N (JB,%ARG,%REM,%REPN,FMT,TOT,FLCSV,%W1PCEX)
 S %W1LAHMAM=$S($G(%ARG("LMAM")):$G(^|$$^W3MAIN|P1PRM("MAM")),1:0)
 I $G(%ARG("LMAM")),$G(%ARG("AHMAM")) S %W1LAHMAM=%ARG("AHMAM")
 D ^%L1TS
 S FL=$$FL^%W1FREPX(%REPN,FMT)
 ;N DIR S DIR=$$DIRL
 ;N FL S FL=DIR_%REPN_$$^W4MYDVN
 I $G(TOT) S FL=FL_"S"
 S FLCSV=FL_"."_$$FMT(FMT)
 ;;U 0 W "FLCSV="_FLCSV,!
 N A,B,I,J,RZD
 S RZD="*"
 C FLCSV:(DELETE)
 zsy "rm -f "_FLCSV
 D OPEN^%W1FREPX(FLCSV)
 ;
 D HEAD
 ;
 N STO
 S STO=$G(@$$^%W1GLPRM@("COD"))
 ;
 I '$D(%W1PCEX("NOHD1")) D
 .N FLD,I,I1,J
 .S B=""
 .F J=1:1:$L(STO,"*") D
 ..S FLD=$P(STO,"*",J) Q:FLD=""
 ..N NM S NM=$$NM^%W1PCRKV(%REPN,FLD)
 ..S B=B_$$RKV(NM,FMT)
 .U FLCSV W B,!
 ;
 N STMAM S STMAM=$G(@$$^%W1GLREP@("MAM"))
 ;
 N K
 F I=1:1 Q:'$D(@$$^%W1GLPRM@("GLOUT",I))  D
 .S A=$G(^(I)),B=""
 .I '$G(TOT),$$KAVSIK(A) D  Q
 ..F I1=I:1 Q:'$D(@$$^%W1GLPRM@("GLOUT",I1))  S A=$G(^(I1)) Q:'$$KAVSIK(A)&(A?.P)
 ..S I=I1
 .S K=0
 .S EILAT=0
 .I $P(A,"*",2)["zli`" S EILAT=1
 .I $P(A,"*",3)["zli`" S EILAT=1
 .F J=1:1:$L(A,RZD) D
 ..N COD S COD=$P(STO,"*",J)
 ..I COD?1"x"1N.N S K=K+1
 ..S VL=$P(A,RZD,J)
 ..S TYP=$$TYP^%W1PCRKV(%REPN,COD)
 ..S RKVMAM=+$P(STMAM,"*",K)
 ..;;U 0 W "COD="_$P(STO,"*",J)_" TYP="_TYP_" ",!
 ..I TYP="D" S VL=$TR(VL,".","/")
 ..;;S ^AAA(I,J,"VL0")=VL
 ..;;S ^AAA(I,J,"RKVMAM")=RKVMAM
 ..;;S ^AAA(I,J,"W1LAHMAM")=%W1LAHMAM
 ..I RKVMAM,$G(%W1LAHMAM),'EILAT S VL=$J(VL*100/(100+%W1LAHMAM),2,2)
 ..;;S ^AAA(I,J,"VL")=VL
 ..I TYP="N" S VL=$J(VL,2,2)
 ..S B=B_$$RKV(VL,FMT)
 .
 .S B=$E(B,1,$L(B)-1)
 .;;U 0 W B,!
 .U FLCSV W B,!
 ;
 C FLCSV
 ;
 ;;ZSY "unix2dos "_FLCSV ; 23/01/17
 ;;ZSY "zip -j "_FL_" "_FLCSV
 Q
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
RKV(VL,FMT)
 I '$D(TS0)!'$D(TS1) D ^%L1TS
 N DLM S DLM=$G(%W1PCEX("DLM")) S:DLM="" DLM=","
 S VL=$$SPA^%L1FRM(VL)
 I VL?2N1"."2N1"."2N!(VL?2N1"."2N1"."4N) S VL=$TR(VL,".","/")
 S VL=$TR(VL,","," ")
 ;
 D
 .I VL?9N.N S VL="'"_VL_"'" Q
 .I $L($TR(VL," ",""))<6,$TR(VL," ","")?1N.N1"-"1N.N S VL="'"_VL_"'" Q
 .;;S VL=$TR($$INVH^%L1FRM(VL),TS0,TS1)
 .S VL=$$^%W1D2U(VL)
 ;
 I $G(FMT)=1 Q VL_$C(9)
 Q VL_DLM
 ;
 ;
FMT(FMT) ;
 I $G(FMT) Q "txt"
 Q "csv"
 ;
HEAD ;
 Q:$D(%W1PCEX("NOHD"))
 D GETPRM^%W1PC1
 ;
 ;---------------------- REPORT PARAMETERS ----------------
  N IJK,%RNG,DL,TYP
  D REPPRM
  ;
  F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK)  D SHOWRNG(COD)
  ;
  F %I=1:1:$L(%FLDMIN,"*")  D
  .S COD=$P(%FLDMIN,"*",%I) Q:COD?.P
  .D SHOWRNG(COD)
  ;
 Q
 ;
REPPRM ;
 N MAS,ME,AD,NM
 N N S N="" F  S N=$O(%REPN(N)) Q:N=""  D
 .I $E(N,1,2)="ME" S MAS($E(N,3,20),"ME")=$G(%REPN(N))
 .I $E(N,1,2)="AD" S MAS($E(N,3,20),"AD")=$G(%REPN(N))
 ;
 S N="" F  S N=$O(MAS(N)) Q:N=""  D
 .S NM=$G(%REPN(N,"NM"))
 .S ME=MAS(N,"ME")
 .S AD=MAS(N,"AD")
 .D SHOWRNG1(NM,ME,AD)
 Q
 ;
SHOWRNG(COD) ;
 S B=""
 I '$D(@$$^%W1GLREP@(0,COD)) Q
 N VLME,VLAD,NM,DL,TYP
 S DL=$$DL^%W1PCRKV(%REPN,COD)
 S TYP=$$TYP^%W1PCRKV(%REPN,COD)
 S VLME=$G(@("ME"_COD))
 S VLAD=$G(@("AD"_COD))
 I TYP="D" S VLME=$ZD(VLME,"DD.MM.YY"),VLAD=$ZD(VLAD,"DD.MM.YY")
 I VLME=""!(VLME?1"-9"."9"),VLAD?1"9"."9" Q
 S NM=$$NM^%W1PCRKV(%REPN,COD)
 D SHOWRNG1(NM,VLME,VLAD)
 Q
 ;
SHOWRNG1(NM,VLME,VLAD) ;
 S B=$$RKV(NM,FMT)
 S B=B_$$RKV($$TV^%W1DICT($$^%W1LNG,"FROM"),FMT)
 S B=B_$$RKV(VLME,FMT)
 S B=B_$$RKV($$TV^%W1DICT($$^%W1LNG,"TO"),FMT)
 S B=B_$$RKV(VLAD,FMT)
 S B=$E(B,1,$L(B)-1)
 U FLCSV W B,!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
