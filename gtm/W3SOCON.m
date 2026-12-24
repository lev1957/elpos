W3SOCON(FUNC,POST); [ 16.08.10 11:23 ] [  ; [ 29.04.15 09:45 ] [ 25.02.14 15:35 ] [ 06.01.13 12:24 ]
 N (JB,%ARG,%REM,FUNC,POST,SOER,SOER1)
 S COUNTER=$O(^[$$^W3MAIN]SOGP(+$H,"CON",""),-1)+1
 S PROT="^[$$^W3MAIN]SOGP(+$H,""CON"",COUNTER)"
 S SOER=0,SOER1=""
 S HEADER="""Content-Type:application/json"""
 S URL="https://api.openrest.com/v1.1"
 ;
 ;
 S FLOUT=$$FLOUT^W3SOPRM
 C FLOUT:(DELETE) ; *** LEV 26/12
 S CMD="/usr/bin/curl -k -m 10 -s -X POST -H "_HEADER_" -d@"_POST_" "_URL_" -o "_FLOUT
 ;
 D GL S H=+$H
 ;
 D PROT("CMD",CMD)
 D PROT("FLOUT",FLOUT)
 ;
 ZSY CMD ;;SUCCESS OF THIS COMMAND SHOUL BE CHECKED BEFORE CMD1
 D PROT("ZSY",$ZSY)
 I $ZSY S SOER=-$ZSY,SOER1="zxeywza d`iby" G END
 ;
 F JJ=1:1:20  Q:$$^%L1ZOS(10,FLOUT)'<0  H 1
 ;
 I $$^%L1ZOS(10,FLOUT)<0 S SOER=-.2,SOER1="dlawzd `l daeyz" D  G END
 .D PROT("SOER",SOER)
 ;
 K @GL
 ;
 C FLOUT
 I '$$^%L1JSON(FLOUT,GL) S SOER=-.9,SOER1="mipezp zlawa d`iby"
 ;
 D PROTGT
 ;
END Q
 ;
 ;
PROT(NM,VL) ;
 Q:'$G(SODEB)
 S @PROT@(FUNC,POST,NM)=VL
 Q
 ;
PROTGT ;
 ;;M @PROT@("SOGT")=@GL
 Q
 ;
GL ;
 S GL="^[$$^W3MAIN]TMPSO($J)"
 Q
