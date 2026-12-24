W4DLVNOX ; [ 08.07.26 13:25 ] [ 12.11.24 18:39 ] [ 22.08.19 07:40 ] 
 N (JB,%ARG,%REM,%REPN,FMT,TOT,%W1LNG,MSD)
 S:'$D(FMT) FMT=0
 D ^%L1TS
 N DIR S DIR=$$DIRL
 N FL S FL=DIR_"W4DLVNO"_$$^W4MYDVN
 S FLCSV=FL_".csv"
 N A,B,I,J,RZD
 S RZD=","
 C FLCSV:(DELETE)
 ZSY "rm -f "_FLCSV
 ;;W "FLCSV="_FLCSV,!
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 U FLCSV
 W $$RKV("gewl 'qn")_$$RKV("gewl my")_$$RKV("zaezk")_$$RKV("mipetlh")_$$RKV("qwt")_$$RKV("l""`ec"),!
 ;
 S VRM=$$^W4MAIN("VRM")
 S N=999 F  S N=$O(@$$^W4GL("KLF")@(N)) Q:N=""  D
 .I $D(@VRM@(N)) Q
 .W $$RKV(N)_$$RKV($$LKH^W4L(N))_$$RKV($$KTV1^W4L(N))_$$RKV($$TEL^W4L(N))_$$RKV($$FAX^W4L(N))_$$RKV($$EMAIL^W4L(N)),!
 ;
 C FLCSV
 ;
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
RKV(VL)
 S VL=$$SPA^%L1FRM(VL)
 I VL="" G RKVE
 I $$ISNUM^%L1FRM(VL) G RKVE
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
