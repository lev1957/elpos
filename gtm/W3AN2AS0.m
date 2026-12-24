W3AN2ASK ; [ 05.06.14 18:55 ] [ 05.12.12 15:42 ] [ 02.12.12 11:15 ]
 N (JB,%ARG,%REM)
 ;;D PUT^%W3DEB("W3AN2ASK","ARG=[%ARG")
 I '$G(%ARG("MSD")) D ERR("NOTREST") Q
 S MSD=%ARG("MSD")
 S SNIF=""
 ;
 I $G(%ARG("PSW"))="" D ERR("NOTPASSWORD") Q
 S PSW=%ARG("PSW")
 ;
 ;--------- MSD[":" --> SET MISSADOT ( TO EXAMPLE 4: - SO )
 ;
 I $$MSDR(MSD),PSW'=$$PSW^W3MSDR(+MSD) D ERR("PASSWORDISWRONG") Q
 I $$MSDR(MSD) G BG ; ---- ( DVOETOCHIE - SET MSD )
 ;
 I MSD[";" S SNIF=$P(MSD,";",2),MSD=$P(MSD,";") ;; TOCHKA S ZAP
 ;
 ;
 S UCI=$G(^[$$^W3MAIN]UCI(+MSD))
 I UCI="" D ERR("UCINOTFOUND") Q
 ;
 I $G(^[UCI]W3PRM("PSW"))="" D ERR("PASSWORDNOTDEFINED") Q
 ;
 I PSW'=^[UCI]W3PRM("PSW") D ERR("PASSWORDISWRONG") Q
 ;
BG S FLAG=0
 ;
 D GETMSTR(MSD) ; --> MSTR --> MASSIV ULIC (SF)
 ;
 U 0:(NOECHO:NOWRAP)
 ;
 ;;I MSD=1 S SNIF=2
 ;
 W "<OrdersList>",!
 ;
 S DT0=$H-1
 S DT=DT0 F  S DT=$O(^[$$^W3MAIN]W3LINKD(DT)) Q:DT=""  D
 .S HZ="" F  S HZ=$O(^[$$^W3MAIN]W3LINKD(DT,HZ)) Q:HZ=""  D
 ..S MSDORD=$G(^(HZ)) I $$THISMSD(MSDORD,MSD) D
 ...I $$NOAUTOSEND^W3PRM(HZ),'$D(@$$^W3ORD(HZ)@(HZ,"S")) Q
 ...Q:$P($G(@$$^W3ORD(HZ)@(HZ,"S")),";",2)>1
 ...;;Q:$D(@$$^W3ORD(HZ)@(HZ,"DEMO"))
 ...Q:$D(@$$^W3ORD(HZ)@(HZ,"F"))&'$D(@$$^W3ORD(HZ)@(HZ,"HZRSD")) ;-- BYL FAX
 ...
 ...I SNIF=$G(@$$^W3ORD(HZ)@(HZ,"SNIF")) G MET
 ...I $$CITY^W3HZMST(HZ)["TAKEAWAY",+MSD=1 G MET
 ...I $$CITY^W3HZMST(HZ)["TAKEAWAY",SNIF'=$$STREET^W3HZMST(HZ) Q
 ...I $$CITY^W3HZMST(HZ)["TAKEAWAY",SNIF=$$STREET^W3HZMST(HZ) G MET
 ...
 ...N OKHRZ,A,CD,CDN ;----------- DLYA SF VYBOR KUDA POS-T'
 ...S OKHRZ=0
 ...I (MSD=1) D BDKSTR(HZ,MSD) I SNIF=1,$P($G(@$$^W3ORD(HZ)@(HZ)),"~",31)'="aia` lz" Q
 ...I (MSD=1),SNIF=1,$P($G(@$$^W3ORD(HZ)@(HZ)),"~",31)="aia` lz",OKHRZ Q
 ...I (MSD=1),SNIF=2,$P($G(@$$^W3ORD(HZ)@(HZ)),"~",31)="aia` lz",'OKHRZ Q
 ...I (MSD=1),SNIF'=1,SNIF'=2 Q
 ...
MET ...S @$$^W3ORD(HZ)@(HZ,"S")=$$T^%L1TIME($H)_";1"
 ...S $P(@$$^W3ORD(HZ)@(HZ),"~",35)=$$T^%L1TIME($H)
 ...S $P(@$$^W3ORD(HZ)@(HZ),"~",36)=$H
 ...S @$$^W3ORD(HZ)@(HZ,"CS")=$$CSS(HZ)
 ...
 ...W "<Order>",!
 ...W "<OrderNumber>"_HZ_"</OrderNumber>",!
 ...W "<OrderHeader>"_$G(@$$^W3ORD(HZ)@(HZ))_"</OrderHeader>",!
 ...
 ...W "<OrderContent>",!
 ...S N="" F  S N=$O(@$$^W3ORD(HZ)@(HZ,N)) Q:N=""  D
 ....W N_"||"_$G(^(N)),!
 ....S N1="" F  S N1=$O(@$$^W3ORD(HZ)@(HZ,N,N1)) Q:N1=""  D
 .....S A=$G(^(N1))
 .....S CD=$P(A,"~",2)
 .....I CD,$G(^[UCI]W3TRIT(HZ,CD)) D
 ......S CDN=$G(^(CD)) S $P(A,"~",2)=CDN
 .....W N_"|"_N1_"|"_A,!
 ...W "</OrderContent>",!
 ...W "</Order>",!
 ...
 ...S FLAG=1
 ;
 I 'FLAG D ERR("NOTORD") G ORDEND
 D ERR("OK")
ORDEND W "</OrdersList>",!
 ;
HZ2MSD ;
 W "<Rest2RestOrders>",!
 ;
 S MSDTO="" F  S MSDTO=$O(^[$$^W3MAIN]HZ2MSDA(MSD,MSDTO)) Q:MSDTO=""  D
 .S HZM="" F  S HZM=$O(^[$$^W3MAIN]HZ2MSDA(MSD,MSDTO,HZM)) Q:HZM=""  D
 ..N A S A=$G(^(HZM)) I $$^%L1DC($P(A,"\",5),3)<($H-1) K ^[$$^W3MAIN]HZ2MSDA(MSD,MSDTO,HZM) Q
 ..I $D(^[$$^W3MAIN]HZ2MSDA(MSD,MSDTO,HZM,"SENDED")) Q
 ..W "<SendedOrder>"_HZM_"</SendedOrder>",!
 ..S ^[$$^W3MAIN]HZ2MSDA(MSD,MSDTO,HZM,"SENDED")=$H
 ;
 W "</Rest2RestOrders>",!
 ;
 W "<Rest2MMOrders>",!
 ;
 N DT,TO,HZM,FROMMSD
 S DT=$H-2
 N GL2MM S GL2MM="^[$$^W3MAIN]HZ2MMA"
 F  S DT=$O(@GL2MM@(DT)) Q:DT=""  D
 .S FROMMSD="" F  S FROMMSD=$O(@GL2MM@(DT,FROMMSD)) Q:FROMMSD=""  D
 ..S TO="" F  S TO=$O(@GL2MM@(DT,FROMMSD,TO)) Q:TO=""  D
 ...I '$$THISMSD(TO,MSD) Q
 ...S HZM="" F  S HZM=$O(@GL2MM@(DT,FROMMSD,TO,HZM)) Q:HZM=""  D
 ....I $D(@GL2MM@(DT,FROMMSD,TO,HZM,"SENDED")) Q
 ....W "<SendedOrder>"_HZM_"</SendedOrder>",!
 ....S @GL2MM@(DT,FROMMSD,TO,HZM,"SENDED")=$H
 ;
 W "</Rest2MMOrders>",!
 Q
 ;
 ;
ERR(MSG) W "<Error>"_MSG_"</Error>",!
 Q
 ;
CSS(HZW) Q $$CSS^W3RCVORD(HZW)
 ;
BDKSTR(HZ,MSD) ;
 S OKHRZ=1 Q
 ;
 S OKHRZ=0
 S MSD=+$G(MSD) Q:'MSD
 I '$D(GLORD) S GLORD=$$^W3ORD
 N STR S STR=$$STREET^W3HZMST(HZ,GLORD)
 I STR["micizr z" S OKHRZ=1 Q
 N JB S JB=HZ
 I '$D(MSTR) D GETMSTR(MSD)
 N INVSTR S INVSTR=$$INVH^%L1FRM($$STREET^W3HZMST(HZ,GLORD)) Q:INVSTR=""
 ;
 I $D(MSTR(INVSTR)) S OKHRZ=1
 S ^[$$^W3MAIN]W3AN2ASK(HZ)=OKHRZ_";"_INVSTR
 Q
 ;
THISMSD(MSDORD,MSD) ;
 I MSDORD=MSD&(MSD?1N.N) Q 1
 I $$MSDR(MSD),$D(^[$$^W3MAIN]W3MSDR(+MSD,MSDORD)) Q 1
 Q 0
 ;
GETMSTR(MSD) ;
 S MSD=+$G(MSD) Q:'MSD
 N UCI S UCI=$$TV^%W1UCI(MSD)
 S N="" F  S N=$O(^[UCI]W3AZS("IS","zl `aia",N)) Q:N=""  I $G(^(N))="70-20" D
 .N STR S STR=$$SPA^%L1FRM($P(N,":")) Q:STR=""
 .S MSTR(STR)=""
 Q
 ;
MSDR(MSD) ;
 I MSD?1N.N1":" Q 1
 I MSD?1N.N1"R" Q 1
 Q 0
