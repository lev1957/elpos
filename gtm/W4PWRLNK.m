W4PWRLNK ; [ 10.06.24 07:05 ] [ 07.05.24 15:58 ] [ 02.05.24 18:01 ] 
 Q
 ;
 ;
SBMBID(JB,ORD) ; --------- [4]
 N (JB,%ARG,%REM,ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $$DEL^W4DEL(ORD) Q
 D PREP(ORD) ; --> FL
 ;
 ;;S URL="https://hooks.connectika.io/63b40f315d92e"
 ;;D SEND(FL,URL)
 S URL="https://hook.eu2.make.com/65mwi7civp1gff429hq4gk7g12ugftb5"
 D SEND(FL,URL)
 D ^W4HZ2PDF(ORD)
 D SEND(FILE1,URL)
 Q
 ;
 ;
SNDBID(JB,ORD); ------------- [2]
 N (JB,%ARG,%REM,ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D PREP(ORD)
 ;
 ;;S URL="https://hooks.connectika.io/63b40daa9ad51"
 ;;D SEND(FL,URL)
 S URL="https://hook.eu2.make.com/tp4pso6sfcl7lp4imismayni8oex618h"
 D SEND(FL,URL)
 Q
 ;
 ;
DELBID(JB,ORD) ; --------------- [3]
 N (JB,%ARG,%REM,ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D PREP(ORD)
 ;
 ;;S URL="https://hooks.connectika.io/63b40e5422bec"
 ;;D SEND(FL,URL)
 S URL="https://hook.eu2.make.com/45traka8b6ajq455ewaz2xkkboxhyiau"
 D SEND(FL,URL)
 Q
 ;
 ;
DELORD(JB,ORD) ; ------------------------ [5]
 N (JB,%ARG,%REM,ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D PREP(ORD) ; --> FL
 ;
 ;;S URL="https://hooks.connectika.io/63b40f90bd58b"
 ;;D SEND(FL,URL)
 S URL="https://hook.eu2.make.com/69k8j8xkfdy1wnn31kmxkkvzfg1ml71v"
 D SEND(FL,URL)
 Q
 ;
 ;
UPD(JB,ORD) ; ------------------------ [5]
 N (JB,%ARG,%REM,ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;S ^AA("W4PWRLNK-UPD","TMPORD")=$G(@$$^W4TMPORD)
 ;;S ^AA("W4PWRLNK-UPD","ORDHDOLD")=$$GETP^%W1PRM("ORDHDOLD")
 ;;S ^AA("W4PWRLNK-UPD","W4ORD")=$G(@$$^W4ORD@(ORD))
 D PREP(ORD,1,1) ; --> FL
 ;;S ^AA("W4PWRLNK-UPD")=$G(OKUPD)
 I '$G(OKUPD) Q
 ;
 ;;S URL="https://hooks.connectika.io/6475e59ac93b8"
 ;;D SEND(FL,URL)
 S URL="https://hook.eu2.make.com/tdvcj7e61ldnzbojq6ybi6gwd66n69m5"
 D SEND(FL,URL)
 Q
 ;
 ;
SEND(FL,URL) ;
 I $G(FL)="" Q
 I $G(URL)="" Q
 N EXIST,SIZE
 ;;S EXIST=$$EXIST^%L1ZOS(FL)
 ;;S SIZE=$$SIZE^%L1ZOS(FL)
 ;;S ^AA("W4PWRLNK-SEND",FL,"EXIST")=EXIST
 ;;S ^AA("W4PWRLNK-SEND",FL,"SIZE")=SIZE
 ;;I 'EXIST!(SIZE<20) Q
 ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N FLOU,CMD
 S FLOU=FL_".ou"
 S CMD="curl -s -X POST "_URL_" -H ""Content-Type:application/json"" -d@"_FL_" -o "_FLOU
 ZSY CMD
 ;
 D PROT(CMD)
 ;
 N DZ S DZ=$$^W4DZ
 N IND S IND=$O(^W4PWRCMD(DZ,99999999),-1)+1
 S I=0
 O FLOU:(REWIND:READONLY) U FLOU 
 F  R A Q:$ZEOF  D
 .S I=I+1
 .S ^[$$^W3MAIN]W4PWRCMD(DZ,IND,"RESP",I)=A
 C FLOU
 S ER=$ZSY
 Q
 ;
 ;
PROT(CMD) ; 
 N DZ S DZ=$$^W4DZ
 N IND S IND=$O(^W4PWRCMD(DZ,99999999),-1)+1
 S ^[$$^W3MAIN]W4PWRCMD(DZ,IND)=CMD
 S ^[$$^W3MAIN]W4PWRCMD(DZ,IND,"ZSY")=$ZSY
 Q
 ;
 ;
PATH(STAM) ;
 Q "/tmp/" 
 ;
TIME ;
 S TIME=$ZD($H,"DD/MM/YYYY 24:60")
 Q 
 ;
 ; 
PREP(ORD,PR,UPD) ; 
 N (JB,%ARG,%REM,ORD,PR,UPD,FL,OKUPD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 ;
 S IND=$$INDFL(JB,ORD)
 ;
 S FL=$$PATH_"tmppwrlnk"_IND
 ;
 N PWRLNKID
 S PWRLNKID=$$HZMLAKNOM^W4HZMST(ORD)
 I PWRLNKID["PWRLNK:" S PWRLNKID=$P(PWRLNKID,"PWRLNK:",2)
 D TIME
 I $G(PR) S TIME=$ZD($H,"YYYY-MM-DD 24:60")
 S OKUPD=0
 I $G(UPD) D BDKUPD(ORD) Q:'$G(OKUPD)
 ;
 O FL:(NEWVERSION:REWIND) U FL
  W "{",!
   W """jsonrpc"": ""2.0"",",!
   W """date_time"": """_TIME_""",",!
   ;
   N TRHSHAA
   N DTERUA S DTERUA=$$^%L1DC($$TRH^W4HZMST(ORD),3)
   N SHAA S SHAA=$$SHAA^W4HZMST(ORD)
   I DTERUA'="",SHAA'="" D
   .S TRHSHAA=$ZD(DTERUA,"YYYY-MM-DD")_" "_SHAA
   .W """Event_datetime"": """_TRHSHAA_""",",!
   ;
   W """order_number"":"""_ORD_""",",! 
   W """cust_number"":"""_$$NMB^W4HZMST(ORD)_""",",! 
   W """order_total"":"_$J($$TSHL^W4HZMST(ORD),2,2)_",",! 
   W """Powerlink_ID"":"""_PWRLNKID_""" ",! 
   ;
   I $G(UPD) D
   .W ","
   .D BDKUPD(ORD)
   .I CITYNEW'=CITYOLD W """City"":"""_$TR($$INVH^%L1FRM(CITYNEW),TS0,TS1)_""",",!
   .I KTVNEW'=KTVOLD W """Address"":"""_$TR($$INVH^%L1FRM(KTVNEW),TS0,TS1)_""",",!
   .I KOMANEW'=KOMAOLD W """Koma"":"""_$TR($$INVH^%L1FRM(KOMANEW),TS0,TS1)_""",",!
   .I DIRANEW'=DIRAOLD W """Dira"":"""_$TR(DIRANEW,TS0,TS1)_""",",!
   .I BAITNEW'=BAITOLD W """House_num"":"""_$TR(BAITNEW,TS0,TS1)_""",",!
   .I CMNTNEW'=CMNTOLD W """Address_Info"":"""_$TR($$INVH^%L1FRM(CMNTNEW),TS0,TS1)_""",",!
   .D STAT^W4DHZMSL(ORD)
   .W """Status"":"""_STAT_"""",!
   ;
  W "}",!
 C FL
 ;
 ZSY "iconv -c -f cp1255 -t utf-8 "_FL_" -o "_FL_".json"
 S FL=FL_".json"
 ;
 N DZ S DZ=$$^W4DZ
 N IND S IND=$O(^W4PWRCMD(DZ,99999999),-1)+1
 ;
 S I=0
 O FL:(REWIND:READONLY) U FL 
 F  R A Q:$ZEOF  D
 .S I=I+1
 .S ^[$$^W3MAIN]W4PWRCMD(DZ,IND,"CONT",I)=A
 C FL
 Q
 ;
INDFL(JB,ORD) ;
 N DV,DT
 S DV=$$^W4MYDVN
 S DT=$$^W4DZ
 Q DV_"_"_JB_"_"_DT_"_"_ORD
 ;
BDKUPD(ORD)
 S OKUPD=0
 N STOLD S STOLD=$$GETP^%W1PRM("ORDHDOLD")
 S CITYOLD=$$SPA^%L1FRM($P(STOLD,"\",28))
 S CITYNEW=$$SPA^%L1FRM($$CITY^W3HZMST(JB))
 S KTVOLD=$$SPA^%L1FRM($P(STOLD,"\",3))
 S KTVNEW=$$SPA^%L1FRM($$STREET^W3HZMST(JB))
 S KOMAOLD=$$SPA^%L1FRM($P(STOLD,"\",13))
 S KOMANEW=$$SPA^%L1FRM($$FLOOR^W3HZMST(JB))
 S DIRAOLD=$$SPA^%L1FRM($P(STOLD,"\",14))
 S DIRANEW=$$SPA^%L1FRM($$FLAT^W3HZMST(JB))
 S BAITOLD=$$SPA^%L1FRM($P(STOLD,"\",15))
 S BAITNEW=$$SPA^%L1FRM($$HOME^W3HZMST(JB))
 S CMNTOLD=$$SPA^%L1FRM($P(STOLD,"\",7))
 S CMNTNEW=$$SPA^%L1FRM($$COMMENT^W3HZMST(JB))
 
 I CITYNEW'=CITYOLD S OKUPD=1
 I KTVNEW'=KTVOLD S OKUPD=OKUPD+2
 I KOMANEW'=KOMAOLD S OKUPD=OKUPD+4
 I DIRANEW'=DIRAOLD S OKUPD=OKUPD+8
 I BAITNEW'=BAITOLD S OKUPD=OKUPD+16
 I CMNTNEW'=CMNTOLD S OKUPD=OKUPD+32
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
