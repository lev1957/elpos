W4BIO ; [ 21.07.24 14:28 ] [ 06.07.23 11:47 ] [ 13.06.23 16:51 ] 
 N (JB,%ARG)
 ; -- WAS <br><br><br>
 W "<table align=""center"" dir="""_$$^%W1DIR_""" "
  S WD=$S($$1024^W4WDSCR:200,1:250)_"px"
  ;;I $G(%ARG("LVL"))="B"&$G(%ARG("PRMDEL"))
  I $G(%ARG("LVL"))="" S WD=WD*1.5
  I $G(%ARG("LVL"))="H" S WD="90%"
  I $G(%ARG("WD")) S WD=%ARG("WD")
  ;
  W " cellpadding=""30px"" width="""_WD_""" "
  W "style=""background-color:yellow;font-size:"_$$^W3FSZ(16)_";border:3px brown solid"" "
 W ">",!
  W "<tr>"_$$TDC_$$^%W1DICT("PUTYOURFINGER2DEV"),"</td></tr>",!
  W "<tr>"_$$TDC
   W "<input type=""password"" id=""rkvid"" size=""5"" "
   W " readonly=""readonly"" "
   W "style=""font-size:"_$$^W3FSZ(26)_";text-align:center"" />"
  W "</td></tr>",!
  W "<tr>"
   W "<td id=""resmsg"" dir=""LTR"" style=""text-align:center;font-size:"_$$^W3FSZ(16)_"""></td>",!
  W "</tr>",!
  W "<tr>"_$$TDC
   I $G(%ARG("LVL"))="" D
   .D ^W4BTN("IMREADY",$S($G(%ARG("MGRBIO")):"MgrReady()",1:"Ready()"),"GREEN","",22,10)
   .W $$NBSP^%L1FRM(5)
   D ^W4BTN("BACK","Back()","RED","",22,10)
  W "</td></tr>",!
 W "</table>",! 
 Q
 ;
 ;
TRSP ;
 W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
TDC(STAM) ;
 Q "<td align=""center"">"
 ;
 ;
GET(STAM) ;
 N (JB)
 S A=$$CMD("verify")
 I A?1U.E Q A
 ;
GET1 ;
 S RES=$$GETVL(A,"result")
 S OV=$$GETVL(A,"empID")
 ;
 I 'RES,OV Q $$DOP^W4NAME(OV)
 I OV="null" Q $$^%W1DICT("WORKERNOTINBIOTABLE")
 ;
 N MSG S MSG=$$GETVL(A,"message")
 I MSG="" S MSG="ERROR"
 E  S MSG="<!>"_MSG
 Q MSG
 ;
 ;
USBIO(STAM) ; 
 I $$USBIO^W4PRM&($G(%ARG("VZ"))="WORKERNUMBER") Q 1
 Q 0 
 ;
ADDWORK(OV,DEL) ;
 N (JB,OV,DEL)
 S OV=$$DOP^W4NAME(OV)
 S MYDVN=$$^W4MYDVN
 ;;S MYDVN=1 ; ***
 N BIO S BIO=$G(@$$^W4GL("W4POSBIO")@(MYDVN))
 I 'BIO Q "BIONOTDEFINED4POS"
 S FL="BIO"_MYDVN
 C FL:(DELETE)
 S MSG="<!>"
 S N=MYDVN
 D
 .S EMDA="POS "_N
 .S ADR=$G(@$$^W4DEV@(N))
 .S CMD=$$WEBL^W3MAIN_"w4bioadd.sh "_ADR_" "_$E(OV,2,5)
 .I $G(DEL) S CMD=$$WEBL^W3MAIN_"w4biodel.sh "_ADR_" "_$E(OV,2,5)
 .D PROTCMD(CMD)
 .ZSY CMD_" > "_FL
 .I $ZSY S MSG=MSG_EMDA_" : ERROR "_$ZSY Q
 .;
 .O FL:(REWIND:READONLY)
 .U FL
 .R A
 .D PROTCMD(A,"A")
 .C FL:(DELETE)
 .;
 .S MSG=MSG_EMDA_" : "_$$GETVL(A,"message") ;;_" <BR>"
 ;
 Q MSG
 ;
 ; 
CMD(CMD) ; 
 I $G(^DBIO) G CMD1 ; ***
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 N BIO S BIO=$G(@$$^W4GL("W4POSBIO")@(MYDVN))
 I 'BIO Q "BIONOTDEFINED4POS"
 N ADR S ADR=$G(@$$^W4DEV@(MYDVN))
 I 'ADR Q "NOTBIOADDRESS"
 G CMD1
 ;
 N FL,A
 S FL="BIO"_MYDVN
 C FL:(DELETE)
 S CMD1=$$WEBL^W3MAIN
 I $E(CMD1,$L(CMD1))'="/" S CMD1=CMD1_"/"
 I CMD="verify" S CMD1=CMD1_"w4biovrf.sh "_ADR_" > "_FL
 I CMD="list" S CMD1=CMD1_"w4biolst.sh "_ADR_" > "_FL
 ZSY CMD1_" > "_FL
 D PROTCMD(CMD1)
 I $ZSY Q "ERROR "_$ZSY
 ;
 O FL:(REWIND:READONLY)
 U FL
 R A
 D PROTCMD(A,"A")
 C FL:(DELETE)
 Q A
 ; 
 ; 
CMD1 ;
 I $G(^DBIO) D  Q A  ; ***
 .S A="{ ""result"":0 , ""message"":"""" , ""empID"":"""_$$DOP^W4NAME(^DBIO)_""" }" ; ***
 ;
 N A,B,PORT,PORTN,ERCON,MSK,MSKDEV
 S PORT=8888
 S PORTN="SCK$"_$J
 C PORTN
 ;
 S ERCON=$$^%L2NALAN("127.0.0.1",PORT)
 ;;S ^AA("W4BIO-CMD1","ERRCON")=ERCON
 ;
 I $G(ERCON) C PORTN Q "-3;CONNECTERROR;"_ERCON
 N CMD1 S CMD1="{""cmd"":"""_CMD_""", ""ipAddr"":"""_ADR_""" }"
 W CMD1,!
 D PROTCMD(CMD1)
 S A=""
 R *B:8 I B=-1 G CMD1C 
 S A=$C(B)
 F  R *B:.4 Q:B=-1  Q:B=4  S A=A_$C(B) Q:$L(A)>3000
CMD1C ;
 C PORTN
 ;
 D PROTCMD(A,"A")
 I A="" Q "-4;NOANSWER"
 Q A
 ;
 ;
GETVL(A,ZAPR,I) ;
 N ZAPR1,ZAPR2,VL
 S VL=$$EXTR(A,ZAPR,$G(I))
 Q VL
 ;
EXTR(A,DLM,I) ; 
 N VL
 F  Q:A'[" : "  S A=$$RPL^%L1FRM(A," : ",":")
 F  Q:A'[" :"  S A=$$RPL^%L1FRM(A," :",":")
 F  Q:A'[": "  S A=$$RPL^%L1FRM(A,": ",":")
 ;
 I '$G(I) S I=1
 I $E(DLM)'="""" S DLM=""""_DLM_""""
 I DLM'[":" S DLM=DLM_":"
 S VL=$P($P(A,DLM,I+1),"}")
 S VL=$P(VL,"]")
 S VL=$P(VL,",")
 S VL=$$SPA^%L1FRM(VL) 
 I $E(VL)="""" S VL=$E(VL,2,$L(VL))
 I $E(VL,$L(VL))="""" S VL=$E(VL,1,$L(VL)-1)
 S VL=$$SPA^%L1FRM(VL) 
 S VL=$$FUNC^%UCASE(VL)
 Q VL
 ;
DEV(STAM) ; 
 Q "SCK"_$J 
 ;
PROTCMD(A,IND) ;
 N LAST
 I $G(IND)="" D  Q 
 .N N S N=$O(^CMD1(99999),-1)+1
 .S ^CMD1(N)=A
 ;
 N N S N=$O(^CMD1(99999),-1) I 'N S N=1
 S ^CMD1(N,IND)=A
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
