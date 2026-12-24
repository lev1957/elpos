WSCPFUNC ; [ 18.12.18 15:47 ] [ 17.12.18 08:19 ] [ 16.12.18 12:33 ] 
 ;
SENDSURV(HZM,JB)
 N (JB,%ARG,HZM)
 ;
 D HEADER ; --> FLIN
 ;
 S STRIN="json="_$$GETACNT()
 S STRIN=STRIN_","_$$GETDATA(HZM,JB)
 S STRIN=STRIN_"}"
 ;
 D FOOTER(STRIN,FLIN)
 D ^WSCPCON(FLIN)
 Q
 ;
 ;
GETACNT()
 S STRIN="{""Account"":"
 S STRIN=STRIN_"{""Email"":""admin@damka.co.il"""
 S STRIN=STRIN_",""Password"":""dmkaskpr18""}"
 Q STRIN
 ;                 
 ;
GETDATA(HZM,JB) 
 N (JB,%ARG,HZM)
 ;
 S STRIN="""Data"":{"
 S STRIN=STRIN_"""PhoneNumber"":"""_$$PELE(HZM)_""""
 S STRIN=STRIN_",""Fullname"":"""_$$HB($$NAME(HZM))_""""
 S STRIN=STRIN_",""OrderAmount"":"""_$J($$TSHL^W4HZMST(HZM),2,2)_""""
 S STRIN=STRIN_",""OrganizationID"":"""_$G(@$$^W4PL@("ESEK",4))_""""  ;; het pay
 S STRIN=STRIN_",""BranchID"":"""_$E($G(@$$^W4PRM@("ASH","MASOF")),1,7)_""""   ;; mispar masof shva 
 S STRIN=STRIN_",""QuestionnaireType"":"""_$S($$HZM^W4MSD(HZM):"OS",$$TAKEAWAY^W4HZMST(HZM):"TA",1:"Del")_""""   ;; TA=TAKEAWAY Del=delivery OS= misada
 S STRIN=STRIN_",""ClientAddress"":"""_$$HB($$KTVM^W4HZMST(HZM))_""""
 S STRIN=STRIN_",""OrderContents"":"""_$$HZMITEMS(HZM)_""""   ;;pritim
 S STRIN=STRIN_",""ClientType"":"""""    ;; MOADON LAKUXOT VALUECARD / COMO 
 S STRIN=STRIN_"}"
 Q STRIN
 ;
 ;
HEADER ; --> FLIN,BID,FS : O FLIN U FLIN
 S FLIN=$$FLIN^WSCPRM
 C FLIN:DELETE
 O FLIN:(WRITE:NEWVERSION:REWIND)
 U FLIN
 Q
 ;
 ;
FOOTER(STRIN,FLIN) ;
 W STRIN,!
 C FLIN
 ;;U 0 W STRIN,! H 4
 Q
 ;
 ;
HZMITEMS(HZM)
 N (JB,%ARG,HZM)
 N SUM S SUM=0,HZMITEMS=""
 ;
 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .N A S A=$G(^(I))
 .S CD=$P(A,"\")
 .I CD'?1N.N S CD=0
 .S HZMITEMS=HZMITEMS_$$HB($$ITEMNAME(A))_","
 ;
 Q HZMITEMS
 ;
 ;
ITEMNAME(A)
 N NM S NM=$P(A,"\",3)
 ;;S NM=$$RPL^%L1FRM(NM,"'","'\")
 ;;S NM=$$RPL^%L1FRM(NM,"""","""\")
 Q NM
 ;
HB(TX) ;
 ;;Q $$^%L1CNV($$INVH^%L1FRM(TX))
 Q $$^%L1CNV(TX)
 ;
 ;
NAME(HZM) ;
 N LK,NAME S NAME=""
 I $$HZM^W4MSD(HZM) D  Q NAME
 .S LK=$$LKHN^W4HZMST(HZM) Q:$L(LK)<4
 .S LK=$TR(LK,"-","")
 .S NAME=$$LKH^W4L(LK)
 ;
 Q $$NAME^W4HZMST(HZM)
 ;
 ;
PELE(HZM) ;
 N LK,PELE S PELE=""
 I $$HZM^W4MSD(HZM) D  Q PELE
 .S LK=$$LKHN^W4HZMST(HZM) Q:$L(LK)<4
 .S PELE=$$PELELK(LK)
 ;
 S LK=$$NMB^W4HZMST(HZM)
 Q $$PELELK(LK)
 ;
 ;
PELELK(LK) ;
 N PELE S PELE=""
 S PELE=$$PELE^W4L(LK)
 I $L(PELE)<10,$E($$TEL^W4L(LK),1,2)="05" S PELE=$$TEL^W4L(LK) 
 I $L(PELE)<10,$L(LK)'<10 S PELE=LK
 S PELE=$TR(PELE,"-","")
 Q PELE
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
