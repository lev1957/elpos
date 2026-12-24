WMCHCON(FUNC,POST); [ 16.08.10 11:23 ] [  ; [ 29.12.24 12:10 ] [ 04.03.15 17:07 ] [ 18.02.15 13:34 ] 
 N (JB,%REM,%ARG,FUNC,POST,MYCHER,MYCHER1,HZM)
 S DT=$$^W4DZ
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S COUNTER=$O(@$$^W4GL("WMCHGTA")@(DT,JB,"CON",""),-1)+1
 S PROT=$$^W4GL("WMCHGTA")_"(DT,JB,""CON"",COUNTER)"
 S MYCHER=0,MYCHER1=""
 S HEADER="""Content-Type:application/json"""
 S URL="https://api.mycheck.co.il/api/"_FUNC
 ;
 S FLOUT=$$FLOUT^WMCHPRM
 C FLOUT:(DELETE) ; *** LEV 26/12
 ;
 S CMD="/usr/bin/curl -m 30 -s -X POST -d@"_POST_" "_URL_" -o "_FLOUT
 ;
 D GL S H=+$H
 ;
 I $G(HZM) D PROT("HZM",HZM)
 D PROT("FUNC",FUNC)
 D PROT("CMD",CMD)
 ;;D PROT("CMD1",CMD1)
 D PROT("FLOUT",FLOUT)
 ;
 ZSY CMD ;;SUCCESS OF THIS COMMAND SHOUL BE CHECKED BEFORE CMD1
 D PROT("ZSY",$ZSY)
 I $ZSY S MYCHER=-$ZSY,MYCHER1="zxeywza d`iby" G END
 ;
 F JJ=1:1:5  Q:$$^W4ZOS(10,FLOUT)'<0  H 1
 ;
 I $$^W4ZOS(10,FLOUT)<0 S MYCHER=-.2,MYCHER1="dlawzd `l daeyz" D  G END
 .D PROT("MYCHER",MYCHER)
 ;
 ;;ZSY CMD1
 ;;H 1
 ;;I $ZSY S MYCHER=-$ZSY,MYCHER1=MYCHER_" d`iby" D  G END
 ;;.D PROT("MYCHER-1",MYCHER)
 ;
 K @GL S I=1
 ;
 C FLOUT
 O FLOUT:(REWIND:READONLY)
 ;
 S ST=""
 F  D  Q:$ZEOF
 .U FLOUT R *A Q:$ZEOF
 .I $C(A)="{"!($C(A)="}")!($C(A)="[")!($C(A)="]")!($C(A)=",") D
 ..S @GL@(I)=ST_$C(A),ST="",I=I+1
 .E  S ST=ST_$C(A)
 ;
 I $L(ST) D
 .S @GL@(I)=ST
 ;
 D PROTGT
 C FLOUT:(DELETE) ; *** LEV 26/12
END Q  ;;MYCHER_"*"_MYCHER1_"*"_FUNC
 ;
 ;
PROT(NM,VL) ;
 ;;Q:'$G(MYCHDEB)
 S @PROT@(FUNC,NM)=$$U2H^%L1CNV(VL)
 Q
 ;
PROTGT ;
 ;;Q:'$G(MYCHDEB)
 ;;M @PROT@("MYCHGT")=@GL
 N K S K=1 S @PROT@("GT",K)="FUNCTION : "_$G(FUNC)_"  POST :"_$G(POST)
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S K=K+1
 .S @PROT@("GT",K)=$$U2H^%L1CNV($G(@GL@(N)))
 Q
 ;
GL ;
 S GL=$$GT^WMCGL
 Q
 
