W4VWDLV ; [ 12.09.22 15:14 ] [ 10.12.20 14:35 ] [ 06.12.20 10:20 ] 
 Q
 ;
INIT ;
 D PUT^%W1PRM("NMAP",1),PUT^%W1PRM("MSD",1),PUT^%W1PRM("VWDLV",1)
 D ^W4CSS
 K @$$^W4MAIN("VIB1")
 I $G(%ARG("SLPLAN")),$G(%ARG("DAT")) D CRVIB1(%ARG("DAT")) Q
 M @$$^W4MAIN("VIB1")=@$$^W4MAIN("VIB")
 Q
 ;
GETNEXT()
 N IND,HZ,VIB1
 S VIB1=$$^W4MAIN("VIB1")
 S IND=""
GETNEXT1 S IND=$O(@VIB1@(IND))
 I IND="" Q "<PUSTO>"
 K @VIB1@(IND)
 S HZ=$E(IND,10,20)
 S HZ=$$SPA^%L1FRM(HZ) I HZ="" G GETNEXT1
 I $$^W4HZMH(HZ) G GETNEXT1
 I $$DEL^W4DEL(HZ) G GETNEXT1
 Q HZ
 ; 
DLVLST(PRM) ; 
 N (JB,%ARG,%REM,PRM) ;
 S SLPLAN=$P(PRM,";")
 S DAT=$P(PRM,";",2)
 S ST=""
 ;
 I SLPLAN,DAT D CRVIB1(DAT) Q ST
 ;
 D INIT^W4DLVORD
 ;
 S %ARG("NOSENDEDORDS")=1
 S %ARG("TIMESORT")=1
 S %ARG("ASCENDING")=1 
 S %ARG("SHORTSHOW")=1 
 S %ARG("DELETEDORDS")=0
 S %ARG("NOSENDEDORDS")=1
 S %ARG("NOPAIDORDS")=1
 S %ARG("PAIDORDS")=1
 S %ARG("SHOWTAW")=1
 ;
 S DRC=1
 ;
 S TXTMRQ=""
 S FIRSTLINE=1
 ;
 S VIB=$$^W4MAIN("VIB")
 K @VIB
 S TMP=$$^W4MAIN("TMP")
 K @TMP
 ;
 S %ARG("DISPATH")=1 
 S %ARG("MSD")=1 
 D CRVIB^W4DLVORD(1)
 ;
 S ST=""
 S N="" F  S N=$O(@VIB@(N)) Q:N=""  D
 .S HZ=$E(N,10,20)
 .S HZ=$$SPA^%L1FRM(HZ) Q:'HZ
 .S ST=ST_HZ_","
 ;
 I $E(ST,$L(ST))="," S ST=$E(ST,1,$L(ST)-1)
 I ST?.P S ST="<PUSTO>"
 Q ST
 ;
 ;
DESCR(ORD) ;
 N (JB,%ARG,ORD)
 I $G(ORD)=0 Q $$H2U^%L1FRM("eply mewin")
 ; 
 S TX=ORD
 I $$MSPYOM^W4PRM S TX=$$H2U^%L1FRM($$TX^W4MSPYOM(ORD))
 ;;S TX=TX_" "_$$NBSP^%L1FRM(5)_" "_$$TRH^W4HZMST(ORD)_" "_$$SHAA^W4HZMST(ORD)_"<BR>"
 S TX=TX_" "_$$NBSP^%L1FRM(2)_" "_$$SHAA^W4HZMST(ORD)_"<BR>"
 ;
 N KTV S KTV=$$KTV(ORD)
 S TX=TX_$$H2U^%L1FRM(KTV)
 S TX="<div "_$$^%W1ALIGN_"  dir="""_$$^%W1DIR_""">"_TX_"</div>"
 Q TX
 ;
J(TX,DL) ;
 Q $TR($J("",DL-$L(TX))," ","-")_TX
 ;
KTV(ORD) ;
 N KTV S KTV=$$KTV^W4HZMST(ORD)
 N BAIT S BAIT=$$BAIT^W4HZMST(ORD)
 N IR S IR=$$IR^W4HZMST(ORD)
 I IR=""!($TR(IR," ","")="TAKEAWAY")!($TR(IR,". ","")="TAW") Q ""
 I BAIT S KTV=BAIT_" "_KTV
 I IR'="",$TR(IR," ","")'="TAKEAWAY",$TR(IR,". ","")'="TAW" S KTV=IR_" , "_KTV
 Q KTV
 ;
BTN ; 
 D ^W4BTN("REFRESH","ShowMap()","blue","",18,10)
 W $$NBSP^%L1FRM(5)
 D ^W4BTN("BACK","Back()","red","",18,10)
 Q 
 ;
CRVIB1(DAT)   ;
 N VIB1 S VIB1=$$^W4MAIN("VIB1") K @VIB1
 N VRMHZ S VRMHZ=$$^W4MAIN("VRMHZ")
 S ST=""
 N N S N="" F  S N=$O(@VRMHZ@(N)) Q:N=""  D
 .N HZ S HZ=$G(^(N)) Q:'HZ
 .N DT S DT=$$^%L1DC(DAT,3)
 .N A S A=$G(@$$^W4GL("W4SLPLAN")@(DT,HZ)) Q:'A 
 .N N1 S N1=99999_$E(N,1,4)_$J($E(N,5,12),9)
 .S @VIB1@(N1)=HZ
 .S ST=ST_HZ_","
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
