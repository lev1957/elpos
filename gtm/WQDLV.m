WQDLV ; [ 18.08.25 10:57 ] [ 17.08.25 14:20 ] [ 22.01.24 12:52 ] 
CR(ORD) ; 
 N (JB,%ARG,%REM,ORD)
 I $D(@$$^W4ORD@(ORD))'=11 Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 S URL="https://sendimanapi.com/delivery/createDelivery"
 S HD="'Content-Type: application/x-www-form-urlencoded'"
 S COORD=$G(@$$^W4ORD@(ORD,"COORD"))
 S COORD=$TR(COORD,";",",")
 ;
 S DATA="" ;;"-d "'branch_name="_$G(@$$^W4PRM@("SNDY","BRANCH"))_"' "
 S REST=$$REST(ORD)
 S DATA=DATA_"-d 'rest_username="_REST_"' "
 S DATA=DATA_"-d 'client_city="_$$CITY(ORD)_"' "
 S DATA=DATA_"-d 'client_street="_$$STREET(ORD)_"' "
 S DATA=DATA_"-d 'client_building="_$$HOME(ORD)_"' "
 S DATA=DATA_"-d 'client_name="_$$NAME(ORD)_"' "
 S DATA=DATA_"-d 'client_phone="_$$TEL(ORD)_"' "
 S DATA=DATA_"-d 'order_delay="_$$DELAY(ORD)_"' "
 I $L($$FLOOR(ORD)) S DATA=DATA_"-d 'client_floor="_$$FLOOR(ORD)_"' "
 I $L($$ENTRY(ORD)) S DATA=DATA_"-d 'client_entry="_$$ENTRY(ORD)_"' "
 S DATA=DATA_"-d 'client_apartment="_$$APP(ORD)_"' "
 N HRA S HRA=$$HB($$HRA^W4HZMST(ORD))
 I $L(HRA) S DATA=DATA_"-d 'client_comment="_HRA_"' "
 S DATA=DATA_"-d 'order_id="_ORD_"' "
 S DATA=DATA_"-d 'commitment_time="_$$TIME(ORD)_"' "
 ;
 I COORD,COORD["," D
 .S DATA=DATA_"-d 'client_latitude="_$P(COORD,",")_"' "
 .S DATA=DATA_"-d 'client_longitude="_$P(COORD,",",2)_"' "
 ;
 N MZM S MZM=$$MZM^W4HZMST(ORD)
 I MZM S DATA=DATA_"-d 'sum_cash="_$J(MZM,2,2)_"'"
 ;
 N DT S DT=$$^W4DZ
 S @$$^W4GL("WQDLV")@(DT,ORD)=$H
 S @$$^W4GL("WQDLV")@(DT,ORD,$H)=$ZD($H,"DD.MM.YY 24:60")_"\"_$G(%ARG("PROG"))
 ;
 D SEND("CR-"_ORD,URL,HD,DATA)
 Q
 ;
 ;
DET ;
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;------------------------------ 26/03/23 --------------------
 N DT S DT=$$^W4DZ
 ;;N HZ S HZ="" F  S HZ=$O(@$$^W4GL("WQDLV")@(DT,HZ)) Q:HZ=""  D 
 .I '$D(@$$^W4GL("WQORDSN")@(HZ)) D CR(HZ)
 ; ------------------------------------------------------------
 ;;S URL="https://sendimanapi.com/delivery/getApiDeliveryDetails"
 S URL="https://sendimanapi.com/delivery/getDeliveriesBySendiOrderIds"
 S HD="'Content-Type: application/json'"
 S ORDLIST=$$ORDLIST
 I ORDLIST=""!(ORDLIST="<PUSTO>") Q
 ;
 F II=1:10 Q:II>$L(ORDLIST,",")  D
 .S ORDL=$P(ORDLIST,",",II,II+9)
 .S DATA="-d '["_ORDL_"]'"
 .D SEND("DET-"_$TR($H,",","-"),URL,HD,DATA)
 .H 1
 Q
 ;
 ;
SEND(IND,URL,HD,DATA) ;
 N (JB,%ARG,%REM,IND,URL,HD,DATA)
 S DIR="/tmp/"
 ;
 S FLQOU=DIR_"flqou"_$$DZ_"-"_JB_"-"_IND
 S PW=$G(@$$^W4PRM@("SNDY","PW"))
 S AUTH="'Authorization: Basic "_PW_"'"
 ;
 D DB(0)
 S FLQDATA=DIR_"flqdata"_$$DZ_"-"_JB_"-"_IND 
 O FLQDATA:(NEWVERSION:REWIND) U FLQDATA
 W "curl -s -H "_AUTH_" -H "_HD_" -L -X POST -s -m 30 "_URL_" "_DATA_" -o "_FLQOU
 C FLQDATA
 D DB(.5)
 ;
 ZSY "iconv -c -f cp862 -t utf-8 "_FLQDATA_" -o "_FLQDATA_"utf-8"
 S CMD="/bin/sh "_FLQDATA_"utf-8"
 ZSY CMD
 ;
 ;;ZSY "rm -f "_FLQDATA
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S K=0
 D DB(1)
 ;
 I $$EXIST^%L1ZOS(FLQOU) D
 .C FLQOU O FLQOU:(REWIND:READONLY)
 .F  U FLQOU R A Q:$ZEOF  D 
 ..S K=K+1,@TMP@(K)=A
 ..
 ..I $P(IND,"-")="CR" D
 ...S A1=A ;;$TR(A," ","")
 ...S A3=$P($P(A1,"""data"":",2),"""msg""")
 ...S ORDID="order_id"
 ...S ORDIDKV=""""_ORDID_""""
 ...N HZM S HZM=+$P(IND,"-",2) Q:'HZM
 ...S B=ORDIDKV_$P(A3,ORDIDKV,2)
 ...S ORDSN=$$GET(B,ORDID) Q:'ORDSN
 ...S @$$^W4GL("WQORDSN")@(HZM)=ORDSN
 ..
 ..I $P(IND,"-")="DET" D
 ...S A1=A ;;$TR(A," ","")
 ...;;Q:A1'["200{"
 ...;;S A2=$P($P(A1,"200{",2),"500{")
 ...S A3=$P($P(A1,"""data"":",2),"""msg""")
 ...S ORDID="order_id"
 ...S ORDIDKV=""""_ORDID_""""
 ...S SNDORDID="sendi_order_id"
 ...S SNDORDIDKV=""""_SNDORDID_""""
 ...;
 ...F I=1:1:$L(A3,""""_ORDID_"""") D
 ....;
 ....S B=ORDIDKV_$P(A3,ORDIDKV,I+1)
 ....S HZM=$$GET(B,ORDID) Q:'HZM  Q:'$D(@$$^W4ORD@(HZM))
 ....S B1=SNDORDIDKV_$P(A3,SNDORDIDKV,I+1)
 ....S ORDSN=$$GET(B1,SNDORDID)
 ....S @$$^W4GL("WQORDSN")@(HZM)=ORDSN
 ....N TMPREP S TMPREP=$G(@$$^W4ORD@(HZM,"PREP")) 
 ....
 ....S STAT=$$GET(B,"delivery_status")
 ....
 ....S TAKED=$$GET(B,"picked_up_at") I TAKED="null" S TAKED=""
 ....S SUPPLIED=$$GET(B,"delivered_at") I SUPPLIED="null" S SUPPLIED=""
 ....S PSLTEL=$$GET(B,"driver_phone")
 ....S PSL=$$FINDPSL(PSLTEL)
 ....I PSL,STAT>0,'$$PSL^W4HZMST(HZM) D  ;,TAKED'="" D
 .....I $$MM^W4PRM D  Q   
 ......S @$$^W4MAIN("TMPDLV")@(HZM)=PSL
 ......D SGPSL^W4MMDLV(HZM)
 .....N WQDLV S WQDLV=""
 .....D SGPSL^W4DLVORD(HZM,PSL)
 ....I PSL,STAT>0,$$PSL^W4HZMST(HZM),PSL'=$$PSL^W4HZMST(HZM) D
 .....S $P(@$$^W4ORD@(HZM,"TM"),"\")=PSL ; -- 22/01/24
 ....
 ....I STAT>0,STAT<4,'$D(@$$^W4ORD@(HZM,"READY")) D
 .....S ^("READY")=$H
 .....I $$TRICKER^W4PRM(HZM) D ^W4TRICKR(JB,HZM_"<>"_$G(PSL),"COMPLETE")
 ....
 ....I TAKED>0 S TAKED=$$T2H(TAKED) I TAKED>0 D
 .....S @$$^W4ORD@(HZM,"TAKED")=TAKED
 ....
 ....I SUPPLIED>0,STAT=3 S SUPPLIED=$$T2H(SUPPLIED) I SUPPLIED>0 D
 .....S @$$^W4ORD@(HZM,"SUPPLIED")=SUPPLIED
 .....I $$TRICKER^W4PRM(HZM) D ^W4TRICKR(JB,HZM_"<>"_$G(PSL),"DLV")
 .
 .C FLQOU
 .;;ZSY "rm -f "_FLQOU
 .;;ZSY "rm -f tmpou"_JB_"-*"
 ;
 D DB(2)
 S H=+$H
 S IND1=$P(IND,"-")
 S NP=$O(@$$^W4GL("WQPROT")@(H,IND1,99999),-1)+1
 S @$$^W4GL("WQPROT")@(H,IND1,NP)=CMD
 S @$$^W4GL("WQPROT")@(H,IND1,NP,"ZSY")=$ZSY
 Q
 ;
 ;
REST(ORD) ;
 I $$MM^W4PRM Q $$MSDHZM^W4HZMST(ORD)
 Q $G(@$$^W4PRM@("SNDY","REST"))
 ;
NMREST(ORD) ;
 Q $$MSDN^W3R(ORD)
 ;
CITY(ORD) ;
 N IR S IR=$$IR^W4HZMST(ORD) ;
 I IR="" S IR="TAKEAWAY"
 Q $$HB(IR) ;
 ;
STREET(ORD) ;
 N STR S STR=$$KTV^W4HZMST(ORD)
 I STR="" S STR="TAKEAWAY"
 Q $$HB(STR)
 ;
HOME(ORD) ;
 N HOME S HOME=$$BAIT^W4HZMST(ORD)
 I HOME="" S HOME=0
 Q $$HB(HOME)
 ;
NAME(ORD) ;
 N NM S NM=$$LKHNM^W4HZMST(ORD)
 S NM=$TR(NM,"'","")
 S NM=$TR(NM,"""","")
 Q $$HB(NM)
 ;
TEL(ORD) ;
 N TEL S TEL=$$TELB^W4HZMST(ORD)
 I TEL="" S TEL="0000000"
 Q TEL
 ;
FLOOR(ORD) ;
 N FLOOR S FLOOR=$$KOMA^W4HZMST(ORD) ;
 I FLOOR="" S FLOR=0
 Q $$HB(FLOOR)
 ;
ENTRY(ORD) ;
 Q $$HB($$CNISA^W4HZMST(ORD))
 ;
APP(ORD) ;
 N APP S APP=$$DIRA^W4HZMST(ORD)
 I APP="" S APP=0
 Q $$HB(APP)
 ;
TIME(ORD) ;
 N TIMES,TIMEF
 S TIMES=$P($$DATCB^W4HZMST(ORD),"  ")_","_$P($$DATCB^W4HZMST(ORD),"  ",2)
 S TIMEF=$$TRH^W4HZMST(ORD)_","_$$SHAA^W4HZMST(ORD)
 Q $$DIF^%L1TIME(TIMEF,TIMES)
 ;
TOT(ORD) ;
 Q +$$TSHL^W4HZMST(ORD) 
 ;
DELAY(ORD) ;
 I $$PAPJ^W4PRM Q 5
 Q 0
 ;
HB(RKV) ;
 ;;Q $$^%L1CNV(RKV)
 S RKV=$$INVH^%L1FRM(RKV)
 S RKV=$TR(RKV,"'""","")
 Q $TR(RKV,TS0,TSS)
 ;
ORDLIST(STAM) ;
 N DT,N,GL,ST S DT=$$^W4DZ
 S ST=""
 S GL=$$^W4GL("WQDLV")
 ;
 S N="" F  S N=$O(@GL@(DT,N)) Q:N=""  D
 .I $$DEL^W4DEL(N) Q
 .I $L($$SUPPLIED^W4HZMST(N)) Q
 .N ORDSN S ORDSN=$$ORDSN(N) Q:ORDSN=""
 .S ST=ST_ORDSN_","
 ;
 I $E(ST,$L(ST))="," S ST=$E(ST,1,$L(ST)-1)
 Q ST
 ;
 ;
ORDSN(ORD) ; 
 Q $G(@$$^W4GL("WQORDSN")@(ORD))
 ;
DB(PRM) ;
 ;;U 0 W PRM,!
 Q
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
T2H(DATTM) ; 
 I DATTM?4N1"-".E I DATTM'[" " S DATTM=$E(DATTM,1,10)_" "_$E(DATTM,11,255)
 S DAT=$P(DATTM," ")
 S DAT=$P(DAT,"-",3)_"."_$P(DAT,"-",2)_"."_$E(DAT,3,4)
 S DT=$$^%L1DC(DAT,3)
 S TIM=$P(DATTM," ",2)
 S SEC=TIM*3600+($P(TIM,":",2)*60)
 Q DT_","_SEC
 ;
FINDPSL(PSLTEL) ; 
 N PSL,TEL S PSL=""
 S PSLTEL=$TR(PSLTEL," -","")
 N N S N="" F  S N=$O(@$$^W4GL("P1SL")@(N)) Q:N=""  D  Q:PSL
 .S TEL=$P($G(^(N,1)),"\",2) Q:TEL=""
 .I $TR(TEL," -","")=PSLTEL S PSL=N
 Q PSL 
 ;
DZ() ;
 Q $$^W4DZ
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
