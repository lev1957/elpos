W4DLVNNX ; [ 08.07.26 13:25 ] [ 25.01.26 12:49 ] [ 08.01.26 12:04 ] 
 N (JB,%ARG,%REM,%REPN,FMT,%W1LNG)
 S:'$D(FMT) FMT=0
 D ^%L1TS
 N DIR S DIR=$$DIRL
 N FL S FL=DIR_"W4DLVNON"_$$^W4MYDVN
 S FLCSV=FL_".csv"
 N A,B,I,J,RZD
 S RZD=","
 C FLCSV:(DELETE)
 ZSY "rm -f "_FLCSV
 ;;W "FLCSV="_FLCSV,!
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 U FLCSV
 ;
 I $G(%ARG("MSD")) D
 .W $$RKV("sipq")_$$RKV("gewl 'qn")_$$RKV("gewl my")_$$RKV("zaezk")_$$RKV("mipetlh")_$$RKV("l""`ec")_$$RKV("zepnfd"),!
 ;
 I '$G(%ARG("MSD")) D
 .W $$RKV("gewl 'qn")_$$RKV("gewl my")_$$RKV("zaezk")_$$RKV("mipetlh")_$$RKV("l""`ec")_$$RKV("zepnfd"),!
 ;
 S VRM=$$^W4MAIN("VRM")
 ;
 I '$G(%ARG("MSD")) D
 .S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S ORDS=$G(@VRM@(N,"QN"))
 ..D PRS^%L1FRM(A,"LKH1~KTV~TEL~MAIL","~")
 ..W $$RKV(N)_$$RKV(LKH1)_$$RKV(KTV)_$$RKV(TEL)_$$RKV(MAIL)_+ORDS,!
 ;
 I $G(%ARG("MSD")) D
 .N MSD S MSD=$G(%ARG("MSD"))
 .S N="" F  S N=$O(@VRM@(MSD,N)) Q:N=""  D
 ..S A=$G(^(N))
 ..D PRS^%L1FRM(A,"LKH1~KTV~TEL~MAIL","~")
 ..S ORDS=$G(@VRM@(MSD,N,"QN"))
 ..S SNIF1="" I MSD S SNIF1=$$MSD^W3R(MSD) 
 ..W $$RKV(SNIF1)_$$RKV(N)_$$RKV(LKH1)_$$RKV(KTV)_$$RKV(TEL)_$$RKV(MAIL)_+ORDS,!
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
 S VL=$TR(VL,","," ")
 I $$ISNUM^%L1FRM(VL) G RKVE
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
