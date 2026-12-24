W4EMVN(FUNC,PARAM,HZM) ; [ 30.03.26 07:43 ] [ 29.10.25 17:18 ] [ 05.08.25 13:05 ] 
 N (JB,%ARG,FUNC,PARAM,HZM)
 ;
 D ^%L1TS
 ;;S ^AA("W4EMVN","FUNC")=FUNC
 ;;S ^AA("W4EMVN","PARAM")=$G(PARAM)
 ;;S ^AA("W4EMVN","HZM")=$G(HZM)
 ;
 D KILL^%W1PRM("EMVNER")
 D INIT($G(PARAM))
 ;
 D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 ;
 S @GLPR@(DZ,SH)="W4EMVN\---------------- "_$ZD($H,"DD.MM.YY 24:60")_"\"_$G(FUNC)_"\"_$G(PARAM)_"\"_$G(HZM)
 ;
 S TMPRSP=$$TMPRSP K @TMPRSP
 ;
 I FUNC="GETTOKEN" D GETTOKEN G END
 ;
 S TKTIME=$$TOKENTIME
 ;
 I $$EMV4IP^W4PRM G OFL
 ;
 I 'TKTIME!($$DIF^%L1TIME($H,TKTIME)>(23*60)) D GETTOKEN
 ;
 S TOKEN=$$TOKEN
 ;
 I $L(TOKEN)<10 D  G END
 .S @TMPRSP@(1)="{""result_code"": ""NOTTOKEN"";""result_msg"": ""TOKEN NOT EXIST""}"
 ;
 I $G(CLIENTID)="" D  G END
 .S @TMPRSP@(1)="{""result_code"": ""NOBRIDGEID"";""result_msg"": ""BRIDGEID NOT DEFINED""}"
 ;
OFL ;
 O FILEPRM:(WRITE:NEWVERSION) 
 U FILEPRM
  D PRM(FUNC)
 C FILEPRM
 ;
 O FILEDATA:(WRITE:NEWVERSION) 
 U FILEDATA
  D DATA(FUNC,$G(PARAM))
 C FILEDATA
 ;
 S TMPRSP=$$TMPRSP K @TMPRSP
 I $$EXIST^%L1ZOS(FILEOU) ZSY "rm "_FILEOU
 ;
 N WAIT S WAIT=$G(@$$^W4PRM@("WAITEMV"))
 I WAIT<30 S WAIT=90
 ;
 S CMD="curl -m "_WAIT_" -s -K '"_FILEPRM_"' --location '"_($$URL_CLIENTID)_"' -d @'"_FILEDATA_"' -o '"_FILEOU_"'"
 ZSY CMD
 ;
 S ER=$ZSY
 D PROT(CMD,ER)
 ;
 D SETNP(DV)
 ;
 I ER D  G END
 .S @TMPRSP@(1)="{""result_code"": "_-ER_"";""result_msg"": ""$ZSY="_ER_"""}"
 ;
 D READRESP(FILEOU)
END I $G(ER) D PUT^%W1PRM("EMVNER",ER)
 Q
 ;
 ;
INIT(PARAM) ;
 S VUID=$P(PARAM,";")
 S DZ=$P(VUID,"_")
 I DZ="" S DZ=$$^W4DZ
 S DV=$P(VUID,"_",2)
 I DV="" S DV=$$^W4MYDVN
 S SEC=$P(VUID,"_",3)
 S HZM=$P(VUID,"_",4)
 ;
 D FLNM
 ;
 S GROUPID="Damka"
 S CLIENTID=$$EMVID(DV)
 ;
 S FILEPRM=FLNM_".prm"
 S FILEOU=FLNM_".out"
 S FILEDATA=FLNM_".data"
 ;
 C FILEPRM:(DELETE) 
 C FILEDATA:(DELETE) 
 C FILEOU:(DELETE) 
 Q
 ;
 ;
EMVID(DV) ;
 N ST S ST=$G(@$$^W4GL("W4POSEMV")@(DV))
 ;;Q "2290251608__1409108" ; *** 03/07/24
 Q $P(ST,"\",4)
 ;
FLNM ;
 S FLNM="/tmp/tmpemvn"_VUID
 Q
 ;
PROT(CMD,ER) ;
 N GLPR D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 S @GLPR@(DZ,SH,"CMD")=CMD
 S @GLPR@(DZ,SH,"ZSY")=ER_"\"_$ZD($H,"DD.MM.YY 24:60")_"\"_$G(HZM)
 Q
 ;
 ;
PRM(FUNC) ;
 D WRITEPRM("POST")
 Q
 ;
 ;
DATA(FUNC,PARAM)
 I FUNC="GETSTATUS" D GETSTATUS
 I FUNC="RESETSTATE" D RESETSTATE
 I FUNC="TRAN" D TRAN(PARAM,0)
 I FUNC="TRANCNP" D TRAN(PARAM,1)
 I FUNC="RESTORE" D RESTORE(PARAM)
 I FUNC="REFUND" D REFUND(PARAM) 
 I FUNC="GETPARAMS" D GETPARAMS 
 I FUNC="SEND" D SEND
 I FUNC="EMVCIB" D EMVCIB(PARAM)
 I FUNC="EMVTNB" D EMVCIB(PARAM)
 I FUNC="DISPQR" D DISPQR(PARAM)
 I FUNC="RESTQR" D RESTQR(PARAM)
 Q
 ;
 ;-------------------------------- FUNCTIONS ------------------------
 ;
GETSTATUS ;
 W "{",!
  D NID("GETSTATUS")
  W """method"": ""Get_Status"" " 
 W "}",!
 Q
 ;
 ;
RESETSTATE ;
 W "{",!
  D NID("RESETSTATE")
  W """method"": ""Reset_State"" " 
 W "}",!
 Q
 ;
 ;
TRAN(PARAM,CNP) ;
  N POSID,SUM,TRTYPE
  N DBL,DBLPER,WAITCRD
  ;
  S DBL=+$G(@$$^W4PRM@("EMVN","CHKDBL"),1)
  S DBLPER=+$G(@$$^W4PRM@("EMVN","DBLPER"),1200)
  I DBLPER<20 S DBLPER=20
  S WAITCARD=+$G(@$$^W4PRM@("EMVN","WAITCARD"),90)
  ;
  ;;S PARAM=$$^W4DZ_"_"_$$^W4MYDVN_"_"_$P($H,",",2)_"_"_+$G(HZM) ; ***
  ;;S PARAM=PARAM_";500;1;1;0;5326105300985846;2604;658;307376384" ;***
  ;;S PARAM=PARAM_";500;1;1;0;4580160014629200;1;2701;872;307376384"
  D PRS^%L1FRM(PARAM,"VUID;SUM;TRTYPE;PN;P1;CARD;YYMM;CVV;TZ;AUTHNO;SUGAS",";")
  S POSID=DV
  ;
  D RKV1("{")
    I '$G(CNP) D
    .D RKV("method","Perform_Transaction",1)
    I $G(CNP) D
    .D RKV("method","Perform_CNP_Transaction",1)
    ;
    D NID("TRAN")
    ;
    D RKV("details","{",0,1)
     D RKV("trans_POS_id",VUID,1)
     D RKV("pos_id",POSID,1)
     D RKV("amount",+SUM)
     D RKV("currency_code",376)
     D RKV("emv_trans_type",+TRTYPE)
     D RKV("conversion_rate","1.0")
     I '$G(SUGAS) S SUGAS=1 
     D RKV("credit_terms",SUGAS)
     D RKV("num_payments",+PN)
     D RKV("first_payment",+P1)
     D RKV("payments_link",0)
     ;
     I $G(CNP) D
     .S CNPTRTYPE=2
     .I $G(HZM),$$HZM^W4MSD(HZM) S CRNTRTYPE=1
     .D RKV("CNP_transaction_type",CNPTRTYPE)
     .D RKV("card_number",CARD,1)
     .D RKV("expiration_date_yymm",YYMM,1)
     .D RKV("cvv",CVV,1)
     .D RKV("id_num",TZ,1)
     ;
     D RKV("is_preapproved","false")
     D RKV("authorization","",1)
     D RKV("additional_info",HZM,1)
 ;
     S DBL=$S(DBL:"true",1:"false")
     D RKV("check_double_trans",DBL)
     D RKV("double_trans_check_period_sec",+DBLPER,0,$S($G(CNP):1,1:0))
     I '$G(CNP) D
     .D RKV("card_reading_timeout_sec",+WAITCARD,0,1) ; -- 27/10/24 -> CMNT
    D RKV1("}")
  D RKV1("}")
 Q
 ;
 ;
REFUND(PARAM) ;
 ;
 D PRS^%L1FRM(PARAM,"VUID;TRPOSID;POSID",";")
 ;
 D RKV1("{")
  D NID("REFUND")
  D RKV("method","Cancel_Transaction",1)
  D RKV("details","{",0,1) 
   D RKV("trans_POS_id",TRPOSID,1)
   D RKV("pos_id",POSID,1,1)
  D RKV1("}")
 D RKV1("}")
 Q
 ;
 ;
RESTORE(TRPOSID) ;
 ;;D PRS^%L1FRM(PARAM,"VUID;TRPOSID;POSID",";")
 ;
 D RKV1("{")
  D NID("RESTORE")
  D RKV("method","Get_POS_Trans_Details",1)
  D RKV("details","{",0,1) 
   D RKV("trans_POS_id",TRPOSID,1,1)
  D RKV1("}")
 D RKV1("}")
 Q
 ;
GETPARAMS ;
 N DV S DV=$$^W4MYDVN
 D RKV1("{")
  D NID("GETPARAMS")
  D RKV("method","Get_TPE_Params",1,1)
 D RKV1("}")
 Q
 ;
 ;
SEND ;
 D RKV1("{")
  D NID("SEND")
  D RKV("method","Perform_Periodic_Update",1,1)
 D RKV1("}")
 Q
 ;
 ;
EMVCIB(PARAM) ;
 S VUID=PARAM
 ;
 D RKV1("{")
  D NID("EMVCIB")
  D RKV("method","Read_MSR_Card",1)
  D RKV("details","{",0,1) 
   D RKV("message","Pass Card",1,0)
   D RKV("timeout_sec",30,0,1)
  D RKV1("}")
 D RKV1("}")
 Q
 ;
 ;
DISPQR(PARAM) ;
 N URL,IMG
 S IMG=$P(PARAM,";")_".img"
 S URL=$P(PARAM,";",2) 
 ;
 D RKV1("{")
  D NID("DISPQR")
  D RKV("method","Display_QR_Code",1)
  D RKV("details","{",0,1) 
   D RKV("img_file_name",IMG,1)
   D RKV("hyperlink",URL,1)
   D RKV("timeout_sec",60,0,1)
  D RKV1("}")
 D RKV1("}")
 Q
 ;
 ;
RESTQR(PARAM) ;
 N URL,IMG
 ;
 D RKV1("{")
  D NID("DISPQR")
  D RKV("method","Reset_State",1,1)
 D RKV1("}")
 Q
 ;
 ;
GETTOKEN ;
 N FUNC S FUNC="GETTOKEN"
 D INIT($G(PARAM))
 K @$$^W4GL("W4EMVN")@(DV,"TOKEN")
 S TOKEN=""
 ZSY "rm "_FILEOU 
 S CMD=$$WEBL^W3MAIN_"w4token.sh > "_FILEOU
 ;
 ZSY CMD
 ;
 S ER=$ZSY
 D PROT(CMD,ER)
 I ER U 0 W "ERROR "_$ZSY,! Q
 ;
 D READRESP(FILEOU,1)
 ;
 N A,I
 ;
 F I=1:1 Q:'$D(@TMPRSP@(I))  S A=$G(^(I)) D
 .I A["token" S TOKEN=$$SPA^%L1FRM($P(A,":",2,250))
 ;
 I 'ER D
 .I $E(TOKEN,$L(TOKEN))="," S TOKEN=$E(TOKEN,1,$L(TOKEN)-1)
 .I $E(TOKEN)="""" S TOKEN=$E(TOKEN,2,$L(TOKEN))
 .I $E(TOKEN,$L(TOKEN))="""" S TOKEN=$E(TOKEN,1,$L(TOKEN)-1)
 .;
 .S @$$^W4GL("W4EMVN")@(DV,"TOKEN")=TOKEN
 .S @$$^W4GL("W4EMVN")@(DV,"TOKEN","TIME")=$H
 Q
 ;
 ;
WRITEPRM(MTD)
 I $G(MTD)="" S MTD="POST"
 W "-X "_MTD,!
 I $G(TOKEN)'="" W "-H ""Authorization: Bearer "_TOKEN_""" ",!
 W "-H ""Content-Type: application/json"" ",!
 ;;W "--location ""https://bridge.kupot.co.il/api/bridge/Damka/"_CLIENTID_""" "
 Q
 ;
RKV(NM,VL,STR,NOZPT) ;
 N ST
 S ST=""""_NM_""":"
 I $G(STR) S ST=ST_""""
 S ST=ST_VL
 I $G(STR) S ST=ST_""""
 I '$G(NOZPT) S ST=ST_","
 W ST,!
 ;
 D PROTRKV(ST)
 Q
 ;
 ;
RKV1(VL)
 N ST S ST=VL
 W ST,!
 D PROTRKV(ST)
 Q
 ;
 ;
PROTRKV(ST) ;
 N GLPR D GLPR
 N SH S SH=+$O(@GLPR@(DZ,99999),-1)
 N SH1 S SH1=$O(@GLPR@(DZ,SH,"CONT",99999),-1)+1
 S @GLPR@(DZ,SH,"CONT",SH1)=ST
 Q
 ;
 ;
READRESP(FILEOU,NOUPR) ;
 S TMPRSP=$$TMPRSP K @TMPRSP
 ;
 I '$$EXIST^%L1ZOS(FILEOU) Q
 N FILEDOS S FILEDOS=FILEOU
 ;;I $$EMV4IP^W4PRM D
 ;;.S FILEDOS=$P(FILEOU,".out")_".dos"
 ;;.ZSY "iconv -f utf-8 -t cp862 "_FILEOU_" -o "_FILEDOS
 C FILEDOS
 O FILEDOS:(REWIND:READONLY)
 N GLPR D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 N SH1
 S SH1=0
 N DV S DV=$$^W4MYDVN
 ;
 S K0=0
 F  U FILEDOS R A Q:$ZEOF  D
 .S K0=K0+1,^AA("W4EMVN-REP",K0,"A")=$E(A,1,1800)
 .N K F K=1:1:$L(A,",") D
 ..S SH1=SH1+1
 ..N ST,ST1 S ST=$$SPA^%L1FRM($P(A,",",K))
 ..I $$EMV4IP^W4PRM S ST=$$RPL^%L1FRM(ST,"{""details"":","")
 ..I $G(FUNC)="GETTOKEN",ST["""token""" S ST1=ST
 ..E  S ST1=$P(ST,":")_":"_$$VAL(ST)
 ..S @TMPRSP@(SH1)=ST1
 ..S @GLPR@(DZ,SH,"RESP",DV,+$G(HZM),SH1)=ST1
 ;
 C FILEDOS
 Q
 ;
 ;
TMPRSP() Q $$^W4MAIN("TMPRSP")
 ;
TOKEN() ;
 Q $G(@$$^W4GL("W4EMVN")@(DV,"TOKEN"))
 ;
TOKENTIME() ;
 Q $G(@$$^W4GL("W4EMVN")@(DV,"TOKEN","TIME"))
 ;
NP(DV) ;
 Q DZ_"_"_DV_"_"_SEC_"_"_+$G(HZM)
 ;
SETNP(DV)
 S @$$^W4GL("W4EMVN")@(DV,"NP")=$$NP(DV)
 Q
 ;
NID(FUNC) ;
 N NP S NP=$$NP(DV)
 N NID S NID=(DV*1000)+NP
 D RKV("id",NID,1)
 Q
 ;
URL()
 N URL
 I $$EMV4IP^W4PRM D  Q URL
 .N IP S IP=$$EMVADR^W4POSEMV($$^W4MYDVN)
 .S IP=$$SPA^%L1FRM(IP)
 .S URL="http://"_IP_":8080/JTerminal"
 ;
 Q "https://bridge.kupot.co.il/api/bridge/Damka/"
 ;
 ;
GLPR ;
 S GLPR=$$^W4GL("W4EMVNPR")
 Q
 ;
VAL(ST) ; 
 N VAL S VAL=$P(ST,":",2,250)
 I $$EMV4IP^W4PRM Q $$INVH^%L1FRM($$U2D^%L1CNV(VAL))
 Q $$U2H^%L1CNV(VAL)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
