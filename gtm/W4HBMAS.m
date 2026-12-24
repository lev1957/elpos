W4HBMAS(FUNC,PARAM) ; [ 17.06.26 10:55 ] [ 01.06.26 07:33 ] [ 19.11.25 10:01 ] 
 N (JB,%ARG,FUNC,PARAM)
 ;
 ;;S ^AA("W4HBMAS","FUNC")=FUNC
 ;;S ^AA("W4HBMAS","PARAM")=$G(PARAM)
 S SHTRY=0
 D INIT($G(PARAM))
BG ;
 D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 ;
 S @GLPR@(DZ,SH)="W4HBMAS\---------------- "_$ZD($H,"DD.MM.YY 24:60")_"\"_$G(FUNC)_"\"_$G(PARAM)_"\"_$G(HB)_"\"_$G(HZM)
 ;
 I FUNC="GETTOKEN" D GETTOKEN G END
 ;
TKTM ;
 S TOKEN=$$TOKEN
 ;
 S TMPRSP=$$TMPRSP
 ;
 O FILEPRM:(WRITE:NEWVERSION) 
 U FILEPRM
  D PRM(FUNC)
 C FILEPRM
 ;
 D SPACEPR
 N SH S SH=+$O(@GLPR@(DZ,99999),-1)+1
 O FILEPRM:(REWIND:READONLY)
 F  U FILEPRM R ST Q:$ZEOF  D 
 .N GLPR D GLPR
 .N SH1 S SH1=$O(@GLPR@(DZ,SH,"PRM",99999),-1)+1
 .S @GLPR@(DZ,SH,"PRM",SH1)=ST
 C FILEPRM
 ;
 D SPACEPR
 ;
 O FILEDATA:(WRITE:NEWVERSION) 
 U FILEDATA
  D DATA(FUNC,$G(PARAM))
 C FILEDATA
 ;
 S TMPRSP=$$TMPRSP K @TMPRSP
 I $$EXIST^%L1ZOS(FILEOU) ZSY "rm "_FILEOU
 S CMD="curl -m 45 -s -K '"_FILEPRM_"' --url '"_$$URL_"' -d @'"_FILEDATA_"' -o '"_FILEOU_"'"
 ZSY CMD
 ;
 S ER=$ZSY
 ;
 D SETNP(DV)
 ;
 D SPACEPR
 D PROT(CMD,ER)
 I ER G END
 ;
 D SPACEPR
 D READRESP(FILEOU)
END Q
 ;
 ;
INIT(PARAM) ;
 S VUID=$P(PARAM,";")
 S DZ=$P(VUID,"_")
 I DZ="" S DZ=$$^W4DZ
 S DV=$P(VUID,"_",2)
 I DV="" S DV=$$^W4MYDVN
 S SEC=$P(VUID,"_",3)
 S CODDOC=$P(VUID,"_",4)
 S HB=$P(VUID,"_",5)
 S HZ=$P(VUID,"_",6)
 ;
 S OPRTRTZ=$$NUM^%L1FRM($P(PARAM,";",12))
 ;
 S HBSUG=$S(CODDOC="HY":305,CODDOC="H":310,CODDOC="HMK":320,CODDOC="TZ":330,1:"?")
 ;
 D FLNM
 ;
 S CLIENTID=$G(@$$^W4PRM@("HBMAS","ID"))
 S CLIENTPSW=$G(@$$^W4PRM@("HBMAS","PSW"))
 S SOFT=+$G(@$$^W4PRM@("HBMAS","SOFT"),"2")
 I $$VERS>1 S SOFT=219802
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
FLNM ;
 S FLNM="/tmp/tmphbmas"_VUID
 Q
 ;
PROT(CMD,ER) ;
 N GLPR D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 S @GLPR@(DZ,SH)=CMD
 S @GLPR@(DZ,SH,"ZSY")=ER_"\"_$ZD($H,"DD.MM.YY 24:60")_"\"_$G(HB)_"\"_$G(HZ)
 Q
 ;
 ;
PRM(FUNC) ;
 D WRITEPRM("POST")
 Q
 ;
 ;
DATA(FUNC,PARAM)
 I FUNC="HBMAS" D AUTHNUMBER(PARAM)
 Q
 ;
 ;-------------------------------- FUNCTIONS ------------------------
 ;
AUTHNUMBER(PARAM) ;
  N POSID,SUM,TRTYPE
  N DBL,DBLPER,WAITCRD
  ;
  D PRS^%L1FRM(PARAM,"VUID;VATNUM;VATUN;VATLK;HBDAT;HBDATPC;SNIF;LKH;LMAM;DISC;MAM",";")
  S POSID=DV
  S LMAM=$$ABS^%L1FRM(LMAM)
  S MAM=$$ABS^%L1FRM(MAM)
  ;
  D RKV1("{")
     I $$VERS=1 D RKV("Invoice_ID",HB,1)
     I $$VERS>1 D RKV("invoice_id",HB,1)
     ;
     I $$VERS=1 D RKV("Invoice_Type",HBSUG)
     I $$VERS>1 D RKV("invoice_type",HBSUG)
     ;
     I $$VERS=1 D RKV("Vat_Number",+VATNUM)
     I $$VERS>1 D RKV("vat_number",+VATNUM)
     ;
     I $G(VATUN) D
     .I $$VERS=1 D RKV("Union_Vat_Number",+VATUN)
     .I $$VERS>1 D RKV("union_vat_number",+VATUN)
     ;
     I $$VERS>1 D
     .D RKV("user_id",+OPRTRTZ)
     .D RKV("invoice_reference_number",HB,1)
     ;
     I $$VERS=1 D RKV("Customer_VAT_Number",+VATLK)
     I $$VERS>1 D RKV("customer_vat_number",+VATLK)
     ;
     I $$VERS=1 D RKV("Invoice_Date",HBDAT,1)
     I $$VERS>1 D RKV("invoice_date",HBDAT,1)
     ;
     I $$VERS=1 D RKV("Invoice_Issuance_Date",HBDATPC,1)
     I $$VERS>1 D RKV("invoice_issuance_date",HBDATPC,1)
     ;
     I $$VERS=1 D RKV("Accounting_Software_Number",SOFT)
     I $$VERS>1 D RKV("accounting_software_number",+SOFT)
     ;
     I $G(LKH) D
     .I $$VERS=1 D RKV("Client_Software_Key",LKH,1)
     .I $$VERS>1 D RKV("client_software_key",LKH,1)
     ; 
     I $$VERS=1 D RKV("Amount_Before_Discount",LMAM-DISC,0,0,"N")
     I $$VERS>1 D RKV("amount_before_discount",LMAM-DISC,0,0,"N")
     ;
     I $$VERS=1 D RKV("Discount",DISC,0,0,"N")
     I $$VERS>1 D RKV("discount",DISC,0,0,"N")
     ; 
     I $$VERS=1 D RKV("Payment_Amount",LMAM,0,0,"N")
     I $$VERS>1 D RKV("payment_amount",LMAM,0,0,"N")
     ;
     I $$VERS=1 D RKV("VAT_Amount",MAM,0,0,"N")
     I $$VERS>1 D RKV("vat_amount",MAM,0,0,"N")
     ; 
     I $$VERS=1 D RKV("Payment_Amount_Including_VAT",LMAM+MAM,0,1,"N")
     I $$VERS>1 D RKV("payment_amount_including_vat",LMAM+MAM,0,1,"N")
     ;
  D RKV1("}")
 Q
 ;
 ;
GETTOKEN ;
 N FUNC S FUNC="GETTOKEN"
 D REFRESH^W4HBMSAU
 S TOKEN="",ER=0
 ;
 S ER=$$GET("httpCode")
 S ERMSG=$$GET("httpMessage")
 ;
 S TOKEN=$$GET("access_token")
 S REFRESH=$$GET("refresh_token")
 S SEC=$$GET("refresh_token_expires_in")
SETTOKEN ;
 I 'ER,ER'=200,$L(TOKEN) D SET^W4HBMSTK(TOKEN,REFRESH)
 Q
 ;
 ;
WRITEPRM(MTD)
 I $G(MTD)="" S MTD="POST"
 W "-X "_MTD,!
 I $G(TOKEN)'="" W "-H ""Authorization: Bearer "_TOKEN_""" ",!
 W "-H ""Content-Type: application/json"" ",!
 W "-H ""accept: application/json"" ",!
 Q
 ;
 ;
RKV(NM,VL,STR,NOZPT,MAX) ;
 N ST S MAX=$G(MAX)
 S ST=""""_NM_""":"
 I $G(STR) S ST=ST_""""
 I MAX S VL=$$HBR^%L1FRM(VL,MAX)
 I MAX="N" S VL=$J(VL,2,2)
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
 I '$D(DZ) S DZ=$$^W4DZ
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
 .S K0=K0+1,^AA("W4HBMAS-REP",K0,"A")=A
 .N K F K=1:1:$L(A,",") D
 ..S SH1=SH1+1
 ..N ST,ST1 S ST=$$SPA^%L1FRM($P(A,",",K))
 ..I ST["token" S ST1=ST
 ..E  S ST1=$P(ST,":")_":"_$$U2H^%L1CNV($P(ST,":",2,250))
 ..S @TMPRSP@(SH1)=$E(ST1,1,3000)
 ..S @GLPR@(DZ,SH,"RESP",DV,+$G(HZM),SH1)=ST1
 ;
 C FILEDOS
 ;
 ;; *************  ZAMNI !!! **********
 ;;K @TMPRSP
 ;;S @TMPRSP@(1)="{ ""httpCode"": 422 }"
 ;; ************* ZMANI ****************
 ;
 I $G(FUNC)="GETTOKEN"!($G(FUNC)="REFRESH") G EREADRESP
 I $$VERS=1 S HBMAS=$$GET("Confirmation_Number")
 I $$VERS>1 S HBMAS=$$GET("confirmation_number")
 ;
 S HBMASRES=""
 I 'HBMAS D HBMASRES ; --> HBMASRES,HBMASMSG
 I HBMASRES=401,SHTRY<2 D GETTOKEN S SHTRY=SHTRY+1 G BG
 ;
 S @$$^W4GL("W4HBMAS")@(CODDOC,HB)=HBMAS
 ;
 I HBMAS,'HBMASRES!(HBMASRES=200),$L($G(OPRTRTZ))>6 D
 .D SETOPRTRTZ^W4LKHPRM(OPRTRTZ)
 ;
 I HBMASRES,HBMASRES'=200 S @$$^W4GL("W4HBMAS")@(CODDOC,HB,"ERROR")=HBMASRES_"*"_HBMASMSG_"*"_$H_"*"_HB_"*"_$G(HZ)
EREADRESP Q
 ;
 ;
TMPRSP() Q $$^W4MAIN("TMPRSP")
 ;
TOKEN() ;
 Q $G(@$$^W4GL("W4HBMAS")@("TOKEN"))
 ;
TOKENTIME() ;
 Q $G(@$$^W4GL("W4HBMAS")@("TOKEN","TIME"))
 ;
SUM() ;
 ;;Q 2  ;   ***
 I $G(@$$^W4PRM@("NOHBMAS")) Q 10000000
 N DZ,DATZ S DZ=$$^W4DZ 
 N YY S YY=$ZD(DZ,"YY")
 I YY=24 Q 25000 
 I YY=25 Q 20000
 I DZ>67570,DZ<67722 Q 10000
 I DZ'<67722 Q 5000
 Q $G(@$$^W4PRM@("HBMAS","SUM"))
 ;
CLID()
 Q "333bdfa3e24412461ece1c22542e6270" ;; -- PRODUCT
 Q "a4b4454e7d99e59533d82adaa07f8efd" ;; - DEVELOPMENT
 ;
CLPSW()
 Q "fe6522db61b58c873d283cecc4bab64f" ;; -- PRODUCT
 Q "4f1e8d25af655638c41cbf984a9ef0dc" ;; -- DEVELOPMENT
 ;
CL64() ;
 Q "MzMzYmRmYTNlMjQ0MTI0NjFlY2UxYzIyNTQyZTYyNzA6ZmU2NTIyZGI2MWI1OGM4NzNkMjgzY2Vj YzRiYWI2NGYK" ;; -- PRODUCT
 Q "YTRiNDQ1NGU3ZDk5ZTU5NTMzZDgyYWRhYTA3ZjhlZmQ6NGYxZThkMjVhZjY1NTYzOGM0MWNiZjk4 NGE5ZWYwZGM=" ;; -- DVLP
 ;
REFRESH() ;
 Q $G(@$$^W4GL("W4HBMAS")@("REFRESH"))
 ;
NP(DV) ;
 Q DZ_"_"_DV_"_"_SEC_"_"_$G(HB)_"_"_+$G(HZ)
 ;
SETNP(DV)
 S @$$^W4GL("W4HBMAS")@("NP")=$$NP(DV)
 Q
 ;
NID(FUNC) ;
 N NP S NP=$$NP(DV)
 N NID S NID=(DV*1000)+NP
 D RKV("id",NID,1)
 Q
 ;
URL()
 ;;Q "https://ita-api.taxes.gov.il/shaam/tsandbox/Invoices/v1/Approval" ; -- develop
 ;;Q "https://ita-api.taxes.gov.il/shaam/tsandbox/Invoices/v2/Approval" ; -- develop
 N VERS S VERS=$$VERS
 Q "https://ita-api.taxes.gov.il/shaam/production/Invoices/v"_VERS_"/Approval"
 ;
GLPR ;
 S GLPR=$$^W4GL("W4HBMASPR")
 Q
 ;
GETPRM(PRM) ;
 N CODDOC,HB
 S CODDOC=$P(PRM,";")
 S HB=$P(PRM,";",2)
 Q $$GETNOM9(HB,CODDOC)_"^"_$$VATLK(HB,CODDOC)
 ;
GETNOM(HB,CODDOC)
 I $G(HB)="" Q "NOHB"
 I $G(CODDOC)="" Q "NOCODDOC"
 Q $G(@$$^W4GL("W4HBMAS")@(CODDOC,HB))
 ;
GETNOM9(HB,CODDOC)
 I $G(HB)="" Q "NOHB"
 I $G(CODDOC)="" Q "NOCODDOC"
 N HBMAS S HBMAS=$$GETNOM(HB,CODDOC)
 Q $$HBR^%L1FRM(HBMAS,9)
 ;
VATLK(HB,CODDOC)
 I $G(HB)="" Q "NOHB"
 I $G(CODDOC)="" Q "NOCODDOC"
 N W4HSB
 N VATLK S VATLK=$G(@$$^W4GL("W4HBMAS")@(CODDOC,HB,"VATLK"))
 I 'VATLK D ^W4HSBGET(HB,CODDOC) S VATLK=$G(W4HSB("TZ"))
 Q VATLK 
 ;
ERROR(HB,CODDOC)
 I $G(HB)="" Q "NOHB"
 I $G(CODDOC)="" Q "NOCODDOC"
 Q $G(@$$^W4GL("W4HBMAS")@(CODDOC,HB,"ERROR"))
 ;
ER(HB,CODDOC)
 I $G(HB)="" Q "NOHB"
 I $G(CODDOC)="" Q "NOCODDOC"
 Q $P($$ERROR(HB,CODDOC),"*")
 ;
ERMSG(HB,CODDOC)
 I $G(HB)="" Q "NOHB"
 I $G(CODDOC)="" Q "NOCODDOC"
 Q $P($$ERROR(HB,CODDOC),"*",2)
 ;
DAT(DT) ;
 N DAT
 I DT'?5N S DT=$$^%L1DC(DT,3)
 S DAT=$ZD(DT,"YYYY-MM-DD")
 Q DAT
 ;
 ;
SPACEPR ;
 N GLPR D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 S @GLPR@(DZ,SH)=""
 Q
 ;
HBMASRES ;
 S HBMASRES=$$GET("httpCode")
 S HBMASMSG=$$GET("httpMessage")
 I HBMASRES,HBMASRES'=200 Q
 ;
 N HBMASRES1
 S HBMASRES1=$$GET("CODE")
 I HBMASRES1,HBMASRES1'=200 D  Q
 .S HBMASRES=HBMASRES1
 .S HBMASMSG=$$GET("message")
 ;;I HBMASRES,HBMASRES'=200 Q
 ;
 S HBMASRES=$$GET("status")
 S HBMASMSG=$$GET("message") ;; _" ERROR ID : "_$$GET("error_id")
 Q
 ;
GET(NM) ; 
 Q $$GET^W4EMV4(NM) 
 ;
VERS() ; 
 Q 2
 N DZ,DATZ S DZ=$$^W4DZ 
 N YY S YY=$ZD(DZ,"YY")
 I YY=24 Q 1 
 Q 2
 ;
USSUM(SUM)
 I $$SUM,$$ABS^%L1FRM(SUM)'<$$SUM Q 1
 Q 0
 ;
USTZOPR(SUM)
 I $$USSUM(SUM)&($$VERS>1) Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
