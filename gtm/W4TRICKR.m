W4TRICKR(JB,HZ,FUNC,DELAY) ; [ 09.12.26 05:19 ] [ 29.06.26 17:30 ] [ 17.02.26 18:33 ] 
 N (JB,%ARG,HZ,FUNC,DELAY)
 D ^%L1TS
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(HZ) Q
 S PSL="",PSLNM="",PSLPHONE=""
 I HZ["<>" S PSL=$P(HZ,"<>",2),HZ=$P(HZ,"<>")
 ;
 I PSL D
 .S PSLNM=$TR($$INVH^%L1FRM($G(@$$^W4GL("P1SL")@(PSL))),TS0,TS1)
 .S PSLPHONE=$P($G(@$$^W4GL("P1SL")@(PSL,1)),"\",2)
 ;
 S ORD=$$HZLAKNOM^W4HZMST(HZ)
 I $$NEW(HZ) S ORD=$$HZLAKNOM2^W4HZMST(HZ)
 ;
 S FUNC=$G(FUNC)
 S STAT=""
 ;
 S PRSEND=1
 ;
 I $G(@$$^W4ORD@(HZ,"TRICKCNC")) Q  ; -- IM BUTLA LO LISLOH YOTER STATUSIM
 I $G(@$$^W4GL("W4ZICI")@(HZ)) Q  ; -- IM BUTLA LO LISLOH YOTER STATUSIM; -- 12.9.26
 ;
 S TAW=+$$TAKEAWAY^W4HZMST(HZ)
 ; 
 I FUNC="WAIT" S STAT="waiting_in_branch" D
 .;;I $G(@$$^W4ORD@(HZ,"TRICKWAIT")) S PRSEND=0 Q
 .S @$$^W4ORD@(HZ,"TRICKWAIT")=$H
 .I '$$PAPJ^W4PRM Q
 .I '$$^W4KIOSKO(HZ) Q
 .N PRM S PRM=$$NAME^W4HZMST(HZ)_"<>"_HZ_"<><E>&#x1F355;<E>"
 .N HD S HD=""
 .D MAIL2SMS^W4SNDSMS(JB,HZ,PRM,HD,$G(NOBR))
 ;
 I FUNC="WAY",'TAW S STAT="on_the_way" D
 .;;I $G(@$$^W4ORD@(HZ,"TRICKWAY")) S PRSEND=0 Q
 .S @$$^W4ORD@(HZ,"TRICKWAY")=$H
 ;
 I FUNC="PREP" S STAT="in_preparation" D
 .;;I $G(@$$^W4ORD@(HZ,"TRICKPREP")) S PRSEND=0 Q
 .N RCV S RCV=$G(@$$^W4ORD@(HZ,"TRICKRCV")) Q:'RCV
 .I $$DIF^%L1TIME($H,RCV,1)<60 H 60
 .S @$$^W4ORD@(HZ,"TRICKPREP")=$H
 ;
 I FUNC="RECEIVE" S STAT="received" D
 .;;I $G(@$$^W4ORD@(HZ,"TRICKRCV")) S PRSEND=0 Q
 .N DT,SEC S DT=+$H
 .S SEC=$P($H,",",2)
 .I $G(DELAY) D
 ..S SEC=SEC+DELAY
 ..I SEC>86400 S SEC=SEC-86400,DT=DT+1
 .S @$$^W4ORD@(HZ,"TRICKRCV")=DT_","_SEC
 ;
 I FUNC="DLV" S STAT="completed" D  ;;"delivered"
 .;;I $G(@$$^W4ORD@(HZ,"TRICKCOMPL")) S PRSEND=0 Q
 .S @$$^W4ORD@(HZ,"TRICKCOMPL")=$H
 ;
 I FUNC="DEL" S STAT="cancel_no_refund" D
 .I $G(@$$^W4ORD@(HZ,"TRICKCNC")) S PRSEND=0 Q
 .S @$$^W4ORD@(HZ,"TRICKCNC")=$H
 ;
 I STAT="" Q
 ;
 I $G(@$$^W4ORD@(HZ,"TRICKWAY")),FUNC="PREP"!(FUNC="WAIT") Q
 ;
 I FUNC="RECEIVE",$G(DELAY) H DELAY
 ;
 ;;I 'PRSEND Q
 ;
 N FL S FL="/tmp/tmptrcdata"_$$DT_"-"_JB_"-"_HZ_"-"_ORD_"-"_FUNC
 I $$EXIST^%L1ZOS(FL) C FL:(DELETE)
 O FL:(WRITE:NEWVERSION:REWIND:GROUP="rw")
 U FL
  W "{",!
  W $$RKV("jsonrpc","2.0",1)_",",!
  W $$RKV("pos_status",STAT,1)_",",!
  W $$RKV("carrier_name",PSLNM,1)_",",!
  W $$RKV("carrier_phone",PSLPHONE,1)_",",!
  N HZMLAK ;;S HZMLAK=$$HZLAKNOM^W4HZMST(HZ) ; -- 16.02.26
  S HZMLAK=$$HZMLAK^W4HZMST(HZ)
  I $E(HZMLAK)="W" S HZMLAK=$E(HZMLAK,2,20)
  I $$NEW(HZ) S HZMLAK=$$HZLAKNOM^W4HZMST(HZ) 
  W $$RKV("PosOrderRef",HZMLAK,1)_",",!
  W $$RKV("printed","false",0),!
  W "}",!
 C FL
 ;
 O FL:(REWIND:READONLY) U FL 
 S K=0
 S H=$$DT
 S K=K+1
 S NP=$$NP(H)
 ;
 N ST S ST=$TR($J("",20)," ","-")_" "_$ZD($H,"DD.MM.YY 24:60")
 I $G(HZ) S ST=ST_" Order "_HZ
 S @$$^W4GL("W4TRCKPR")@(H,NP,"SND",K)=ST
 S K=K+1 S @$$^W4GL("W4TRCKPR")@(H,NP,"SND",K)=""
 ;
 F  R A Q:$ZEOF  D
 .S K=K+1
 .S @$$^W4GL("W4TRCKPR")@(H,NP,"SND",K)=A
 C FL
 ;
 S FLUTF=FL_"utf-8"
 ZSY "iconv -c -f cp1255 -t utf-8 "_FL_" -o "_FLUTF
 ;
 S URL="https://www.papajohns.co.il/api/tracker/update/"_ORD
 S HD="Content-Type: application/json"
 D SEND(URL,HD,"POST",FLUTF,HZ_"-"_ORD)
 Q
 ;
 ;
SEND(URL,HD,HOW,FLDATA,DOP) ;
 N (JB,%ARG,%REM,URL,HD,HOW,FLDATA,DOP)
 S DIR="/tmp/"
 S HOW=$G(HOW)
 ;
 S FLTRCOU=DIR_"fltrcou"_$$DT_"-"_JB_"-"_DOP
 ;
 S TOKEN=$G(@$$^W4PRM@("TRICKER","TOKEN"))
 S AUTH="Authorization: Bearer "_TOKEN
 ;
 S ST="curl "
 I $L(AUTH),$L(TOKEN) S ST=ST_"-H """_AUTH_""" "
 S ST=ST_" -H """_HD_""" -L -X "_HOW_" -s -m 70 "_URL
 I $L($G(FLDATA)) S ST=ST_" -d@"_FLDATA
 S ST=ST_" -o "_FLTRCOU ;;_"  > "_DIR_"tmptrcou"_$$DT_"-"_JB_"-"_DOP
 ;
 S FLCMD=DIR_"fltrccmd"_$$DT_"-"_JB_"-"_DOP
 ;
 O FLCMD:(NEWVERSION:REWIND) U FLCMD
  W ST
 C FLCMD
 ;
 ZSY "iconv -c -f cp862 -t utf-8 "_FLCMD_" -o "_FLCMD_"utf-8"
 S CMD="/bin/sh "_FLCMD_"utf-8"
 ZSY CMD
 ;
 ZSY "rm -f "_FLCMD
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S K=0
 D DB(1)
 ;
 S H=$$DT
 S NP=$$NP(H)
 ;
 I $$EXIST^%L1ZOS(FLTRCOU) D
 .C FLTRCOU O FLTRCOU:(REWIND:READONLY)
 .F  U FLTRCOU R A Q:$ZEOF  D 
 ..S K=K+1,@TMP@(K)=A
 ..S @$$^W4GL("W4TRCKPR")@(H,NP,"RESP",K)=A
 ..
 .C FLTRCOU
 .;;ZSY "rm -f "_FLTRCOU
 .;;ZSY "rm -f tmptrcou"_JB_"-*"
 ;
 D DB(2)
 S NP=$O(@$$^W4GL("W4TRCKPR")@(H,99999),-1)+1
 ;
 S @$$^W4GL("W4TRCKPR")@(H,NP,"TIME")=$ZD($H,"DD.MM.YY 24:60")
 S @$$^W4GL("W4TRCKPR")@(H,NP,"CMD")=CMD
 S @$$^W4GL("W4TRCKPR")@(H,NP,"ST")=ST
 S @$$^W4GL("W4TRCKPR")@(H,NP,"ZSY")=$ZSY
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
INIT(JB) ; 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 S URL="https://www.papajohns.co.il/api/auth/token/create"
 S HD="Content-Type: application/json"
 ;
 S KEY=$G(@$$^W4PRM@("TRICKER","KEY"),"test")
 S PSW=$G(@$$^W4PRM@("TRICKER","PSW"),"test")
 ;
 N FL S FL="/tmp/tmptrc"_$$DT_"-"_JB
 C FL:(DELETE)
 O FL:(NEWVERSION:WRITE)
 U FL
  W "{",!
  W $$RKV("jsonrpc","2.0",1)_",",!
  W $$RKV("api_key",KEY,1)_",",!
  W $$RKV("api_secret",PSW,1),!
  W "}",!
 C FL
 ;
 D SEND(URL,HD,"POST",FL)
 Q
 ;
 ; 
DT() ;
 Q $$^W4DZ 
 ;
NP(H) ; 
 Q $O(@$$^W4GL("W4TRCKPR")@(H,99999),-1)+1
 ;
NEW(HZ) ; 
 N ST S ST=$G(@$$^W4ORD@(HZ,"HZMLAK")) 
 I ST?13N1"^"1N.N Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


