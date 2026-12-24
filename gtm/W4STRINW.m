W4STRINW(STRIN,UIDBIT) ; [ 05.12.25 14:52 ] [ 03.08.25 11:28 ] [ 16.06.25 12:26 ] 
 N (STRIN,UIDBIT,JB,%ARG,%REM)
 D DB1^W4EMVCON(+$H,$P($H,",",2),"A-W4STRINW","BG",$TR($J("",40)," ","-"))
 D DB1^W4EMVCON(+$H,$P($H,",",2),"A-W4STRINW","STRIN",STRIN)
 ;
 S MG=$$GET(STRIN,"A")
 S VIZ=$$GET(STRIN,"B")
 S PAY=$$GET(STRIN,"C")
 S KOHAV=$P(PAY,"*",2),PAY=$P(PAY,"*")
 S SUG=$$GET(STRIN,"D")
 S SUGIS=$E(SUG,1,2)
 S SUGAS=$E(SUG,3)
 S SUGMTB=$E(SUG,4)
 S SUGBC=$E(SUG,5,6)
 S AUTHNO=$$GET(STRIN,"E")
 I 'AUTHNO S AUTHNO=""
 S P1=$$GET(STRIN,"F")
 S PC=$$GET(STRIN,"G")
 S PN=$$GET(STRIN,"H")
 S KUP=$$GET(STRIN,"I")
 S PRMJ=$$GET(STRIN,"J")
 S MOAD=$$GET(STRIN,"Q")
 S DATT=$$GET(STRIN,"T") ; -- MMYY
 S ASHCVV2=$$GET(STRIN,"U")
 S UN=$$GET(STRIN,"X")
 S ASHTZ=$$GET(STRIN,"Y")
 S ASH4=$$GET(STRIN,"W")
 ;
 S ARM=0
 I $G(VIZ) S ARM=1
 ;
 S ZIP=$$GET^W4TMPPAY(3,"ZIP")
 ;
 D TMPIN
 K @TMPIN
 S MG=$G(MG)
 ;
 I $G(UIDBIT) D  I $P(RES,"~",2)="000" Q RES
 .D CANCEL(UIDBIT)
 .I $P(RES,"~",2)'="000" S UIDBIT="",RES="" K OUT
 ;
 I $$EMV^W4PRM=1!($$EMV^W4PRM=2) D EMV D  Q RES
 .N RES0 S RES0=$$^W4EMVCON(ST,STOUT,$G(VUID))
 .
 .I $G(OUT("UID")),$G(OUT("VUID")),$G(VUID)'="",VUID'=$G(OUT("VUID")) D  Q
 ..H 1
 ..D CANCEL(OUT("UID"))
 ..I $P(RES,"~",1,2)'="OK~000" S RES=RES0 Q
 ..S RES="OK~992~VUID IS WRONG" Q
 .
 .S RES=RES0
 ;
 I $$EMV^W4PRM=3 D PREPEMV Q $$^W4EMV3(PAY,SUGIS,SUGAS,MG,VIZ,DATT,P1,PN,PC,ASHTZ,ASHCVV2,AUTHNO)
 I $$EMV^W4PRM=4 D PREPEMV Q $$^W4EMV4(PAY,SUGIS,SUGAS,MG,VIZ,DATT,P1,PN,PC,ASHTZ,ASHCVV2,AUTHNO)
 ;
 ; ----------------------------------- NO EMV ---------------------------------
 I $L(MG) D
 .D XML("Track2",MG)
 .D XML("CardNum","")
 ;
 I '$L(MG) D
 .D XML("Track2","")
 .D XML("CardNum",VIZ)
 ;
 D XML("ExpDate_YYMM",$E(DATT,3,4)_$E(DATT,1,2))
 ;
 ;--- SUGIS="03" - MEULEZET, 51 - ZICUJ
FORW ;
 ;
 D XML("Amount",PAY)
 D XML("CochavAmount",$G(KOHAV))
 D XML("TransactionType",SUGIS)
 D XML("CreditTerms",SUGAS)
 D XML("Currency",SUGMTB)
 D XML("AuthNum",AUTHNO)
 D XML("Code",SUGBC)
 ;
 D XML("FirstAmount",$S(P1:P1,1:""))
 D XML("NonFirstAmount",$S(PC:PC,1:""))
 D XML("NumOfPayment",$S(PN:PN,1:""))
 ;
 D XML("SapakMutav","")
 D XML("SapakMutavNo","")
 D XML("UniqNum",UN)
 D XML("ClubCode",MOAD)
 ;
AT D XML("UniqueTransactionNumber_SixDigits","") ; -- WAS UniqTr..
 ;-- J1 - LELO SHEILTA, J4 -SHEILTA OTOMATIT
 ;
 I 'PRMJ S PRMJ=4
 ;
 D XML("ParamJ",PRMJ)
 ;;D XML("ParamJ",4) ; -- ALWAYS CONNECT
 ;
 ;;I $L($G(MOADTH)) S STRIN=STRIN_"R"_MOADTH
 ;
 D XML("AddData","")
 D XML("Eci","")
 D XML("Cvv2",ASHCVV2)
 D XML("Id",ASHTZ)
 D XML("CavvUcaf","")
 D XML("Last4Digits",ASH4)
 D XML("TransactionCurrency","")
 D XML("TransactionAmount","")
 ;
 D CRSTRIN
 Q $$^W4SHVCON("AuthCreditCardFull")
 ;
XML(TAG,VL) ;
 D TMPIN
 N IND
 S IND=$O(@TMPIN@(99999),-1)+1
 S @TMPIN@(IND)="<"_TAG_">"_VL_"</"_TAG_">"
 Q
 ;
TMPIN ;
 S TMPIN=$$^W4MAIN("TMPIN")
 Q
 ;
HEAD(FUNC)
 S FL=$$PRM("PATHINTIN")_"intin"_$$^W4MYDVN ;JB
 C FL:DELETE
 O FL:(WRITE:NEWVERSION:REWIND)
 U FL
 W "<?xml version=""1.0"" encoding=""utf-8""?>",!
 ;
 W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"""
 W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"""
 W " xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">",!
 ;
 W " <soap:Body>",!
 W "   <"_FUNC_" xmlns=""http://shva.co.il/xmlwebservices/"">",!
 W "       <MerchantNumber>"_$$PRM("MASOF")_"</MerchantNumber>",!
 W "         <UserName>"_$$PRM("USERNAME")_"</UserName>",!
 W "         <Password>"_$$PRM("PASSWORD")_"</Password>",!
 Q
 ;
 ;
CRSTRIN ;
 ;
 N FL
 D HEAD("AuthCreditCardFull")
 W "         <TransactionDate_yyyyMMdd>20"_$ZD($H,"YYMMDD")_"</TransactionDate_yyyyMMdd>",!
 W "         <TransactionTime_HHmm>"_$ZD($H,"2460")_"</TransactionTime_HHmm>",!
 ;
 N I
 F I=1:1 Q:'$D(@TMPIN@(I))  D
 .W ^(I),!
 ;
 W "   </AuthCreditCardFull>",!
 W "  </soap:Body>",!
 W "</soap:Envelope>",!
 ;
 C FL
 Q
 ;
 ;
GET(STRIN,LET) ;
 N RKV S RKV=$P(STRIN,LET,2)
 N J,J1 S J1=0 F J=1:1:$L(RKV) Q:$E(RKV,J)?1U  S J1=J1+1
 Q $E(RKV,1,J1)
 ;
PRM(PRM) ; 
 I $G(%ARG("J5")) Q $G(^[$$^W3MAIN]P1PRM("ASH",PRM))
 Q $G(@$$^W4PRM@("ASH",PRM))
 ;
TR(VL,LN) ;
 S VL=$E(VL,1,LN)
 S VL=$TR($J(VL,LN)," ",0)
 Q VL
 ;
 ;
EMV ; 
 ; -- IN :
 ; SUGIS,SUGAS,PAY,KOHAV,P1,PC,PN,DATT,ASHTZ
 ;-- OU :
 ; VUID
 ;
 D PREPEMV
 ;
 I VIZ D
 .S $E(STOUT,5,23)=$$TR(VIZ,19)
 
 S VUID=$$VUID
 
 I SUGIS=51,$G(UIDBIT) D  Q
 .S ST=$$CANC(VUID,UIDBIT)
 
 S ST=$$EMVDIR^W4PRM_"SPIShell "
 I $D(EMV3) S ST=ST_" --slave-mode " 
 S ST=ST_"transaction --amount="_PAY
 I SUGIS=51 S ST=ST_" --refund"
 I $G(ASHTZ) S ST=ST_" --holder-id="_ASHTZ
 I $G(AUTHNO) S ST=ST_" --auth-num="_AUTHNO
 I $G(ZIP) S ST=ST_" --zip="_ZIP
 S ST=ST_" --vuid="_VUID
 S ST=ST_" --wait=40"
 I $$CATEST^W4PRM,$$EMVADR^W4PRM S ST=ST_" --proc-ip "_$$EMVADR^W4PRM
 
 I SUGAS=8 D  ; --- PAYMENTS
 .I PN,P1,PC D
 ..S ST=ST_" --payments="_(PN+1)
 ..S ST=ST_" --first-payment="_P1
 ;
 I SUGAS=6,PC D  ; -- CREDIT PAYMENT
 .S ST=ST_" --credit-payments="_PN
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 ;
 I VIZ D  ; -- NO TRACK2
 .S ST=ST_" --cnp-type=phone"
 .S ST=ST_" --pan="_VIZ
 .I ASHCVV2 S ST=ST_" --cvv="_ASHCVV2
 .I DATT="" S DATT=1249
 .S ST=ST_" --exp="_$E(DATT,3,4)_$E(DATT,1,2)
 .I $D(EMV3),$G(TRCNMB) D
 ..S ST=ST_" --system-trace="""_TRCNMB_""""
 ;
ENDEMV S MYDVN=$$^W4MYDVN I '$G(ARM) D
 .I $$EMV^W4PRM=2,$L(MG) S ST=ST_" --msr-data="_MG Q
 .N EMVNUM S ENVNUM=$$EMVNUM^W4POSEMV(MYDVN)
 .I ENVNUM'="",'$G(VIZ)!($$EMV^W4PRM=1) S ST=ST_" --pinpad="_ENVNUM
 ;
 S ST=ST_" --output-file="_$$OUTFILE(VUID)
 S ST=ST_" 2>/dev/null"
 Q
 ;
 ; 
VUID(STAM) ; 
 N VUID
 N HZ S HZ="0000000000"
 I $$GETP^%W1PRM("HZM") D
 .S HZ=$$GETP^%W1PRM("HZM")
 .S HZ=$TR($J(HZ,10)," ",0)
 S VUID=HZ_$$^W4MYDVN_($O(@$$^W4GL("TRAN")@(901,99999),-1)+1)_$P($H,",",2)_$R(1000)
 Q VUID
 ;
 ;
OUTFILE(VUID) ;
 Q $$DIROU^W4EMVCON_"result"_$$^W4MYDVN_"_"_$G(VUID)_".json"
 ;
 ;
PREPEMV ; 
 I '$G(DATT) S DATT="0000"
 I $D(UIDBIT),DATT="0000" S DATT=1249
 S VIZ=$G(VIZ)
 S MG=$G(MG)
 ;
 I $G(UIDBIT) S STOUT=$$GETP^%W1PRM("STOUTBIT")
 ;
 S $E(STOUT,61,62)=$$TR(SUGIS,2)
 S $E(STOUT,63)=$E(SUGAS)
 S $E(STOUT,36,43)=$$TR(PAY,8)
 S $E(STOUT,52,59)=$$TR($G(KOHAV),8)
 S $E(STOUT,78,85)=$$TR($G(P1),8)
 S $E(STOUT,86,93)=$$TR($G(PC),8)
 S $E(STOUT,94,95)=$$TR($G(PN),2)
 S $E(STOUT,30,33)=$$TR(DATT,4)
 ;
 I VIZ D
 .S $E(STOUT,5,23)=$$TR(VIZ,19)
 Q
 ;
 ;
CANCEL(UIDBIT,AUTH)
 N ST
 I $$EMV^W4PRM=4 D CANCEL4(UIDBIT,$$GETP^%W1PRM("HZM")) Q
 ;
 N VUID S VUID=$$VUID
 S ST=$$CANC(VUID,UIDBIT)
 ;
 D PREPEMV
 I $G(VIZ) D
 .S $E(STOUT,5,23)=$$TR(VIZ,19)
 S RES=$$^W4EMVCON(ST,$G(STOUT),$G(VUID))
 Q
 ;
 ;
CANC(VUID,UIDBIT) 
 N ST
 S ST=$$EMVDIR^W4PRM_"SPIShell cancel --original-uid="_UIDBIT
 I $G(AUTH) S ST=ST_" --auth-num="_AUTH
 S ST=ST_" --wait=40"
 I $G(VUID) S ST=ST_" --vuid="_VUID ; -- ???
 I $$CATEST^W4PRM,$$EMVADR^W4PRM S ST=ST_" --proc-ip "_$$EMVADR^W4PRM
 S ST=ST_" --output-file="_$$OUTFILE(VUID)
 S ST=ST_" 2>/dev/null"
 Q ST
 ;
 ;
CANCEL4(UIDBIT,HZM) ;
 N DZ S DZ=$$^W4DZ
 N DV ;; S DV=$$^W4MYDVN ; --> 13/08/24
 S DV=$P(UIDBIT,"_",2)
 N SEC S SEC=$P($H,",",2)
 N VUID S VUID=DZ_"_"_DV_"_"_SEC_"_"_HZM
 N PARAM S PARAM=VUID_";"_$G(UIDBIT)_";"_DV
 ;
 ;;S STOUT=$$GETP^%W1PRM("STOUTBIT")
 D PREPEMV
 ;
 N RS S RS=$$DOCMD^W4EMV4("REFUND",PARAM,HZM)
 ;
 I $G(OUT("VIZ")) D
 .S $E(STOUT,5,23)=$$TR($G(OUT("VIZ")),19)
 I $L($G(OUT("AUTHNO"))) S $E(STOUT,71,77)=$$TR($G(OUT("AUTHNO")),7)
 I $L($G(OUT("NMCARD"))) S $E(STOUT,104,118)=$$HBR^%L1FRM($G(OUT("NMCARD")),15)
 ;
 S STA=OUT("STA")
 S MSG=$G(OUT("RESMSG"))
 ;
 I $$^W4AUTHCD(STA) D
 .S MSG=$TR($G(OUT("SAPAKTEL"))_"^"_$G(OUT("SAPAK")),"""","")
 ;
 S RES="OK~"_STA_"~"_MSG_"~"_STOUT_"~"_$G(UIDBIT)_"~"_$G(OUT("UID"))_"~"_$G(VUID)
 Q 
 
 
 
 
 
 
 
 
 
 
 
