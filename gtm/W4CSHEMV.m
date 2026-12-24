W4CSHEMV ; [ 27.07.25 09:49 ] [ 13.05.25 09:38 ] [ 27.04.25 17:09 ] 
 N (JB,%ARG,OUT,RES,HZM,BCKURL,SUM,DELKC)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D ^%W1ARG
 ;
 I $G(%ARG("PRMCSH"))="KCCD"!($G(%ARG("PRMCSH"))="KCQR") S RES=$$REQSTAT G END
 ;
 D KILL^%W1PRM("KCER")
 ;
 I '$G(HZM) D ER($$MYER_"*NOTORDER") G END
 I '$G(SUM) D ER($$MYER_"*NOSUM") G END
 I $G(SUM)<0 D ER($$MYER_"*WRONGSUM") G END
 ;
 I $$DEL,$G(TRID)="" D ER($$MYER_"*NOTRID") G END
 ;
 ;;S ^AA("W4CSHEMV")=1
 S RES=$$GETTOKEN
 ;;S ^AA("W4CSHEMV")=2
 ;
 I RES D ER(RES_"*ERROR") G END
 ;
 S RES=$$REQUEST
 I RES D ER(RES) G END
 ;
 D PUT^%W1PRM("KCER",RES)
 ;
END Q
 ;
 ;
GETTOKEN(STAM) ;
 N A,ST,FLIN,FLOUT,DV,H1,H2,ER
 D GETPRM("kctkn")
 S ER=-1
 ;
 O FLIN:(REWIND:WRITE) U FLIN
  W "{",!
   W """userName"":"""_USRNAME_""",",!
   W """password"":"""_PSW_""",",!
   W """businessId"":"""_BSNID_""",",!
   W """posVendorId"":"""_VNDID_""" ",! ;;,",!
   ;;W """version:"":"""_VER_"""",!
  W "}",!  
 C FLIN
 ;
 S CMD="curl "_$$CURL("login")_" -d@"_FLIN_" > "_FLOUT
 ZSY CMD
 ;
 D PROT("CMDTOKEN")
 I $ZSY Q -$ZSY
 ;
 O FLOUT:(REWIND:READONLY)
 U FLOUT R A Q:$ZEOF  I A["token" D
 .N TOKEN S TOKEN=$P(A,"""token"":",2)
 .I $E(TOKEN)="""" S TOKEN=$P(TOKEN,"""",2)
 .Q:TOKEN=""
 .S @$$GLCSH@("TOKEN")=TOKEN
 .N SH S SH=$O(@GLCSHPR@(99999),-1)+1
 .S @GLCSHPR@(SH,"CMDTOKEN","HTTP")=$P(A,"}",2)
 .D PUT^%W1PRM("KCTOKEN",TOKEN)
 .S ER=0
 C FLOUT
 Q ER
 ;
 ;
REQUEST() ;
 N CMD,DV,EXID,FLIN,FLOUT,ST,ER,H2,SHST
 S DV=$$^W4MYDVN
 N H2 S H2=$P($H,",",2)
 S EXID=JB_"_"_DV_"_"_H2_"_"_HZM
 S SHST=0
REQBG S ER=0
 ;
 I '$$DEL D
 .D GETPRM("kcreq")
 .S CMD=$$CURL("request/create")
 ;
 I $$DEL D
 .D GETPRM("kcdel")
 .S CMD=$$CURL("transactions/refund")
 ;
 S ST="-d '{"
 S ST=ST_"""businessId"":"""_BSNID_""","
 S ST=ST_"""posId"": """_$$POSID_""","
 S ST=ST_"""genericParams"": """_HZM_""","
 I $G(BCKURL)'="" S ST=ST_"""callbackUrl"": """_BCKURL_""","
 I $$DEL S ST=ST_"""transactionId"": """_TRID_""","
 S ST=ST_"""amount"": "_$J(SUM,2,2)_","
 S ST=ST_"""externalId"": """_EXID_""""
 S ST=ST_"}'"
 ;
 D DOCMD(CMD,ST,FLIN,FLOUT)
 ;;S ^AA("W4CSHEMV")=3
 ;
 D PROT("REQ")
 I $ZSY Q -$ZSY_"*ERROR"
 ;
 ;;S ^AA("W4CSHEMV")=4
 ;;S ^AA("W4CSHEMV","FLOUT")=FLOUT
 ;
 D READANS("ANS") ; --> STR
 ;
 ;;S ^AA("W4CSHEMV")=5
 ;;S ^AA("W4CSHEMV","STR255")=$E($G(STR),255)
 ;
 I $G(STR)="" S ER=-28 G ENDREQ
 I STR?3N.N S ER=STR_"*ERROR" G ENDREQ
 ;;S ^AA("W4CSHEMV")=6
 ;
 S STR0=STR
 ;
 I $$DEL D  G @LAB
 .S EXID=$$GET(STR,"externalId")
 .S STAT=$$GET(STR,"transactionStatus")
 .
 .I STAT=7,SHST<10 S SHST=SHST+1 H 3 S LAB="REQBG" Q
 .;
 .I STAT=7 D ER($$MYER_"*REQUESTINPROGRESS") S LAB="ENDREQ" Q
 .;
 .S SUM=$$GET(STR,"amount")
 .I 'SUM D ER($$MYER_"*NOSUM2PAY") S LAB="ENDREQ" Q
 .;
 .I STAT'=0 D
 ..N IND S IND=$O(@$$^W4ORD@(HZM,"KCER",9999),-1)+1
 ..S @$$^W4ORD@(HZM,"KCER",IND,"EXID")=EXID
 ..S @$$^W4ORD@(HZM,"KCER",IND,"TRID")=TRID
 ..S @$$^W4ORD@(HZM,"KCER",IND,"SUM")=-SUM
 ..S @$$^W4ORD@(HZM,"KCER",IND,"STAT")=STAT
 .;
 .I STAT=2 D ER($$MYER_"*ORDCNCBYMERCH") S LAB="ENDREQ" Q
 .I STAT=3 D ER($$MYER_"*ORDCNCBYBUYER") S LAB="ENDREQ" Q
 .
 .I STAT=0 D  S LAB="ENDREQ"
 ..D SETPAYM(HZM,-SUM,TRID)
 ..S ER=0 D ER(ER)
 ;
 N TRID
 S TRID=$$GET(STR,"transactionId")
 I $L(TRID)<10 D ER($$MYER_"*WRONGTRID") G ENDREQ
 ;
 D PUT^%W1PRM("KCTRID",TRID)
 ;
 ;;S ^AA("W4CSHEMV")=7
 ;
 I $$EMVARM^W4PAYKB D  G ENDREQ ; -- SHEILTA SHEL 5-NUMBER CODE
 .S ST="-d '{"
 .S ST=ST_"""businessId"":"""_BSNID_""","
 .S ST=ST_"""transactionId"":"""_TRID_""""
 .S ST=ST_"}'"
 .
 .D GETPRM("kccd"); --> FLIN,FLOUT,PARAMETRES
 .S CMD=$$CURL("transactions/generate/code")
 .D DOCMD(CMD,ST,FLIN,FLOUT)
 .
 .;;S ^AA("W4CSHEMV")=8
 .
 .D PROT("REQCD")
 .S STR=""
 .D READANS("ANSCD")
 .
 .;;S ^AA("W4CSHEMV")=9
 .I $G(STR)?3N D ER(STR_"*ERROR") Q
 .
 .I $G(STR)?5N.N D  Q
 ..D PUT^%W1PRM("KCCD",$E(STR,1,5))
 ..S ER="KCCD*"_$E(STR,1,5)
 .
 .D ER($$MYER_"*NOKCCD")
 ;
 ;---------------------- SHEILTA QR-CODE ---------------------
 ;
 S LINK=$$GET(STR,"qrCodeAsString")
 S PARAM=$$^W4DZ_"_"_DV_"_"_H2_"_"_HZM_";"_LINK
 D ^W4EMVN("DISPQR",PARAM,HZM)
 S ER=+$$GETP^%W1PRM("EMVNER")
 I ER D ER(ER) G ENDREQ
 D ER("KCQR") S ER="KCQR"
 ;
ENDREQ Q ER
 ;
 ;
CURL(PRM) ;
 N ST
 I $E(URL,$L(URL))'="/" S URL=URL_"/"
 S ST=URL_"api/external/v"_VER_"/"_PRM
 S ST=ST_" -X POST -s -m 90 -w '%{http_code}' "
 ;
 I PRM'="login" D
 .N TOKEN S TOKEN=$$GETP^%W1PRM("KCTOKEN")
 .I TOKEN="" S TOKEN=$G(@$$GLCSH@("TOKEN"))
 .S ST=ST_" -H 'Authorization: Bearer "_TOKEN_"'"
 ;
 S ST=ST_" -H 'Content-Type:application/json'  "
 Q ST
 ;
 ;
GLCSH()
 Q $$^W4GL("W4CSHEMV")
 ;
GLCSHPR ;
 S GLCSHPR=$$GLCSH_"(""PROT"","_$$^W4DZ_")"
 Q
 ;
GETPRM(PREF) ;--> FLIN,FLOUT,USRNAME,PSW,BSNID,VNDID,URL,VER
 N DV,HZM,H1,H2
 S DV=$$^W4MYDVN
 S HZM=+$$GETP^%W1PRM("HZM")
 S H1=$P($H,",",1)
 S H2=$P($H,",",2)
 S FLIN="/tmp/"_PREF_H1_"_"_DV_"_"_JB_"_"_HZM
 S FLOUT=FLIN_".out"
 N I F I="USRNAME","PSW","BSNID","VNDID","URL","VER" D
 .S @I=$G(@$$^W4PRM@("KSHCSH",I))
 I URL?.P S URL="https://prod-api.safecashapps.com/"
 Q
 ;
ER(ER) ; 
 D PUT^%W1PRM("KCER",ER)
 D GLCSHPR
 N SH S SH=$O(@GLCSHPR@(99999),-1)+1
 S @GLCSHPR@(SH,"ER")=ER
 Q
 ;
POSID(STAM) ;
 Q $$^W4MYDVN
 ;
 ;
DOCMD(CMD,ST,FLIN,FLOUT,NOWAIT)
 S CMD="curl "_CMD_" "_ST
 I '$G(NOWAIT) S CMD=CMD_" > "_FLOUT
 O FLIN:(REWIND:NEWVERSION:WRITE)
 U FLIN W CMD C FLIN
 ;
 ZSY "sh "_FLIN
 Q
 ;
 ;
READANS(PRM) ; --> STR
 I '$$EXIST^%L1ZOS(FLOUT) Q
 ;
 D GLCSHPR
 N SH S SH=$O(@GLCSHPR@(99999),-1)+1
 ;
 O FLOUT:(REWIND:READONLY)
 N J,B,A S J=0,B="",STR=""
 F  U FLOUT R A Q:$ZEOF  D
 .S STR=STR_A
 ;
 S @GLCSHPR@(SH,PRM,1)=$P(STR,"\n"); ***
 ;
 C FLOUT
 ;
 I $G(STR)?3N D
 .D GLCSHPR
 .N SH S SH=$O(@GLCSHPR@(99999),-1)+1
 .S @GLCSHPR@(SH,"HTTP")=STR
 Q
 ;
 ;
GET(STR,RKV) ;
 N VL
 I $E(RKV)'="""" S RKV=""""_RKV_""""
 S VL=$$SPA^%L1FRM($P(STR,RKV_":",2))
 S VL=$P(VL,"}")
 S VL=$P(VL,",")
 I $E(VL)="""" S VL=$P(VL,"""",2)
 S VL=$$SPA^%L1FRM(VL)
 Q VL
 ;
PROT(PRM) ;
 D GLCSHPR
 N SH S SH=$O(@GLCSHPR@(99999),-1)+1
 S @GLCSHPR@(SH,PRM)=CMD
 S @GLCSHPR@(SH,PRM,"FLIN")=FLIN
 S @GLCSHPR@(SH,PRM,"ZSY")=$ZSY
 Q
 ;
 ;
REQSTAT() ;
 N TRID,CMD,ER,SHST,STAT,SUM,EXID
 S ER=0,SHST=0
 S TRID=$$GET^%W1PRM("KCTRID")
 I $L(TRID)<10 S ER=$$MYER_"*NOKCTRID" G ENDREQSTAT
 ;
REQSTATBG ;
 D GETPRM("kcst"); --> FLIN,FLOUT,PARAMETRES
 ;
 S ST="-d '{"
 S ST=ST_"""businessId"":"""_BSNID_""","
 S ST=ST_"""transactionId"":"""_TRID_""""
 S ST=ST_"}'"
 ;
 S CMD=$$CURL("request/StatusForPOSByTransactionId")
 D DOCMD(CMD,ST,FLIN,FLOUT)
 ;
 D PROT("REQST")
 S STR=""
 ;
 D READANS("ANSST")
 ;
 S EXID=$$GET(STR,"externalId")
 S STAT=$$GET(STR,"transactionStatus")
 ;;I STAT=7 S STAT=1 ; *** 21/04/25
 ;
 I STAT=7,SHST<20 S SHST=SHST+1 H 3 G REQSTATBG
 ;
 I STAT=7 D ER($$MYER_"*REQUESTINPROGRESS") G ENDREQSTAT
 ;
 S SUM=$$GET(STR,"amount")
 I 'SUM D ER($$MYER_"*NOSUM2PAY") G ENDREQSTAT
 ;
 I STAT,STAT'=1 D
 .N IND S IND=$O(@$$^W4ORD@(HZM,"KCER",9999),-1)+1
 .S @$$^W4ORD@(HZM,"KCER",IND,"EXID")=EXID
 .S @$$^W4ORD@(HZM,"KCER",IND,"TRID")=TRID
 .S @$$^W4ORD@(HZM,"KCER",IND,"SUM")=SUM
 .S @$$^W4ORD@(HZM,"KCER",IND,"STAT")=STAT
 ;
 I STAT=2 D ER($$MYER_"*ORDCNCBYMERCH") G ENDREQSTAT
 I STAT=3 D ER($$MYER_"*ORDCNCBYBUYER") G ENDREQSTAT
 ;
 I STAT=1 D
 .D SETPAYM(HZM,SUM,TRID)
 .D FIN(TRID,SUM)
 .S ER=0 D ER(ER)
 ;
 K OUT
 ;
ENDREQSTAT ;
 I '$$DEL,'$$EMVARM^W4PAYKB D RESTQR
 ;
 Q ER
 ;
 ;
SETPAYM(HZM,SUM,TRID)
 N GLORD S GLORD=$$^W4ORD_"("_HZM_")"
 N IND S IND=$O(@GLORD@("CB","CH",999),-1)+1
 ;
 S @$$^W4ORD@(HZM,"KC",IND,"EXID")=EXID
 S @$$^W4ORD@(HZM,"KC",IND,"TRID")=TRID
 S @$$^W4ORD@(HZM,"KC",IND,"SUM")=SUM
 ;
 D  ;;I '$D(DELKC) D
 .S @GLORD@("CB","CH",IND)=SUM_"*B*KC"
 .D SETPOS^W4HZMST(HZM,"CH",IND)
 .S $P(@$$^W4ORD@(HZM,"CB"),"\",3)=$P($G(@$$^W4ORD@(HZM,"CB")),"\",3)+SUM
 .D ^W4T(HZM,1)
 ;
 Q
 ;
 ;
FIN(TRID,SUM)
 D GETPRM("kcfin"); --> FLIN,FLOUT,PARAMETRES
 ;
 S ST="-d '{"
 S ST=ST_"""businessId"":"""_BSNID_""","
 S ST=ST_"""transactionId"":"""_TRID_""","
 S ST=ST_"""amount"":"_$J(SUM,2,2)
 S ST=ST_"}'"
 ;
 S CMD=$$CURL("request/finalize-payment")
 N NOWAIT S NOWAIT=1
 D DOCMD(CMD,ST,FLIN,FLOUT,NOWAIT)
 ;
 D PROT("SNDFIN")
 Q
 ;
 ;
DEL() ; 
 Q $G(%ARG("DEL"))
 ;
MYER() ;
 Q 998
 ;
RESTQR ;
 N PARAM
 I '$G(HZM) S HZM=+$$GETP^%W1PRM("HZM")
 S PARAM=$$^W4DZ_"_"_$$^W4MYDVN_"_"_$P($H,",",2)_"_"_HZM
 D ^W4EMVN("RESTQR",PARAM,HZM)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
