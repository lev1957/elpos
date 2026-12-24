W4HZMR ;             [ 04.01.26 21:00 ] [ 29.12.25 13:18 ] [ 19.06.24 10:04 ] 
 N HZM,MDP,PRINT,SM
 S HZM=$G(@$$^W4MAIN("VRM0")) Q:'HZM
 ;
 ;;I $$HZM^W4MSD(HZM),$$ZAHI^W4PRM Q  ; -- 04.01.26--> COMMENT
 ;
 N FIRST,BSR S FIRST=1,BSR=0
 ;
 S MDP="" F  S MDP=$O(@$$^W4MAIN("VRM0")@(MDP)) Q:MDP=""  I MDP D
 .D ^W4MDP(MDP) S SM=0
 .
 .I $$RKZPRM  D
 ..S PRINT=$$PORT^W4P(MDP) I PRINT<-1 S PRINT=-PRINT
 .
 .I $$RKZ2MDP D
 ..S PRINT=$$PRMRKZ
 .
 .D PC(PRINT)
 ;
 ;
 I $$RKZ2MDP,'FIRST D SOFRIKUZ
 ;
 K @$$^W4MAIN("VRM0")
 Q
 ;
 ;
VRM0 S VRM0=$$^W4MAIN("VRM0")
 Q
 ;
 ;
PC(PRINT) ;
 D VRM0
 ;
 ;;S ^AA("W4HZMR-PC",PRINT)=1_"\"_$G(MDP)
 ;
 Q:$D(@VRM0@(MDP,"P"))<10
 ;;S ^AA("W4HZMR-PC",PRINT)=2
 N N1,N2,N3,NN,A,A2,A3,CD,CD2,CD3,OK,MIN,SM,TXT
 S MIN=1 I $$RKZ2MDP S MIN=0
 ;
 S N1="",OK=0 F  S N1=$O(@VRM0@(MDP,"P",N1)) Q:N1=""  I $G(^(N1))>MIN S OK=1 Q
 Q:'OK
 ;;S ^AA("W4HZMR-PC",PRINT)=3
 ;
 S SM=0
 ;
 I $$HZMRKZ^W4PRM=1 D
 .S TXT="" D S1 S TXT=%MDP("B")_"** mihixt fekix **" D S1
 .S TXT="" D S1
 .S TXT=%MDP("B")_"** "_$J(HZM,6)_" dpnfd **" D S1 S TXT="" D S1
 .D KAV
 ;
 I $$HZMRKZ^W4PRM=2 D
 .S TXT="" D S1 S TXT=%MDP("B")_"*** mihixt fekix ***" D S1
 .S TXT="" D S1 S SM=2 D KAV
 ;
 S N1="" F  S N1=$O(@VRM0@(MDP,"P",N1)) Q:N1=""  D
 .S A=$G(^(N1)),CD=$P(N1,"^") Q:A=""
 .I $G(FIRST),$$RKZ2MDP D SHP S FIRST=0
 .S TXT="" D S1
 .;
 .D LINER(CD,$G(@VRM0@(MDP,"N",N1)),+A,22)
 .
 .I $D(@VRM0@(MDP,"S",N1))>9 D  D S1
 ..S TXT="" N NN S NN=""
 ..F  S NN=$O(@VRM0@(MDP,"S",N1,NN)) Q:NN=""  S TXT=TXT_NN_","
 ..S TXT=$E(TXT,1,$L(TXT)-1)
 ;
 S TXT="" D S1
 D KAV
 ;
 I $$HZMRKZ^W4PRM=1 D SOFRIKUZ
 ;
 Q
 ;
 ;
LINER(CODP,SHEM,KAM,OFF) ; --
 I KAM S TXT=%MDP("B")_$J(KAM,2)_%MDP("N")_" <----"
 E  S TXT=$J("",10)
 S TXT=TXT_$$HBR^%L1FRM($G(SHEM),OFF)_" "
 I '$G(@$$^W4PRM@("NOHZMPAR")) S TXT=TXT_$J($P(CODP,"-"),5)
 D S1
 Q
 ;
S1 ;
 S TXT=$$CLST^%L1FRM(TXT,%MDP("B"),%MDP("N"))
 I $$L^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),%MDP("N"))>40,%MDP("GWPC")'>40 S TXT=$$RPL^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),"")
S11 Q:$G(PRINT)=""
 N PCN,ST S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 S ST=%MDP("N")_$J("",SM)_$TR(TXT,TS0,TSS)
 S ST=$$RPL^%L1FRM(ST,$TR(%MDP("B"),TS0,TSS),%MDP("B"))
 S ST=$$RPL^%L1FRM(ST,$TR(%MDP("N"),TS0,TSS),%MDP("N"))
 S @$$^W4PC@(PRINT,PCN)=ST
ES11 K TXT Q
 ;
CUT ;
 D ^W4CUT(PRINT,%MDP("CUT"))
 Q
 ;
SHP ; 
 S PRINT=$$PRMRKZ
 D TV^W4MDP(6)
 S TXT="" D S1 S TXT=%MDP("B")_"** mihixt fekix **" D S1
 S TXT="" D S1
 S TXT=%MDP("B")_"** "_$J(HZM,6)_" dpnfd **" D S1 S TXT="" D S1
 S TXT="" D S1
 N TIME S TIME=$ZD($H,"24:60")
 S TXT=%MDP("B")_"**     "_TIME_"    **" D S1 S TXT="" D S1
 Q
 ;
PRMRKZ(STAM) ;
 Q $G(@$$^W4PRM@("HZMRKZ"))
 ;
RKZPRM(STAM) ;
 Q ($$PRMRKZ<3)
 ;
RKZ2MDP(STAM) ;
 Q ($$PRMRKZ>2)
 ;
KAV ;
 S:'$D(SM) SM=0
 N TXT S TXT=$TR($J("",$G(%MDP("GWPC"),40)-3)," ","-") D S1
 Q
 ;
SOFRIKUZ ;
 D SOFRKZ
 D CUT
 Q
 ;
SOFRKZ ;
 N TXT,SM S SM=0
 S TXT="" D S1 S TXT=$G(%MDP("B"))_"**  fekix ly seq **"_$G(%MDP("N")) D S1
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
