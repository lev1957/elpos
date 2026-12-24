WBPCBON(HZM) ; [ 30.08.15 13:10 ] [ 28.07.15 04:46 ] [ 27.07.15 16:13 ]
 N (HZM)
 S GL=$$^W4ORD_"(HZM,""BSL"",""INVPC"")"
 S KOT=" wi'bel qpfia zeahd"
 D PC(GL,KOT,$$BSCLUB^W4HZMST(HZM))
 Q
 ;
 ;
PC(GL,KOT,CLUB1,CUT) ;
 D ^W4MDPPC
 N SM,TXT,N,LN
 S SM=0
 S LN=40
 ;
 D KAV
 ;
 N PRHD S PRHD=0
 I $E(KOT,$L(KOT))="!" S KOT=$E(KOT,1,$L(KOT)-1),PRHD=1
 I PRHD D HD
 ;
 I $L($G(KOT)) D
 .S KOT=$$SPA^%L1FRM(KOT)
 .I $L(KOT)<20 D  Q
 ..S TXT=$G(%MDP("B"))_$$CENTRB^%L1FRM(KOT,LN)_$G(%MDP("N")) D S1
 .S TXT=$$CENTR^%L1FRM(KOT,LN) D S1
 ;
 I $L($G(CLUB1)) D
 .D SPACELN
 .S TXT=$$CENTR^%L1FRM(CLUB1_" : oecren",LN) D S1
 ;
 D SPACELN
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 .N A S A=$G(^(N))
 .S TXT=$$^WBFMT(A,23,13)
 .;;U 0 W TXT,!
 .D S1
 ;
 D SPACELN
 ;
 D KAV
 I $G(CUT) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
 ;
S1 D S1^W4HZTH
 Q
 ;
KAV ;
 S TXT=$G(%MDP("B"))_$TR($J("",19)," ","*")_$G(%MDP("N")) D S1
 Q
 ;
SPACELN ;
 S TXT="" D S1
 Q
 ;
HD ;
 N LN,SM S LN=40,SM=0
 N I,TXT F I=1:1:4 D
 .S TXT=$G(@$$^W4PL@("ESEK",I))
 .S TXT=$$SPA^%L1FRM(TXT)
 .I I=1 S TXT=$S($L(TXT)>20:$$CENTR^%L1FRM(TXT,LN),1:$G(%MDP("B"))_$$CENTRB^%L1FRM(TXT,LN)_$G(%MDP("N"))) D S1 Q
 .S TXT=$$CENTR^%L1FRM(TXT,LN) D S1
 Q
