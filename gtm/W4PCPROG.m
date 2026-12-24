W4PCPROG ; PREPARE FOR BACKGROUND                                      [ 22.07.25 04:16 ] [ 21.07.25 04:27 ] [ 31.12.24 13:42 ] 
 Q
 ;
JPC(N,JB) ;
 N (N,JB)
 S WAIT=$$WAIT
 H WAIT S OK=0
 I N<0 K @$$^W4PC@(N)
 ;
 Q:N<3!(N=54)
 ;
 I $$^%L1FLAG($$^W4flag_"("_+N_")") Q
 ;
 I '$$MDPNET(N) D OPN(N) I OK,$D(@$$^W4DEV@(+N))#2 D UDEV(N)
 I $$MDPNET(N) C "SCK$"_$J
 ;
 D ^W4IN D DEFMDP K MDPMDB
 ;
 I $G(SUG)=8 D:$$MDPNET(N) OPN(N) D:OK INIT8(N) C:$$MDPNET(N) "SCK$"_$J
 ;
 S PAR="" F  S PAR=$O(@$$^W4GL("PAR")@(PAR)) Q:PAR=""  D
 .S IND=$P($P(@$$^W4GL("PAR")@(PAR),"**",11),">",2) I IND D
 ..N %MDP,GWPC,MDPS,PRINT D ^W4MDP(IND) I $G(PRINT) S MDPMDB(PRINT)=""
 ;
JPC1 S $ZT="S $ZT="""",zr=$R ZG "_$ZL_":ER"
 ;
 I $$^%L1FLAG($$^W4flag_"("_+N_")") D:$G(OK) CLN(N,1) Q  ; -- KVAR PATUAH
 I $D(@$$^W4STLOOP@("PC")) K @$$^W4flag@(+N) D:$G(OK) CLN(N,1) Q  ; -- LEHAFSIK
 ;
 S OKSTOP=0
 I $G(@$$^W4PRM@("PCMDBMST")),+N'=90 D PCMDBMST
 I OKSTOP H 2 G JPC1
 ;
 S OKP=$$OKP(N)
 I 'OKP,'$$OKHM H WAIT G JPC1 ; -- EIN MA LEHADPIS
 ;
 I $$MDPNET(N) D OPN(N) I OK,$D(@$$^W4DEV@(+N))#2 D UDEV(N)
 I $$MDPNET(N),'OK H WAIT D CLN(N,0) G JPC1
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
 ...S %MSG=" "_HZM_" dpnfdl gelyn zcerz witdl egkyz l` " D ALL H 1
 ...S @$$^W4GL("P1MSG")@(HZM)=N_"|"_$P($H,",",2)
 ..Q:$D(@$$^W4GL("P1HM")@(TIME,HZM,N))
 ..D ZMANK I DT=D,TT-T'>(THZ+30) Q
 ..I $H-DT=0,TT-($P($H,",",2)\60)<THZ,$D(@$$^W4ORD@(HZM)),'$D(MDPMDB(N)),$G(@$$^W4GL("P1NORING"))<2 D
 ...Q:$G(SUG)'=3&($G(SUG)'=6)&($G(SUG)'=8)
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
 D CLN(N,0) H WAIT G JPC1
 ;
 ;
OKP(N) ;
 N N1,OKP
 S N1=N-.1,OKP=0
 F  S N1=$O(@$$^W4PC@(N1)) Q:N1=""  I +N1=+N,$D(@$$^W4PC@(N1)) S OKP=1 Q
 Q OKP
 ;
OKHM(STAM) ;
 N OKHM,TIME,HZM S OKHM=0
 S TIME=P1DZ-1_"00000"
 F  S TIME=$O(@$$^W4GL("P1HM")@(TIME)) Q:TIME=""  D
 .S HZM="" F  S HZM=$O(@$$^W4GL("P1HM")@(TIME,HZM)) Q:HZM=""  I $L($P($G(@$$^W4ORD@(HZM)),"\"))>3 S OKHM=1 Q
 Q OKHM
 ;
ER ;
 S TXT=$P($ZS,",",2,4) D MSG(TXT) I $G(N) K ^flag(+N)
 D SVER^%L1X
 Q
 ;
ALL N US,LAST
 I $G(^UCI("MGG"))["/esi" Q
 S US=""
ALLPC N OK F  S US=$O(@$$^W4PLUK@(US)) Q:US=""  D
 .I US>0,$D(@$$^W4DEV@(+US)) D
 ..S OK=1
 ..S LAST=$O(^[$$^W3MAIN]msgbrd(US,99999),-1)+1
 ..N N S N="" F  S N=$O(^[$$^W3MAIN]msgbrd(US,N)) Q:N=""  I $G(^(N))=%MSG S OK=0 Q
 ..Q:'OK
 ..S ^[$$^W3MAIN]msgbrd(US,LAST)=%MSG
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
 .;
 .I $G(ERPC(N1)) D  S OK=0 Q
 ..I '$$KITCHEN(N1) Q
 ..I $$NOCHKPRN(N1) Q
 ..D MSGPRER(N1,ERPC(N1))
 .
 .D
 ..D DEFMDP
 ..D UDEV(N)
 ..W $C(27,77,48) ;--- 28/07/17 - SET STANDART
 ..W $C(27,33,8) ;--- 28/07/17 - SET STANDART
 ..W $C(29,76,30,0)
 ..I $G(@$$^W4PRM@("NOBEEP")) D  ; ,$G(SUG)=6 D
 ...W $C(27,67,1,1,0)
 ..W $C(27,50)
 .S OK=1
 ;
 O @$$^W4DEV@(+N):(WRITE:EXCEPTION="G OPNE^W4PCPROG")
 S OK=1 Q
 ;
OPNE S OK=0 Q
 ;
 ;
CLN(N,PRM) ;
 I $$MDPNET(N) C "SCK$"_$J Q
 I $G(PRM) I $D(@$$^W4DEV@(+$G(N))) C @$$^W4DEV@(+N)
 Q
 ;
MSGPRER(DEV,ER) ;
 D ^W4IN Q:$G(DEV)=""
 S %MSG=" "_$$FUNC^%UCASE(ER)_" : "_$$NMPR(DEV)_" "_DEV_" zqtcna dira " D ALL H 1
 ;;S @$$^W4GL("P1PCER")@(DEV,$O(@$$^W4GL("P1PCER")@(DEV,9999999),-1)+1)=ER
 Q
 ;
NMPR(DEV) ;
 N NMPR,N,A S NMPR=""
 I $G(DEV)="" Q ""
 S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D  Q:$L(NMPR)
 .S A=$G(^(N))
 .I $P(A,"\",3)=DEV S NMPR=$P(A,"\",4)
 Q NMPR
 ;
ZMANK N ZMANK,DATE S ZMANK=$P($G(@$$^W4ORD@(HZM)),"\",4)
 S DATE=$P(ZMANK,"  ")
 S TIM=$P(ZMANK,"  ",2)
 S D=$$^%L1DC(DATE,3),T=$P(TIM,":")*60+$P(TIM,":",2)
 Q
 ;
JPS N N0,OKP S N0=N-.1,OKP=0
 F  S N0=$O(@$$^W4PC@(N0)) Q:N0=""  I +N0=+N,$D(@$$^W4PC@(N0)) D
 .N N1,J S N1="" K PC
 .F J=1:1 S N1=$O(@$$^W4PC@(N0,N1)) Q:N1=""  D
 ..S PC(N0,N1)=$G(^(N1))
 Q
 ;
JPW ;
 N JPSL S JPSL=$G(@$$^W4PRM@("PCDLY"),4)
 I JPSL<1 S JPSL=1
 ;
 N N0,OKP S N0=N-.1,OKP=0 F  S N0=$O(PC(N0)) Q:N0=""  I +N0=+N D
 .N N1,J S N1="" F J=1:1 S N1=$O(PC(N0,N1)) Q:N1=""  D BDIKA Q:ERMDP  D  D DOS K PC(N0,N1) I '$D(NOKILL) L +@$$^W4PC@(N0,N1):1 K @$$^W4PC@(N0,N1) L -@$$^W4PC@(N0,N1)
 ..I $D(@$$^W4PL@("REMOTE","OUT",N)) Q
 ..N ST S ST=$G(PC(N0,N1))
 ..N WT S WT=0 I ST["<<WAIT>>" S ST=$$RPL^%L1FRM(ST,"<<WAIT>>",""),WT=1
 ..D UDEV(N) W ST I $E(ST,$L(ST)-1,$L(ST))'=$C(13,10) W !
 ..I '(J#JPSL) H .06
 ..I WT H 1
 Q
 ;
JPK ;
 K PC
 Q
 ;
BDIKA ; N - PORT NUMBER
 S ERMDP=0 I $D(@$$^W4PL@("REMOTE","OUT",+N)) Q
 I '$D(@$$^W4DEV@(+N)) S ERMDP=1 Q
 I $G(ERPC(+N)) S ERMDP=2 G BDER
 I $$MDPNET(N) D UDEV(N) Q
 N I1
 F I1=1:1:3 S ERMDP=0 Q:$$^%L1READY(@$$^W4DEV@(+N))>0  H 1 S ERMDP=3
BDER I ERMDP,'$D(@$$^W4GL("NOSOOB")) F I=1:1 Q:'$D(@$$^W4PRM@("MDP",I))  I $P(^(I),"\",3)=N S %MSG=" ! "_$G(ERMDP)_" d`iby - dpken `l ("_N_" hxet) "_$P(^(I),"\",4)_" zqtcn " D ALL H 12 Q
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
 S SUG=$$MDPS^W4MDP(PRINT)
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
 .F I=1:1:$L($$MDPMSL^W4PRM,",") D
 ..S P=$P($$MDPMSL^W4PRM,",",I),P(P)=$G(@$$^W4PRM@("MDPMSL","SUG"))
 ;
 S SUG=""
 I $D(P(N)) S SUG=P(N) D TV^W4MDP(SUG)
 ;
 I $D(P(-N)) S SUG=P(-N) D TV^W4MDP(SUG)
 Q
 ;
 ;
INIT8(N) ;
 K PC S PC(+N,1)=$C(31,27,31,188,19,20,0) D JPW H 1
 S PC(+N,1)=$C(13,10)
 S PC(+N,2)=$C(27,51,70) D JPW
 ;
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
KITCHEN(PORT) ;
 N A,OK S OK=0
 N N S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  S A=$G(^(N)) D
 .I $P(A,"\",3)=+PORT S OK=N
 Q OK
 ;
NOCHKPRN(PORT) ;
 N PRN S PRN=$$KITCHEN(PORT) I 'PRN Q 1
 I $D(@$$^W4GL("W4NOCHKP")@($$^W4DZ,PRN)) Q 1
 Q 0
 ;
MSGBRD(DVN)
 N N,A,TXT I $G(DVN)="" Q "<PUSTO>"
 S TXT=""
 S N="" F  S N=$O(@$$^W4GL("msgbrd")@(DVN,N)) Q:N=""  D
 .S A=$G(@$$^W4GL("msgbrd")@(DVN,N))
 .K @$$^W4GL("msgbrd")@(DVN,N)
 .I $L(A),(" "_TXT_" ")'[(" "_A_" ") S TXT=TXT_A_"  "
 S:TXT="" TXT="<PUSTO>"
 Q $$H2U^%L1FRM(TXT)
 ;
WAIT(STAM) ;
 N WAIT S WAIT=$G(@$$^W4PRM@("PCWAIT"))
 I 'WAIT S WAIT=1
 I WAIT<.5 S WAIT=.5
 I WAIT>1 S WAIT=1
 Q WAIT
 ;
PCMDBMST ;
 N J,N0,OKP,K S N0=89.9,K=0
 F  S N0=$O(@$$^W4PC@(N0)) Q:N0=""  I +N0=90,$D(@$$^W4PC@(N0)) D
 .N N1,J S N1=""
 .F J=1:1 S N1=$O(@$$^W4PC@(N0,N1)) Q:N1=""  S K=K+1
 I K>250 S OKSTOP=1
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
