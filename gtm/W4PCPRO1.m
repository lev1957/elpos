W4PCPROG ; PREPARE FOR BACKGROUND                                      [ 30.03.13 08:27 ] [ 16.03.13 12:35 ] [ 15.03.13 13:01 ]
 Q
JPC(N,JB) ;
 N (N,JB)
 H 1
 I N<0 K @$$^W4PC@(N)
 Q:N<3!(N=54)
 I $$^%L1FLAG($$^W4flag_"("_+N_")") Q
 I $$^%L1FLAG($$^W4flag_"("_+N_")") Q
 ;
 D ^W4IN D DEFMDP K MDPMDB
 ;
 S PAR="" F  S PAR=$O(@$$^W4GL("PAR")@(PAR)) Q:PAR=""  D
 .S IND=$P($P(@$$^W4GL("PAR")@(PAR),"**",11),">",2) I IND D
 ..N %MDP,GWPC,MDPS,PRINT D ^W4MDP(IND) I $G(PRINT) S MDPMDB(PRINT)=""
 ;
 ;;I '$$MDPNET(N) D OPN(N) I OK,$D(@$$^W4DEV@(+N))#2 D UDEV(N)
 ;
 ;;I $$MDPNET(N)
 S STOP=0
 D  Q:STOP
 .I $D(MOPN(+N)) Q
 .S OK=0,STOP=0
CO .C "SCK$"_$J
 .I $D(@$$^W4STLOOP@("PC")) K @$$^W4flag@(+N) D:OK CLN(+N,1) S STOP=1 Q
 .D OPN(+N) I 'OK H 2 G CO
 .S MOPN(+N)=""
 .I $D(@$$^W4DEV@(+N))#2 D UDEV(+N)
 ;
JPC1 S $ZT="S $ZT="""",zr=$R ZG "_$ZL_":ER"
 I $$^%L1FLAG($$^W4flag_"("_+N_")") D CLN(+N,1) Q
 ;;I $$MDPNET(N) D OPN(N) I OK,$D(@$$^W4DEV@(+N))#2 D UDEV(N)
 I $D(@$$^W4STLOOP@("PC")) K @$$^W4flag@(+N) D:OK CLN(+N,1) Q
 ;;I $$MDPNET(N),'OK H 1 D CLN(N,0) G JPC1
 ;
 S N1=N-.1,OKP=0
 F  S N1=$O(@$$^W4PC@(N1)) Q:N1=""  I +N1=N,$D(@$$^W4PC@(N1)) S OKP=1 Q
 ;
 I 'OKP D
 .D ^W4IN,^%L1TS S THZ=$G(@$$^W4PRM@("TIMEHZ")),TTM=$G(@$$^W4PRM@("TIMETM"))
 .S TIME=P1DZ-1_"00000"
 .F  S TIME=$O(@$$^W4GL("P1HM")@(TIME)) Q:TIME=""  S HZM="" F  S HZM=$O(@$$^W4GL("P1HM")@(TIME,HZM)) Q:HZM=""  Q:$L($P($G(@$$^W4ORD@(HZM)),"\"))<4  Q:$D(@$$^W4PC@(N))  D
 ..S DT=$E(TIME,1,5),TT=+$E(TIME,6,10)
 ..I $G(@$$^W4ORD@(HZM,"S"))#2 D  Q
 ...K @$$^W4GL("P1HM")@(TIME,HZM) D ^%S2GLSV($$^W4GL("P1HM")_"("""_TIME_""","_HZM_")",$$^W4FGIB,"K")
 ..I $H-DT=0,TT-($P($H,",",2)\60)<TTM,$L($P($G(@$$^W4ORD@(HZM)),"\"))>3,'$D(@$$^W4GL("P1NORING")) D
 ...N P1MSG S P1MSG=$G(@$$^W4GL("P1MSG")@(HZM))
 ...I P1MSG,+P1MSG'=N!($P($H,",",2)-$P(P1MSG,"|",2)<60) Q
 ...S %MSG=" "_HZM_" dpnfdl gelyn zcerz witdl egkyz l` " D ALL H 2
 ...S @$$^W4GL("P1MSG")@(HZM)=N_"|"_$P($H,",",2)
 ..Q:$D(@$$^W4GL("P1HM")@(TIME,HZM,N))
 ..D ZMANK I DT=D,TT-T'>(THZ+30) Q
 ..I $H-DT=0,TT-($P($H,",",2)\60)<THZ,$D(@$$^W4ORD@(HZM)),'$D(MDPMDB(N)),$G(@$$^W4GL("P1NORING"))<2 D
 ...Q:$G(SUG)'=3&($G(SUG)'=6)
 ...S PC(N,1)=%MDP("B")_$TR($J("",20)," ","*")_%MDP("N")
 ...S PC(N,2)=%MDP("B")_%MDP("R")_$TR("    !!! egkyz l`",TS0,TSS)_%MDP("RL")_%MDP("N")
 ...S PC(N,3)=%MDP("B")_"     "_HZM_$TR(" dpnfd",TS0,TSS)_%MDP("N")
 ...S PC(N,4)=$J("",10)_$TR("gewl lv` zeidl dxen`",TS0,TSS)
 ...S PC(N,5)=%MDP("B")_"     "_(TT\60_":"_(TT#60))_$TR(" drya",TS0,TSS)_%MDP("N")
 ...S PC(N,6)=%MDP("B")_$TR($J("",20)," ","*")_%MDP("N")
 ...S PC(N,7)=$C(10,10,10,10,10,10)_%MDP("CUT")
 ...N NOKILL S NOKILL="" D JPW S @$$^W4GL("P1HM")@(TIME,HZM,N)=""
 ;
 K PC D JPS,JPW,JPK
 ;
 ;;D CLN(N,0) H 1 G JPC1
 H 1 G JPC1
 ;
 ;
ER ;
 S TXT=$P($ZS,",",2,4) D MSG(TXT) I $G(N) K ^flag(+N)
 D SVER^%L1X
 Q
 ;
ALL N US ;
 I $G(^UCI("MGG"))["/esi" Q
 S US=""
 ;
ALLPC F  S US=$O(@$$^W4PLUK@(US)) Q:US=""  D
 .I US>0,$G(@$$^W4PLUK@(US))>0,$D(@$$^W4DEV@(US)) D
 ..S ^[$$^W3MAIN]msgbrd(@$$^W4DEV@(US))=%MSG
 ..I $D(%MSG("DLY")) S ^[$$^W3MAIN]msgbrd(@$$^W4DEV@(US),"DLY")=%MSG("DLY")
 Q
 ;
MSG1(%MSG) ;
 D ALL
 Q
 ;
DLY() ;
 N JJJJ S DLY="" F JJJJ=1:1:1000
 Q DLY
 ;
OPN(N) ;
 S OK=0 K ERPC
 I $D(@$$^W4GL("PL")@("REMOTE","OUT",N)) S OK=1 Q
 ;
 I $$MDPNET(N) D  Q
 .N N1 S N1=+N
 .N ADDR,PORT
 .S ADDR=$G(@$$^W4DEV@(N1)),PORT=9100
 .I ADDR["P" S ADDR=$P(ADDR,"P")
 .K ERPC(N1) S ERPC(N1)=$$^%L2NALAN(ADDR,PORT)
 .I $G(ERPC(N1)) D MSGPRER(ADDR,ERPC(N1)) S OK=0 Q
 .S OK=1
 ;
 O @$$^W4DEV@(+N):(WRITE:EXCEPTION="G OPNE^W4PCPROG")
 S OK=1 Q
OPNE S OK=0 Q
 ;
 ;
CLN(N,PRM) ;
 I $$MDPNET(N) H 1 C "SCK$"_$J Q
 I $G(PRM) H 1 C @$$^W4DEV@(+N)
 Q
 ;
MSGPRER(ADDR,ER) ;
 D ^W4IN
 I $D(@$$^W4GL("P1NOMDP")@(P1DZ)) Q
 S %MSG=$J_": PRINT ERROR "_ADDR_" "_$$^%L1HB($$NMPR(ADDR))_" "_$$FUNC^%UCASE(ER) D ALL H 1 Q
 I $G(N) S @$$^W4GL("P1PCER")@(N,$O(@$$^W4GL("P1PCER")@(N,9999999),-1)+1)=ADDR_"\"_ERR
 Q
 ;
NMPR(ADDR) ;
 I $G(ADDR)="" Q ""
 I '$D(@$$^W4DEVI@(ADDR)) Q ""
 N DEV S DEV=@$$^W4DEVI@(ADDR) I DEV="" Q ""
 Q $G(@$$^W4DEV@(DEV,"H"))
 ;
ZMANK N ZMANK,DATE S ZMANK=$P($G(@$$^W4ORD@(HZM)),"\",4)
 S DATE=$P(ZMANK,"  ")
 S TIM=$P(ZMANK,"  ",2)
 S D=$$^%L1DC(DATE,3),T=$P(TIM,":")*60+$P(TIM,":",2)
 Q
 ;
JPS N N0,OKP S N0=N-.1,OKP=0
 F  S N0=$O(@$$^W4PC@(N0)) Q:N0=""  I +N0=+N,$D(@$$^W4PC@(N0)) D
 .N JPSL S JPSL=$G(@$$^W4PRM@("PCDLY"),12)
 .I JPSL<8 S JPSL=8
 .S N1="" K PC
 .F J=1:1:JPSL S N1=$O(@$$^W4PC@(N0,N1)) Q:N1=""  D
 ..S PC(N0,N1)=$G(^(N1))
 Q
 ;
JPW N N0,OKP S N0=N-.1,OKP=0 F  S N0=$O(PC(N0)) Q:N0=""  I +N0=+N D
 .S N1="" F  S N1=$O(PC(N0,N1)) Q:N1=""  D BDIKA Q:ERMDP  D  D DOS K PC(N0,N1) I '$D(NOKILL) K @$$^W4PC@(N0,N1)
 ..I $D(@$$^W4PL@("REMOTE","OUT",N)) Q
 ..N ST S ST=$G(PC(N0,N1))
 ..D UDEV(+N) W ST W !
 Q
 ;
JPK ;
 K PC
 Q
 ;
BDIKA ; N - PORT NUMBER
 S ERMDP=0 I $D(@$$^W4PL@("REMOTE","OUT",N)) Q
 I '$D(@$$^W4DEV@(+N)) S ERMDP=1 Q
 I $G(ERPC(+N)) S ERMDP=2 G BDER
 I $$MDPNET(N) D UDEV(N) Q
 N I1
 F I1=1:1:3 S ERMDP=0 Q:$$^%L1READY(@$$^W4DEV@(+N))>0  H 1 S ERMDP=3
BDER I ERMDP,'$D(@$$^W4GL@("NOSOOB")) F I=1:1 Q:'$D(@$$^W4PRM@("MDP",I))  I $P(^(I),"\",3)=N S %MSG=" ! "_$G(ERMDP)_" d`iby - dpken `l ("_N_" hxet) "_$P(^(I),"\",4)_" zqtcn " D ALL H 12 Q
 D UDEV(N)
 Q
 ;
DOS ;
 S ^[$$^W3MAIN]PC(N0,$O(^[$$^W3MAIN]PC(N0,999999),-1)+1)=PC(N0,N1)
 Q
 ;
MSG(TXT) ;
 D MSG1(TXT)
 Q
 ;
MDP ; [ 05/26/94  5:52 PM ]
 N SUG,DG K %MDP,%MDS ;U 0
 I $D(MDPB) S PRINT=$G(@$$^W4PL@("LP")),SUG=$G(@$$^W4PL@("LP","SUG"),5) Q:PRINT=""  G EMDP
 S MDPPART=$$^%L3MYDVN
 I $P=0!($P=""),$D(PARTMSF) S MDPPART=PARTMSF
 I 'MDPPART!'$D(@$$^W4PLUK@(MDPPART,"LP")) S MDPPART=1
 S PRINT=$G(@$$^W4PLUK@(MDPPART,"LP")) Q:PRINT=""
 S SUG=$G(@$$^W4PLUK@(MDPPART,"LP","SUG")) I SUG="" S SUG=6
 S %MDP("SUG")=SUG
EMDP D TV^W4MDP(SUG)
 Q
 ;
DEFMDP ;
 N P,M
 S M="" F  S M=$O(@$$^W4PRM@("MDP",M)) Q:M=""  D
 .S P=$P(^(M),"\",3) I P S P(P)=$P(^(M),"\")
 ;
 S M="" F  S M=$O(@$$^W4PLUK@(M)) Q:M=""  D
 .I $G(@$$^W4PLUK@(M,"LP")),$G(@$$^W4PLUK@(M,"LP","SUG")) D
 ..S P=@$$^W4PLUK@(M,"LP"),P(P)=$G(@$$^W4PLUK@(M,"LP","SUG"))
 ;
 I $D(@$$^W4PRM@("MDPMSL")) N I D
 .F I=1:1:$L($G(@$$^W4PRM@("MDPMSL")),",") D
 ..S P=$P(@$$^W4PRM@("MDPMSL"),",",I),P(P)=$G(@$$^W4PRM@("MDPMSL","SUG"))
 ;
 I $D(P(N)) S SUG=P(N) D TV^W4MDP(SUG)
 ;
 I $D(P(-N)) S SUG=P(-N) D TV^W4MDP(SUG)
 Q
 ;
UDEV(N) ;
 I $$MDPNET(N) Q  U "SCK$"_$J Q
 U @$$^W4DEV@(+N):(NOWRAP)
 Q
 ;
MDPNET(N) ;
 I $G(@$$^W4DEV@(+N))?1N.N1"."1N.E Q 1
 Q 0
