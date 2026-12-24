W4RSTRN(MC,HZM,NMB,SOAD) ; [ 06.04.21 13:02 ] [ 25.03.21 14:20 ] [ 05.12.19 10:37 ] 
 N (JB,%ARG,%REM,MC,HZM,NMB,SOAD)
 I '$G(HZM) Q
 S HZM=+HZM
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$D(TSS) D ^%L1TS
 ;
 I $G(HZM) S SOAD=$$SOAD^W4HZMST(HZM),NMB=$$NMB^W4HZMST(HZM)
 ;
 I MC=1 S TXT=$G(SOAD)_" "_HZM
 ;
 I MC=2 S TXT=+HZM
 ;
 I MC=95 S TXT=+HZM ; -- HESHBON
 ;
 I MC=99 D  ; -- HESHBONIT
 .N TIMEH S TIMEH=$$HSBP^W4HZMST(HZM)
 .I TIMEH?5N1","1N.N S TIMEH=$$T^%L1TIME(TIMEH)
 .S TXT=TIMEH_" "_$J($$TSHL^W4HZMST(HZM),2,2)_" "_HZM
 ;
 S ST=MC_" "_+$G(NMB)_" "_TXT_" "
 ;
 S @$$GL@($O(@$$GL@(999999),-1)+1)=ST
 Q
 ;
 ;
SET(ST)
 N (JB,%ARG,ST)
 I $G(ST)="" Q
 S ST=$$SP1^%L1FRM(ST)
 S ST=$TR(ST," ","_")
 ;
 N RESTID S RESTID=$G(@$$^W4PRM@("RESTORAN","RESTID"))
 ;
 N FILE S FILE="/tmp/rstrnout"
 ;
 N TMOUT S TMOUT=$G(@$$^W4PRM@("RESTORAN","TMOUT"))
 ;;N ST S ST=1_2_2_123 ; PARSE MESSAGE
 ;
 I $$^%L1ZOS(2,FILE)
 ;
 N FILEIN S FILEIN="/tmp/rstrnin"
 ;
 N URL S URL="http://www.restorun.info/HttpPosInterfaceProxy/interface.aspx?"
 ;;S URL="http://restorun.info/HttpPosInterfaceProxy/httpposinterfacehandler.ashx?" ;;RestID=tesst243&Message=1_2_2_123
 S URL="https://toppos972.azurewebsites.net/api/pos?"
 N STR S STR=URL_"RestID="_RESTID_"&Message="_ST
 ;
 O FILEIN:(NEWVERSION:REWIND)
 U FILEIN W "url="_STR C FILEIN
 S CMD="curl -s -m "_TMOUT_" -o "_FILE_" -K "_FILEIN
 ZSY CMD
 ;
 N DD S DD=$$^W4DZ
 N IND S IND=$O(^[$$^W3MAIN]W3CMD(DD,99999999),-1)+1
 S ^[$$^W3MAIN]W3CMD(DD,IND,"IN0")=STR
 S ^[$$^W3MAIN]W3CMD(DD,IND,"IN")=ST
 S ^[$$^W3MAIN]W3CMD(DD,IND)=CMD
 S ^[$$^W3MAIN]W3CMD(DD,IND,"RES")=$ZC
 ZSY "rm -f "_FILEIN
 Q
 ;
GL(STAM) ;
 Q "^[$$^W3MAIN]pcrn"
 
 
 
 
