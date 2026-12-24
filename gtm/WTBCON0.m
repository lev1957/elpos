WTBCON(FUNC,PARAMS);   ; [ 17.10.11 13:38 ] [ 16.10.11 23:09 ] [ 14.10.11 09:24 ]
 N (JB,ARG,%REM,FUNC,PARAMS,TBER)
 ;
 S TBER=0,TBER1=""
 S HEADER="""Content-Type:Application/xml"""
 S POST=$$AUTHFL^WTBPRM
 ;
 S FLOUT=$$FLOUT^WTBPRM
 S FLOUT=FLOUT_$$^W4MYDVN
 ;
 C FLOUT:DELETE
 ZSY "/bin/rm "_FLOUT
 ;
 S FLIN=$$FLIN^WTBPRM
 S FLIN=FLIN_$$^W4MYDVN
 ;
 D ^%L1TS
 ;
 ;;S URL="https://www.10bis.co.il/services/testservice.svc/testxml/"
 S URL="https://www.10bis.co.il/services/resservice.svc/xml/"
 ;
 O FLIN:(NEWVERSION:REWIND)
 U FLIN W "url="_URL_FUNC_"/"_PARAMS C FLIN
 ;
 S CMD="curl -m 10 -s -H "_HEADER_" -d @"_POST_" -o "_FLOUT_" -K "_FLIN
 ;
 S CMD1="cat "_FLOUT_" | xmllint --format --encode cp862 -  > "_FLOUT
 ;
 S MYDVN=$$^W4MYDVN,UR=1,H=+$H
 ;
 S ^[$$^W3MAIN]TBCMD(H,MYDVN,$O(^[$$^W3MAIN]TBCMD(H,MYDVN,9999999),-1)+1)=$E(CMD,1,450)
 ;
 ZSY CMD ;;SUCCESS OF THIS COMMAND SHOUL BE CHECKED BEFORE CMD1
 I $ZSY S TBER=-$ZSY,TBER1="CONNECTION FAILED" G END
 ;
 F JJ=1:1:10  Q:$$^%L1ZOS(10,FLOUT)'<0  H 1
 I $$^%L1ZOS(10,FLOUT)<0 S TBER=-.2,TBER1="dlawzd `l daeyz" G END
 ;
 C FLOUT
 ZSY CMD1
 H 1
 I $ZSY S TBER=-$ZSY,TBER1="PROCESSING FAILED" G END
 ;
 S GL=$$^W4MAIN("TMPBIS")_"(UR)"
 K @GL S I=0
 ;
 O FLOUT:(REWIND:READONLY)
 F  Q:$ZEOF  D
 .U FLOUT R A
 .S I=I+1,@GL@(I)=$E(A,1,450)
 C FLOUT
END Q TBER_"*"_TBER1_"*"_$P(PARAMS,"/",3)
