W3PRTEX ; [ 08.07.26 13:23 ] [ 12.11.24 18:32 ] [ 06.10.20 16:57 ] 
 N (JB,%ARG,%REM,%REPN,FMT,TOT,%W1LNG,MSD)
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
 I 'ENG W $$RKV("dveaw cew")_$$RKV("dveaw my")_$$RKV("hixt cew")_$$RKV("hixt my")_$$RKV("xign")_$$RKV("akxd"),!
 I ENG W $$RKV("GROUP CODE")_$$RKV("GROUP NAME")_$$RKV("ITEM CODE")_$$RKV("ITEM NAME")_$$RKV("PRICE")_$$RKV("CONTENT"),!
 ;
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .I $G(%ARG("DLV")),$$NOSHOW^W3TRM(N) Q
 .W $$RKV($$SUG^W4P(N))_$$RKV($$SUGP(N))_$$RKV(N)_$$RKV($$NAME(N))_$$RKV($J($$MH^W4P(N),2,2))_$$RKV($$DESC^W4P(N,1,1)),!
 ;
 C FLCSV
 ;
 ;;ZSY "unix2dos "_FLCSV ; 31/01/17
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
RKV(VL)
 S VL=$$SPA^%L1FRM(VL)
 I $$ISNUM^%L1FRM(VL) G RKVE
 I VL?2N1"."2N1"."2N!(VL?2N1"."2N1"."4N) S VL=$TR(VL,".","/") G RKVE
 I $L($TR(VL," ",""))<6,$TR(VL," ","")?1N.N1"-"1N.N G RKVE
 S VL=$$^%W1D2U(VL)
 S VL=$TR(VL,","," ")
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
 Q $$RKV($$SUG1^W4P(N))
 ;
NAME(PRT) ;
 Q $$NAME^W3PRTPC(PRT,0)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
