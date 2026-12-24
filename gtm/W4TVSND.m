W4TVSND(JB,HZ,FUNC) ; [ 26.05.24 13:45 ] [ 31.10.23 16:51 ] [ 30.08.23 18:38 ] 
 N (JB,%ARG,HZ,FUNC)
 D ^%L1TS
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(HZ) Q
 S PSL="",PSLNM="",PSLPHONE=""
 I HZ["<>" S PSL=$P(HZ,"<>",2),HZ=$P(HZ,"<>")
 I PSL D
 .S PSLNM=$TR($$INVH^%L1FRM($G(@$$^W4GL("P1SL")@(PSL))),TS0,TS1)
 .S PSLPHONE=$P($G(@$$^W4GL("P1SL")@(PSL,1)),"\",2)
 ;
 S FUNC=$G(FUNC)
 S STAT=""
 ;
 I FUNC="PREP" S STAT="preparing" D
 .S @$$^W4ORD@(HZ,"TEAVPREP")=$H
 ;
 I FUNC="READY" S STAT="ready" D
 .S @$$^W4ORD@(HZ,"TEAVREADY")=$H
 ;
 I FUNC="PICKUP" S STAT="pickup" D
 .S @$$^W4ORD@(HZ,"TEAVPICKUP")=$H
 ;
 I FUNC="DLV" S STAT="completed" D
 .S @$$^W4ORD@(HZ,"TEAVCOMPL")=$H
 ;
 I FUNC="DEL",'$$^W4KIOSKO(HZ) S STAT="canceled" D
 .S @$$^W4ORD@(HZ,"TEAVCNC")=$H
 .K @$$^W4GL("W4TVH2O")@(HZ,"TIME")
 ;
 I STAT="" Q
 ;
 S SRCID=$$TVORD(HZ,"source_id")
 S ORDID=$$TVORD(HZ,"order_id")
 ;
 I $$FUNC^%UCASE(SRCID)="NULL" Q
 I $$FUNC^%UCASE(ORDID)="NULL" Q
 ;
 N FL S FL="/tmp/tmptvdata"_$$DT_"-"_JB_"-"_HZ_"-"_FUNC
 I $$EXIST^%L1ZOS(FL) C FL:(DELETE)
 O FL:(NEWVERSION:WRITE)
 U FL
  D ACNT^W4TVORD
  ;
  W """order"":{",!
  W " ""source_id"":"""_SRCID_""",",!
  W " ""id"":"""_ORDID_""" ",!
  W "},",!
  W """status"":"""_STAT_""" ",!
  W "}",!
 C FL
 ;
 S FLUTF=FL_".utf8"
 ZSY "iconv -c -f cp1255 -t utf-8 "_FL_" -o "_FLUTF
 ;
 S URL=$G(@$$^W4PRM@("TEAV","URLUPD"))
 S HD="Content-Type: application/json"
 ;
 D SEND(HZ,ORDID,FUNC,STAT,URL,HD,"POST",FLUTF)
 Q
 ;
 ;
SEND(HZ,ORDID,FUNC,STAT,URL,HD,HOW,FLDATA) ;
 N (JB,%ARG,%REM,HZ,ORDID,FUNC,STAT,URL,HD,HOW,FLDATA)
 S DIR="/tmp/"
 S HOW=$G(HOW)
 ;
 S FLTVOU=DIR_"fltvou"_$$DT_"-"_JB_"-"_HZ_"-"_FUNC
 ;
 S TOKEN=$G(@$$^W4PRM@("TEAV","TOKEN"))
 S CONNECT=$G(@$$^W4PRM@("TEAV","CONNECT"))
 ;;S AUTH="Authorization: Bearer "_TOKEN
 ;
 S URL=URL_"?token="_TOKEN_"&connection="_CONNECT_"&order_id="_ORDID
 ;
 S ST="curl "
 ;;I $L(AUTH),$L(TOKEN) S ST=ST_"-H """_AUTH_""" "
 S ST=ST_" -H """_HD_""" -L -X "_HOW_" -s -m 30 '"_URL_"'"
 ;;S ST=ST_" -d ""token="_TOKEN_"&connection="_CONNECT_"&order_id="_ORDID_""" "
 I $L($G(FLDATA)) S ST=ST_" -d@"_FLDATA
 S ST=ST_" -o "_FLTVOU
 ;
 S FLCMD=DIR_"fltvcmd"_$$DT_"-"_JB_"-"_HZ_"-"_FUNC
 ;
 O FLCMD:(NEWVERSION:REWIND) U FLCMD
  W ST
 C FLCMD
 ;
 S H=$$DT
 S NP=$O(@$$^W4GL("W4TVPR")@(H,99999),-1)+1
 ;
 S @$$^W4GL("W4TVPR")@(H,NP,HZ,"UPD")=$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",20)," ","-")_"\ "_HZ_" \ "_FUNC
 S @$$^W4GL("W4TVPR")@(H,NP,HZ,"UPD","A-ST")=ST
 D SENDPR(FLDATA)
 ;
 ;;ZSY "iconv -c -f cp862 -t utf-8 "_FLCMD_" -o "_FLCMD_"utf-8"
 S CMD="/bin/sh "_FLCMD ;;_"utf-8"
 ZSY CMD
 ;
 S @$$^W4GL("W4TVPR")@(H,NP,HZ,"UPD","UPD-CMD")=CMD
 S @$$^W4GL("W4TVPR")@(H,NP,HZ,"UPD","UPD-CMD-ZSY")=$ZSY
 ;
 ;;ZSY "rm -f "_FLCMD ; ***
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S K=0
 D DB(1)
 ;
 I $$EXIST^%L1ZOS(FLTVOU) D
 .C FLTVOU O FLTVOU:(REWIND:READONLY)
 .F  U FLTVOU R A Q:$ZEOF  D 
 ..S K=K+1,@TMP@(K)=$E(A,1,3800)
 ..
 .C FLTVOU
 .;;ZSY "rm -f "_FLTVOU
 .;;ZSY "rm -f tmptvou"_JB_"-*"
 ;
 D DB(2)
 ;;S NP=$O(@$$^W4GL("W4TVPR")@(H,99999),-1)+1
 M @$$^W4GL("W4TVPR")@(H,NP,HZ,"UPD-RESP")=@TMP
 K @TMP
 Q
 ;
 ;
GET(TX,ID) ;
 N VL
 I $E(ID)'="""" S ID=""""_ID_""""
 I ID'[":" S ID=ID_":"
 S VL=$P(TX,ID,2)
 S VL=$P(VL,",")
 S VL=$P(VL,"}")
 S VL=$P(VL,"]")
 S VL=$P(VL,"//")
 S:$E(VL)="""" VL=$E(VL,2,$L(VL)-1)
 Q VL
 ;
FINDPSL(PSLTEL) ; 
 N PSL,TEL S PSL=""
 S PSLTEL=$TR(PSLTEL," -","")
 N N S N="" F  S N=$O(@$$^W4GL("P1SL")@(N)) Q:N=""  D  Q:PSL
 .S TEL=$P($G(^(N,1)),"\",2) Q:TEL=""
 .I $TR(TEL," -","")=PSLTEL S PSL=N
 Q PSL 
 ;
DB(VL) 
 Q 
 ; 
RKV(NM,VL,PRTX) ;
 Q $$RKV^W4EMV3($G(NM),$G(VL),$G(PRTX)) ;
 ;
 ; 
DT() ;
 Q $$^W4DZ 
 ;
TVORD(HZ,RKV)
 N GLI S GLI=$$^W4GL("W4TVORDI")
 ;;N LAST S LAST=$O(@GL@(HZ,99999),-1)  I 'LAST Q ""
 ;;Q $G(@GL@(HZ,LAST,RKV)) 
 Q $G(@GLI@(HZ,RKV)) 
 ;
 ;
SENDPR(FLDATA) ; 
 N A
 O FLDATA:(REWIND:READONLY)
 U FLDATA
  F  R A Q:$ZEOF  D
  .N IND S IND=$O(@$$^W4GL("W4TVPR")@(H,NP,HZ,"UPD-FILE",99999),-1)+1
  .S @$$^W4GL("W4TVPR")@(H,NP,HZ,"UPD-FILE",IND)=A
 C FLDATA 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
