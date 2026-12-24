W4EMV3(PAY,SUGIS,SUGAS,MG,VIZ,DATT,P1,PN,PC,ASHTZ,ASHCVV2,AUTHNO) ; [ 08.01.26 04:49 ] [ 29.12.24 12:08 ] [ 12.04.24 12:25 ] 
 N (JB,%ARG,PAY,SUGIS,SUGAS,MG,VIZ,DATT,P1,PN,PC,ASHTZ,ASHCVV2,AUTHNO,UIDBIT,STOUT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S MSG=""
 S STPRM="PAY="_$G(PAY)_"&SUGIS="_$G(SUGIS)_"&SUGAS="_$G(SUGAS)_"&MG="_$G(MG)
 S STPRM=STPRM_"&VIZ="_$G(VIZ)_"&DATT="_$G(DATT)_"&P1="_$G(P1)_"&PN="_$G(PN)_"&PC="_$G(PC)_"&UIDBIT="_$G(UIDBIT)
 S STPRM=STPRM_"&ASHTZ="_$G(ASHTZ)_"&ASHCVV2="_$G(ASHCVV2)_"&AUTHNO="_$G(AUTHNO)
 ;
 
 S HD="{"
 S HD=HD_$$RKV("jsonrpc","2.0",1)
 S HD=HD_","_$$RKV("method","doTransaction",1)
 S HD=HD_",""params"":["
 S HD=HD_"""ashrait"",{"
 ;
 S VUID=$$VUID^W4STRINW
 ;
 S HZD=+$$GETP^%W1PRM("HZM")_"\"_$ZD($H,"DD.MM.YY 24:60")
 D DB("W4EMV3",+$G(VUID),"HZM",HZD)
 D DB("W4EMV3",+$G(VUID),"STPRM",STPRM)
 ;
 S INDL0=$G(@$$^W4GL("TRANL"))
 S INDL=$O(@$$^W4GL("TRANL")@(999999),-1)
 S:INDL<1 INDL=1
 I INDL<INDL0 S INDL=INDL0
 ;
 S GL=$$^W4GL("TRANL")_"("_INDL_",901)"
 ;
 I $$GETP^%W1PRM("HZM") D
 .S HZM=$$GETP^%W1PRM("HZM")
 .;;S @$$^W4GL("W4HZMEMV")@(HZM)=VUID
 .;;S @$$^W4GL("W4HZMEMV")@(HZM,"STPRM")=STPRM
 ;
 ;;I $G(UIDBIT) D BITOLD G END
 ;
 D DVIND ; --> DV,FLIND
 ;
 ;
 D
 .L +@$$^W4GL("W4TRCNMB"):2
 .N SH S SH=$G(@$$^W4GL("W4TRCNMB"))
 .S TRCNMB=$P(SH,";")_";"_($P(SH,";",2)+1)
 .S @$$^W4GL("W4TRCNMB")=TRCNMB
 .L -@$$^W4GL("W4TRCNMB")
 ;
 I $G(VIZ),'$L($G(MG)) G YAD
 ;
 S ST=$$RKV("amount",PAY) 
 S ST=ST_","_$$RKV("vuid",VUID,1)
 S ST=ST_","_$$RKV("currency",376,1)
 S ST=ST_","_$$RKV("creditTerms",SUGAS)
 ;
 S TRCODE=1
 S ST=ST_","_$$RKV("tranCode",TRCODE)
 ;
 S TRTYPE=1
 I SUGIS=51 S TRTYPE=53
 S ST=ST_","_$$RKV("tranType",TRTYPE)
 ;
 I SUGAS=6,$G(PN) D  ; -- CREDIT PAYMENT
 .S ST=ST_","_$$RKV("creditPayments",PN)
 ;
 I SUGAS=8 D  ; --- PAYMENTS
 .I $G(PN),$G(P1),$G(PC) D
 ..S ST=ST_","_$$RKV("payments",PN)
 ..S ST=ST_","_$$RKV("firstPaymentAmount",P1)
 ..S ST=ST_","_$$RKV("otherPaymentAmount",PC)
 ;
 I $L($G(MG)) S ST=ST_","_$$RKV("cardTrack2",MG,1)
 ;
 I $G(VIZ),'$L($G(MG)) D  ; -- NO TRACK2
 .S ST=ST_","_$$RKV("posEntryMode",50)
 .S ST=ST_","_$$RKV("cardNumber",VIZ,1)
 .I $G(ASHCVV2) S ST=ST_","_$$RKV("cvv",ASHCVV2,1)
 .I '$G(DATT) S DATT=1249
 .S ST=ST_","_$$RKV("expDate",$E(DATT,3,4)_$E(DATT,1,2),1)
 ;
 I $G(ASHTZ) S ST=ST_","_$$RKV("cardHolderID",ASHTZ,1)
 I $G(AUTHNO) S ST=ST_","_$$RKV("authNum",AUTHNO,1)
 S ST=ST_","_$$RKV("sysTraceNumber",TRCNMB,1)
 ;
 S FOOT="}],"
 ;
 ;
 S ID=$O(@GL@(99999),-1)+1
 S ID=$TR($J(INDL,5)," ",0)_$TR($J(ID,5)," ",0)
 S FOOT=FOOT_$$RKV("id",ID,1)
 S FOOT=FOOT_"}" 
 ;
 S STR=HD_ST_FOOT
 ;
 S FL=$$PATH_"tmpemv"_FLIND
 ;
 D DB("W4EMV3",+$G(VUID),"STR",STR)
 ;
 O FL:(NEWVERSION:REWIND) U FL
  W STR
 C FL
 ;
 S URL=$$URL(DV)
 I URL="" S STA=999,MSG="NOADR" G END
 ;
 S FLOU=$$PATH_"tmpemvou"_FLIND
 ;
 ;
 D
 .N HZM S HZM=$$GETP^%W1PRM("HZM") Q:'HZM
 .Q:'$G(VUID)  Q:'$G(ID)  Q:'$G(PAY)
 .N IND S IND=$O(@$$^W4ORD@(HZM,"CB","V",999),-1)+1
 .K @$$^W4ORD@(HZM,"EMVP",IND)
 .S @$$^W4ORD@(HZM,"EMVP",IND,"STIN")=STPRM
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","VUID")=VUID
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","ID")=ID
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","DV")=$$^W4MYDVN
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","URL")=URL
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","FLIND")=FLIND
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","AMOUNT")=PAY
 ;
 D CMD(FL,URL,FLOU)
 ;
 I $$SIZE^%L1ZOS(FLOU)<1!'$$EXIST^%L1ZOS(FLOU)!($G(ER)=28) D  G:$G(MSG)'="" END
 .H 10 S MSG="",ER=""
 .D GETBYVUID(VUID,ID,URL,FLIND) ; --> FLOU,ER
 .I '$$EXIST^%L1ZOS(FLOU) S STA=999,MSG="NOANSWER" Q
 .I ER=28 S STA=999,MSG="CONNECT TIMEOUT" Q
 ;
 G TV
 ;
OU(FLOU) ;
 ;
TV D FL2ARR(FLOU)
 N A,I S A=""
 F I=1:1 Q:'$D(ARR(I))  S A=A_ARR(I)
 ;;K ARR
 N ST1,ST2
 S ST1=$P($P(A,"merchantReceipt",2),"customerReceipt")
 S ST2=$P(A,"customerReceipt",2)
 D GETFLD(ST1,1)
 D GETFLD(ST2,2)
 ;
 S OUT("STA")=$$GET(A,"statusCode")
 S STA=OUT("STA")
 ;
 N GETID S GETID=$$GET(A,"id")
 I JB'=1,GETID'=ID D  G:STA=999 END
 .N GETID S GETID=$$GET(A,"vuid")
 .I JB'=1,GETID'=VUID S STA=999,MSG="ID OR VUID IS WRONG"
 ;
 N RESMSG S RESMSG=$$FUNC^%UCASE($$GET(A,"statusMessage"))
 S OUT("RESMSG")=$$U2H($$CLR(RESMSG))
 S OUT("SOLEK")=$$GET(A,"solek")
 S OUT("SAPAK")=$$GET(A,"authCodeSolek")
 ;;S OUT("SAPAKTEL")=$$SPA^%L1FRM($P($P(HD,"""solek_phone"":",2),","))
 S OUT("AUTHNO")=$$GET(A,"issuerAuthNum")
 ;
 S OUT("MUTAG")=$$GET(A,"mutag")
 S OUT("MANPIK")=$$GET(A,"manpik")
 S OUT("VIZ")=$$GETPC("xtqn",1)
 I '$L(OUT("VIZ")) S OUT("VIZ")=$$GET(A,"cardNumber")
 I OUT("VIZ")["*" S OUT("VIZ")=$TR(OUT("VIZ"),"*",".")
 S OUT("MASOF")=$$GETPC("seqn xtqn",1)
 I OUT("MASOF")="" D
 .S OUT("MASOF")=$$GET(A,"acquirerMerchantID")
 S OUT("NMCARD")=$$INVH^%L1FRM($$GETPC("qihxk",1))
 I OUT("NMCARD")="" D
 .S OUT("NMCARD")=$$GET(A,"cardName")
 S OUT("UID")=$$GET(A,"uid")
 S OUT("VUID")=$$GET(A,"vuid")
 S OUT("ID")=$$GET(A,"id")
 S OUT("FLIND")=$G(FLIND)
 S OUT("AMOUNT")=$G(PAY)
 S OUT("URL")=$G(URL)
 ;
TV1 ;
 S HZM=$$GETP^%W1PRM("HZM")
 ;
 M ^LV($$DT,$P($H,",",2),"W4EMV3",+$G(VUID),"OUT")=OUT
 ;
 ;
 I $G(OUT("STA"))?."-"1N.N D
 .S $E(STOUT,1,3)=$$DOP^%L1FRM($G(OUT("STA")),3)
 ;
 D DB("W4EMV3",+$G(VUID),"STOUT0",$G(STOUT))
 I '$G(UIDBIT) D
 .S $E(STOUT,24)=$S($E($G(OUT("MUTAG")))?1N:$E($G(OUT("MUTAG"))),1:" ")
 .S $E(STOUT,60)=$S($E($G(OUT("MANPIK")))?1N:$E($G(OUT("MANPIK"))),1:" ")
 .S $E(STOUT,25)=$S($E($G(OUT("SOLEK"))):$E($G(OUT("SOLEK"))),1:" ")
 ;
 I $G(OUT("VIZ")) D
 .S $E(STOUT,5,23)=$$TR($G(OUT("VIZ")),19)
 S $E(STOUT,71,77)=$$TR($G(OUT("AUTHNO")),7)
 S $E(STOUT,104,118)=$$HBR^%L1FRM($G(OUT("NMCARD")),15)
 ;
 D DB("W4EMV3",+$G(VUID),"STOUT",STOUT)
 S STA=$E(STOUT,1,3)
 S MSG=$G(OUT("RESMSG"))
 ;
 I HZM,'$$^W4CLOSE(HZM) D
 .S LAST=$O(@$$^W4ORD@(HZM,"CB","V",999),-1)+1
 .M @$$^W4ORD@(HZM,"EMV",LAST)=ARRPC
 .S @$$^W4ORD@(HZM,"EMV",LAST,"STOUT")=STOUT
 .S @$$^W4ORD@(HZM,"EMV",LAST,"STIN")=STPRM
 .M @$$^W4ORD@(HZM,"EMV",LAST,"OUT")=OUT
 ;
 I $$^W4AUTHCD(STA) D
 .S MSG=$TR($G(OUT("SAPAKTEL"))_"^"_$G(OUT("SAPAK")),"""","")
 ;
 I STA="000" D
 .I $G(HZM) D  Q:STA=999
 ..I $$^W4CLOSE(HZM),'$$NOCLDLVZ^W4PRM S STA=999,MSG="PAIDED" Q
 ..N ITRA S ITRA=$$ITRA^W4HZMST(HZM) I 'ITRA,$G(SUGIS)'=51 S STA=999,MSG="PAIDED" Q
 .
 .I '$D(EMV3) S TRREC=$$GET(A,"tranRecord")
 .I $D(EMV3) S TRREC=$$GET(A,"settelment_record")
 .D REC2GL(TRREC,GL,3000)
 ;
 ;;ZWR ARR
 ;;ZWR ARRPC
 M ^LV($$DT,+$P($H,",",2),"W3EMV3",+$G(VUID),"OUT1")=OUT
 D DB("W3EMV3",+$G(VUID),"OUT2","OK~"_STA_"~"_$G(MSG)_"~"_$G(STOUT)_"~~"_$G(OUT("UID")))
 ;;ZWR TRREC
END ;
 Q "OK~"_STA_"~"_$G(MSG)_"~"_$G(STOUT)_"~~"_$G(OUT("UID"))
 ;
 ;
TR(VL,LN) ;
 Q $$TR^W4STRINW(VL,LN)
 ;
RKV(NM,VL,PRTX) ;
 I VL'?1N.N,$G(PRTX)'="0" S PRTX=1
 N OU
 S OU=""""_NM_""":"
 I $G(PRTX) S OU=OU_""""
 S OU=OU_VL
 I $G(PRTX) S OU=OU_""""
 Q OU
 ;
GET(A,NM)
 N B,P
 S B=""
 S P=""""_NM_""":"
 I A[P D
 .S B=$P(A,P,2)
 .S B=$$CLR(B)
 Q B
 ;
CLR(B) ;
 S B=$P(B,",")
 S B=$P(B,"]")
 S B=$P(B,"}")
 I $E(B)="""" S B=$E(B,2,$L(B)-1)
 Q $$SPA^%L1FRM(B)
 ;
 ;
GETFLD(ST,N) ;
 S K=0
 S PSK="""fieldName"":"
 S PSK1="""FIELDVALUE"":"
 I ST[PSK D
 .F J=1:1:$L(ST,PSK) D
 ..S VL=$P(ST,PSK,J+1)
 ..S VL=$$FUNC^%UCASE(VL)
 ..;
 ..S VL1=$$CLR($P(VL,PSK1,1))
 ..S VL1=$$U2H(VL1)
 ..S VL2=$$CLR($P(VL,PSK1,2))
 ..S VL2=$$U2H(VL2)
 ..S K=K+1
 ..N IND S IND=VL1 ;;$$INVH^%L1FRM(VL1)
 ..N CONT S CONT=VL2 ;$$INVH^%L1FRM(VL2)
 ..S ARRPC(N,K)=IND_":"_CONT
 ..I IND'="" S ARRPC1(N,IND)=CONT
 Q
 ;
 ;
GETPC(IND,N)
 I $G(IND)="" Q ""
 Q $G(ARRPC1(N,IND))
 ;
 ;
FL2ARR(FL) ;
 N A,I
 C FL O FL:(REWIND:READONLY)
 S I=0 K ARR
 F  U FL R A Q:$ZEOF  D
 .S I=I+1,ARR(I)=A
 C FL
 Q
 ;
 ;
REC2GL(REC,GL,LEN) ; ---- IF STA = "000" 
 ;
 N DV
 S DV=$$^W4MYDVN
 ;
 I $G(VUID),$L(VUID)>8,$G(^LV($$DT,+$P($H,",",2),"W4EMV3-RES",+$G(VUID),"RES"))=0 D  Q
 .D DB("W4EMV3-RES",+$G(VUID),"DVJB",DV_"\"_JB)
 ;
 N FLTR S FLTR=$$PATH_"tran"_$$^W4DZ_"_"_DV_"_"_JB_"_"_+$G(HZM) ; ----- !!!!
 ;
 N FLOU S FLOU=$$PATH_"tranout"_$$^W4DZ_"_"_DV_"_"_JB_"_"_+$G(HZM)
 ;
 I $$EXIST^%L1ZOS(FLTR) ZSY "rm "_FLTR 
 I $$EXIST^%L1ZOS(FLOU) ZSY "rm "_FLOU 
 ;
 O FLTR:(REWIND:NEWVERSION:WRITE)
 U FLTR
  W REC
 C FLTR
 ;
 D SETTL
 I $ZSY H 3 D SETTL
 I $ZSY H 3 D SETTL
 ;
 I $ZSY S STA=999,MSG="TRANERROR" ZSY "rm "_FLTR Q
 ;
 N RES,RESMSG
 ;
 S SHTROU=0
BDTROU I $$EXIST^%L1ZOS(FLOU) D
 .N A,A0 S (A,A0)=""
 .O FLOU:(REWIND:READONLY) U FLOU R A0 R:'$ZEOF A C FLOU
 .D DB("W4EMV3-RES",+$G(VUID),"A0",A0)
 .D DB("W4EMV3-RES",+$G(VUID),"A",A)
 .I A0["Result" S A=A0
 .ZSY "rm "_FLOU
 .S RES=$$GET(A,"Result")
 .S RESMSG=$$GET(A,"ResultMessage")
 .S RESMSG=$$FUNC^%UCASE(RESMSG)
 .S RESMSG=$$U2H(RESMSG)
 .
 .D DB("W4EMV3-RES",+$G(VUID),"RES",RES)
 ;
 I RES,SHTROU<2 H 2 S SHTROU=SHTROU+1 D SETTL G BDTROU
 I RES S STA=RES,MSG=RESMSG Q
 ;
 I '$G(LEN) S LEN=3000 ; -------  > ^TRANL
 ;
 N NR S NR=$O(@GL@(999999),-1)+1
 S @GL@(NR,"VUID")=$G(OUT("VUID"))
 S @GL@(NR,"UID")=$G(OUT("UID"))
 S @GL@(NR,"STIN")=$G(STPRM)
 S @GL@(NR,"STOUT")=$G(STOUT)
 ;
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 I HZM D
 .N HZMIND S HZMIND=$O(@$$^W4ORD@(HZM,"CB","V",999),-1)
 .S @GL@(NR,"HZM")=HZM
 .S @GL@(NR,"HZMIND")=+HZMIND
 ;
REC2GLC S @GL@(NR)=$E(REC,1,LEN)
 I $L(REC)>LEN S @GL@(NR,">")="" S NR=NR+1,REC=$E(REC,LEN+1,$L(REC)) G REC2GLC
 Q
 ;
 ;
U2H(ST)
 S OU=$$CLRQ^W3SORD(ST)
 Q OU
 ;
DIR(STAM) ;
 Q $$EMVDIR^W4PRM
 ;
PATH(STAM) ;
 Q "/tmp/" 
 ;
BITOLD
 S STOUT=""
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  I $E(N)?1N D  Q:$L(STOUT)
 .I $G(^(N,"UID"))=UIDBIT S STOUT=$G(@GL@(N,"STOUT"))
 ;
 S STA="000"
 S MSG="dlhea dwqr"
 S OUT("VUID")=VUID
 S OUT("UID")="-"_UIDBIT
 S $E(STOUT,1,3)="000"
 S $E(STOUT,61,62)=51
 S $E(STOUT,63)=1
 S $E(STOUT,78,85)="00000000"
 S $E(STOUT,86,93)="00000000"
 S $E(STOUT,94,95)="00"
 N NR S NR=$O(@GL@(999999),-1)+1
 S @GL@(NR)="CANCEL"
 S @GL@(NR,"VUID")=$G(OUT("VUID"))
 S @GL@(NR,"UID")=$G(OUT("UID"))
 S @GL@(NR,"STIN")=$G(STPRM)
 S @GL@(NR,"STOUT")=$G(STOUT)
 Q
 ;
YAD ; 
 N EMV3 S EMV3="" 
 D EMV^W4STRINW
 Q $$^W4EMVCON(ST,STOUT,VUID)
 ;
DVIND ; 
 S DV=$$^W4MYDVN
 S FLIND=$$^W4DZ_"_"_DV_"_"_JB_"_"_$$GETP^%W1PRM("HZM")_"_"_$TR($H,",","")
 Q
 ;
GETBYVUID(VUID,ID,URL,FLIND) ; 
 N FL S FL=$$PATH_"tmpvuid"_FLIND
 O FL:(NEWVERSION:WRITE)  
 U FL  
  W "{",!
  W $$RKV("jsonrpc","2.0",1)_",",!
  W $$RKV("method","getTransactionByVuid",1)_",",!
  W $$RKV("id",ID,1)_",",!
  W """params"":[",!
  W """ashrait"",{",!
  W $$RKV("vuid",VUID,1),!
 W "}]}",!
 C FL 
 S FLOU=$$PATH_"tmpvuidou"_FLIND
 D CMD(FL,URL,FLOU)
 Q 
 ;
URL(DV) ;
 N ADR,URL
 S ADR=$$EMVADR^W4POSEMV(DV)
 I ADR="" S ADR=$$EMVADR^W4POSEMV(1)
 I ADR="" Q ""
 ;
 I ADR'[":" S ADR=ADR_":8080"
 S URL="http://"_ADR_"/SPICy"
 Q URL
 ; 
 ;
CMD(FL,URL,FLOU) ; --> ER
 N CMD,DZ
 S CMD="curl -s -k -m 60 --connect-timeout 25 -H ""Content-Type:application/json"" -d@'"_FL_"' '"_URL_"' -o "_FLOU
 S DZ=$$^W4DZ
 ;;N SH S SH=$O(^W4CMDEMV(DZ,99999999),-1)+1
 ;;S ^[$$^W3MAIN]W4CMDEMV(DZ,SH)=CMD
 D DB("W4EMV3-CMD",+$G(VUID),"CMD",CMD)
 I $$EXIST^%L1ZOS(FLOU) ZSY "rm "_FLOU 
 ZSY CMD
 S ER=$ZSY
 ;;S ^[$$^W3MAIN]W4CMDEMV(DZ,SH,"ER")=ER
 D DB("W4EMV3-CMD",+$G(VUID),"CMD-ER",ER)
 ;;ZSY "rm -f "_FL
 Q
 ;
SETTL ; 
 N CMD S CMD=$$EMVDIR^W4PRM_"SPIShell settelment --tran-uid """_$G(OUT("UID"))_""" "
 S CMD=CMD_" --tran-file "_FLTR_" > "_FLOU
 ZSY "rm "_FLOU
 D DB("W4EMV3-SETTL",+$G(VUID),"CMD",CMD)
 ZSY CMD
 D DB("W4EMV3-SETTL",+$G(VUID),"ZSY",$ZSY)
 Q 
 ;
DB(IND,VUID,RKV,VL)
 N H,H2 S H=$$DT ;$$^W4DZ
 S H2=$P($H,",",2)
 S ^LV(H,H2,IND,VUID,RKV)=VL
 Q 
 ;
DT() ; 
 Q +$H 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
