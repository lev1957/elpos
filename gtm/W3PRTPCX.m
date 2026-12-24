W3PRTPCX ; [ 08.07.26 13:24 ] [ 23.03.26 19:18 ] [ 12.11.24 18:33 ] 
 N (JB,%ARG,%REM,%REPN,FMT,TOT,%W1LNG,MSD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S:'$D(FMT) FMT=0
 D ^%L1TS
 N DIR S DIR=$$DIRL
 N FL S FL=DIR_"W4PAR"_$$^W4MYDVN
 S FLCSV=FL_".csv"
 N A,B,I,J,RZD
 S RZD=","
 C FLCSV:(DELETE)
 zsy "rm -f "_FLCSV
 ;;W "FLCSV="_FLCSV,!
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 U FLCSV
 S ENG=$$ENG^W4P
 I 'ENG W $$RKV("dveaw cew")_$$RKV("dveaw my")_$$RKV("hixt cew")_$$RKV("hixt my")_$$RKV("xign")_$$RKV("liwy"),! ;$$RKV("akxd"),!
 I ENG W $$RKV("GROUP CODE")_$$RKV("GROUP NAME")_$$RKV("ITEM CODE")_$$RKV("ITEM NAME")_$$RKV("PRICE")_$$RKV("WEIGHT"),! ;;$$RKV("CONTENT"),!
 ;
 D CRSUG^W3HZTFR
 ;
 S LCOD=8,KVZ=$$^W4PARCAT
 D ^W3SIDKVZ
 S TMPTF=$$^W4MAIN("TMPTF")
 ;
 S N0="" F  S N0=$O(@TMPTF@(1,N0)) Q:N0=""  D
 .N KV S KV=$G(@TMPTF@(1,N0,"KV"))
 .I $G(%ARG("CDKV")),+KV'=+%ARG("CDKV") Q
 .D PARSID^W3PRTPC(KV)
 .S PRTNP="" F  S PRTNP=$O(@TMPTF@(2,PRTNP)) Q:PRTNP=""  D
 ..S N=$G(^(PRTNP)) Q:N=""
 ..I $G(%ARG("DLV")),$$NOSHOW^W3TRM(N) Q
 ..W $$RKV($$SUG^W4P(N))_$$RKV($$SUGP(N))_$$RKV(N)_$$RKV($$NAME(N))_$$RKV($J($$MH^W4P(N),2,2))_$$RKV($$MSK^W4P(N)),! ;;$$RKV($$DESC^W4P(N,1,1)),!
 ..Q:'$G(%ARG("ADD"))
 ..N UR S UR=3
 ..D CRTMP^W3HZTSF(N,$$^W3TMPTF) ; ---> TMPTF(3)
 ..N N1 S N1="" F  S N1=$O(@$$^W4MAIN("TMPTF")@(3,N1)) Q:N1=""  D
 ...N A S A=$G(^(N1))
 ...N CDT S CDT=$P(A,"~") Q:'CDT
 ...S NMT=$$NAME(CDT) 
 ...W ",,"_$$RKV(CDT)_$$RKV(NMT)_$$RKV($J($P(A,"~",3),2,2)),!
 ;
 C FLCSV
 ;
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
RKV(VL)
 S VL=$$SPA^%L1FRM(VL)
 I $$ISNUM(VL) G RKVE
 I VL?2N1"."2N1"."2N!(VL?2N1"."2N1"."4N) S VL=$TR(VL,".","/") G RKVE
 I $L($TR(VL," ",""))<6,$TR(VL," ","")?1N.N1"-"1N.N G RKVE
 S VL=$TR(VL,","," ")
 S VL=$$^%W1D2U(VL)
RKVE ;
 I $G(FMT)=1 Q VL_$C(9)
 Q VL_","
 ;
FMT(FMT) ;
 I $G(FMT) Q "txt"
 Q "csv"
 ;
SUGP(PRT) ;
 N KV S KV=$$SUG^W4P(PRT)
 I ENG Q $$SUGP^W3PRTPC(KV)
 Q $$SUG1^W4P(N)
 ;
NAME(PRT) ;
 Q $$NAME^W3PRTPC(PRT,0)
 ;
ISNUM(%VL) ; 
 S %VL=$$SPA^%L1FRM(%VL)
 I %VL?."-"1N.N.".".N Q 1
 I %VL?."-."1N.N Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
