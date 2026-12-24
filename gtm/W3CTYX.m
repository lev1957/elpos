W3CTYX ; [ 08.07.26 13:21 ] [ 12.11.24 17:50 ] [ 10.10.19 09:57 ] 
 N (JB,%ARG,%REM,%REPN,FMT,TOT,%W1LNG,MSD)
 S:'$D(FMT) FMT=0
 D ^%L1TS
 N DIR S DIR=$$DIRL
 N FL S FL=DIR_"W3CTY"_$$^W4MYDVN
 S FLCSV=FL_".csv"
 N A,B,I,J,RZD
 S RZD=","
 C FLCSV:(DELETE)
 zsy "rm -f "_FLCSV
 ;;W "FLCSV="_FLCSV,!
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 ;
 U FLCSV
  S LNG=$$^%W1LNG
  S ST=$$RKV($$TV^%W1DICT(LNG,"CITYCODE"))
  S ST=ST_$$RKV($$TV^%W1DICT(LNG,"CITYNAME"))
  S ST=ST_$$RKV($$TV^%W1DICT(LNG,"DLVPAY"))
  S ST=ST_$$RKV($$TV^%W1DICT(LNG,"DLVTIME"))
  S ST=ST_$$RKV($$TV^%W1DICT(LNG,"DELDLVPAY"))
  S ST=ST_$$RKV($$TV^%W1DICT(LNG,"MHMIN"))
  W ST,!
 ;
 D GL^W3CTYIDK
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D  W ST,!
 .  S A=$G(^(N))
 .  S ST=$$RKV(N)
 .  S ST=ST_$$RKV($$SHEM(A))
 .  S ST=ST_$$RKV($$DMSH(A))
 .  S ST=ST_$$RKV($$TIME(A))
 .  S ST=ST_$$RKV($$BITDMSH(A))
 .  S ST=ST_$$RKV($$MHMIN(A))
 ;
 C FLCSV
 ;
 Q
 ;
SHEM(A)
 N OU S OU=$$SHEM^W3CTYIDK(A) 
 I OU="&nbsp;" S OU=""
 Q OU
DMSH(A)
 N OU S OU=$$DMSH^W3CTYIDK(A) 
 I OU="&nbsp;" S OU=""
 Q OU
TIME(A)
 N OU S OU=$$TIME^W3CTYIDK(A) 
 I OU="&nbsp;" S OU=""
 Q OU
BITDMSH(A)
 N OU S OU=$$BITDMSH^W3CTYIDK(A) 
 I OU="&nbsp;" S OU=""
 Q OU
MHMIN(A)
 N OU S OU=$$MHMIN^W3CTYIDK(A) 
 I OU="&nbsp;" S OU=""
 Q OU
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
 
 
 
 
 
 
 
 
 
 
 
