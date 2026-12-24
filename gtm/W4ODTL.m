W4ODTL(TLN,HSB,ODEFTS,DAT,MKR) ; [ 10.11.08 12:12 ] [ 13.02.06 12:14 ] [ 01/26/98 11:44 AM ]
  D ^W4MDPPC,^%L1TS S SM=1
  S TXT=$TR($J("",GWPC-2)," ","*") D S1
  S TXT=%MDP("B")_%MDP("R")_$$CENTRB^%L1FRM($TR(@$$^W4PL@("ESEK",1),"#_",""),GWPC)_%MDP("RL")_%MDP("N") D S1
  F I=2:1:4 S TXT=$$CENTR^%L1FRM(@$$^W4PL@("ESEK",I),GWPC-2) D S1
  S TXT="" D S1
  S STPC(1)=$$HSB(HSB)_$C(10)
  N XV S XV=$E($P(ODEFTS,".",2)_"0",1,2)
  I XV S XV=XV\5*5+((XV#5>2)*5)*.01,ODEFTS=$P(ODEFTS,".")+($S(ODEFTS<0:-1,1:1)*XV)
  S STPC(2)=$$MKR(MKR)_$C(10,10)_%MDP("B")_"  "_$J(TLN,4)_" 'qn yelz "_%MDP("N")_$C(10)
  S STPC(3)=%MDP("B")_"      g""y "_$J($G(ODEFTS),5,2)_" "_%MDP("N")
  S STPC(3,"R")=""
  S STPC(4)=$C(10)_"  __________ dnizg        znzeg "
  S STPC(5)=$C(10,10)_$TR($J("",GWPC-2)," ","*")
  S STPC(6)=$C(10,10,10,10,10)_%MDP("CUT")_$C(10,10)
  S STPC(6,"NOTS")=""
  S STPC(8)=$TR($J("",GWPC-2)," ","*")_$C(10,10)_$$MKR(0)_$C(10,10)_$$HSB(HSB)_$C(10)
  S STPC(9)=%MDP("B")_" scer "_TLN_" 'qn yelz "_%MDP("N")_$C(10)
  S STPC(10)=%MDP("B")_"     g""y "_$G(ODEFTS)_" "_%MDP("N")_$C(10,10)
  S STPC(11)=$TR($J("",GWPC-2)," ","*")
  N I F I=8:1:11 S STPC(I,"R")=""
  D STPC
  S TXT=$C(10,10,10,10,10)_%MDP("CUT")_$C(10,10),TXT("NOTS")="" D S1
  Q
STPC N N,TXT S N="" F  S N=$O(STPC(N)) Q:N=""  M TXT=STPC(N) D S1
 K STPC
 Q
S1 S TXT=$$CLST^%L1FRM(TXT,%MDP("B"),%MDP("N"))
 S:$D(TXT("R")) TXT=%MDP("R")_TXT_%MDP("RL")
 N PCN S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 S @$$^W4PC@(PRINT,PCN)=$J("",SM)_$S($D(TXT("NOTS")):TXT,1:$TR(TXT,TS0,TSS))
 K TXT Q
MKR(MKR) Q %MDP("B")_$S(MKR:" xewn ",1:" wzrd ")_%MDP("N")
HSB(HSB) Q "    "_$ZD(DAT,"DD/MM/YY")_"    "_$TR($J(HSB,4)," ","0")_" zipeaygl wted"
