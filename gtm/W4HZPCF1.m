W4HZPCFN ; [ 23.08.20 19:37 ] [ 21.08.20 16:28 ] [ 19.08.20 08:49 ] 
S1 Q:'$G(PRINT)
 I PRINT<0 Q
 I $G(P1HZMET),'$$ETEK(PRINT) Q
 I '$D(TXT("NOTR")) S TXT=$TR(TXT,TS0,TSS)
 ;
 I $D(%MDP("B")),$D(%MDP("N")),$D(TS0),$D(TSS) D
 .S TXT=$$RPL^%L1FRM(TXT,$TR(%MDP("B"),TS0,TSS),%MDP("B"))
 .S TXT=$$RPL^%L1FRM(TXT,$TR(%MDP("N"),TS0,TSS),%MDP("N"))
 ;
 S:$D(TXT("R")) TXT=%MDP("R")_TXT
 ;
 N N11 S N11=+$G(N1)
 N PAR S PAR=$P($G(@$$^W4ORD@(N11)),"\")
 N KV S KV=$$KV(PAR)
 ;;I $$PCHZKV^W4PRM S N11=$TR($J(KV,5)," ",0)_"-"_$TR($J(PAR,8)," ",0)
 ;
 N MN S MN=+$G(MANA)
 I $$PCHZKV^W4PRM D
 .I $G(N2),$$PCHZKV^W4PRM D  Q
 ..S KV=$$KV(N2)
 ..S MN=MN_"-"_$TR($J(KV,5)," ",0)
 .S KV=$$KV(PAR)
 .S MN=MN_"-"_$TR($J(KV,5)," ",0)
 ;
 I $$PRMANA=1,'$D(pc),'$D(NOTIME) D  G ES1
 .D FRMPC($$BG^W4PC1_"PRINT,MN,N11)",$$^W4PCTM_"(HZM,PRINT,TIME,MN,+$G(N1))",SM,$G(N1),$G(N2))
 ;
 I $$PRMANA=2,'$D(pc),'$D(NOTIME) D  G ES1
 .D FRMPC($$BG^W4PC1_"PRINT,N11,MN)",$$^W4PCTM_"(HZM,PRINT,TIME,+$G(N1),MN)",SM,$G(N1),$G(N2))
 ;
 I $$PRMANA=3,'$D(pc),'$D(NOTIME) D  G ES1
 .N KV,PAR S KV=0,PAR=""
 .I $G(N1) S PAR=$P($G(@$$^W4ORD@(HZM,N1)),"\")
 .S KV=$$KV(PAR)
 .D FRMPC($$BG^W4PC1_"PRINT,"""_KV_""",N11,+$G(MANA))",$$^W4PCTM_"(HZM,PRINT,TIME,"""_KV_""",+$G(N1),+$G(MANA))",SM,$G(N1),$G(N2))
 ;
 I $$PCTIME^W4PRM,'$D(NOTIME) D  G ES1
 .D FRMPC("",$$^W4PCTM_"(HZM,PRINT,TIME)",SM,N11,$G(N2))
 ;
 N PREPPC S PREPPC=""
 D SETPC(PRINT,$J("",SM)_TXT)
 ;
ES1 K TXT Q
 ;
 ;
S2 Q:'$G(PRINT)
 I $$PRMANA=1,'$D(pc),'$D(NOTIME) D  G ES2
 .D FRMPC($$BG^W4PC1_"PRINT,+$G(MANA),+$G(PAR))",$$^W4PCTM_"(HZM,PRINT,TIME,+$G(MANA),+$G(PAR))",0,$G(N1),$G(N2))
 ;
 I $$PRMANA=2,'$D(pc),'$D(NOTIME) D  G ES2
 .D FRMPC($$BG^W4PC1_"PRINT,+$G(N1),+$G(MANA))",$$^W4PCTM_"(HZM,PRINT,TIME,+$G(N1),+$G(MANA))",0,$G(N1),$G(N2))
 ;
 I $$PRMANA=3,'$D(pc),'$D(NOTIME) D  G ES2
 .N KV,PAR S KV=0,PAR=""
 .I $G(N1) S PAR=$P($G(@$$^W4ORD@(HZM,N1)),"\")
 .S KV=$$KV(PAR)
 .D FRMPC($$BG^W4PC1_"PRINT,"""_KV_""",+$G(N1),+$G(MANA))",$$^W4PCTM_"(HZM,PRINT,TIME,"""_KV_""",+$G(N1),+$G(MANA))",0,$G(N1),$G(N2))
 ;
 I $$PCTIME^W4PRM,'$D(NOTIME) D  G ES2
 .D FRMPC("",$$^W4PCTM_"(HZM,PRINT,TIME)",0,$G(N1),$G(N2))
 ;
 D SETPC(PRINT,TXT)
ES2 K TXT Q
 ;
 ;
SETRED ;
 I $G(REDADD) D
 .I $G(%MDP("RL"))'="",TXT[%MDP("RL") S TXT=$$RPL^%L1FRM(TXT,%MDP("RL"),"") 
 .S TXT=%MDP("R")_TXT
 Q
 ;
FRMPC(GLB,GLBT,SM,N1,N2) ;
 ;;D PUT^%W3DEB("W4HZMPC-FRMPC","GLB=GLB & GLBT=GLBT & SM=SM & N1=N1 & N2=N2")
 N GLBP
 S GLBP=$$^W4PCTM_"(HZM,PRINT,TIME)"
 I $G(MANA)="" S MANA=0
 ;
 I $$PCTIME^W4PRM,'$D(NOTIME) D  K TXT Q
 .N PAR
 .I '$D(N23) S PAR=$$PAR(+$G(N1)) I PAR="" Q
 .I $D(N23) S PAR=N1
 .N TIME S TIME=$$TIME(PAR,N2)
 .I $D(P1HZOP) M @GLBP@("P1HZOP")=P1HZOP
 .I $D(P1HZMET) M @GLBP@("P1HZMET")=P1HZMET
 .I $D(N1) M @GLBP@("N1")=N1
 .I $D(P1HZHB1) M @GLBP@("P1HZHB1")=P1HZHB1
 .L +@GLBT:1
 .D SETRED
 .S @GLBT@($ZP(@GLBT@(999999))+1)=$J("",SM)_TXT
 .L -@GLBT
 ;
 Q:$G(GLB)=""
 ;
 L +@GLB:1
 D SETRED
 N IND S IND=$ZP(@GLB@(999999))+1
 ;
 S @GLB@(IND)=$J("",SM)_TXT
 L -@GLB
 K TXT Q
 ;
ETEK(PRINT) ;
 N N,ETEK S ETEK=0
 S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  I +PRINT=+$P($G(^(N)),"\",3) D  Q:ETEK
 .S ETEK=$P(^(N),"\",6)
 Q ETEK
 ;
PRMANA(STAM) ;
 Q $$MANA^W4PRM
 ;
KAV N TXT S TXT=""
 I $$HZPCSP^W4PRM S TXT=$C(10)
 S TXT=TXT_"  "_$TR($J("",$$WD)," ","-") D S1 ; --- WAS S2 ; 14/06/18
 Q
 ;
KV(PRT) ;
 I $G(PRT)="" Q 0
 Q $$SUG^W4P(PRT)
 ;
PAR(N1) ;
 I $G(HZM)="" Q ""
 Q $P($G(@$$^W4ORD@(HZM,N1)),"\")
 ;
SETPC(PRINT,TXT) ;
 L +@$$^W4PC@(PRINT):4
 S TXT=$G(%MDP("N"))_TXT
 ;
 I $$REDADD D
 .S TXT=$$RPL^%L1FRM(TXT,"<R>",$G(%MDP("R")))
 .I $G(%MDP("R"))'="",$G(%MDP("RL"))'="",TXT'[%MDP("R") D
 ..S TXT=$$RPL^%L1FRM(TXT,%MDP("RL"),"")
 ..S TXT=%MDP("RL")_TXT
 .I $G(%MDP("R"))'="",$G(%MDP("RL"))'="",TXT[%MDP("R") D
 ..S TXT=$$RPL^%L1FRM(TXT,%MDP("R"),"")
 ..S TXT=$$RPL^%L1FRM(TXT,%MDP("RL"),"")
 ..S TXT=%MDP("R")_TXT
 ;
 S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,999999))+1)=TXT
 L -@$$^W4PC@(PRINT)
 Q
 ;
TIME(PAR,N2) N SMTM S SMTM=$$SMTM($G(PAR),$G(N2))*60
 Q ($P($H,",",2)+SMTM)#86400
 ;
WD(STAM) ;
 Q 39
 ;
REDADD(STAM) ;
 Q +$G(@$$^W4PRM@("REDADD"))
 ;
SMTM(PAR,N2) ;
 I $G(PAR)=""!($G(N2)="") Q 0
 N SET S SET=$$SET(PAR,N2) I SET="" Q 0
 I $E(SET)="A" Q $G(@$$^W4GL("PCTIME")@("SET",PAR,SET))
 Q $G(@$$^W4GL("PCTIME")@("TSF",PAR,SET))
 ;
SET(PAR,N2) ;
 N N,NS,NS1,NSP,OK,GL
 I $G(PAR)="" Q 0
 S OK=0 S GL=$$^W4EZA_"("""_PAR_""")"
 N GLSETA S GLSETA=$$^W4GL("P1SETA")
 S NS="" F  S NS=$O(@GL@(NS)) Q:NS=""  D  Q:OK
 .S NS1=$E(NS,2,25) Q:NS1=""
 .I $D(@GLSETA@(NS1,N2)) S OK=1 Q
 ;
 I 'OK S GL=$$^W4EZT_"("""_PAR_""")" D
 .S NS="" F  S NS=$O(@GL@(NS)) Q:NS=""  D  Q:OK
 ..S NS1=$E(NS,2,25) Q:NS1=""
 ..I $D(@GLSETA@(NS1,N2)) S OK=1 Q
 ;
 I 'OK,$D(@$$^W4GL("P1EZI")@(PAR,N2)) S NS=N2
 Q NS
 ;
PC(PRN,TXT,PRM) ;
 I $$SNBC,TXT=$C(12),$G(PRM)=0 Q
 N SOF S SOF="" I $$SNBC S SOF=$C(13,10)
 S TXT=TXT_SOF
 I $G(PRM)=0 S @$$^W4PC@(PRN,$ZP(@$$^W4PC@(PRN,""))+1)=TXT Q
 ;
 D
 .S TXT=$TR(TXT,TS0,TSS)
 ;
 N SM S SM=$$SM(TXT)
 ;
 I $G(PRM)["B" D
 .S SM=$$SMBIG(TXT) ;
 .S TXT=%MDP("B")_TXT_%MDP("N")
 ;
 D SETPC(PRN,$S(TXT="":"",1:$J("",SM)_TXT))
 Q
PCBR(TX,BB,DOPSM)
 N TXT I '$D(NOCLRSP) S TX=$$SPA^%L1FRM($G(TX))
 N SM S SM=$$SMBIG(TX)+$G(DOPSM)
 D PCSTB(TX,$G(BB))
 Q
 ;
 ;
PCB(TX,BB)
 N TXT
 N SM S SM=1
 D PCSTB(TX,$G(BB))
 Q
 ;
PCBC(TX,BB)
 N TXT
 N SM S SM=$J($$SMBIG(TX)/2,0,0)
 D PCSTB(TX,$G(BB))
 Q
 ;
PCSTB(TX,BB)
 N TXT,MDPB
 S MDPB=$S($G(BB):%MDP("BB"),1:%MDP("B"))
 S TXT=MDPB_TX_%MDP("N")
 I $G(PRINV) S TXT=$G(%MDP("I"))_TXT_$G(%MDP("IE"))
 D S1
 Q
 ;
SMBIG(TX) ;
 Q $$WD+$G(@$$^W4PRM@("MDBSM"))-$J($L(TX)*2/$$KFPC,0,0)
 ;
OLDPC(STAM) ;
 I $$XPMOD($G(PRINT)) Q 1
 Q $$OLDPC^W4PRM
 ;
NEWPC(STAM)
 Q '$$OLDPC^W4PRM
 ;
XPMOD(PRINT) ;
 I $G(PRINT),$$MDPS^W4MDP(PRINT)=8 Q 1
 Q 0
 ;
KFPC(STAM) ;
 I $$OLDPC Q 1
 Q $J(40/28,3,3)
 ;
SM(TX) ;
 N SM
 S SM=$$WD+$G(@$$^W4PRM@("MDBSM"))-$J($L(TX)/$$KFPC,0,0)
 I $$SNBC S SM=SM+8
 Q SM
 ;
SNBC(STAM)
 Q $$SNBC^W4PRM
 ;
OPSNBC(PRINT) ;
 D PC(PRINT,$C(27,64,27,76),0)
 Q
 ;
CLSNBC(PRINT) ;
 D PC(PRINT,$C(27,12,27,83),0)
 Q
 ;
CLOPSNBC(PRINT)
 D CLSNBC(PRINT)
 D OPSNBC(PRINT)
 Q
 ;
MVALL(STAM) ;
 I $G(P1HZOP)&$G(P1HZOP("ALL")) Q 1
 Q 0
 ;
HEB(HR) ;
 N HEB S HEB=0
 N I F I=1:1:$L(HR) I $A($E(HR,I))>95 S HEB=1
 Q HEB
 ;
PREPHR(HR) ;
 N TXT,BIG,DLG,J S DLG=$$WD,BIG=0
 ;
 ;;S TXT0="" I $$OLDPC,'$G(@$$^W4PRM@("NOBIGHRA")) D
 .S TXT0=$C(27)_"!"_$C(168),BIG=1,DLG=$$WD\2*$$KFPC
 ;
 ;;I $$NEWPC,'$G(@$$^W4PRM@("NOBIGHRA")) D
 .S TXT0=$C(27)_"!"_$C(168),BIG=1,DLG=$$WD\2*$$KFPC
 ;
 S TXT0="" I $$OLDPC D
 .S TXT0=$C(27)_"!"_$C(168),BIG=1,DLG=$$WD\2*$$KFPC
 ;
 I $$NEWPC D
 .S TXT0=$C(27)_"!"_$C(168),BIG=1,DLG=$$WD\2*$$KFPC
 ;
 I $$HRSP S TXT0=$C(27)_"!"_$C(136)
 ;
 S HR=$$SPA^%L1FRM(HR),HR1=""
 S HR=$$CLEARMANA(HR)
 ;
 I $G(PR)="<" D
 .S:$P(HR,"<",2)?1N.N.E HR=$P(HR,"<")_" < "_+$P(HR,"<",2)_" ogleyn xared"
 ;
 I $$PRMV(HR),HR[";" D
 .S HRAV=$P(HR,";",$L(HR,";"))
 .S HR=$P(HR,";",1,$L(HR,";")-1)
 ;
 S HR=$$RPL^%L1FRM(HR,";dry itl dgpd","")
 S HR=$$RPL^%L1FRM(HR,"dry itl dgpd","")
 ;
 S HR=$$RPL^%L1FRM(HR,"[ ","-")
 S HR=$$RPL^%L1FRM(HR," ]","-")
 ;
 D DLG^%L1FRM(HR,DLG)
 Q
 ;
 ;
ATTN(HR) ;
 Q $$BBNAME
 ;
BBNAME(STAM) ; 
 I $D(PCLP),$G(@$$^W4PRM@("BIGNAME"))=1 Q 1
 Q 0
 ;
HRSP(STAM) ;
 Q $G(@$$^W4PRM@("NOBIGHRA"))
 Q '$G(@$$^W4PRM@("NOHRSP"))
 ;
SP(TX)
 ;;I $$HRSP,'$G(@$$^W4PRM@("NOBIGHRA")) Q $$SPC^%L1FRM(TX)
 I $$HRSP Q $$SPC^%L1FRM(TX)
 Q TX
 ;
CLEARMANA(CMNT) ;
 N MN,N
 D MN^W4MANA
 S N="" F  S N=$O(MN(N)) Q:N=""  I $L(MN(N)) D
 .I CMNT[MN(N) D
 ..S CMNT=$$RPL^%L1FRM(CMNT,MN(N),"")
 Q CMNT
 ;
PRMV(HR) ;
 I $G(HR)["ogleyl xar" Q 1
 Q 0
 ;
CUT(PRINT) ;
 I $G(PRINT) K %MDP D DEFMDP(PRINT)
 N TXT S TXT=$C(10,10,10,10,10)_$G(%MDP("CUT"))_$C(10,10,10) D S2
 Q
 ;
DEFMDP(PRINT) ;
 D DEFMDP^W4DEFPRN($G(PRINT))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
