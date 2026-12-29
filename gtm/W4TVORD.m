W4TVORD(HZM) ; [ 29.12.26 21:18 ] [ 17.12.26 06:35 ] [ 06.12.26 14:02 ] 
 N (JB,%ARG,%REM,HZM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 ;
 I $G(@$$^W4GL("W4ZICI")@(HZM)) Q
 ;
 S RES=$$^W4GETHZ(HZM) 
 S TMPORD=$$^W4TMPORD
 ;
 S NMB=$$NMB^W4HZMST(HZM)
 I $$PAPJ^W4PRM,NMB=$$MPLK^W4MPCHZ!(NMB=$$COUPLK^W4MPCHZ)!(NMB=20555) Q 1
 ;
 S UR=1
 S FRSTIT(UR)=1,FRSTADD(UR)=""
 ;
 S FILE=$$FILE(HZM)
 I $$EXIST^%L1ZOS(FILE) C FILE:(DELETE)
 O FILE:(REWIND:NEWVERSION):2
 U FILE
 I $G(^DB) U 0
 ;
 D ACNT(1)
 ;
 S CUSTNAME=$$HB($$NAME^W4HZMST(HZM))
 S PHONE=$$SPA^%L1FRM($$TELB^W4HZMST(HZM))
 S PHONE2=$$SPA^%L1FRM($$PELE^W4HZMST(HZM))
 S EMAIL=$$SPA^%L1FRM($$EMAIL^W4HZMST(HZM))
 ;
 W """customer"": {",!
  W $$ST("name",$$HB(CUSTNAME))_",",!
  W $$ST("phone",PHONE)_",",!
  I PHONE2'=PHONE D
  .W $$ST("secondary_phone",PHONE2)_",",!
  W $$ST("email",EMAIL),!
 W "},",!
 ;
 S ORDER=$TR($J(SNIF,5)," ",0)_"-"_$TR($J(HZM,7)," ",0)
 ;
 S DATCB=$$DATCB^W4HZMST(HZM)
 S DATE=$P(DATCB,"  ")
 S TIME=$P(DATCB,"  ",2)
 S DD=$P(DATE,".",1)
 S MM=$P(DATE,".",2)
 S YY=$P(DATE,".",3)
 I $L(YY)=2 S YY="20"_YY
 S DATE=YY_"-"_MM_"-"_DD
 S TIME=TIME_":00" ;;+0300"
 ;
 S HRA=$$HRAED^W4HZMST(HZM)
 ;
 W """order"": {",!
 W $$ST("id",ORDER)_",",!
 W $$ST("order_number",HZM)_",",!
 W $$ST("created",DATE_"T"_TIME)_",",!
 W $$ST("comment",$$HB(HRA)),!
 ;
 S FRSTIT(1)=1
 ;
 S MAINITEM=""
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D
 .S A=$G(^(N))
 .
 .I $P(A,"~")=0 D
 ..S MAINITEM=$P(A,"~",2),MAININD=N
 ..
 ..D ITEM(A,1,N)
 .
 .
 .I $P(A,"~")=1 D
 ..S CD=$P(A,"~",2)
 ..I CD["-C" Q
 ..;;S CD1=$P(A,"~",3)
 ..S CD1=$$SHEM1^W4P(CD)
 ..
 ..I '$$COMPLEX(MAININD) D OPT(A,1,N)
 ..
 ..I $$COMPLEX(MAININD) D
 ...I $$CDA(CD) Q
 ...D ITEM(A,2,N)
 .
 .I $P(A,"~")=2 D
 ..N CD,CD1
 ..S CD=$P(A,"~",2)
 ..I CD["-C" Q
 ..;;S CD1=$P(A,"~",3)
 ..S CD1=$$SHEM1^W4P(CD)
 ..
 ..D OPT(A,2,N)
 ;
 D CLOSEIT(2)
 I $G(OPITEMS(2)) W "]",! S OPITEMS(2)=0 ; -- CLOSE ITEMS LEVEL 2
 D CLOSEIT(1) ; -- CLOSE ITEM
 W "]",! ; --- CLOSE items
 W "},",!; -- CLOSE ORDER
 ;
 D FOOTHD(HZM)
 W "}",! ; -- CLOSE ALL
 ;
 C FILE
 ;
 ZSY "iconv -c -f cp862 -t utf-8 "_FILE_" -o "_FILE_".json"
 S ER=$$SEND(FILE_".json",HZM)
 ;
 K @$$^W4TMPORD
 Q ER
 ;
 ;
ST(RKV,VL) ;
 Q """"_RKV_""": """_VL_""" "
 ;
STN(RKV,VL) ;
 Q """"_RKV_""": "_VL
 ;
 ;
ITEM(A,UR,N)
 S (FRSTIT(UR+1),FRSTSET(UR+1),FRSTOPT(UR+1),FRSTADD(UR+1))=1
 S FRSTADD(UR)=1,FRSTOPT(UR)=1,FRSTSET(UR)=1
 ;
 I '$G(FRSTIT(UR)) D
 .I UR=1,$G(OPIT(2)) D CLOSEIT(2) I $G(OPITEMS(2)) W "]",!
 .D CLOSEIT(UR)
 .W ",",!
 ;
 I $G(FRSTIT(UR)) D
 .W ",",!
 .W """items"": [",!
 .S OPITEMS(UR)=1
 ;
 I UR=1 K OPITEMS(2),OPIT(2),OPOPT(2),OPSET(2),OPADD(2)
 S OPADD(UR)=0,OPOPT(UR)=0,OPSET(UR)=0
 ;
 N PAR,PAR1,MH,QN,DESC,MZMN,CMST,KVZ,KVZ1
 ;
 S PAR=$P(A,"~",2)
 ;;S PAR1=$P(A,"~",3)
 S PAR1=$$SHEM1^W4P(PAR)
 S MH=+$P(A,"~",4)
 S QN=$P(A,"~",5)
 I QN["*" S QN=$P(QN,"*")*$P(QN,"*",2)
 S QN=+QN
 S DESC=$$DESC^W4P(PAR,"H")
 ;
 S MZMN=""
 S CMST=$$CMST^W3HZMST(JB,N)
 I CMST["]" D
 .S MZMN=$P(CMST,"]")
 .I MZMN["[" S MZMN=$P(MZMN,"[",2)
 .S CMST=$P(CMST,"]",$L(CMST,"]"))
 ;
 S KVZ=$$SUG^W4P(PAR)
 S KVZ1=$$SUG1^W4P(PAR)
 ;
 W "{",!
 W $$ST("id",PAR)_",",!
 W $$ST("name",$$HB(PAR1))_",",!
 W $$STN("price",$$JN(MH))_",",!
 W $$STN("quantity",QN)_",",!
 W $$ST("comment",$$HB(CMST))_",",!
 W $$ST("description",$$HB(DESC))_",",!
 W $$ST("assign_to",$$HB(MZMN))_",",!
 W """category"": {",!
   W $$ST("id",KVZ)_",",!
   W $$ST("name",$$HB(KVZ1)),!
   W "}",! ; -- CLOSE CATEGORY ( NO ITEM !)
 ;
 S FRSTIT(UR)=0
 S OPIT(UR)=1
 Q
 ;
 ;
OPT(A,UR,N) ;
 N CDT,NMT,MHT,QNT,QNT0
 ;
 S CDT=$P(A,"~",2)
 ;;S NMT=$P(A,"~",3)
 S NMT=$$SHEM1^W4P(CDT)
 S MHT=+$P(A,"~",4)
 S QNT=$P(A,"~",5)
 S QNT0=QNT
 I QNT["*" S QNT=$P(QNT,"*")*$P(QNT,"*",2)
 S QNT=+QNT
 N QNT00 S QNT00=QNT
 ;
 I $G(FRSTSET(UR)) D
 .W ",",!
 .W """options"": [",!
 .S OPOPT(UR)=1
 ;
 I $$CDA(CDT) D  Q  ; ------------------------------- NEW SET
 .I '$G(FRSTSET(UR)) D 
 ..D CLOSESET(UR)
 ..W ",",!
 .
 .W "{",!
 .W $$ST("id",CDT)_",",!
 .W $$ST("name",$$HB(NMT)),!
 .
 .S FRSTSET(UR)=0,FRSTADD(UR)=1,OPSET(UR)=1
 ;
 I '$$CDA(CDT),$G(FRSTSET(UR)) D
 .W "{",!
 .W $$ST("id","A0")_",",!
 .W $$ST("name","ADDITIONS"),!
 .S FRSTSET(UR)=0,FRSTADD(UR)=1,OPSET(UR)=1
 ;
 I $$CDA(CDT),UR>1 Q
 ;
 I 'FRSTADD(UR) W ",",!
 ;
 I FRSTADD(UR) D
 .W ",",!
 .W """ingredients"" : [",!
 .S OPSET(UR)=1
 ;
 ;----------------------------- END SET -----------------
 W "{",! ; -- ADD
 W $$ST("id",CDT)_",",!
 W $$ST("name",$$HB(NMT))_",",!
 N HRPZ S HRPZ=""
 N QNPZ S QNPZ=$$QN^W4PIZZA(QNT0)
 I QNPZ="++"!(QNPZ="+-")!(QNPZ="-+") D
 .S HRPZ=$S(QNPZ="-+":"oini ivg",QNPZ="+-":"l`ny ivg",1:"mly ybn")
 .W $$ST("option_name",$$HB(HRPZ))_",",!
 ;
 I QNPZ="++",'(QNT#2) S QNT=QNT\2
 I QNT S QNT=1
 I QNT S MHT=$J(MHT*QNT00/QNT,2,2) ; -- 17.12.26
 ;
 W $$STN("price",$$JN(MHT))_",",!
 W $$STN("quantity",QNT),!
 W "}",!
 ;
 S OPADD(UR)=1
 S FRSTADD(UR)=0
 Q
 ;
 ;
CDA(CD) 
 I $E(CD)="A" Q 1
 Q 0
 ;
COMPLEX(IND) ;
 N A,OK S OK=0
 N IND1 S IND1=IND F  S IND1=$O(@$$^W4TMPORD@(IND1)) Q:IND1=""  S A=$G(^(IND1)) Q:$P(A,"~")=0  I IND1 D  Q:OK
 .I $P(A,"~")=2 S OK=1
 Q OK
 ;
CLOSESET(UR) ;
 I $G(OPSET(UR)) W "]",!,"}",! S OPSET(UR)=0 ; -- CLOSE INGREDIENTS & SET
 Q
 ;
CLOSEOPT(UR) ;
 I $G(OPOPT(UR)) W "]",! S OPOPT(UR)=0
 Q
 ;
CLOSEIT(UR) ;
 I '$G(OPIT(UR)) Q 
 D CLOSESET(UR)
 D CLOSEOPT(UR)
 W "}",!; -- CLOSE ITEM
 S OPIT(UR)=0
 Q
 ;
HB(VL) ;
 S VL=$$SPA^%L1FRM(VL)
 S VL=$$RPL^%L1FRM(VL,"""","''")
 S VL=$$CLR^W3NEWHZN(VL)
 S VL=$$INVH^%L1FRM(VL)
 ;;I $G(^DB) Q $$H2U^%L1FRM(VL)
 Q $TR(VL,TS0,TSS)
 ;
 ;
SEND(FILE,HZM)
 N (JB,%ARG,%REM,HZM,FILE) D ^%L1TS
 ;
 S TOKEN=$G(@$$^W4PRM@("TEAV","TOKEN"))
 S CONNECT=$G(@$$^W4PRM@("TEAV","CONNECT"))
 S URL=$G(@$$^W4PRM@("TEAV","URL"))
 ;;S URL=URL_"?token="_TOKEN_"&connection="_CONNECT
 ; 
 S AUTH="Authorization: Bearer "_TOKEN
 S HD="Content-Type: application/json"
 S FLOU=$P(FILE,".")_".ou"
 ;
 S ST="curl "
 S ST=ST_" -H """_HD_""" -L -X POST -s -m 30 '"_URL_"'"
 ;;S ST=ST_" -d ""token="_TOKEN_"&connection="_CONNECT_""" "
 S ST=ST_" -d@"_FILE
 S ST=ST_" > "_FLOU
 ;
 S FLCMD=$P(FILE,".")_".cmd"
 ;
 O FLCMD:(NEWVERSION:REWIND) U FLCMD
  W ST
 C FLCMD
 ;
 S H=$$DT
 S NP=$O(@$$^W4GL("W4TVPR")@(H,99999),-1)+1
 S @$$^W4GL("W4TVPR")@(H,NP,HZM,"ORD")=HZM_" \ "_$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",30)," ","-")
 S @$$^W4GL("W4TVPR")@(H,NP,HZM,"ORD","A-ST")=ST
 ;
 D PROTCONT(FILE,"ORD")
 ;
 S CMD="/bin/sh "_FLCMD
 S @$$^W4GL("W4TVPR")@(H,NP,HZM,"ORD","CMD")=CMD
 ZSY CMD
 S @$$^W4GL("W4TVPR")@(H,NP,HZM,"ORD","CMD-ZSY")=$ZSY
 I $ZSY K @$$^W4TMPORD Q $ZSY_"CMD"
 ;
 ;;ZSY "rm -f "_FLCMD ; -- *** ZMANY
 ;
 ;------------------- RESPONSE ---------------
 S TMP=$$^W4MAIN("TMP") K @TMP
 S K=0
 D DB(1)
 ;
 S RES="",ER="",ER1="",RID=""
 N RJ S RJ=$$^%L1JSON(FLOU,TMP)
 ;
 D DB(2)
 M @$$^W4GL("W4TVPR")@(H,NP,HZM,"ORD","RESP")=@TMP
 ;
 N GL S GL=$$^W4GL("W4TVORD")
 N DZ S DZ=$$^W4DZ 
 N IND S IND=$O(@GL@(DZ,HZM,99999),-1)+1
 ;
 S GL=GL_"("_DZ_","_HZM_","_IND_")"
 N GLI S GLI=$$^W4GL("W4TVORDI")_"("_HZM_")"
 ;
 S @GL=$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",35)," ","-")
 ;
 N N,A S N="" F  S N=$O(@TMP@(1,N)) Q:N=""  I N D
 .S A=$G(^(N))
 .D GET(TMP,1,N,GL)
 ;
 K @TMP
 ;
 K @GLI
 M @GLI=@GL
 S @GLI=DZ
 ;
 S ORDTV=$G(@GLI@("order_number"))
 S ERCD=$G(@GL@("error_code"))
 S ERDESC=$G(@GL@("error_description"))
 I $$FUNC^%UCASE(ERCD)="NULL"!((ERCD="")&ORDTV) S RES=0
 E  S RES=ERCD_" - "_$$FUNC^%UCASE(ERDESC)
 ;
 I ORDTV,RES=0 D 
 .N DZ S DZ=$$^W4DZ
 .S @$$^W4GL("W4TVH2O")@(HZM)=ORDTV
 .S @$$^W4GL("W4TVH2O")@(HZM,"TIME")=$H
 .S @$$^W4GL("W4TVH2OD")@(DZ,HZM)=ORDTV
 .S @$$^W4GL("W4TVO2H")@(ORDTV)=HZM
 .S @$$^W4GL("W4TVO2HD")@(DZ,ORDTV)=HZM
 ;
 Q RES
 ;
 ;
FOOTHD(HZM) ;
 N (JB,%ARG,%REM,HZM,ORDER)
 D ^%L1TS
 W """fulfillment"": {",!
  S DAT=$$TRH^W4HZMST(HZM)
  S DD=$P(DAT,".")
  S MM=$P(DAT,".",2)
  S YY=$P(DAT,".",3)
  I $L(YY)=2 S YY="20"_YY
  S SHAA=$$SHAA^W4HZMST(HZM) 
  S TOTIME=YY_"-"_MM_"-"_DD_"T"_SHAA_":00" ;;+0300"
  S TYPDLV="DELIVERY"
  I $$TAKEAWAY^W4HZMST(HZM) S TYPDLV="PICKUP"
  I $$HZM^W4MSD(HZM) S TYPDLV="EATIN"
  ;
  S RMRK=$$CMNT^W4HZMST(HZM)
  W $$ST("type",TYPDLV)_",",!
  W $$ST("promised_time",TOTIME)_",",!
  W """delivery_details"": {",!
   W $$ST("country","Israel")_",",!
   S CITY=$$CITY^W3HZMST(JB)
   W $$ST("city",$$HB(CITY))_",",!
   S STREET=$$STREET^W3HZMST(JB)
   W $$ST("street",$$HB(STREET))_",",!
   S HOME=$$HOME^W3HZMST(JB)
   S HOME=$$NUM^%L1FRM(HOME)
   W $$ST("house_number",HOME)_",",!
   S ENTRANCE=$$ENTRANCE^W3HZMST(JB)
   W $$ST("entrance",$$HB(ENTRANCE))_",",!
   S FLOOR=$$FLOOR^W3HZMST(JB)
   W $$ST("floor",$$HB(FLOOR))_",",!
   S FLAT=$$FLAT^W3HZMST(JB)
   W $$ST("apartment",FLAT)_",",!
   W $$ST("remark",$$HB(RMRK))_",",!
   S COMP=$$COMP^W3HZMST(JB)
   W $$ST("company_name",$$HB(COMP))_",",!
   S COORD=$$COORD^W3HZMST(JB)
   S COORD=$TR(COORD,";",",")
   S LAT=+$P(COORD,",")
   S LONG=+$P(COORD,",",2)
   W $$STN("latitude",LAT)_",",!
   W $$STN("longitude",LONG),!
  W " }",!; --- CLOSE DELIVERY-DETAILS
  ;
  D COURIER(HZM)
  ;
  W "},",! ; -- CLOSE FULFILLMENT
  ;
  W " ""payments"": [",!
  S PRPAY=0
  N SSUM S SSUM=0
  ;
  S IND="" F  S IND=$O(@$$^W4ORD@(HZM,"CB",IND)) Q:IND=""  D
  .S SUGT1="",LKHN="" 
  .I IND="V" S SUGT1="CREDIT_CARD"
  .I IND="MZ" S SUGT1="CASH"
  .I IND="CH" S SUGT1="CHECK"
  .I IND="ASR" S SUGT1="CREDIT"
  .I SUGT1="" Q
  .
  .S IND1="" F  S IND1=$O(@$$^W4ORD@(HZM,"CB",IND,IND1)) Q:IND1=""  D
  ..S A=$G(^(IND1))
  ..S SUM=0
  ..I IND="MZ"!(IND="CH") S SUM=$P(A,"*",1)-$P(A,"*",5)
  ..I IND="V" S SUM=$P(A,"*",7)
  ..S STATASR="false" 
  ..
  ..I IND="ASR" D
  ...S LKHN=$P(A,"*")
  ...S LKHR=$P(A,"*",6)
  ...S SUM=$P(A,"*",4)
  ...S STATASR="true"
  ...I LKHN!LKHR D
  ....I LKHN=$$TNBLK!(LKHR=$$TNBLK) S SUGT1="CREDIT_TENBIS" Q
  ....I LKHN=$$CIBLK!(LKHR=$$CIBLK) S SUGT1="CREDIT_CIBUS" Q
  ....I LKHN=$$COUPLK!(LKHR=$$COUPLK) S SUGT1="CREDIT_GOODI" Q
  ....I LKHN=$$MSHLK!(LKHR=$$MSHLK) S SUGT1="CREDIT_MISHLOHA" Q
  ....I LKHN=$$WOLT!(LKHR=$$WOLT) S SUGT1="CREDIT_WOLT" Q
  ....S SUGT1="CREDIT_OTHER"
  .. 
  ..I SUM<.01&(SUM>-.01) Q
  ..
  ..S SSUM=SSUM+SUM
  ..S TID=$$HZMLAKNOM^W4HZMST(HZM)
  ..I TID="" S TID=$$HZMLAK^W4HZMST(HZM)
  ..I TID="" S TID=ORDER
  ..
  ..W " {",!
  ..W $$ST("type",SUGT1)_",",!
  ..W $$STN("amount",$$JN(SUM))_",",!
  ..W $$ST("transaction_id",TID)_",",!
  ..N STATPAY S STATPAY=$S(SUGT1="CASH"!(SUGT1="CHECK"):"false",1:"true")
  ..W $$STN("is_paid",STATPAY)_",",!
  ..W $$STN("is_credit",STATASR),!
  ..W " }",!
  ..S PRPAY=1
  ..I $O(@$$^W4ORD@(HZM,"CB",IND,IND1)) W ",",! S PRPAY=0 Q
  ..N INDN
OCB ..S INDN=$O(@$$^W4ORD@(HZM,"CB",IND))
  ..I INDN'="",INDN'["HNH" W ",",! S PRPAY=0 Q
  ..I INDN["HNH" S IND=INDN G OCB
  ;
  I SSUM<$$TSHL^W4HZMST(HZM) D
  .S TID=$$HZMLAKNOM^W4HZMST(HZM)
  .I TID="" S TID=$$HZMLAK^W4HZMST(HZM)
  .I TID="" S TID=ORDER
  .S SUM=$$TSHL^W4HZMST(HZM)-SSUM
  .I $G(PRPAY) W ",",! 
  .W "{",! 
  .W $$ST("type","CASH")_",",!
  .W $$STN("amount",$$JN(SUM))_",",!
  .W $$ST("transaction_id",TID)_",",!
  .W $$STN("is_paid","false")_",",!
  .W $$STN("is_credit","false"),!
  .W " }",!
  ;
  W "],",!
  ;
  W """totals"": {",!
   S SHUM=+$$TSHL^W4HZMST(HZM)
   W $$STN("total",$$JN(SHUM))_",",!
   S DMSH=+$$DMSH^W4HZMST(HZM)
   W $$STN("delivery",$$JN(DMSH))_",",!
   S DISC=+$$HNH^W4HZMST(HZM)
   W $$STN("discount",$$JN(DISC))_",",!
   S TIP=+$$TIP^W4HZMST(HZM)
   W $$STN("tip",$$JN(TIP))
  W "}",!
 Q
 ;
 ;
TNBLK() ;
 I $G(@$$^W4PRM@("WEB","10BIS")) Q ^("10BIS")
 I $G(@$$^W4PRM@("10BIS")) Q ^("10BIS")
 Q "-"
 ;
CIBLK() ;
 I $G(@$$^W4PRM@("WEB","CIBUS")) Q ^("CIBUS")
 I $G(@$$^W4PRM@("CIBUS")) Q ^("CIBUS")
 Q "-"
 ;
COUPLK() ;
 I $G(@$$^W4PRM@("WEB","COUPPH")) Q ^("COUPPH")
 I $G(@$$^W4PRM@("COUPPH")) Q ^("COUPPH")
 Q "-"
 ;
MSHLK() ;
 I $G(@$$^W4PRM@("WEB","MSH")) Q ^("MSH")
 I $G(@$$^W4PRM@("MSH")) Q ^("MSH")
 Q "-"
 ;
WOLT() ;
 I $G(@$$^W4PRM@("WEB","WOLT")) Q ^("WOLT")
 I $G(@$$^W4PRM@("WOLT")) Q ^("WOLT")
 Q "-"
 ;
COURIER(HZM) ;
 Q
  W ",",!
  W """courier"": {",!
  S PICKUP=""
  W $$STN("app_courier","true")_",",!
  W $$ST("pickup_time",PICKUP)_",",!
  S PSL=$$PSL^W4HZMST(HZM),PSL1=""
  I PSL S PSL1=$G(@$$^W4GL("P1SL")@(PSL))
  W $$ST("name",$$HB(PSL1))_",",!
  S LABEL=""
  W $$ST("label",LABEL),!
  W "  }",!; -- CLOSE COURIER
 Q
 ;
DB(VL) 
 Q 
 ; 
DT() ;
 Q $$^W4DZ 
 ;
SNIF() ;
 I $G(@$$^W4PRM@("IT4WEB","MSD")) Q ^("MSD")
 Q $G(@$$^W4PRM@("WEB","MSD"))
 ;
RESTNAME() ;
 I $L($G(@$$^W4PL@("ESEK",1.5))) Q ^(1.5)
 Q $G(@$$^W4PL@("ESEK",1))
 ;
JN(VL) ;
 Q $J(VL,2,2)
 ;
DIR() ;
 Q "/tmp/"
 ;
FILE(HZM)
 Q $$DIR_"tv"_$$DT_"_"_HZM_"_"_JB
 ;
 ;
ACNT(PR) ;
 S RESTNAME=$$RESTNAME
 S TOKEN=$G(@$$^W4PRM@("TEAV","TOKEN"))
 S CONNECT=$G(@$$^W4PRM@("TEAV","CONNECT"))
 S SNIF=$$SNIF
 ;
 W "{",!
 W """account"": {",!
 I $G(PR) W $$ST("name",$$HB(RESTNAME))_",",!
 W $$ST("token",TOKEN)_",",!
 W $$ST("connection",CONNECT)_",",!
 W $$STN("venue_id",+SNIF),!
 W "},",! 
 Q
 ;
GET(GL1,I1,I2,GL2) ; 
 N A S A=$G(@GL1@(I1,I2))
 N A1,A2 
 S A1=$$SPA^%L1FRM($P(A,":"))
 I $E(A1)="""" S A1=$E(A1,2,$L(A1)-1)
 S A2=$$SPA^%L1FRM($P(A,":",2))
 I $E(A2)="""" S A2=$E(A2,2,$L(A2)-1)
 I A1'="" S @GL2@(A1)=A2
 Q 
 ;
PROTCONT(FILE,IND) ; 
 I '$$EXIST^%L1ZOS(FILE) Q
 O FILE:(REWIND:READONLY)
 U FILE
 N A,SH S SH=0
 F  R A Q:$ZEOF  D
 .S SH=SH+1
 .S @$$^W4GL("W4TVPR")@(H,NP,HZM,IND,"CONT",SH)=A
 C FILE
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 






