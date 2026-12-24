W4DAORD(HZM) ; [ 29.09.24 16:48 ] [ 27.09.24 17:18 ] [ 26.09.24 09:37 ] 
 N (JB,%ARG,%REM,HZM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 S SNIF=$$SNIF
 S RES=$$^W4GETHZ(HZM) 
 S TMPORD=$$^W4TMPORD
 ;
 S UR=1
 S FRSTIT(UR)=1,FRSTADD(UR)=""
 ;
 S FILE=$$FILE(HZM)
 I $$EXIST^%L1ZOS(FILE) C FILE:(DELETE)
 ;
 O FILE:(REWIND:NEWVERSION):2
 U FILE
 ;;I $G(^DB) U 0
 ;
 W "{",!
 W """RestID"": """_$$SNIF_""", ",!
 ;
 S CUSTNAME=$$HB($$NAME^W4HZMST(HZM))
 S PHONE=$$TELB^W4HZMST(HZM)
 S EMAIL=$$EMAIL^W4HZMST(HZM)
 ;
 S ORDER=$$ORDID(SNIF,HZM)
 ;
 S DATCB=$$DATCB^W4HZMST(HZM)
 S DATE=$P(DATCB,"  ")
 S TIME=$P(DATCB,"  ",2)
 S DD=$P(DATE,".",1)
 S MM=$P(DATE,".",2)
 S YY=$P(DATE,".",3)
 I $L(YY)=2 S YY="20"_YY
 S DATE=DD_"/"_MM_"/"_YY
 ;
 S CMNT=$$HRA^W4HZMST(HZM)
 ;
 W $$ST("OrderID",ORDER)_",",!
 W $$ST("OredrTime",TIME)_",",!
 W $$ST("OredrDate",DATE)_",",!
 S TRH=$$TRH^W4HZMST(HZM),SHAA=$$SHAA^W4HZMST(HZM)
 S TRH=$TR(TRH,"./","")
 S TRH=$E(TRH,1,2)_"/"_$E(TRH,3,4)_"/20"_$E(TRH,5,6)
 W $$ST("OredrTargetTime",TRH)_",",!
 W $$ST("OredrTargetDate",SHAA)_",",!
 S READYTIME=$$READY^W4HZMST(HZM)
 I READYTIME D
 .S READYTIME=$ZD(READYTIME,"DD/MM/YYYY 24:60")
 .W $$ST("ReadinessAbsDateTime",READYTIME)_",",!
 ;
 W $$ST("OrderRemark",$$HB(CMNT))_",",!
 W $$ST("CostName",$$HB(CUSTNAME))_",",!
 W $$ST("CostPhone",PHONE)_",",!
 S TAW=$S($$TAKEAWAY^W4HZMST(HZM):"true",1:"false")
 W $$ST("TakeAway",TAW)_",",!
 W $$ST("CostAddCity",$$HB($$IR^W4HZMST(HZM)))_",",!
 W $$ST("CostAddStreet",$$HB($$KTV^W4HZMST(HZM)))_",",!
 W $$ST("CostAddBuilding",$$BAIT^W4HZMST(HZM))_",",!
 W $$ST("CostAddApartment",$$DIRA^W4HZMST(HZM))_",",!
 ;
 S COORD=$$COORD^W4HZMST(HZM)
 S COORD=$TR(COORD,";",",")
 I COORD,COORD["," D
 .N LAT,LONG
 .S LAT=$P(COORD,",")
 .S LONG=$P(COORD,",",2)
 .W """VerifiedLocation:"" :{",!
 . W """Latitude:"":"_LAT_",",!
 . W """Longitude:"":"_LONG_",",!
 .W "},",!
 ;
 W $$ST("OrderPrice",$J($$TSHL^W4HZMST(HZM),2,2))_",",!
 S MZM=$$MZM^W4HZMST(HZM)
 S IFMZM=$S(MZM:"true",1:"false")
 S IFCA=$S($$CA^W4HZMST(HZM):"true",1:"false")
 W $$ST("OrderToatalCash",$J(MZM,2,2))_",",!
 W $$ST("IsCashPaid",IFMZM)_",",!
 W $$ST("IsCardPaid",IFCA)_",",!
 W $$ST("VIP","false")_",",!
 W $$ST("ExtraSize","false")_",",!
 ;
 W """OrderContent"":[",!
 S FRSTIT(1)=1
 ;
 S MAINITEM=""
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D
 .S A=$G(^(N))
 .
 .I $P(A,"~")=0 D
 ..S MAINITEM=$P(A,"~",2),MAININD=N
 ..;;I '$G(FRSTIT(1)) W ",",!
 ..D ITEM(A,1,N) 
 .
 .I $P(A,"~")=1 D
 ..S CD=$P(A,"~",2)
 ..I CD["-C" Q
 ..S CD1=$P(A,"~",3)
 ..
 ..;;I '$$COMPLEX(MAININD) D OPT(A,1,N)
 ..D OPT(A,1,N)
 ..
 ..;;I $$COMPLEX(MAININD) D
 ...I $$CDA(CD) Q
 ...D ITEM(A,2,N)
 .
 .;;I $P(A,"~")=2 D
 ..N CD,CD1
 ..S CD=$P(A,"~",2)
 ..I CD["-C" Q
 ..S CD1=$P(A,"~",3)
 ..D OPT(A,2,N)
 ;
 D CLOSEIT(2)
 I $G(OPITEMS(2)) W "]",! S OPITEMS(2)=0 ; -- CLOSE ITEMS LEVEL 2
 D CLOSEIT(1) ; -- CLOSE ITEM
 W "]",! ; --- CLOSE ORDER CONTENT
 W "}",!; -- CLOSE ORDER
 ;
 ;;W "}",! ; -- CLOSE ALL
 ;
 C FILE
 ;
 N FLJSN S FLJSN=FILE_".json"
 S CMD="iconv -c -f cp862 -t utf-8 "_FILE_" -o "_FLJSN
 ZSY CMD
 S ER=$$SEND(FLJSN,HZM,ORDER)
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
 ;
 I '$G(FRSTIT(UR)) D
 .;;I UR=1,$G(OPIT(2)) D CLOSEIT(2) I $G(OPITEMS(2)) W "]",!
 .D CLOSEIT(UR) W ","
 ;
 I $G(FRSTIT(UR)) D
 .S OPITEMS(UR)=1
 ;
 I UR=1 K OPITEMS(2),OPIT(2),OPOPT(2),OPSET(2),OPADD(2)
 S OPADD(UR)=0,OPOPT(UR)=0,OPSET(UR)=0
 ;
 N PAR,PAR1,MH,QN,DESC,MZMN,CMST,KVZ,KVZ1
 ;
 S PAR=$P(A,"~",2)
 S PAR1=$P(A,"~",3)
 S MH=+$P(A,"~",4)
 S QN=$P(A,"~",5)
 I QN["*" S QN=$P(QN,"*")*$P(QN,"*",2)
 S QN=+QN
 S DESC=$$DESC^W4P(PAR,"H")
 ;
 W "{",!
 W $$STN("Id",PAR)_",",!
 W $$STN("Quantity",QN)_",",!
 W $$ST("Item",$$HB(PAR1))_",",!
 W $$ST("Price",$$JN(MH)),!
 ;
 S FRSTIT(UR)=0
 S OPIT(UR)=1
 Q
 ;
 ;
OPT(A,UR,N) ;
 N CDT,NMT,MHT,QNT
 ;
 S CDT=$P(A,"~",2)
 S NMT=$P(A,"~",3)
 S MHT=+$P(A,"~",4)
 S QNT=$P(A,"~",5)
 I QNT["*" S QNT=$P(QNT,"*")*$P(QNT,"*",2)
 S QNT=+QNT
G ;
 I $$CDA(CDT) Q
 ;
 I 'FRSTADD(UR) W ",",!
 ;
 I FRSTADD(UR) D
 .W ",",!
 .W """Addons"" : [",!
 .S OPSET(UR)=1
 ;
 ;;W """DeliveryContentAddon"":{",! ; -- ADD
 W "{",! ; -- ADD
 W $$ST("Id",CDT)_",",!
 W $$ST("Quantity",QNT)_",",!
 W $$ST("Item",$$HB(NMT))_",",!
 W $$STN("Price",$$JN(MHT)),!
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
COMPLEX(IND) ; -- YESH UR2
 N A,OK S OK=0
 N IND1 S IND1=IND F  S IND1=$O(@$$^W4TMPORD@(IND1)) Q:IND1=""  S A=$G(^(IND1)) Q:$P(A,"~")=0  I IND1 D  Q:OK
 .I $P(A,"~")=2 S OK=1
 Q OK
 ;
CLOSESET(UR) ;
 ;;I $G(OPSET(UR)) W "]",!,"}",! S OPSET(UR)=0 ; -- CLOSE INGREDIENTS & SET
 I $G(OPSET(UR)) W "]",! S OPSET(UR)=0 ; -- CLOSE INGREDIENTS & SET
 Q
 ;
CLOSEOPT(UR) ;
 I $G(OPOPT(UR)) W "]",! S OPOPT(UR)=0
 Q
 ;
CLOSEIT(UR) ;
 I '$G(OPIT(UR)) Q 
 D CLOSESET(UR)
 W "}",!; -- CLOSE ITEM
 S OPIT(UR)=0
 Q
 ;
HB(VL) ;
 S VL=$$RPL^%L1FRM(VL,"""","''")
 S VL=$$CLR^W3NEWHZN(VL)
 S VL=$$INVH^%L1FRM(VL)
 ;;I $G(^DB) Q $$H2U^%L1FRM(VL)
 Q $TR(VL,TS0,TSS)
 ;
 ;
SEND(FILE,HZM,ORDER)
 N (JB,%ARG,%REM,HZM,ORDER,FILE) D ^%L1TS
 ;
 S URL=$G(@$$^W4PRM@("DA","URL"))
 ;;S URL="https://api.delivapp.com/data/api/delivery"
 S KEY=$G(@$$^W4PRM@("DA","KEY"))
 ;;S KEY="C0NQ6EAP"
 S APPID=$G(@$$^W4PRM@("DA","APPID"))
 ;;S APPID="W2LCK7NA"
 ; 
 S FLOU=$P(FILE,".")_".ou"
 ;
 S ST="curl -X POST"
 S ST=ST_" -w '{""http_code"":%{http_code}}'" 
 S ST=ST_" -H ""Content-Type: application/json"" "
 S ST=ST_" -H ""X-Parse-REST-API-Key: "_KEY_""" " ; ***
 S ST=ST_" -H ""X-Parse-Application-Id: "_APPID_""" "; ***
 S ST=ST_" -d@"_FILE
 S ST=ST_" -L -s -m 30 '"_URL_"'"
 S ST=ST_" > "_FLOU
 ;
 S FLCMD=$P(FILE,".")_".cmd"
 ;
 O FLCMD:(NEWVERSION:REWIND) U FLCMD
  W ST
 C FLCMD
 ;
 S H=$$DT
 S NP=$O(@$$^W4GL("W4DAPR")@(H,99999),-1)+1
 S @$$^W4GL("W4DAPR")@(H,NP,HZM,"ORD")=HZM_" \ "_$ZD($H,"DD.MM.YY 24:60")_" "_$TR($J("",30)," ","-")
 S @$$^W4GL("W4DAPR")@(H,NP,HZM,"ORD","A-ST")=ST
 ;
 D PROTCONT(FILE,"ORD")
 ;
 S CMD="/bin/sh "_FLCMD
 S @$$^W4GL("W4DAPR")@(H,NP,HZM,"ORD","CMD")=CMD
 ;
 ZSY CMD ; ---- !!!!
 ;
 S @$$^W4GL("W4DAPR")@(H,NP,HZM,"ORD","CMD-ZSY")=$ZSY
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
 ;
 N RJ S RJ=$$^%L1JSON(FLOU,TMP)
 ;
 D DB(2)
 M @$$^W4GL("W4DAPR")@(H,NP,HZM,"ORD","RESP")=@TMP
 ;
 N GL S GL=$$^W4GL("W4DAORD")
 N DZ S DZ=$$^W4DZ 
 N IND S IND=$O(@GL@(DZ,HZM,99999),-1)+1
 ;
 S GL=GL_"("_DZ_","_HZM_","_IND_")"
 N GLI S GLI=$$^W4GL("W4DAORDI")_"("_HZM_")"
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
 S ORDDA=ORDER
 S ERCD=$G(@GLI@("http_code"))
 I $$FUNC^%UCASE(ERCD)="200" S RES=0
 E  S RES=ERCD
 ;
 I ORDDA,RES=0 D 
 .N DZ S DZ=$$^W4DZ
 .S @$$^W4GL("W4DAH2O")@(HZM)=ORDDA
 .S @$$^W4GL("W4DAH2O")@(HZM,"TIME")=$H
 .S @$$^W4GL("W4DAH2OD")@(DZ,HZM)=ORDDA
 .S @$$^W4GL("W4DAO2H")@(ORDDA)=HZM
 .S @$$^W4GL("W4DAO2HD")@(DZ,ORDDA)=HZM
 .S @$$^W4GL("W4DAO2HD")@(DZ,ORDDA)=HZM
 .S @$$^W4ORD@(HZM,"ORDDA")=ORDDA_"\0\"_$ZD($H,"DD.MM.YY 24:60")
 ;
 I RES S @$$^W4ORD@(HZM,"ORDDA")=ORDDA_"\"_RES_"\"_$ZD($H,"DD.MM.YY 24:60")
 Q RES
 ;
 ;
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
 ;;Q "123456" ; ***
 I $G(@$$^W4PRM@("DA","MSD")) Q ^("MSD")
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
 Q $$DIR_"da"_$$DT_"_"_HZM_"_"_JB
 ;
 ;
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
 O FILE:(REWIND:READONLY)
 U FILE
 N A,SH S SH=0
 F  R A Q:$ZEOF  D
 .S SH=SH+1
 .S @$$^W4GL("W4DAPR")@(H,NP,HZM,IND,"CONT",SH)=A
 C FILE
 Q
 ;
ORDID(SNIF,HZM) ;
 Q $TR($J(SNIF,5)," ",0)_"-"_$TR($J(HZM,7)," ",0)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
