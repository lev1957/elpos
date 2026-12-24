W4MLPREX ; [ 08.07.26 13:31 ] [ 12.11.24 18:49 ] [ 09.02.17 06:44 ] 
 N (JB,%ARG,%REM,%REPN,FMT,TOT,%W1LNG)
 S:'$D(FMT) FMT=0
 D ^%L1TS
 N DIR S DIR=$$DIRL
 N FL S FL=DIR_"W4MLPAR"_$$^W4MYDVN
 S FLCSV=FL_".csv"
 N A,B,I,J,RZD
 S RZD=","
 C FLCSV:(DELETE)
 zsy "rm -f "_FLCSV
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 U FLCSV
 W $$RKV("dwlgn cew")_$$RKV("dwlgn my")_$$RKV("dveaw cew")_$$RKV("dveaw my")_$$RKV("hixt cew")_$$RKV("hixt my")_$$RKV("xign"),!
 ;
 S VRM=$$^W4MAIN("VRM")
 ;
 S DEP="" F  S DEP=$O(@VRM@(DEP)) Q:DEP=""  D
 .I $G(%ARG("DEP"))?1N.N,DEP'=%ARG("DEP") Q
 .S KV="" F  S KV=$O(@VRM@(DEP,KV)) Q:KV=""  D
 ..I $G(%ARG("CDKV"))?1N.N,KV'=%ARG("CDKV") Q
 ..S N="" F  S N=$O(@VRM@(DEP,KV,N)) Q:N=""  D
 ...W $$RKV($$DEP(N))_$$RKV($$DEP1(N))_$$RKV($$SUGP(N))_$$RKV($$SUGP1(N))_$$RKV(N)_$$RKV($$NAME(N))_$$RKV($J($$MH(N),2,2)),!
 ;
 C FLCSV
 ;
 ;;ZSY "unix2dos "_FLCSV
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
 ;;S VL=$TR($$INVH^%L1FRM(VL),TS0,TS1)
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
DEP(PRT) ;
 Q +$$MLDEP^W4MLPRT(PRT)
 ;
DEP1(PRT) ;
 I $G(PRT)="" Q ""
 N DEP S DEP=+$$MLDEP^W4MLPRT(PRT)  Q:'DEP ""
 Q $$MLDEP1^W4MLPRT(DEP)
 ;
SUGP(PRT) ;
 Q +$$MLSUGP^W4MLPRT(PRT)
 ;
SUGP1(PRT) ;
 I $G(PRT)="" Q ""
 N SUGP S SUGP=$$SUGP(PRT) I 'SUGP Q ""
 ;
 Q $G(@$$GLSUGP^W4MLPRT@(SUGP))
 ;
NAME(PRT) ;
 I $G(PRT)="" Q ""
 Q $$MLNAME^W4MLPRT(PRT)
 ;
MH(PRT) ;
 I $G(PRT)="" Q ""
 Q $J($$MHAL^W4MLPRT(PRT),2,2)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
