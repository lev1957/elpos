WTBPC(HZM,TBVL,CNC) ; [ 17.07.18 07:22 ] [ 16.07.18 20:25 ] [ 10.11.11 05:55 ] 
 N (JB,%ARG,%REM,HZM,TBVL,CNC)
 S FUNC="aeig"
 S MAKOR=0,SH=0
 ;
 I $G(CNC) S FUNC="iekif"
 D ^%L1TS,^W4MDPPC
 S MKR=1
 ;
 S NAME=$$SPA^%L1FRM($G(@$$^W4PL@("ESEK",1)))
 S KTOV=$$SPA^%L1FRM($G(@$$^W4PL@("ESEK",2)))
 S TEL=$G(@$$^W4PL@("ESEK",3))
 S MURSH=$G(@$$^W4PL@("ESEK",4))
 ;
 D W(NAME,"BC")
 D W(KTOV)
 D W(TEL_" : oetlh")
 D W($G(@$$^W4PRM@("10BIS","RESTID"))_" : qia oza dcrqn 'qn")
 D W(HZM_" : dcrqna dpnfd 'qn")
 ;
 S CUSTNAME=$TR($G(TBVL("OWNER")),TSS,TS0)
 S CUSTNAME=$$INVH^%L1FRM(CUSTNAME)
 ;
 S CARD=$G(TBVL("CARD"))
 S CARD="XXXX-X"_$E(CARD,$L(CARD)-2,255)
 ;
 S TOTAL=$G(TBVL("SUM"))
 S DISCREST=0
 S (DISCREST,DISCTB,TBSUM,CRSUM)=0
 S (TBCARD,CRCARD)=""
 ;
 F I=1:1 Q:'$D(TBVL(I))  D
 .I $G(TBVL(I,"DISCOWNER"))="RESTAURANT" D
 ..S DISCREST=$G(TBVL(I,"SUM"))
 .I $G(TBVL(I,"DISCOWNER"))="TENBIS" D
 ..S DISCTB=$G(TBVL(I,"SUM"))
 .I $G(TBVL(I,"DISCOWNER"))="0" D
 ..I $G(TBVL(I,"TRTYPE"))="MONEYCARD" D
 ...S TBCARD=$G(TBVL(I,"CARD"))
 ...S TBSUM=$G(TBVL(I,"SUM"))
 ..I $G(TBVL(I,"TRTYPE"))="CREDITCARD" D
 ...S CRCARD=$G(TBVL(I,"CARD"))
 ...S CRSUM=$G(TBVL(I,"SUM"))
 ;
 I $$PCTB^W4PRM=0!($$PCTB^W4PRM=2) D PC4MSD
 I $$PCTB^W4PRM=0!($$PCTB^W4PRM=1) D PC4LKH
 Q
 ;
 ;
W(TXT,PR) ;
 S GWPC=40
 N LTX S LTX=$L($$CLST^%L1FRM(TXT))
 N SM S SM=GWPC-LTX-1
 I $G(PR)["B" S SM=GWPC-(2*LTX)-1
 I $G(PR)["C" S SM=SM\2
 I SM<0 S SM=0
 S TXT=$TR(TXT,TS0,TSS)
 I $G(PR)="B" S TXT=$G(%MDP("B"))_TXT_$G(%MDP("N"))
 N ST S ST=$J("",SM)_TXT
 S @$$^W4PC@(PRINT,$O(@$$^W4PC@(PRINT,999999),-1)+1)=ST
 S LIND=$G(TBVL("RECID")) Q:'LIND
 N SH S SH=$O(@$$^W4ORD@(HZM,"TB","PC",LIND,99999),-1)+1
 S @$$^W4ORD@(HZM,"TB","PC",LIND,SH)=ST
ES1 K TXT
 Q
 ;
PC4MSD ;
 D W("qia oza "_FUNC_" xeyi`")
 D W("----- dcrqnl gtq ------")
 D W("")
 D W($J("",5)_$ZD($H,"DD.MM.YY  24:60"))
 D W("")
 D W(CUSTNAME_" :     gewld my")
 D W($G(TBVL("TRID"))_" :     dwqr 'qn")
 D W(CARD_" :    qihxk 'qn")
 D W($J(TOTAL,2,2)_" :    dwqr mekq")
 D W($J(DISCREST,2,2)_" :   dcrqn zgpd")
 D W($J(TOTAL-DISCREST,2,2)_" :   lreta mekq")
 D W("")
 D W("___________ gewl znizg")
 ;;D W($C(10,10,10,10))
 D W($C(10))
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
PC4LKH ;
 D W("qia oza "_FUNC_" xeyi`")
 D W("----- gewll gtq ------")
 D W("")
 D W($J("",5)_$ZD($H,"DD.MM.YY  24:60"))
 D W("")
 D W(CUSTNAME_" :     gewld my")
 D W(CARD_" : qia oz qihxk")
 D W($G(TBVL("TRID"))_" :     dwqr 'qn")
 D W($J(TOTAL,2,2)_" :    dwqr mekq")
 D W($J(DISCREST,2,2)_" :   dcrqn zgpd")
 D W($J(DISCTB,2,2)_" :  qia oz zgpd")
 D W($J(TBSUM,2,2)_" :  lreta "_$J(FUNC,5))
 I $G(CRSUM) D
 .D W(CRCARD_" :  i`xy` qihxk")
 .D W($J(CRSUM,2,2)_" :  lreta "_$J(FUNC,5))
 D W($C(10))
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 
 
 
