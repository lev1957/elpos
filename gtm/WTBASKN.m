WTBASKN(HZM,FUNC,TBCARD,SUM) ; [ 14.07.26 14:36 ] [ 05.02.26 12:50 ] [ 06.03.24 14:56 ] 
 N (JB,%ARG,%REM,HZM,FUNC,TBCARD,SUM,TBVL,TBER)
 D ^%L1TS
 ;
 S @("RES=$$"_FUNC_"^WTBFUNCN(HZM,TBCARD,SUM)")
 ;
 I $$FUNC^%UCASE($TR($P(RES,"*",2)," ",""))="UNKNOWNERROR",'$P(RES,"*") D
 .S $P(RES,"*")=99
 ;
 I RES D  G END
 .S TBVL("ERR")=$P(RES,"*")
 .N MSG S MSG=$P(RES,"*",2)
 .S TBVL("ERRDESC")=$$^W1MSG(MSG)
 ;
 S UR=1
 ;
 S GL=$$TMPBIS^WTBCON
 ;
 S MSG="LogInResponse",MIN=1
 I FUNC="DEBCARD" S MSG="ApiResponseWithMoneycardDebitResponseDTO"
 I FUNC="RFNDCARD" S MSG="ApiResponseWithMoneycardRefundResponseDTO",MIN=-1
 ;
 S TRANS="Transactions"
 S TRANEL="MoneycardTransactionElementDTO"
 ;
 S I=0,NTR=0
 S NTB=$P(RES,"*",3)
CYC S I=I+1
 I '$D(@GL@(I)) G END
 S A=$G(^(I))
 ;
 I A[("<"_MSG) D
 .S BGMSG=I
 .S SUCCESS=$$GET(BGMSG,"Success",MSG)
 .I SUCCESS="eurt" S SUCCESS="true"
 .
 .I $$FUNC^%UCASE(SUCCESS)'="TRUE" D  S I=$$FINDEND(BGMSG,MSG,"") Q
 ..S TBVL("ERR")=$$GET(BGMSG,"ErrorCode",MSG)
 ..I 'TBVL("ERR") S TBVL("ERR")=-.9
 ..N DESC S DESC=$$GET(BGMSG,"ErrorDesc",MSG)
 ..S DESC=$$SPA^%L1FRM(DESC)
 ..S DESC=$$SP1^%L1FRM(DESC)
 ..S DESC=$$INVH^%L1FRM(DESC)
 ..S TBVL("ERRDESC")=$$^W1MSG(DESC)
 .
 .S TBVL("CARD")=TBCARD
 .S TBVL("OWNER")=$$GET(BGMSG,"CardOwnerName",MSG)
 .S TBVL("RECID")=$$GET(BGMSG,"RequestID",MSG)
 .S TBVL("TRID")=$$GET(BGMSG,"TransactionID",MSG)
 .S TBVL("SUM")=$$GET(BGMSG,"TransactionSum",MSG)*MIN
 .S TBVL("TRTIME")=$$GET(BGMSG,"TransactionTime",MSG)
 .
 .;;D SENDOK^W3TB(TBADDR_"/InProcess")
 .
 .S BGTR=BGMSG
CYCTR .S BGTR=$$FIND(BGTR,TRANS,MSG,1)
 .I 'BGTR S I=$$FINDEND(BGMSG,MSG,"") Q
 .S BGEL=BGTR
CYCEL .S BGEL=$$FIND(BGEL,TRANEL,TRANS)
 .I 'BGEL S BGTR=$$FINDEND(BGTR,TRANS,MSG) D PUTHZ G CYCTR
 .S NTR=NTR+1
 .S TBVL(NTR,"DISCOWNER")=$$GET(BGEL,"DiscountOwner",TRANEL)
 .S TBVL(NTR,"OPTYPE")=$$GET(BGEL,"OperationType",TRANEL)
 .S TBVL(NTR,"CARD")=$$GET(BGEL,"CardID",TRANEL)
 .S TBVL(NTR,"LAST7")=$$GET(BGEL,"CardLastDigits",TRANEL)
 .S TBVL(NTR,"HAPPYHOUR")=$$GET(BGEL,"IsHappyHourTransaction",TRANEL)
 .S TBVL(NTR,"SUM")=$$GET(BGEL,"TransSum",TRANEL)*MIN
 .S TBVL(NTR,"TRTYPE")=$$GET(BGEL,"TransType",TRANEL)
 .G CYCEL
 ;
 G CYC
END ;
 D ^WTBPROT("TBVL","TBVL","M")
 Q
 ;
 ;
GET(I,EL,PARENT)
 N IND
 S IND=$$FIND(I,EL,PARENT)
 I 'IND Q ""
 Q $$GETVL(+IND,EL)
 ;
 ;
FIND(I,EL,PARENT,PR) ;
 N OK,A,J S OK=0
 F J=I+1:1 Q:'$D(@GL@(J))  S A=$G(^(J)) Q:A[("</"_PARENT_">")  D  Q:OK
 .I '$G(PR)!($G(PR)=2),A[("<"_EL_">") S OK=J
 .I $G(PR),A[("<"_EL_" ") S OK=J
 ;;W "FIND: I="_I_"  EL="_EL_"  PARENT="_PARENT_"  OK="_OK,!
 Q OK
 ;
 ;
FINDEND(I,EL,PARENT) ;
 N OK,J S OK=0
 F J=I+1:1 Q:'$D(@GL@(J))  S A=$G(^(J)) Q:A[("</"_PARENT_">")  I A[("</"_EL_">") S OK=J Q
 ;;W "FINDEND: I="_I_"  EL="_EL_"  PARENT="_PARENT_"  OK="_OK,!
 I 'OK Q 99999
 Q OK
 ;
 ;
GETVL(I,EL) ;
 N A,ZN
 S A=$G(@GL@(I))
 I A="" Q ""
 S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(ZN,"</"_EL_">")
 S ZN=$$REG(ZN)
 Q $$SPA^%L1FRM(ZN)
 ;
 ;
PUTHZ ;
 M @$$^W4ORD@(HZM,"TB",NTB)=TBVL
 S @$$^W4ORD@(HZM,"TB",NTB)=$H_"\"_$$^W4MYDVN_"\"_$$MKBL^W4HZMST(HZM)
 N H S H=+$H
 N IND S IND=$O(^[$$^W3MAIN]TMPBISA(H,999999),-1)+1
 M ^[$$^W3MAIN]TMPBISA(H,HZM,NTB)=@$$^W4MAIN("TMPBIS")
 S ^[$$^W3MAIN]TMPBISA(H,HZM,NTB)=$$^W4MYDVN
 K @$$^W4MAIN("TMPBIS")
 Q
 ;
 ;
REG(TXT) ;
 N ENG S ENG=0
 I '$D(TSS) D ^%L1TS
 I $G(TXT)="" Q $G(TXT)
 S TXT=$$RPL^%L1FRM(TXT,"&amp;","&")
 S TXT=$$RPL^%L1FRM(TXT,"&qout;","'")
 S TXT=$$RPL^%L1FRM(TXT,"&nbsp;"," ")
 ;
 S TXT=$$FUNC^%UCASE(TXT)
 S TXT=$TR(TXT,TSS,TS0)
 Q TXT
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
