W4TVGET ; [ 05.02.26 03:06 ] [ 25.01.26 12:08 ] [ 21.01.26 10:20 ] 
 N (JB,%ARG,%REM)
 D KILL^%W1PRM("MZSM")
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S H1=+$H,H2=$P($H,",",2)
 M @$$GLGET@(H1,H2,"ARG")=%ARG
 S DZ=$$^W4DZ
 ;
 I $G(%ARG("payment_type"))="coc" D MZSM Q
 ;
 S PSLTEL=$$SPA^%L1FRM($$GET("courier_phone"))
 S HZM=+$$SPA^%L1FRM($P($$GET("source_order_id"),"-",2))
 S STAT=$$SPA^%L1FRM($$GET("status"))
 S WOLTID=$$SPA^%L1FRM($$GET("wolt_order_id"))
 S STOPS=$$SPA^%L1FRM($$GET("stops"))
 ;
 I +STOPS=3,HZM,$D(@$$^W4ORD@(HZM))=11 D
 .S @$$^W4ORD@(HZM,"SINGLE")=1
 ;
 I $L(WOLTID),$$FUNC^%UCASE(STAT)="CANCELED" D  Q
 .N HZ S HZ=$$FINDWOLT(WOLTID)
 .S @$$^W4GL("W4DELWOLT")@(WOLTID)=HZ_"\"_$ZD($H,"DD.MM.YY 24:60") Q:'HZ
 .N RES S RES=$$^W4HZBIT(HZ)
 .S @$$^W4GL("W4DELWOLT")@(WOLTID,"RES")=RES
 ;
 I STAT=3 D  Q; -- HADPES LE MESHALEAH
 .D HZMMSL^W4HZMIT
 ;
 S (TAKED,SUPPLIED)=""
 S TIME=$H
 S PRUPD=0
 ;
 ;;I STAT=6!(STAT=11) S TAKED=TIME
 I STAT=11 S TAKED=TIME
 I STAT=11,$G(@$$^W4ORD@(HZM,"SUPPLIED")) S @$$^W4ORD@(HZM,"TRCUPD")=$H
 ;
 S PRUPD=$G(@$$^W4ORD@(HZM,"TRCUPD"))
 ;
 I STAT=7 S SUPPLIED=TIME
 S PSL=$$FINDPSL(PSLTEL)
 ;
 I 'PSL S PSL=PSLTEL
 S @$$GLGET@(H1,H2,"PSL")=PSL
 ;
 I PSL,STAT>0 D
 .I '$$PSL^W4HZMST(HZM) D SGPSL^W4DLVORD(HZM,PSL)
 .I $$PSL^W4HZMST(HZM) S $P(@$$^W4ORD@(HZM,"TM"),"\")=PSL
 .I TAKED>0 D
 ..I $G(@$$^W4ORD@(HZM,"TAKED")),'PRUPD Q
 ..S @$$^W4ORD@(HZM,"TAKED")=TAKED
 .
 I PSL,SUPPLIED D
 .I PSL'=$$PSL^W4HZMST(HZM) S $P(@$$^W4ORD@(HZM,"TM"),"\")=PSL
 .I $G(@$$^W4ORD@(HZM,"SUPPLIED")),'PRUPD Q
 .S @$$^W4ORD@(HZM,"SUPPLIED")=SUPPLIED
 .I $$TRICKER^W4PRM(HZM) D ^W4TRICKR(JB,HZM_"<>"_$G(PSL),"DLV")
 ;
 Q
 ;
 ;
GET(PRM) ;
 Q $G(%ARG(PRM))
 ;
FINDPSL(PSLTEL) ; 
 I $E(PSLTEL,1,3)=972 S PSLTEL="0"_$E(PSLTEL,4,255)
 I $E(PSLTEL,1,4)="+972" S PSLTEL="0"_$E(PSLTEL,5,255)
 N PSL,TEL S PSL=""
 S PSLTEL=$TR(PSLTEL," -","")
 N N S N="" F  S N=$O(@$$^W4GL("P1SL")@(N)) Q:N=""  D  Q:PSL
 .S TEL=$P($G(^(N,1)),"\",2) Q:TEL=""
 .I $TR(TEL," -","")=PSLTEL S PSL=N
 Q PSL 
 ;
FINDWOLT(WOLTID) ; 
 I $G(WOLTID)="" Q 0
 I WOLTID["^" S WOLTID=$P(WOLTID,"^",2)
 N DZ,OK S DZ=$$^W4DZ S OK=0
 N HZ S HZ="" F  S HZ=$O(@$$^W4REF@(DZ,HZ)) Q:HZ=""  D  Q:OK 
 .N HZWOLTID S HZWOLTID=$P($G(@$$^W4ORD@(HZ,"HZMLAK")),"^",2) Q:'HZWOLTID
 .S HZWOLTID=$$SPA^%L1FRM(HZWOLTID)
 .S WOLTID=$$SPA^%L1FRM(WOLTID)
 .I $$FUNC^%UCASE(HZWOLTID)=$$FUNC^%UCASE(WOLTID) S OK=HZ,@$$GLGET@(H1,H2,"HZ")=HZ 
 Q OK
 ;
GLGET() ; 
 I $G(MZSM) Q $$^W4GL("W4MZSM")
 Q $$^W4GL("W4TVGET")
 ;
 ; 
MZSM ;
 N MZSM S MZSM=1
 N OK S OK=1
 M @$$GLGET@(H1,H2,"ARG")=%ARG
 S HZM=$G(%ARG("order_id")) Q:'HZM
 N MLZ S MLZ=""
 I HZM["~" S JB=$P(HZM,"~",2),DV=$P(HZM,"~",3),MLZ=$P(HZM,"~",4),ODEF=$P(HZM,"~",5),TIP=$P(HZM,"~",6),NOM=$P(HZM,"~",7),HZM=$P(HZM,"~")
 S %ARG("JBMZSM")=JB
 M @$$GLGET@(H1,H2,"ARG")=%ARG
 S VL=$G(%ARG("amount"))*.01
 I 'VL S OK=2 G ENDMZSM 
 ;
 S REQ=$G(%ARG("request"))
 I REQ="withdraw" S VL=-VL
 ;
 S @$$GLGET@(H1,H2,"HZM")=HZM
 S @$$GLGET@(H1,H2,"VL")=VL
 S @$$GLGET@(H1,H2,"REQ")=REQ
 ;
 I REQ="payment" D
 .I HZM=1,$E(MLZ)=";" D  Q  ; -- HAFKADAT MEZUMAN SHEL SHALIAH
 ..N PSL,DT S PSL=$P(MLZ,";",2),DT=$P(MLZ,";",3) I 'PSL!'DT Q
 ..N VL0 S VL0=+$G(@$$^W4GL("W4MZSMHF")@(DT,PSL))
 ..S @$$^W4GL("W4MZSMHF")@(DT,PSL)=(VL+VL0)_"\"_$ZD($H,"24:60")
 ..S $P(@$$^W4GL("W4SLHFK")@(DT,PSL),"\")=$P($G(@$$^W4GL("W4SLHFK")@(DT,PSL)),"\")+VL
 ..S $P(@$$^W4GL("W4SLHFK")@(DT,PSL),"\",3)=$ZD($H,"24:60")
 .
 .D MZM1^W4PAYKB(HZM,VL)
 .D PAYCASH^W4PAYKB(VL)
 .S ^AAA("W4TVGET",HZM)="PCAFT"
 .D PCAFT^W4T1(HZM)
 .S @$$GLGET@(H1,H2,"RES")=1
 ;
 I REQ="withdraw" D
 .N IND S IND=$O(@$$^W4ORD@(HZM,"CB","MZ",9999),-1)+1
 .N ST S ST=$J(VL+ODEF+TIP,2,2)_"*"_$H_"*"_MLZ_"*"_DV_"*"_ODEF_"*"_TIP
 .S @$$^W4ORD@(HZM,"CB","MZ",IND)=ST
 .I $G(NOM) D SOFMZDEL^W4PAYKB(HZM,"MZ",NOM)
 .S @$$GLGET@(H1,H2,"RES")=1
 ;
ENDMZSM ;
 D PUT^%W1PRM("MZSM",OK)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
