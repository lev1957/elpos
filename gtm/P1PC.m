P1PC ; PREPARE FOR BACKGROUND                                      [ 18.04.12 16:25 ] [ 29.02.12 14:11 ] [ 24.02.12 13:46 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,PRT,MDPB) D ^%L1C,MDP,^PLUINP
ZP1 N I,I0,I1,I2,I3,%PRW1,%PRW0 S I=0,I2=0,I0=0,I3=1,%PRW1=0 K STPC
 D ZPS
 S %HEAD=I0 L ^[$$^%L1GLD]pc:1
 F  S I=I+1 Q:'$D(^S111(PRT,I))  D
 .N ST S ST=^(I) S I1=I I $E(ST)="#" S STPC(1)=$C(12) D PC D ZPS S I2=0 F I1=I+1:1 Q:'$D(^S111(PRT,I1))  Q:^(I1)'?.P
 .Q:'$D(^S111(PRT,I1))
 .S I=I1 S I2=I2+1 I '(I2#(58-%HEAD)) S STPC(1)=$J("",30)_"`ad sca jynd"_$C(12,10)_$J("",30)_" mcew scn jynd"_$C(10)_$J("",5)_(I3+1)_" sc" D PC D ZPS S I2=3,I3=I3+1
 .S ST=^(I)
 .S STPC(1)=$$CLST^%L1FRM(ST,%MDP("B"),%MDP("N"))
 .D PC
 .Q
 S STPC(1)=$C(12) D PC
 L  Q
 ;
ZPS I '$D(%S2V("PRINT"))!'$D(%S2V("HEAD")) Q
 K STPC F I0=1:1 Q:'$D(%S2V("HEAD",I0))  S STPC(I0)=%S2V("HEAD",I0)
 D PC
 Q
 ;
PC ;
 N J,I S J=$O(^[$$^%L1GLD]pc(PRINT,""),-1)+1
 F I=1:1 Q:'$D(STPC(I))  D
 .S STPC=STPC(I) S:$D(STPC(I,"R")) STPC=%MDP("R")_STPC_%MDP("RL")
 .S ^[$$^%L1GLD]pc(PRINT,J)=STPC S J=J+1
 K STPC U 0
 Q
 ;
JPC(N) ;
 H 1
 I N<0 K ^pc(N)
 Q:N<3!(N=54)
 I $$^%L1FLAG("^flag("_+N_")") Q
 I $$^%L1FLAG("^flag("_+N_")") Q
 D ^P1IN D DEFMDP K MDPMDB
 ;
 S PAR="" F  S PAR=$O(^PAR(PAR)) Q:PAR=""  S IND=$P($P(^PAR(PAR),"**",11),">",2) I IND D
 .N %MDP,GWPC,MDPS,PRINT D ^P1MDP(IND) I $G(PRINT) S MDPMDB(PRINT)=""
 ;
 I '$$MDPNET(N) D OPN(N) I OK,$D(@$$^W4DEV@(+N))#2 D UDEV(N)
 I $$MDPNET(N) C "SCK$"_$J
 ;
JPC1 S $ZT="S $ZT="""",zr=$R ZG "_$ZL_":ER"
 I $$^%L1FLAG("^flag("_+N_")") D CLN(N,1) Q
 I $$MDPNET(N) D OPN(N) I OK,$D(@$$^W4DEV@(+N))#2 D UDEV(N)
 I $D(^STLOOP("PC")) K ^flag(+N) D:OK CLN(N,1) Q
 I $$MDPNET(N),'OK H 1 D CLN(N,0) G JPC1
 ;
 ;;D ^P1DISTM
 ;
 S N1=N-.1,OKP=0
 F  S N1=$O(^[$$^%L1GLD]pc(N1)) Q:N1=""  I +N1=N,$D(^[$$^%L1GLD]pc(N1)) S OKP=1 Q
 ;
 I 'OKP D
 .D ^P1IN,^%L1TS S THZ=$G(^P1PRM("TIMEHZ")),TTM=$G(^P1PRM("TIMETM"))
 .S TIME=P1DZ-1_"00000"
 .F  S TIME=$O(^P1HM(TIME)) Q:TIME=""  S HZM="" F  S HZM=$O(^P1HM(TIME,HZM)) Q:HZM=""  Q:$L($P($G(^P1HZ(HZM)),"\"))<4  Q:$D(^[$$^%L1GLD]pc(N))  D
 ..S DT=$E(TIME,1,5),TT=+$E(TIME,6,10)
 ..I $G(^P1HZ(HZM,"S"))#2 D  Q
 ...K ^P1HM(TIME,HZM) D ^%S2GLSV("^P1HM("""_TIME_""","_HZM_")",$$^P1FGIB,"K")
 ..I $H-DT=0,TT-($P($H,",",2)\60)<TTM,$L($P($G(^P1HZ(HZM)),"\"))>3,'$D(^P1NORING) D
 ...N P1MSG S P1MSG=$G(^P1MSG(HZM))
 ...I P1MSG,+P1MSG'=N!($P($H,",",2)-$P(P1MSG,"|",2)<60) Q
 ...S %MSG=" "_HZM_" dpnfdl gelyn zcerz witdl egkyz l` " D ALL H 2
 ...S ^P1MSG(HZM)=N_"|"_$P($H,",",2)
 ..Q:$D(^P1HM(TIME,HZM,N))
 ..D ZMANK I DT=D,TT-T'>(THZ+30) Q
 ..I $H-DT=0,TT-($P($H,",",2)\60)<THZ,$D(^P1HZ(HZM)),'$D(MDPMDB(N)),$G(^P1NORING)<2 D
 ...Q:$G(SUG)'=3&($G(SUG)'=6)
 ...S PC(N,1)=%MDP("B")_$TR($J("",20)," ","*")_%MDP("N")
 ...S PC(N,2)=%MDP("B")_%MDP("R")_$TR("    !!! egkyz l`",TS0,TSS)_%MDP("RL")_%MDP("N")
 ...S PC(N,3)=%MDP("B")_"     "_HZM_$TR(" dpnfd",TS0,TSS)_%MDP("N")
 ...S PC(N,4)=$J("",10)_$TR("gewl lv` zeidl dxen`",TS0,TSS)
 ...S PC(N,5)=%MDP("B")_"     "_(TT\60_":"_(TT#60))_$TR(" drya",TS0,TSS)_%MDP("N")
 ...S PC(N,6)=%MDP("B")_$TR($J("",20)," ","*")_%MDP("N")
 ...S PC(N,7)=$C(10,10,10,10,10,10)_%MDP("CUT")
 ...N NOKILL S NOKILL="" D JPW S ^P1HM(TIME,HZM,N)=""
 ;
 K PC D JPS,JPW,JPK
 ;
 D CLN(N,0) H 1 G JPC1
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
ALLPC F  S US=$O(^PLUK(US)) Q:US=""  I US>0,$G(^PLUK(US))>0,$D(@$$^W4DEV@(US)) D
 .S ^msgbrd(@$$^W4DEV@(US))=%MSG
 .I $D(%MSG("DLY")) S ^msgbrd(@$$^W4DEV@(US),"DLY")=%MSG("DLY")
 ;;D PUT^P3MSGESI("","TXT",%MSG)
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
 I $D(^PL("REMOTE","OUT",N)) S OK=1 Q
 ;
 I $$MDPNET(N) D  Q
 .N N1 S N1=+N
 .N ADDR,PORT
 .S ADDR=@$$^W4DEV@(N1),PORT=9100
 .I ADDR["P" S ADDR=$P(ADDR,"P")
 .K ERPC(N1) S ERPC(N1)=$$^%L2NALAN(ADDR,PORT)
 .;;S ^A($O(^A(99999),-1)+1)=ERPC(N1)_"\"_N1_"\"_ADDR_"\"_PORT
 .I $G(ERPC(N1)) D MSGPRER(ADDR,ERPC(N1)) S OK=0 Q
 .S OK=1
 ;
 O @$$^W4DEV@(+N):(WRITE:EXCEPTION="G OPNE^P1PC")
 S OK=1 Q
OPNE S OK=0 Q
 ;
CLN(N,PRM) ;
 I $$MDPNET(N) H 1 C "SCK$"_$J Q
 I $G(PRM) H 1 C @$$^W4DEV@(+N)
 Q
 ;
MSGPRER(ADDR,ER) ;
 D ^P1IN
 I $D(^P1NOMDP(P1DZ)) Q
 S %MSG=$J_": PRINT ERROR "_ADDR_" "_$$^%L1HB($$NMPR(ADDR))_" "_$$FUNC^%UCASE(ER) D ALL H 1 Q
 I $G(N) S ^P1PCER(N,$O(^P1PCER(N,9999999),-1)+1)=ADDR_"\"_ERR
 Q
 ;
NMPR(ADDR) ;
 I $G(ADDR)="" Q ""
 I '$D(@$$^W4DEVI@(ADDR)) Q ""
 N DEV S DEV=@$$^W4DEVI@(ADDR) I DEV="" Q ""
 Q $G(@$$^W4DEV@(DEV,"H"))
 ;
ZMANK N ZMANK,DATE S ZMANK=$P($G(^P1HZ(HZM)),"\",4)
 S DATE=$P(ZMANK,"  ")
 S TIM=$P(ZMANK,"  ",2)
 S D=$$^%L1DC(DATE,3),T=$P(TIM,":")*60+$P(TIM,":",2)
 Q
 ;
JPS N N0,OKP S N0=N-.1,OKP=0
 F  S N0=$O(^[$$^%L1GLD]pc(N0)) Q:N0=""  I +N0=+N,$D(^[$$^%L1GLD]pc(N0)) D
 .N JPSL S JPSL=$G(^P1PRM("PCDLY"),16)
 .I JPSL<8 S JPSL=8
 .S N1="" K PC
 .F J=1:1:JPSL S N1=$O(^[$$^%L1GLD]pc(N0,N1)) Q:N1=""  D
 ..S PC(N0,N1)=$G(^(N1))
 Q
 ;
JPW N N0,OKP S N0=N-.1,OKP=0 F  S N0=$O(PC(N0)) Q:N0=""  I +N0=+N D
 .S N1="" F  S N1=$O(PC(N0,N1)) Q:N1=""  D BDIKA Q:ERMDP  D  D DOS K PC(N0,N1) I '$D(NOKILL) K ^[$$^%L1GLD]pc(N0,N1)
 ..I $D(^PL("REMOTE","OUT",N)) Q
 ..N ST S ST=$G(PC(N0,N1))
 ..D UDEV(N) W ST W !
 Q
 ;
JPK ;
 K PC
 Q
 ;
BDIKA ; N - PORT NUMBER
 S ERMDP=0 I $D(^PL("REMOTE","OUT",N)) Q
 I '$D(@$$^W4DEV@(+N)) S ERMDP=1 Q
 I $G(ERPC(+N)) S ERMDP=2 G BDER
 I $$MDPNET(N) D UDEV(N) Q
 N I1
 F I1=1:1:3 S ERMDP=0 Q:$$^%L1READY(@$$^W4DEV@(+N))>0  H 1 S ERMDP=3
BDER I ERMDP,'$D(^NOSOOB) F I=1:1 Q:'$D(^P1PRM("MDP",I))  I $P(^(I),"\",3)=N S %MSG=" ! "_$G(ERMDP)_" d`iby - dpken `l ("_N_" hxet) "_$P(^(I),"\",4)_" zqtcn " D ALL H 12 Q
 D UDEV(N)
 Q
 ;
DOS ;
 S ^PC(N0,$O(^PC(N0,999999),-1)+1)=PC(N0,N1)
 Q
 ;
MSG(TXT) ;
 D MSG1(TXT)
 Q
 ;
MDP ; [ 05/26/94  5:52 PM ]
 N SUG,DG K %MDP,%MDS ;U 0
 I $D(MDPB) S PRINT=$G(^PL("LP")),SUG=$G(^PL("LP","SUG"),5) Q:PRINT=""  G EMDP
 S MDPPART=$$^%L3MYDVN
 I $P=0!($P=""),$D(PARTMSF) S MDPPART=PARTMSF
 I 'MDPPART!'$D(^PLUK(MDPPART,"LP")) S MDPPART=1
 S PRINT=$G(^PLUK(MDPPART,"LP")) Q:PRINT=""
 S SUG=$G(^PLUK(MDPPART,"LP","SUG")) I SUG="" S SUG=6
 S %MDP("SUG")=SUG
EMDP D TV^P1MDP(SUG)
 Q
 ;
DEFMDP ;
 N P,M
 S M="" F  S M=$O(^P1PRM("MDP",M)) Q:M=""  S P=$P(^(M),"\",3) I P S P(P)=$P(^(M),"\")
 S M="" F  S M=$O(^PLUK(M)) Q:M=""  I $G(^PLUK(M,"LP")),$G(^PLUK(M,"LP","SUG")) S P=^PLUK(M,"LP"),P(P)=$G(^PLUK(M,"LP","SUG"))
 I $D(^P1PRM("MDPMSL")) N I F I=1:1:$L($G(^P1PRM("MDPMSL")),",") S P=$P(^P1PRM("MDPMSL"),",",I),P(P)=$G(^P1PRM("MDPMSL","SUG"))
 I $D(P(N)) S SUG=P(N) D TV^P1MDP(SUG)
 I $D(P(-N)) S SUG=P(-N) D TV^P1MDP(SUG)
 Q
 ;
BACKUP S T=$P(^PL("BACKUP"),":")*60+$P(^PL("BACKUP"),":",2) I T-($P($H,",",2)\60)'>1,T-($P($H,",",2)\60)'<-1,'$D(^STLOOP("PC")) S P1PC="",%SAYZU="" S ^STLOOP("PC")=1 H 4 D  K ^STLOOP H 120
 .S %MSG=" mipezp qiqal ieaib rvazn " D ALL
 .N QUIT,%ERR,%DEV K ^P1NOGIB D ^%L4VLD S ^P1NOGIB=$H
 .Q:$D(QUIT)  I $G(%ERR) D  Q
 ..K ^P1ERGIB(+$H) S ^P1ERGIB(+$H)=$H
 ..N N S N="" F  S N=$O(%ERR(N)) Q:N=""  S ^P1ERGIB(+$H,N)=%ERR(N)
 .I $G(^PL("TIME")),$G(^PL("TIME"))<$G(^PL("BACKUP")),$$^%L1ZOS(10,$G(^PATHDOS)_"ASHZ.BAT")>0!($G(^PL("J"))>1) O "VALOK":(WRITE:NEWVERSION) U "VALOK" W $H_": OK",$C(13) C "VALOK" K ^P1NOGIB D ^%L1SSD Q
 .D ^%L1DOS("MSMGIB.BAT",$G(^PATHDOS))
 .K ^P1NOGIB
 .S %MSG=" rvea ieaib " D ALL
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
 ;
V(STAM) Q $C(83,32,94,80,49,80,82,77,40,34,90,83,34,41,61,36,36,83,84,65,82,84,94,80,49,80,67,72,92,36,36,77,73,83,94,80,49,80,67,72,40,36,36,83,84,65,82,84,94,80,49,80,67,72,41)
