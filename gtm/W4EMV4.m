W4EMV4(PAY,SUGIS,SUGAS,MG,VIZ,DATT,P1,PN,PC,ASHTZ,ASHCVV2,AUTHNO) ; [ 01.12.26 21:27 ] [ 07.10.26 18:11 ] [ 30.03.26 19:17 ] 
 N (JB,%ARG,PAY,SUGIS,SUGAS,MG,VIZ,DATT,P1,PN,PC,ASHTZ,ASHCVV2,AUTHNO,UIDBIT,STOUT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S RESMSG=""
 S STPRM="PAY="_$G(PAY)_"&SUGIS="_$G(SUGIS)_"&SUGAS="_$G(SUGAS)_"&MG="_$G(MG)
 S STPRM=STPRM_"&VIZ="_$G(VIZ)_"&DATT="_$G(DATT)_"&P1="_$G(P1)_"&PN="_$G(PN)_"&PC="_$G(PC)_"&UIDBIT="_$G(UIDBIT)
 S STPRM=STPRM_"&ASHTZ="_$G(ASHTZ)_"&ASHCVV2="_$G(ASHCVV2)_"&AUTHNO="_$G(AUTHNO)
 ;
 S DZ=$$^W4DZ
 S DV=$$^W4MYDVN
 S SEC=$P($H,",",2) 
 S HZM=+$$GETP^%W1PRM("HZM")
 ; 
 S HH=$G(@$$^W4GL("W4EMV4")@(DV))
 I $$DIF^%L1TIME($H,HH,1)<2 H 2
 ;
 S VUID=DZ_"_"_DV_"_"_SEC_"_"_HZM
 S @$$^W4GL("W4EMV4")@(DV)=$H
 ;
 S OK=0
 I '$$EMV4IP^W4PRM D
 .F I=1:1:10 D  Q:OK  H 1
 ..D CMD("GETSTATUS")
 ..S TPESTAT=$$GET("details")
 ..S TPERES=$$GET("result")
 ..S TPESTAT=$$FUNC^%UCASE(TPESTAT)
 ..S TPERES=$$FUNC^%UCASE(TPERES)
 ..I TPESTAT["ASHRAITREADY"&(TPERES["TRUE") S OK=1
 .;
 .I 'OK D  G END
 ..S MSG="SERVER IS BUSY" 
 ;
 S HZD=+$$GETP^%W1PRM("HZM")_"\"_$ZD($H,"DD.MM.YY 24:60")
 ;
 D DB("W4EMV4",$G(VUID),"HZM",HZD)
 D DB("W4EMV4",$G(VUID),"STPRM",STPRM)
 ;
 S INDL0=$G(@$$^W4GL("TRANL"))
 S INDL=$O(@$$^W4GL("TRANL")@(999999),-1)
 S:INDL<1 INDL=1
 I INDL<INDL0 S INDL=INDL0
 ;
 S GL=$$^W4GL("TRANL")_"("_INDL_",901)"
 ;
 D DVIND ; --> DV,FLIND
 ;
 
 S TRTYPE=1
 I SUGIS=51 S TRTYPE=53
 ;  
 S YYMM=$E(DATT,3,4)_$E(DATT,1,2)
 N PN1 S PN1=+$G(PN) I PN1 S PN1=PN+1 
 S PRM=VUID_";"_PAY_";"_TRTYPE_";"_PN1_";"_+$G(P1)_";"_VIZ_";"_$G(YYMM)_";"_$G(ASHCVV2)_";"_$G(ASHTZ)_";"_$G(AUTHNO)_";"_$G(SUGAS)
 ;
 D
 .Q:'$G(VUID)  Q:'$G(PAY)
 .N IND S IND=$O(@$$^W4ORD@(HZM,"CB","V",999),-1)+1
 .K @$$^W4ORD@(HZM,"EMVP",IND)
 .S @$$^W4ORD@(HZM,"EMVP",IND,"STIN")=STPRM
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","VUID")=VUID
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","DV")=$$^W4MYDVN
 .S @$$^W4ORD@(HZM,"EMVP",IND,"OUT","AMOUNT")=PAY
 ;
 I $L($G(VIZ))>6 S FUNC="TRANCNP"
 E  S FUNC="TRAN"
 G DOCMD1
DOCMD(FUNC,PRM,HZM)
DOCMD1
 D CMD(FUNC,PRM,HZM)
 ;
 N ST1,ST2
 ;
 S OUT("STA")=$$GET("result_code")
 I OUT("STA")="" S OUT("STA")=$$GET("CODE")
 S STA=OUT("STA")
 ;
 N RESMSG S RESMSG=$$GET("result_msg")
 I RESMSG=""!(RESMSG="-") S RESMSG=$$GET("message")
 I RESMSG=""!(RESMSG="-") S RESMSG="ERROR "_STA
 S OUT("RESMSG")=RESMSG
 ;
 S OUT("AUTHNO")=$$GET("issuer_auth_num")
 I OUT("AUTHNO")'?.P,'$G(STA) D
 .S (STA,OUT("STA"))="000" ; --5/02/25
 .S RESMSG="DONE_OK"
 ;
 S OUT("SOLEK")=$$GET("ACQUIRER")
 S OUT("SAPAK")=$$GET("auth_code_manpik")
 ;
 S OUT("MUTAG")=$$GET("brand")
 S OUT("MANPIK")=$$GET("issuer")
 ;
 S OUT("VIZ")=$$GET("card_number")
 I OUT("VIZ")["*" S OUT("VIZ")=$TR(OUT("VIZ"),"*",".")
 ;
 S OUT("VUID")=$$GET("trans_POS_id")
 S OUT("MASOF")=$$GET("acquirer_merchantID")
 S OUT("AMOUNT")=$$GET("amount")
 S (UID,OUT("UID"))=$$GET("trans_TPE_id")
 S (NMCARD,OUT("NMCARD"))=$$GETKEY("qihxk")
 ;
 ;
TV1 ;
 M ^LV($$DT,$P($H,",",2),"W4EMV4",$G(VUID),"OUT")=OUT
 N GLPR D GLPR^W4EMVN
 N SHPR S SHPR=$O(@GLPR@(DZ,99999),-1)+1
 M @GLPR@($$DT,SHPR,$G(VUID),"OUT")=OUT
 ;
 ;
 I $G(OUT("STA"))?."-"1N.N D
 .S $E(STOUT,1,3)=$$TR($G(OUT("STA")),3)
 .
 .I $G(OUT("STA"))=1081,'$$WASPAY(HZM,$G(OUT("VIZ")),$G(FUNC)) D
 ..N FUNC,PARAM
 ..S FUNC="RESTORE"
 ..S PARAM=VUID
 ..D ^W4EMVN(FUNC,PARAM,HZM)
 ..S OUT("SOLEK")=$$GET("acquirer")
 ..I 'OUT("SOLEK") Q
 ..S OUT("STA0")=OUT("STA") 
 ..S OUT("STA")="000" 
 ..S STA="000"
 ..S $E(STOUT,1,3)=STA
 ;
 D DB("W4EMV4",$G(VUID),"STOUT0",$G(STOUT))
 ;;I '$G(UIDBIT) D
 I $E($G(OUT("MUTAG"))) S $E(STOUT,24)=$E($G(OUT("MUTAG"))) 
 I $E($G(OUT("MANPIK")))?1N S $E(STOUT,60)=$E($G(OUT("MANPIK"))) 
 I $E($G(OUT("SOLEK"))) S $E(STOUT,25)=$E($G(OUT("SOLEK"))) 
 ;
 I $G(OUT("VIZ")) D
 .S $E(STOUT,5,23)=$$TR($G(OUT("VIZ")),19)
 ;
 S $E(STOUT,71,77)=$$TR($G(OUT("AUTHNO")),7)
 S $E(STOUT,104,118)=$$HBR^%L1FRM($G(OUT("NMCARD")),15)
 ;
 D DB("W4EMV4",$G(VUID),"STOUT",STOUT)
 S STA=$E(STOUT,1,3)
 S MSG=$G(OUT("RESMSG"))
 ;
 ;;I HZM,'$$^W4CLOSE(HZM),'$G(UIDBIT) D; -- 20/05/25 --> COMMENT
 I HZM,'$$^W4CLOSE(HZM) D
 .S LAST=$O(@$$^W4ORD@(HZM,"CB","V",999),-1)+1
 .M @$$^W4ORD@(HZM,"EMV",LAST)=ARRPC
 .I $G(STOUT)'="" S @$$^W4ORD@(HZM,"EMV",LAST,"STOUT")=STOUT
 .I $G(STPRM)'="" S @$$^W4ORD@(HZM,"EMV",LAST,"STIN")=STPRM
 .M @$$^W4ORD@(HZM,"EMV",LAST,"OUT")=OUT
 ;
 I $$^W4AUTHCD(STA) D
 .S MSG=$TR($G(OUT("SAPAKTEL"))_"^"_$G(OUT("SAPAK")),"""","")
 ;
 I STA="000" D
 .I $G(HZM),$G(FUNC)'="REFUND" D  Q
 ..I $$^W4CLOSE(HZM) S MSG="PAIDED" Q
 ..N ITRA S ITRA=$$ITRA^W4HZMST(HZM) I 'ITRA S MSG="PAIDED" Q
 .
 .I $G(HZM),$G(FUNC)="REFUND" D  Q
 ..I $$^W4CLOSE(HZM) S @$$^W4ORD@(HZM,"S")=$G(@$$^W4ORD@(HZM,"S"))#2
 ;
 M ^LV($$DT,+$P($H,",",2),"W4EMV4",$G(VUID),"OUT1")=OUT
END ;
 I $G(STA)?.P S STA="-998"
 N ANS
 S ANS="OK~"_STA_"~"_$G(MSG)_"~"_$G(STOUT)_"~~"_$G(OUT("UID"))_"~"_$G(OUT("VUID"))
 D DB("W4EMV4",$G(VUID),"OUT-ANS",ANS)
 Q ANS
 ;
 ;
TR(VL,LN) ;
 S VL=$E(VL,1,LN)
 S VL=$TR($J(VL,LN)," ",0)
 Q VL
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
GET(NM)
 I NM="ACQUIRER",$$EMV4IP^W4PRM S NM="acquirer"
 N OK S OK=0
 N TMPRSP S TMPRSP=$$TMPRSP^W4EMVN
 N VL S VL=""
 N I,A S I=0 F  S I=$O(@TMPRSP@(I)) Q:I=""  I I D  Q:OK
 .S A=$G(^(I))
 .I A[(""""_NM_""":") S VL=$P(A,(""""_NM_""":"),2),OK=1
 I OK Q $$CLR(VL) 
 Q "-"
 ;
GETKEY(NM)
 N OK S OK=0
 N TMPRSP S TMPRSP=$$TMPRSP^W4EMVN
 N VL S VL=""
 N I,A S I=0 F  S I=$O(@TMPRSP@(I)) Q:I=""  I I D  Q:OK
 .S A=$G(^(I))
 .I A[("""key"":"""_NM_"""") D
 ..N B S B=$G(@TMPRSP@(I+1)) I B'["""value""" Q 
 ..S VL=$P(B,"""value"":",2),OK=1
 I OK Q $$CLR(VL) 
 Q "-"
 ;
CLR(B) ;
 S B=$P(B,",")
 S B=$$SPA^%L1FRM(B)
 S B=$P(B,"]")
 S B=$P(B,"}")
 I $E(B)="[" S B=$E(B,2,$L(B))
 I $E(B)="{" S B=$E(B,2,$L(B))
 I $E(B)="""" S B=$E(B,2,$L(B)-1)
 Q $$SPA^%L1FRM(B)
 ;
 ;
DIR(STAM) ;
 Q $$EMVDIR^W4PRM
 ;
PATH(STAM) ;
 Q "/tmp/" 
 ;
DVIND ; 
 S DV=$$^W4MYDVN
 S FLIND=DZ_"_"_DV_"_"_JB_"_"_HZM_"_"_$TR($H,",","")
 Q
 ;
CMD(FUNC,PRM,HZM) ;
 D ^W4EMVN(FUNC,$G(PRM),$G(HZM)) 
 Q
 ;
DB(IND,VUID,RKV,VL)
 S:$G(VUID)="" VUID=0
 N H,H2 S H=$$DT ;$$^W4DZ
 S H2=$P($H,",",2)
 S ^LV(H,H2,IND,VUID,RKV)=VL
 N GLPR S GLPR=$$^W4GL("W4EMVNPR")
 N SH S SH=$O(@GLPR@($$^W4DZ,99999),-1)+1
 S @GLPR@($$^W4DZ,SH,VUID,"W4EMV4",RKV)=VL
 Q 
 ;
DT() ; 
 Q +$H 
 ;
 ;
WASPAY(HZM,VIZ,FUNC) ;
 I '$G(HZM) Q 0
 S VIZ=$$SPA^%L1FRM(VIZ)
 N OK S OK=0 
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","V",N)) Q:N=""  D  Q:OK 
 .N ST S ST=$G(^(N)) 
 .N SUM S SUM=$P(ST,"*",7)
 .I $P(ST,"*",2)[VIZ,SUM>0,$G(FUNC)'="REFUND" S OK=1 Q
 .I $P(ST,"*",2)[VIZ,SUM<0,$G(FUNC)="REFUND" S OK=1 Q
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
