W4SMSSND ; [ 20.07.20 17:02 ] [ 09.08.16 20:10 ] [ 05.08.16 20:15 ] 
 ;
MMSMS(HZM,TEL) ;
 N (JB,%ARG,%REM,HZM,TEL)
 I $G(TEL)="" Q
 N I D TMP
 K @TMP
 ;
 N SH S SH=0
 ;
 S NMB=$$NMB^W4HZMST(HZM)
 D STSMS($$CNISA^W4HZMST(HZM)_" k "_$$KOMA^W4HZMST(HZM)_" w "_$$DIRA^W4HZMST(HZM)_" c "_$$BAIT^W4HZMST(HZM)_" "_$$KTV^W4HZMST(HZM))
 ;
 N IR S IR=$$IR^W4HZMST(HZM)
 I IR?.P S IR=$$IR^W4L(NMB)
 D STSMS(IR)
 ;
 N MAZMIN S MAZMIN=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\",5)
 I MAZMIN?.P S MAZMIN=$P($G(@$$^W4ORD@(HZM)),"\",2)
 D STSMS(MAZMIN_" "_NMB_" 'wl")
 ;
 S VT="",CODTS=$$CODTS^W4HZMST(HZM)
 I CODTS S VT=$G(@$$^W4GL("P1CODTS")@(CODTS))
 ;
 I $D(@$$^W4ORD@(HZM,"CB")) D
 .I $$MZM^W4HZMST(HZM) D STSMS($$MZM^W4HZMST(HZM)_" onefn")
 .I $$CHK^W4HZMST(HZM) D STSMS($$CHK^W4HZMST(HZM)_" wiy")
 .I $$CA^W4HZMST(HZM) D STSMS($$CA^W4HZMST(HZM)_" `""k")
 .I $$ASR^W4HZMST(HZM) D STSMS($$ASR^W4HZMST(HZM)_" dtwd")
 ;
 I '$D(@$$^W4ORD@(HZM,"CB")) D
 .I VT="" S VT="melyzl"
 .D STSMS($$TSHL^W4HZMST(HZM)_" "_VT)
 ;
 N HD S HD=$$^%L1DC($H,1)_"  "_$$T^%L1TIME($P($H,",",2))
 N SL,SL1 S SL1=""
 S SL=$$PSL^W4HZMST(HZM)
 S (MSD,MSD1)="" ; ???
 I $G(SL) S SL1=$$NM^W4SL(SL)
 S HD=HD_"||"_SL1_"|"_TEL_"|"
 S HD=HD_MSD1_"|"_MSD_"|"_HZM_"|"
 ;
 N MSG,MSG2LOG S MSG="",MSG2LOG=""
 ;
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 .S A=$G(^(N)) Q:$TR(A," ","")=""
 .S MSG=MSG_$$H2U^%L1FRM(A)_" "
 .S MSG2LOG=MSG2LOG_A_"|"
 ;
 S MSG=$$SPA^%L1FRM(MSG)
 S MSG=$$SP1^%L1FRM(MSG)
 S HD=HD_MSG2LOG
 ;;U 0 W MSG
 D SMSCALL(TEL,MSG)
 ;
 N GL D GL^W4SMSCON
 N A,N,RES S RES=-1
 N TAGRES S TAGRES="SendMessagesV2Result"
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
  .S A=$G(^(N))
  .I $$TAG(A,TAGRES) S RES=$$GET(A,TAGRES) Q
 S IND=$O(@$$^W4GL("W4SMS")@(99999999),-1)+1
 S @$$^W4GL("W4SMS")@(IND,"SND")=HD
 S @$$^W4GL("W4SMS")@(IND,"RCV")=RES
 ;
 K @TMP
 ;
ESMS Q RES
 ;
TMP S TMP=$$^W4MAIN("TMPSMS")
 Q
 ;
STSMS(ST) ;
 S SH=SH+1
 S @TMP@(SH)=ST
 Q
 ;
SMSCALL(CLPHONE,MSG);
 S USERNAME=$G(@$$^W4PRM@("SMS","USERNAME"))
 S PASSWD=$G(@$$^W4PRM@("SMS","PASSWORD"))
 S FRPHONE=$G(@$$^W4PRM@("SMS","FRPHONE"))
 D HEADER
 W "   <SendMessagesV2 xmlns=""http://www.smscenter.co.il/"">",!
 W "       <UserName>"_USERNAME_"</UserName>",!
 W "       <Password>"_PASSWD_"</Password>",!
 W "       <SenderName>"_FRPHONE_"</SenderName>",!
 W "       <SendToPhoneNumbers>"_CLPHONE_"</SendToPhoneNumbers>",!
 W "       <Message>"_MSG_"</Message>",!
 W "       <CCToEmail>"_""_"</CCToEmail>",!
 W "       <SMSOperation>Push</SMSOperation>",!
 ;;W "       <DeliveryReportURL>"_""_"</DeliveryReportURL>",!
 ;;W "       <DeliveryReportMask>All</DeliveryReportMask>",!
 W "       <DeliveryDelayInMinutes>0</DeliveryDelayInMinutes>",!
 W "       <ExpirationDelayInMinutes>5</ExpirationDelayInMinutes>",!
 W "       <MessageOption>Regular</MessageOption>",!
 W "       <Price>0</Price>",!
 W "   </SendMessagesV2>",!
 D FOOTER
 D ^W4SMSCON("SendMessagesV2",FL)
 Q
 ;
HEADER ;
 S FL=$$FLIN
 C FL:DELETE
 O FL:(WRITE:NEWVERSION:REWIND)
 U FL
 W "<?xml version=""1.0"" encoding=""utf-8""?>",!
 W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"""
 W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"""
 W " xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">",!
 W " <soap:Body>",!
 Q
 ;
FOOTER ;
 W " </soap:Body>",!
 W "</soap:Envelope>",!
 C FL
 Q
 ;
 ;
GET(A,TAG) ;
 N VL
 S VL=$P(A,"<"_TAG_">",2)
 S VL=$P(VL,"</"_TAG_">")
 Q VL
 ;
TAG(A,TAGNAME) ;
 I A[("<"_TAGNAME_">") Q 1
 Q 0
FLIN()
 Q "/tmp/smsmsg"_$J
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
