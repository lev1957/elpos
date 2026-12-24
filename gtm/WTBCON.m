WTBCON(FUNC,PARAMS,PRPOST);   ; [ 05.07.24 12:08 ] [ 06.03.24 13:12 ] [ 05.03.24 14:57 ] 
 N (JB,ARG,%REM,FUNC,PARAMS,PRPOST)
 ;
 S MYDVN=$$^W4MYDVN,UR=1,H=$$^W4DZ
 ;
 S TBER=0,TBER1=""
 S HEADER="""Content-Type:Application/xml"""
 S POST=$$AUTHFL^WTBPRM
 ;
 S FLOUT=$$FLOUT^WTBPRM
 S FLOUT=FLOUT_MYDVN
 S FLOUTXML=FLOUT_".xml"
 ;
 I '$$TBNEW^W4PRM,$$^%L1ZOS(10,POST)<0 D  G END
 .N USER,PSW S USER=$$SPA^%L1FRM($G(@$$^W4PRM@("10BIS","USER")))
 .S PSW=$$SPA^%L1FRM($G(@$$^W4PRM@("10BIS","PSW")))
 .I $L(USER)>1,$L(PSW)>1 D WFL^WTBINIT(USER,PSW) Q
 .S TBER=-.7,TBER1="10BIS PARAMETERS NOT DEFINED"
 ;
 C FLOUT:DELETE
 C FLOUTXML:DELETE
 ;;ZSY "/bin/rm "_FLOUT
 ;
 S FLIN=$$FLIN^WTBPRM
 S FLIN=FLIN_MYDVN
 ;
 D ^%L1TS
 ;
 S URL="https://www.10bis.co.il/services/resservice.svc/xml/"
 I $$TBNEW^W4PRM D
 .S URL="https://www.10bis.co.il/api/reshome/v2/reshomeservice.svc/"
 ;
 S CMD="curl -m 90 -s -H "_HEADER
 I '$$TBNEW^W4PRM S CMD=CMD_" -d @"_POST
 I $G(PRPOST) S CMD=CMD_" -X POST" 
 S CMD=CMD_" """_URL_FUNC_"/"_PARAMS_""""
 S CMD=CMD_" -o "_FLOUT
 ;
 D ^WTBPROT("CMD",$E(CMD,1,450))
 ;
 S CON="TENBIS"
 ZSY CMD
 I $ZSY S TBER=-$ZSY,TBER1="PROCESSING FAILED" G END
 ZSY " xmllint --format --encode cp862 -o "_FLOUTXML_" "_FLOUT
 
 I $ZSY S TBER=-$ZSY,TBER1="PROCESSING FAILED" G END
 ;
 O FLOUTXML:(REWIND:READONLY)
 U FLOUTXML
 ;
 S GL=$$TMPBIS
 ;
 K @GL S I=0
 ;
 F  D  Q:$ZEOF
 .R A
 .S I=I+1,@GL@(I)=$E(A,1,3500)
 ;;C CON
 C FLOUTXML
 D ^WTBPROT("TMPBIS-RESP",GL,"M")
 ;
 F I=1:1 Q:'$D(@GL@(I))  D
 .N A S A=$G(^(I))
 .;;I I'>10,$L(@GL@(I))<10 S TBER=-.8,TBER1="WRONG RECORD LENGTH"
 .I A["<a:ErrorCode>" D
 ..S TBER=$P($P(A,"<a:ErrorCode>",2),"</a:ErrorCode>")
 .I A["<a:ErrorDesc>" D
 ..S TBER1=$P($P(A,"<a:ErrorDesc>",2),"</a:ErrorDesc>")
 ;
 ;;I I<10 S TBER=-.9,TBER1="NUMBER OF RECORDS IS WRONG"
 ;
 N TOKEN S TOKEN=""
 I 'TBER,FUNC="Login" D
 .N I F I=1:1 Q:'$D(@GL@(I))  D
 ..N A S A=$G(^(I))
 ..I A["<Token>" S TOKEN=$P($P(A,"<Token>",2),"</Token>") 
 ;
 I 'TBER,FUNC="Login",$L(TOKEN)>10,TOKEN["-" Q "0*OK*"_TOKEN
 ;
END I $G(TBER) D ^WTBPROT("ER",TBER)
 C FLOUT:DELETE
 C FLOUTXML:DELETE
 ;
 Q TBER_"*"_TBER1_"*"_$P(PARAMS,"/",3)
 ;
TMPBIS(STAM) ;
 Q $$BG^W4MAIN("TMPBIS")_"UR)"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
