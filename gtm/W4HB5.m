W4HB5(HZM,MKR) ; [ 11.08.13 19:19 ] [ 19.10.12 05:10 ] [ 15.10.12 16:52 ]
 Q  ; -- OLD ; NEW - W4HB2LK
 ;
 ; ----------------- HADPASAT HESBONIT HELKIT
 D ^W4MDPPC,^%L1TS Q:$G(PRINT)=""  N SM S SM=0
 N TMM,II,TXT,MAKOR
 S TMM="" I $D(@$$^W4ORD@(HZM,"ETHB5"))#2 S TMM=$P(@$$^W4ORD@(HZM,"ETHB5"),"\",3)
 I 'TMM S TMM=$H
 ;
 F II=1:1 Q:'$D(@$$^W4ORD@(HZM,"ETHB5",II))  D
 .S MAKOR=$D(@$$^W4ORD@(HZM,"ETHB5",II,"MKR")) I 'MAKOR,MKR Q
 .I $G(@$$^W4ORD@(HZM,"ETHB5",II))<0 Q
 .I $L(@$$^W4PL@("ESEK",1))'>(GWPC\2) D
 ..S TXT=%MDP("B")_$$CENTRB^%L1FRM(@$$^W4PL@("ESEK",1),GWPC)_%MDP("N") S TXT("R")="" D S1
 .I $L(@$$^W4PL@("ESEK",1))>(GWPC\2) D
 ..S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",1),GWPC) S TXT("R")="" D S1
 .S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",2),GWPC) D S1
 .S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",3)_":lh",GWPC) D S1
 .S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",4)_":n.r",GWPC) D S1
 .S TXT=$$CENTR^%L1FRM($G(@$$^W4ORD@(HZM,"ETHB"))_" zipeayg levit",GWPC) D S1
 .S TXT="" D S1
 .S TXT=$ZD($P(TMM,","),"DD/MM/YY")_"  "_$$T^%L1TIME($P(TMM,",",2))_" : xewn zwtd zrye jix`z " D S1
 .I 'MAKOR S TXT=$ZD($P($H,","),"DD/MM/YY")_"  "_$$T^%L1TIME($P($H,",",2))_" : dqtcd zrye jix`z " D S1
 .S TXT="" D S1
 .S TXT=%MDP("B")_$$CENTRB^%L1FRM("  zipeayg",GWPC)_%MDP("N"),TXT("R")="" D S1
 .S TXT=%MDP("B")_$$CENTRB^%L1FRM($J(+$G(@$$^W4ORD@(HZM,"ETHB5")),5)_"-"_II_" 'qn",GWPC)_%MDP("N"),TXT("R")="" D S1
 .S TXT=%MDP("B")_$S(MAKOR:"xewn",1:"wzrd")_%MDP("N") D S1
 .I $D(@$$^W4ORD@(HZM,"ETHB5",II,"H")) S TXT=$$HBR^%L1FRM(^("H"),38),TXT("R")="" D S1
 .S TXT=$C(10)_$J("",12)_HZM_" : dpnfd xear "_$C(10) D S1
 .N SUM S SUM=$G(@$$^W4ORD@(HZM,"ETHB5",II))
 .N AHMAM S AHMAM=$$MAMD^W4L($$^%L1DC($$DATK^W4HZMST(HZM),3))
 .N LFMAM S LFMAM=SUM/(100+AHMAM)*100
 .S TXT=%MDP("B")_$J(LFMAM,7,2)_" : n""rn iptl"_%MDP("N") D S1
 .S TXT=%MDP("B")_$J(SUM-LFMAM,7,2)_" : "_AHMAM_"% n""rn"_%MDP("N") D S1
 .S TXT=%MDP("B")_$J(+SUM,7,2)_" : k""dq"_%MDP("N") D S1
 .D CUT K @$$^W4ORD@(HZM,"ETHB5",II,"MKR")
 Q
 ;
CUT ;
 D ^W4CUT(PRINT,%MDP("CUT"))
 Q
S1 S TXT=%MDP("N")_$$CLST^%L1FRM(TXT,%MDP("B"),%MDP("N"))
 S:$D(TXT("R")) TXT=%MDP("R")_TXT_%MDP("RL")
 I $$L^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),%MDP("N"))>40 S TXT=$$RPL^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),"")
S11 N PCN S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 S @$$^W4PC@(PRINT,PCN)=$J("",SM)_$TR(TXT,TS0,TSS)
 K TXT Q
