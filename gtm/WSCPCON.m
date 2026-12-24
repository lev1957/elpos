WSCPCON(POST); [ 16.08.10 11:23 ] [  ; [ 29.12.24 12:10 ] [ 18.12.18 13:43 ] [ 17.12.18 08:35 ] 
 N (JB,%REM,%ARG,POST,SCPER,SCPER1,HZM)
 S DT=$$^W4DZ
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S COUNTER=$O(@$$^W4GL("WSCPGTA")@(DT,JB,"CON",999999),-1)+1
 S GLPROT=$$^W4GL("WSCPGTA")_"(DT,JB,""CON"",COUNTER)"
 S SCPER=0,SCPER1=""
 ;;S URL="http://dev.t-saver.net/api/SendSurvey/"
 S URL="http://t-saver.net/api/SendSurvey/"
 ;
 S FLOUT=$$FLOUT^WSCPRM
 C FLOUT:(DELETE) ; *** LEV 26/12
 ;
 S CMD="curl -m 30 -s -X POST -d@"_POST_" "_URL_" -o "_FLOUT
 ;
 D GL S H=+$H
 ;
 I $G(HZM) D PROT("HZM",HZM)
 D PROT("CMD",CMD)
 D PROT("FLOUT",FLOUT)
 ;
 ZSY CMD
 D PROT("ZSY",$ZSY)
 I $ZSY S SCPER=-$ZSY,SCPER1="zxeywza d`iby" G END
 ;
 F JJ=1:1:5  Q:$$^W4ZOS(10,FLOUT)'<0  H 1
 ;
 I $$^W4ZOS(10,FLOUT)<0 S SCPHER=-.2,SCPHER1="dlawzd `l daeyz" D  G END
 .D PROT("SCPER",SCPER)
 ;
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
 C FLOUT
 ;;C FLOUT:(DELETE) ; *** LEV 26/12
END Q  
 ;
 ;
PROT(NM,VL) ;
 ;;Q:'$G(MYCHDEB)
 S @GLPROT@(POST,NM)=$$U2H^%L1CNV(VL)
 Q
 ;
PROTGT ;
 N K S K=1 S @GLPROT@("GT",K)="POST :"_$G(POST)
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S K=K+1
 .S @GLPROT@("GT",K)=$$U2H^%L1CNV($G(@GL@(N)))
 Q
 ;
GL ;
 S GL=$$GT^WSCPGL
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
