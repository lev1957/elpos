W4SNDSTG(HZ) ; [ 06.09.26 13:35 ] [ 04.09.26 06:58 ] [ 03.09.26 16:11 ] 
 N (JB,%ARG,HZ,RES,RESP)
 ;
 S GLSNDPR=$$^W4GL("W4STGPR")
 S HZM=HZ
 D PROT("HZM",HZ)
 ;
 S RES="NOK~998~ ERROR",RESP="",TRID=""
 S SUGT=$$CODTS^W4HZMST(HZ)
 I SUGT=3 S TRID=$$TRIDCA^W4HZMST(HZ)
 ;;I SUGT=1 S TRID=$$TRIDMZ^W4HZMST(HZ)
 I TRID="" Q
 S ITRA=$$ITRA^W4HZMST(HZ)
 ;
 S TS=$$TSHL^W4HZMST(HZ)
 S DT=+$H
 S DEV=$$^W4MYDVN
 S H2=$P($H,",",2)
 S FLTO="/tmp/tmpstg"_DT_"-"_H2_"-"_DEV_"-"_HZ
 ;;S STA="000" G STA ; ***
 ;
 ;;S URL="https://gateway21.pelecard.biz/services/CompleteDebitByUid"
 ;;S TERM=5794507012 
 ;;S USER="zachibasarimAPI"
 ;;S PSW="W73xNjBa"
 F I="URL","TERM","USER","PSW" D
 .S @I=$G(@$$^W4PRM@("CLICK",I))
 ;
 N TSAG S TSAG=$J(TS,2,2)*100
 C FLTO:(DELETE)
 O FLTO:(REWIND:WRITE) U FLTO
  W "{",!
   W """terminalNumber"": """_TERM_""",",!
   W """user"": """_USER_""",",!
   W """password"": """_PSW_""",",! 
   W """Uid"": """_TRID_""",",!
   W """NewAmount"": "_TSAG_",",!
   W """NewParamX"": """",",!
   W """debitTrxId"": """",",!
   W """NewTerminalNumber"": """" ",!
  W "}",! 
 C FLTO
 ;
 D PROT("FL",FLTO)
 ;
 S Timeout=45
 S Type="application/json"
 S Token=""
 ;
 S RES=$$^W1CURL(URL,FLTO,.RESP,Timeout,Type,Token)
 ;
 D PROT("RES",RES)
 D PROT("RESP",.RESP)
 ;
 N STA S STA=$$GET($G(RESP),"StatusCode")
STA I STA="0"!(STA="000") D
 .S @$$^W4ORD@(HZ,"STAGE")=3 
 .S RES="OK"
 ;
 N STA S STA=$$GET($G(RESP),"StatusCode")
 I STA D
 .N ERMSG
 .S ERMSG=$$GET($G(RESP),"ErrorMessage")
 .S ^AA("W4SNDSTG","ERMSG0")=ERMSG
 .D
 ..I '$$HB(ERMSG) S ERMSG=$$FUNC^%UCASE(ERMSG) Q
 ..S ERMSG=$$INVH^%L1FRM($$U2D^%L1CNV(ERMSG))
 .S RES="NOK~"_STA_"~"_ERMSG
 Q
 ;
 ;
GET(TX,KEY) ;
 N VL S VL=""
 I TX[KEY D
 .S VL=$P(TX,KEY,2)
 .S VL=$P(VL,",")
 .S VL=$P(VL,"]")
 .S VL=$P(VL,"}")
 .I VL[":" S VL=$P(VL,":",2)
 .I VL["""" S VL=$P(VL,"""",2)
 Q VL
 ;
HB(TX) ; 
 N OK S OK=0
 N J F J=1:1:$L(TX) I $A(TX,J)>127 S OK=1
 Q OK
 ;
 ; 
PROT(IND,VL) ; 
 D PROT^W4ZICSND(IND,VL) 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
