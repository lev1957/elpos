W4HB2LK(HZM) ; [ 28.05.25 12:35 ] [ 27.05.25 20:16 ] [ 03.03.25 04:42 ] 
 N (JB,%ARG,%REM,HZM)
 ; ----------------- HADPASAT HESBONIT HELKIT
 S ORIG=+$P(HZM,";",2)
 S HZM=$P(HZM,";") Q:$G(HZM)=""
 I '$$^W4HZFULL(HZM) Q
 I $$^W4ISORD(HZM),'$$^W4CLOSE(HZM),'$$MSL^W4MSL(HZM)!$$DLV^W4CLOSE(HZM) D SETCLOSE^W4HZMST(HZM)
 D ^W4MDPPC,^%L1TS Q:$G(PRINT)=""  N SM S SM=0
 ;;S ^AA("W4HB2LK",HZM,$H)=1
 ;
 D
 .N VT,IND
 .S VT="" F  S VT=$O(@$$^W4ORD@(HZM,"CB",VT)) Q:VT=""  D
 ..Q:VT="ASR"
 ..S IND="" F  S IND=$O(@$$^W4ORD@(HZM,"CB",VT,IND)) Q:IND=""  D
 ...I $D(@$$^W4ORD@(HZM,"TOCUSNAME",VT,IND)) Q
 ...D SETTOCUSNAME^W4HZMST(HZM,VT,IND,IND_"-"_VT)
 ;
 I '$D(@$$^W4ORD@(HZM,"TOCUSNAME")) Q
 ;
 K TOCUST
 S VTS="" F  S VTS=$O(@$$^W4ORD@(HZM,"TOCUSNAME",VTS)) Q:VTS=""  D
 .S NOM="" F  S NOM=$O(@$$^W4ORD@(HZM,"TOCUSNAME",VTS,NOM)) Q:NOM=""  D
 ..S NM=$P($G(^(NOM)),"\") Q:NM&'$$HB2LK^W4PRM  Q:NM?.P  ;;S:NM="" NM=" " ; -- Q - 31/03/18
 ..S SUM=$$SUMIND^W4HZMST(HZM,VTS,NOM)
 ..S TIPI=$$TIPIND^W4HZMST(HZM,VTS,NOM)
 ..
 ..I $D(@$$^W4ORD@(HZM,"TOCUSNAME",VTS,NOM,"MKR")) D  Q
 ...S TOCUST(0,NM)=$G(TOCUST(0,NM))+SUM
 ...S TOCUST(0,NM,"VN")=$G(TOCUST(0,NM,"VN"))_VTS_":"_NOM_";"
 ...S TOCUST(0,NM,"TIP")=$G(TOCUST(0,NM,"TIP"))+TIPI
 ...K @$$^W4ORD@(HZM,"TOCUSNAME",VTS,NOM,"MKR")
 ..;
 ..S NP=$G(@$$^W4ORD@(HZM,"TOCUSNAME",VTS,NOM,"NP")) Q:'NP
 ..S TOCUST(+NP)=$P(NP,"\",2)
 ..S TOCUST(+NP,NM)=$G(TOCUST(+NP,NM))+SUM
 ..S TOCUST(+NP,NM,"TIP")=$G(TOCUST(+NP,NM,"TIP"))+TIPI
 ;
 S NM="" F  S NM=$O(TOCUST(0,NM)) Q:NM=""  D
 .I $G(TOCUST(0,NM))>0 D
 ..N NP S NP=$G(@$$^W4ORD@(HZM,"TOCUSNAME"))+1
 ..S VN=$G(TOCUST(0,NM,"VN")) Q:VN=""
 ..;
 ..F J=1:1:$L(VN,";")-1 D
 ...S ZN=$P(VN,";",J)
 ...S VTS=$P(ZN,":")
 ...S NOM=$P(ZN,":",2)
 ...S @$$^W4ORD@(HZM,"TOCUSNAME",VTS,NOM,"NP")=NP_"\"_$H
 ..S TOCUST(0,NM,"NP")=NP
 ..S @$$^W4ORD@(HZM,"TOCUSNAME")=NP
 ;
 S II=0,NHB=""
 F  S NHB=$O(TOCUST(NHB)) Q:NHB=""  D
 .S MAKOR=(NHB=0)
 .I 'MAKOR,'$$^W4CLOSE(HZM) Q
 .I 'MAKOR,$G(ORIG) Q
 .S NM="" F  S NM=$O(TOCUST(NHB,NM)) Q:NM=""  I $G(TOCUST(NHB,NM))>0,NM'=" " D
 ..D KOT
 ..S TXT=$$CENTR^%L1FRM($G(@$$^W4ORD@(HZM,"ETHB"))_" zipeayg levit",GWPC) D S1
 ..S TXT="" D S1
 ..S TXT=$J("",30)_"ceakl" D S1
 ..N NM1 S NM1=NM
 ..I NM S NM1=" "
 ..S TXT=%MDP("B")_$$CENTRB^%L1FRM(NM1,GWPC)_" "_%MDP("N") D S1
 ..S TXT="" D S1
 ..S TMM=$G(TOCUST(NHB)) I 'TMM S TMM=$H
 ..S TXT=$ZD($P(TMM,","),"DD/MM/YY")_"  "_$$T^%L1TIME($P(TMM,",",2))_" : xewn zwtd zrye jix`z " D S1
 ..I 'MAKOR S TXT=$ZD($P($H,","),"DD/MM/YY")_"  "_$$T^%L1TIME($P($H,",",2))_" : dqtcd zrye jix`z " D S1
 ..S TXT="" D S1
 ..S NHB1=NHB I 'NHB S NHB1=TOCUST(NHB,NM,"NP")
 ..S TXT=%MDP("B")_$$CENTRB^%L1FRM($S(MAKOR:"xewn",1:"wzrd")_"  zipeayg",GWPC)_%MDP("N") D S1
 ..;;S TXT=%MDP("B")_$$CENTRB^%L1FRM($J(+$G(@$$^W4ORD@(HZM,"ETHB5")),5)_"-"_NHB1_" 'qn",GWPC)_%MDP("N"),TXT("R")="" D S1
 ..S TXT=%MDP("B")_$$CENTRB^%L1FRM(HZM_"-"_NHB1_" 'qn",GWPC)_%MDP("N"),TXT("R")="" D S1
 ..;;S TXT=%MDP("B")_$S(MAKOR:"xewn",1:"wzrd")_%MDP("N") D S1
 ..
 ..S TXT=$C(10)_$J("",12)_HZM_" : dpnfd xear "_$C(10) D S1
 ..
 ..N SUM S SUM=TOCUST(NHB,NM)
 ..N TIPI S TIPI=$G(TOCUST(NHB,NM,"TIP"))
 ..D PCSUM(HZM,SUM,TIPI)
 ..D CUT
 ;
 S VT=""
 S IHB5=$O(@$$^W4ORD@(HZM,"ETHB5",99),-1)
 I IHB5 D
 .S HB5=$G(@$$^W4ORD@(HZM,"ETHB5",IHB5))
 .S HB5=$$SPA^%L1FRM(HB5)
 .S VT=$P(HB5,",",2)
 .I $$PTCA^W4HZTM(HZM)!(VT=1),'$$MZSM^W4PRM,$$HZM^W4MSD(HZM)!$$TAKEAWAY^W4HZMST(HZM),'$$MZMK^W4KIOSKO(HZM) D S2($G(%MDP("P"))) D ^W4PTHDLY
 Q
 ;
CUT ;
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
S1 S %MDP("N")=$G(%MDP("N"))
 S %MDP("B")=$G(%MDP("B"))
 S %MDP("R")=$G(%MDP("R"))
 S %MDP("RL")=$G(%MDP("RL"))
 I $$L^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),%MDP("N"))>40 S TXT=$$RPL^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),"")
 S TXT=%MDP("N")_TXT ;;$$CLST^%L1FRM(TXT,%MDP("B"),%MDP("N"))
S11 N PCN S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 S @$$^W4PC@(PRINT,PCN)=$J("",SM)_$TR(TXT,TS0,TSS)
 K TXT Q
 ;
S2(TXT) N PCN S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 S @$$^W4PC@(PRINT,PCN)=TXT
 Q
 ;
KOT ;
 I '$G(GWPC) S GWPC=40
 I '$D(%MDP("B"))!'$D(%MDP("N")) D ^W4MDPPC
 ;
 I $L(@$$^W4PL@("ESEK",1))'>(GWPC\2) D
 .S TXT=$G(%MDP("B"))_$$CENTRB^%L1FRM(@$$^W4PL@("ESEK",1),GWPC)_$G(%MDP("N")) S TXT("R")="" D S1
 ;
 I $L(@$$^W4PL@("ESEK",1))>(GWPC\2) D
 .S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",1),GWPC) S TXT("R")="" D S1
 ;
 S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",2),GWPC) D S1
 S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",3)_":lh",GWPC) D S1
 S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",4)_":n.r",GWPC) D S1
 Q
 ;
PCSUM(HZM,SUM,TIP) ;
 N AHMAM S AHMAM=$$MAMD^W4L($$^%L1DC($$DATK^W4HZMST(HZM),3))
 N LFMAM S LFMAM=SUM/(100+AHMAM)*100
 N TXT
 S TXT=%MDP("B")_$J(LFMAM,7,2)_" : n""rn iptl"_%MDP("N") D S1
 S TXT=%MDP("B")_$J(SUM-LFMAM,7,2)_" : "_AHMAM_"% n""rn"_%MDP("N") D S1
 S TXT=%MDP("B")_$J(+SUM,7,2)_" : k""dq"_%MDP("N") D S1
 I $G(TIP),$G(@$$^W4PRM@("TIPLK")) D
 .S TXT=%MDP("B")_$J(+TIP,7,2)_" : tih ekeza"_%MDP("N") D S1
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
