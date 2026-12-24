W4DASND(JB,HZ,FUNC) ; [ 29.09.24 14:04 ] [ 27.09.24 17:31 ] [ 26.09.24 06:08 ] 
 N (JB,%ARG,HZ,FUNC)
 D ^%L1TS
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(HZ) Q
 ;
 S PSL="",PSLNM="",PSLPHONE=""
 I HZ["<>" S PSL=$P(HZ,"<>",2),HZ=$P(HZ,"<>")
 I PSL D
 .S PSLNM=$TR($$INVH^%L1FRM($G(@$$^W4GL("P1SL")@(PSL))),TS0,TS1)
 .S PSLPHONE=$P($G(@$$^W4GL("P1SL")@(PSL,1)),"\",2)
 ;
 S FUNC=$G(FUNC)
 S STAT="",URL=""
 ;
 I FUNC="DEL",$D(@$$^W4ORD@(HZ)),'$$^W4KIOSKO(HZ) S STAT="canceled" D
 .S @$$^W4ORD@(HZ,"DACNC")=$H
 .K @$$^W4GL("W4DAH2O")@(HZ,"TIME")
 .S URL=$G(@$$^W4PRM@("DA","URLDEL"))
 .I URL="" S URL="https://api.delivapp.com/data/api/delivery/delete"
 ;
 I STAT=""!(URL="") Q
 ;
 ;;S SRCID=$$DAORD(HZ,"source_id")
 ;;S ORDID=$$DAORD(HZ,"order_id")
 ;
 S SNIF=$$SNIF^W4DAORD
 S ORDID=$$ORDID^W4DAORD(SNIF,HZ)
 ;
 ;;I $$FUNC^%UCASE(SRCID)="NULL" Q
 ;;I $$FUNC^%UCASE(ORDID)="NULL" Q
 ;
 N FL S FL="/tmp/tmpdadata"_$$DT_"-"_JB_"-"_HZ_"-"_FUNC
 I $$EXIST^%L1ZOS(FL) C FL:(DELETE)
 O FL:(NEWVERSION:WRITE)
 U FL
  W "{",!
  W " ""RestID"": """_SNIF_""",",!
  W " ""OrderID"": """_ORDID_""" ",!
  W "}",!
 C FL
 ;
 S FLUTF=FL_".utf8"
 ZSY "iconv -c -f cp1255 -t utf-8 "_FL_" -o "_FLUTF
 ;
 ;;S URL=$G(@$$^W4PRM@("DA","URLUPD"))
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
 S KEY=$G(@$$^W4PRM@("DA","KEY"))
 ;;S KEY="C0NQ6EAP"
 S APPID=$G(@$$^W4PRM@("DA","APPID"))
 ;;S APPID="W2LCK7NA"
 ;
 S FLDAOU=DIR_"fldaou"_$$DT_"-"_JB_"-"_HZ_"-"_FUNC
 ;
 S ST="curl -X POST"
 S ST=ST_" -w '{""http_code"":%{http_code}}'" 
 S ST=ST_" -H ""Content-Type: application/json"" "
 S ST=ST_" -H ""X-Parse-REST-API-Key: "_KEY_""" " ; ***
 S ST=ST_" -H ""X-Parse-Application-Id: "_APPID_""" "; ***
 S ST=ST_" -L -s -m 30 '"_URL_"'"
 I $L($G(FLDATA)) S ST=ST_" -d@"_FLDATA
 S ST=ST_" > "_FLDAOU
 ;
 S FLCMD=DIR_"fldacmd"_$$DT_"-"_JB_"-"_HZ_"-"_FUNC
 ;
 O FLCMD:(NEWVERSION:REWIND) U FLCMD
  W ST
 C FLCMD
 ;
 S H=$$DT
 S NP=$O(@$$^W4GL("W4DAPR")@(H,99999),-1)+1
 ;
 S @$$^W4GL("W4DAPR")@(H,NP,HZ,"UPD")=$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",20)," ","-")_"\ "_HZ_" \ "_FUNC
 S @$$^W4GL("W4DAPR")@(H,NP,HZ,"UPD","A-ST")=ST
 D SENDPR(FLDATA)
 ;
 ;;ZSY "iconv -c -f cp862 -t utf-8 "_FLCMD_" -o "_FLCMD_"utf-8"
 ;
 S CMD="/bin/sh "_FLCMD ;;_"utf-8"
 ZSY CMD
 ;
 S @$$^W4GL("W4DAPR")@(H,NP,HZ,"UPD","UPD-CMD")=CMD
 S @$$^W4GL("W4DAPR")@(H,NP,HZ,"UPD","UPD-CMD-ZSY")=$ZSY
 ;
 ;;ZSY "rm -f "_FLCMD ; ***
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S K=0
 D DB(1)
 ;
 I $$EXIST^%L1ZOS(FLDAOU) D
 .C FLDAOU O FLDAOU:(REWIND:READONLY)
 .F  U FLDAOU R A Q:$ZEOF  D 
 ..S K=K+1,@TMP@(K)=$E(A,1,3800)
 ..
 .C FLDAOU
 .;;ZSY "rm -f "_FLDAOU
 .;;ZSY "rm -f tmpdaou"_JB_"-*"
 ;
 D DB(2)
 M @$$^W4GL("W4DAPR")@(H,NP,HZ,"UPD-RESP")=@TMP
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
DAORD(HZ,RKV)
 N GLI S GLI=$$^W4GL("W4DAORDI")
 Q $G(@GLI@(HZ,RKV)) 
 ;
 ;
SENDPR(FLDATA) ; 
 N A
 O FLDATA:(REWIND:READONLY)
 U FLDATA
  F  R A Q:$ZEOF  D
  .N IND S IND=$O(@$$^W4GL("W4DAPR")@(H,NP,HZ,"UPD-FILE",99999),-1)+1
  .S @$$^W4GL("W4DAPR")@(H,NP,HZ,"UPD-FILE",IND)=A
 C FLDATA 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
