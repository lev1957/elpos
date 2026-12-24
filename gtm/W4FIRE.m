W4FIRE(HZM,MDP,NOFIRE) ; [ 09.12.26 12:14 ] [ 01.08.22 15:35 ] [ 26.05.22 07:56 ] 
 N I,TXT,%MDP,NMB,MKBL,ZMANK,FIRE,PRINT,MKBL,MSL
 S MSL=0
 I HZM D
 .S NMB=$$NMB^W4HZMST(HZM)
 .S MKBL=$$MKBL^W4HZMST(HZM)
 .S ZMANK=$$ZMANK^W4HZMST(HZM)
 .I $$HZM^W4MSL(HZM) S MSL=1
 ;
 I 'HZM D
 .S NMB=$$NMB^W3HZMST(JB)
 .S MKBL=$$MKBL^W3HZMST(JB)
 .S ZMANK=$$DATCB^W3HZMST(JB)
 ;
 D ^W4MDP(MDP) Q:'$G(PRINT)  D ^%L1TS
 ;
 I $$BONSCR^W4HZPCHD($G(PRINT)) D  Q
 .I '$G(NOFIRE) D SET Q
 .I $G(NOFIRE) D KILL
 ;
 ;;S PRINT=$P(PRINT,"-")_"-99" ; *** LEV 02/05/2015
 ;
 ;;F I=1:1:3 Q:'$D(@$$^W4GL("P1LOCK")@("PCHZ"))  H 1
 ;
 L +@$$^W4PC@(PRINT):2
 S TXT=$G(%MDP("BEEP"))_$G(%MDP("BEEP"))_$G(%MDP("IE")) D S2
 I 'MSL S TXT=%MDP("BB")_$J("",8)_$J(NMB,3)_" ogley "_%MDP("N") D S1 ; B --> BB -- 09.12.26
 I MSL S TXT=%MDP("B")_$J(NMB,12)_" gewl"_%MDP("N") D S1
 N LKH1 S LKH1=$$^W4SHULHN(NMB)
 I LKH1'="" D
 .S TXT=%MDP("B")_$$HBR^%L1FRM(LKH1,17)_%MDP("N") D S1
 ;
 I 'MSL D
 .S TXT="" D S1
 .S TXT=$J("",4)_%MDP("B")_$J($$SHORT^W4NAME(MKBL),10)_" xvln "_%MDP("N") D S1
 ;
 S TXT="" D S1
 ;
 N HZM1
 I HZM D
 .S HZM1=HZM
 .I $$MSPYOM^W4PRM S HZM1=$$^W4MSPYOM(HZM)
 .S TXT=$J("",14)_%MDP("BB")_$J(HZM1,7)_%MDP("N")_" dpnfd " D S1
 .S TXT="" D S1
 ;
 S TXT=$J("",2)_ZMANK_" : dpnfd zlaw onf " D S1
 S TXT=$J($$T^%L1TIME($P($H,",",2)),22)_" : dqtcd onf" D S1
 S TXT="" D S1
 N FIRENM S FIRENM="F I R E" 
 I $L($G(@$$^W4PRM@("FIRENM"))) D
 .S FIRENM=$G(@$$^W4PRM@("FIRENM"))
 I $G(NOFIRE) S FIRENM=FIRENM_" l e h i a"
 N SP S SP=$J("",14-$L(FIRENM)\2)
 S FIRENM="! "_SP_FIRENM_SP_" !"
 S TXT=%MDP("BB")_FIRENM_%MDP("N"),TXT("R")=1 D S1
 S TXT=$C(10) D S1
 I $G(HZM1) D
 .N L S L=19-$L(HZM1)\2
 .N B S B=$G(%MDP("BB"))
 .N N S N=$G(%MDP("N"))
 .N INV S INV=$G(%MDP("I"))
 .N EI S EI=$G(%MDP("IE"))
 .N LN,TX S TX=$J("",L)_HZM1_$J("",L) S LN=$L(TX)
 .S TXT=B_INV_$J("",LN)_N_EI D S1
 .S TXT=B_INV_TX_N_EI D S1
 .S TXT=B_INV_$J("",LN)_N_EI D S1
 ;
 S TXT=$C(10) D S1
 D ^W4CUT(PRINT,%MDP("CUT"))
 I '$G(NOFIRE) D SET
 I $G(NOFIRE) D KILL
 L  Q
 ;
S1 S:$D(TXT("R")) TXT=%MDP("R")_TXT_%MDP("RL")
 S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,999999))+1)=$J("",1)_$TR(TXT,TS0,TSS)
 K TXT Q
 ;
S2 Q:'$G(PRINT)
 S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,999999))+1)=TXT
 K TXT Q
 ;
SET ;
 I $D(@$$^W4TMPORD@(1)) D
 .N TIME,MIN S TIME=$ZD($H,"24:60")
 .N TM S TM=$P($H,",")_$TR($J($P($H,",",2),5)," ",0)
 .N LAST S LAST=$O(@$$^W4TMPORD@(9999),-1)
 .I LAST S @$$^W4TMPORD@("FIRE","SH",LAST)=TIME_";"_TM
 .
 .I $G(MDP) D
 ..K @$$^W4TMPORD@("NOFIRE","MDP",MDP)
 ..I $D(@$$^W4TMPORD@("NOFIRE","MDP"))<9 K @$$^W4TMPORD@("NOFIRE")
 ..S @$$^W4TMPORD@("FIRE","MDP",MDP)=TIME
 ..N FIRETM S FIRETM=$G(@$$^W4TMPORD@("FIRE","TIME",TM))
 ..S (FIRETM,@$$^W4TMPORD@("FIRE","TIME",TM))=$S($L(FIRETM):FIRETM_","_MDP,1:MDP)
 ..S @$$^W4TMPORD@("FIRE")=TIME_" [ "_FIRETM_" ]"
 .
 .I '$G(MDP) D
 ..N FIRETM S FIRETM=$G(@$$^W4TMPORD@("FIRE","TIME",TM))
 ..S (FIRETM,@$$^W4TMPORD@("FIRE","TIME",TM))=""
 ..S @$$^W4TMPORD@("FIRE")=TIME
 .
 .S @$$^W4TMPORD@("NEW","FIRE")=$H
 ;
 ;
 I '$D(@$$^W4TMPORD@(1)) D
 .N HZM S HZM=$$GETP^%W1PRM("HZM")
 .I HZM'>0,$$GETP^%W1PRM("NMB") S HZM=$$^W4HZFR($$GETP^%W1PRM("NMB"))
 .;
 .I HZM<1 Q
 .N TIME,MIN S TIME=$ZD($H,"24:60")
 .N TM S TM=$P($H,",")_$TR($J($P($H,",",2),5)," ",0)
 .N TMPF S TMPF=$$^W4MAIN("TMPF") K @TMPF
 .N RES S RES=$$^W4GETHZ(HZM,TMPF)
 .N LAST S LAST=$O(@TMPF@(99999),-1)
 .I LAST S @$$^W4ORD@(HZM,"FIRE","SH",LAST)=TIME_";"_TM
 .K @TMPF
 .;
 .I $G(MDP) D
 ..K @$$^W4ORD@(HZM,"NOFIRE","MDP",MDP)
 ..I $D(@$$^W4ORD@(HZM,"NOFIRE","MDP"))<9 K @$$^W4ORD@(HZM,"NOFIRE")
 ..S @$$^W4ORD@(HZM,"FIRE","MDP",MDP)=TIME
 ..N FIRETM S FIRETM=$G(@$$^W4ORD@(HZM,"FIRE","TIME",TM))
 ..S (FIRETM,@$$^W4ORD@(HZM,"FIRE","TIME",TM))=$S($L(FIRETM):FIRETM_","_MDP,1:MDP)
 ..S @$$^W4ORD@(HZM,"FIRE")=TIME_" [ "_FIRETM_" ]"
 .
 .I '$G(MDP) D
 ..N FIRETM S FIRETM=$G(@$$^W4ORD@(HZM,"FIRE","TIME",TM))
 ..S (FIRETM,@$$^W4ORD@(HZM,"FIRE","TIME",TM))=""
 Q
 ;
 ;
KILL ;
 N TIME S TIME=$ZD($H,"24:60")
 N TM S TM=$P($H,",")_$TR($J($P($H,",",2),5)," ",0)
 N LAST S LAST=$O(@$$^W4TMPORD@(999),-1)
 I LAST S @$$^W4TMPORD@("NOFIRE","SH",LAST)=TIME_";"_TM
 ;
 I $G(MDP) D
 .K @$$^W4TMPORD@("FIRE","MDP",MDP)
 .I $D(@$$^W4TMPORD@("FIRE","MDP"))<9 K @$$^W4TMPORD@("FIRE")
 .S @$$^W4TMPORD@("NOFIRE","MDP",MDP)=TIME
 ;
 N NOFIRETM S NOFIRETM=$G(@$$^W4TMPORD@("NOFIRE","TIME",TM))
 S (NOFIRETM,@$$^W4TMPORD@("NOFIRE","TIME",TM))=$S($L(NOFIRETM):NOFIRETM_","_$G(MDP),1:$G(MDP))
 S @$$^W4TMPORD@("NOFIRE")=TIME_" [ "_NOFIRETM_" ]"
 S @$$^W4TMPORD@("FIRE")=""
 Q
 ;
ISFIRE(CD) ;
 N NM S NM=$$SHEM^W4P(CD)
 Q $$ISFIRENM(NM)
 ;
ISFIRENM(NM) ;
 I NM["FIRE" Q 1
 I NM["UP!" Q 1
 Q 0
 ;
ISFIREORD(ORD) ;
 I $$FIRE^W4HZMST(ORD)'="" Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

