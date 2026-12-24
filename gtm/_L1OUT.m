%L1OUT ; ^TMPS111 --> PRINTER, DISKET, DISPLAY                 [ 10.12.08 14:23 ] [ 05.11.08 19:24 ] [ 28.10.08 13:32 ]
 ; INPUT : %L1OUT("PRINTER") - PORT FOR PRINTER (2 = 51)
 ;         %L1OUT("SUG")     - PRINTER GROUP ( 3 - 3540, 4 - SENOR,5 - CITIZEN-90, 6 - CITIZEN-230)
 ;         %L1OUT("NOTST")   - NO ASK IF PRINTER OR KONAN IS READY
 ;         %L1OUT("WR") - "W" (WRITE) OR "A" (APPEND)
 ;         %L1OUT("FILE")    - FILE NAME ( OUTPUT TO DISKETT )
 ;         %L1OUT("DISK")    - DISK NAME ( A,B,...
 ;         $D(%L1OUT("DAF")) - PRINT PAGE NUMBER
 ;         %L1OUT("SM")      - LEFT PRINT SHIFT
 ;         %L1OUT("IND")     - GET LINE INDEX IN SCREEN VIEW (=2 - LINE:,POS:)
 ;         %L1OUT("KOT")#2   - CENTER HEADER
 ;         $D(%L1OUT("KOT",0)) -> %L1OUT -> %S2V
 ;         %L1OUT("KOT",I)   - HEADER'S LINES
 ;         %L1OUT("KOTDN",I)   - REPORT BOTTOM LINES
 ;-------------------------------------------------------------
 N (%UPRCOD,%XMSG,%XMSGN,%XMSGV,%L1OUT,%S2V,%HBRY,USTR,P1PC,A2HZG) D ^%L1C
 I $D(^TMPS111($J))<10 S %SAY=" mipezp oi` " X %XMSGV(1) Q
 I $D(%L1OUT("FILE")) S %NMFOUT=%L1OUT("FILE")
 S %L1DISK="" I $D(%L1OUT("DISK")) S %L1DISK=%L1OUT("DISK")
 S:'$D(USTR) USTR=3 I $D(%L1OUT("PRINTER")) S USTR=%L1OUT("PRINTER")
 ;
 D TS
 S PRT=$J
 ;
ZP C 51 G:$D(%L1OUT("PRINTER")) TP
 U 0 X %chista S %GET="3 - zqtcn , 2 - hwqic , 0 - jqn ++11,60,HH#0++1,E,I++023" D ^%L1GET G:%S=""!($G(%TO)="END") EP
 S USTR=%S
 I $G(A2HZG),'$G(^P1PRM("ASHMDPB")) D MDP^P1PC I $G(PRINT) S %L1OUT("PRINTER")=PRINT S:$G(%MDP("SUG")) %L1OUT("SUG")=%MDP("SUG") S A2HZG=2 G TP
 ;
TP I $$^%L1DISP(USTR) U USTR X %chista S %HBRY="" D  D ^%S2VIEW D RS2V G:$D(%L1OUT("PRINTER")) EP G ZP
   .I $D(%L1OUT("KOT",0))!$D(%L1OUT("S2V")) D
   ..N I2 S I2=0
   ..I $D(%L1OUT("S2V")),$D(%L1OUT("KOT"))#2 S ST=$J("",78-$L(%L1OUT("KOT"))\2)_%CLI_%L1OUT("KOT")_%CCL D PC S ST="" D PC S I2=I2+2
   ..I '$D(%L1OUT("S2V")),$D(%L1OUT("KOT"))#2 S ST=%L1OUT("KOT") D PC S ST="" D PC S I2=I2+2
   ..N N S N=.1 F  S N=$O(%L1OUT("KOT",N)) Q:N=""  I N S ST=%L1OUT("KOT",N) D PC S I2=I2+1
   ..I '$D(%S2V("VGR")) S %S2V("VGR")=I2+1
   ..I '$D(%S2V("LEFT")),$D(%L1OUT("SM")) S %S2V("LEFT")=%L1OUT("SM")
   ..I '$D(%S2V("IND")),$D(%L1OUT("IND")) S %S2V("IND")=%L1OUT("IND")
   ..K %S2V0 S N="" F  S N=$O(%S2V(N)) Q:N=""  S %S2V0(N)=%S2V(N)
   ..S N=.1 F I=1:1 S N=$O(%L1OUT("KOTDN",N)) Q:N=""  I N D
   ...S %XX=0,%YY=$G(%S2V("NGR"),24)+I
   ...I %YY<24 X %POSIC S $Y=%YY,$X=%XX S ST=%L1OUT("KOTDN",N) D PC
 ;
 S %BS=0 I USTR=2!(USTR=51) D SDRV D  I %BS G:$D(%L1OUT("PRINTER")) EP G ZP
 .I '$D(%L1OUT("NOTST")) D  I %TO="END" S %BS=1 Q
Z ..S %GET=" <ENTER> yiwdle "_%L1DISK_" opekl hwqic qipkdl `p " D N^%L1GET Q:$G(%TO)="END"
 ..I $$^%L1ZOS(9,%L1DISK)<0 S %SAY=" ! opek jeza hwqic oi` " X %XMSGV G Z
 .D SFILE Q:%BS  S USTR=51 D CUSTR(USTR)
 .O %NMFOUT::2 E  S %SAY=" FILE "_%NMFOUT_" IN USE ! " X %XMSGV(1) K %L1OUT("PRINTER") S %BS=1 Q
 .D UUSTR(USTR)
 ;
Z3 G:$D(USTR) Z31 S %GET=": zqtcn xtqn++6,70,HH#3++2,E,I" D ^%L1GET I %S=""!($G(%TO)="END") G ZP
 S USTR=%S
Z31 D ^%L1TS I USTR'=0,USTR'=51,USTR'=$P D  D ^%L1LPT Q:$G(%EROP)&$D(%L1OUT("PRINTER"))  G:$G(%EROP) ZP
 .I $G(%L1OUT("SUG")) S %L1LPT("SUG")=%L1OUT("SUG"),%L1OUT("DELAY")=1
 .I $G(%L1OUT("PRINTER1")) S %L1LPT("DEV")=%L1OUT("PRINTER1") Q
 .I $G(%L1OUT("PRINTER")) S USTR=%L1OUT("PRINTER"),%DEV="USTR" Q
 ;
 I '$D(%L1OUT("NOTST")),USTR'=2,USTR<51!(USTR>63) D  I $G(%TO)="END" D CUSTR(USTR) S USTR=0 G:$D(%L1OUT("PRINTER")) EP G ZP
 .S %GET=" d`ivil <ESC> e` <ENTER> ugl. dpken zqtcn m`d weca " D N^%L1GET
 ;
ZP1 D UUSTR(USTR) I '$D(%L1OUT("SUG")) S @("%L1OUT(""SUG"")="_%L1SUG)
 I '$D(TS0) D ^%L1TS
 S:'$G(%L1OUT("SUG")) %L1OUT("SUG")=5 D DEFMDP(%L1OUT("SUG"))
 ;;I $G(%L1OUT("SUG"))=5 W $C(18) I $D(%L1OUT("PRINTER","SMALL")) W $C(15)
 W %L1OUT("MDP","NOCOND") I $D(%L1OUT("PRINTER","SMALL")) W %L1OUT("MDP","COND")
 N I,I1,I2 S I=0,I2=0,DAF=0
 D SHAP
 F  S I=I+1 Q:'$D(^TMPS111(PRT,I))  D
 .N ST S ST=^(I) S I1=I I $E(ST)="#" H 1 S I2=0 F I1=I+1:1 Q:'$D(^TMPS111(PRT,I1))  Q:^(I1)'?.P
 .Q:'$D(^TMPS111(PRT,I1))  S STOLD=^(I1)
 .S I=I1 S I2=I2+1 I '(I2#18) I USTR'=3,USTR<51!(USTR>63) H 1 ;;$S($D(%L1OUT("PRINTER","SMALL")):18,1:7)
 .I $E(ST)="#",USTR'=51 W %L1OUT("MDP","PG"),%L1OUT("MDP","CUT") D SHAP
 .S ST=$TR($TR(STOLD,TS0,TSS),TS1,TSS) D PC
 .Q
 S N=.1 F I=1:1 S N=$O(%L1OUT("KOTDN",N)) Q:N=""  I N D
 .S ST=$TR($TR(%L1OUT("KOTDN",N),TS0,TSS),TS1,TSS) D PC
 I %L1OUT("SUG")'=5,'$G(A2HZG) W %L1OUT("MDP","PRG"),%L1OUT("MDP","CUT"),%L1OUT("MDP","PRG")
 I $G(USTR)'=0,$G(USTR)'=$P,$G(USTR)'=51 S %DEV="USTR" D CLOSE^%L1LPT
 C 51 G:$D(%L1OUT("PRINTER")) EP G ZP
EP K %L1OUT,%S2V
 I '$$^%L1DISP($G(USTR)) D CUSTR(USTR)
 Q
RS2V ;
 N N K %S2V S N="" F  S N=$O(%S2V0(N)) Q:N=""  S %S2V(N)=%S2V0(N)
 Q
PC ;
 I $D(%L1OUT("SM")) S ST=$J("",%L1OUT("SM"))_ST
 S ST=$TR(ST,"#_","")
 I '$D(TS)!'$D(TS0) D TS
 I USTR=51 W $TR($TR(ST,TS0,TSS),TS1,TSS),! Q
 ;;I USTR D  W $TR(ST,TS0,TSS),! Q
 I '$$^%L1DISP(USTR) D  W ST,! Q
 .S ST=$$CLST^%L1FRM(ST,%L1OUT("MDP","B"),%L1OUT("MDP","N"))
 .N N S N="" F  S N=$O(%CV(N)) Q:N=""  S ST=$$RPL^%L1FRM(ST,%CV(N),"")
 .N N S N="" F  S N=$O(%CV(N)) Q:N=""  S ST=$$RPL^%L1FRM(ST,$TR(%CV(N),TS0,TSS),"")
 .N N S N="" F  S N=$O(%CV(N)) Q:N=""  S ST=$$RPL^%L1FRM(ST,$TR(%CV(N),TS1,TSS),"")
 W $TR($TR(ST,%TES1,%TES2),%TEN,%THB),! Q
 Q
SDRV ;ASK DRIVE, RESET DEFAULT IF %SFLG
 ;-- OUT : %L1IDISK
 S %BS=0 U 0 Q:$D(%L1DISK)
 S %FL="",%GET=":(A,B,C,D) opek my++6,70,HH,,R#"_$G(%L1DISK,"A")_"++1,E,I" D ^%L1GET I %S=""!($G(%TO)="END") S %BS=1 Q
 S %L1DISK=%S
 I $$^%L1ZOS(9,%L1DISK)<0 S %SAY=" ! opek jeza hwqic oi` " X %XMSGV(1) K %L1DISK G SDRV
 Q
SFILE ;
 ;-- OUT : %NMFOUT
 S %BS=0 U 0 Q:$D(%NMFOUT)
 S %GET=" :uaewd my++6,45,HH#++20,E,I,,R" D ^%L1GET I %S=""!($G(%TO)="END") S %BS=1 Q
 S %NMFOUT=%S Q:%NMFOUT'[":"
 I %L1DISK'=$P(%NMFOUT,":") S %SAY=" d ` i b y " X %XMSGV(1) K %NMFOUT G SFILE
 S %NMFOUT=$P(%NMFOUT,":",2) I %NMFOUT=""  W *7 S %BS=1
 Q
SHAP ;
 N SM I $D(%L1OUT("SM")) S SM=%L1OUT("SM") K %L1OUT("SM")
 ;;I USTR,USTR<51!(USTR>53),'$D(%L1LPT("ARX")) H 3
 D SHAP1
 S I2=2 I $D(%L1OUT("DAF")) S DAF=DAF+1 S ST=$TR($TR(" "_DAF_" sc",TS0,TSS),TS1,TSS) D PC S I2=3
 I $D(%L1OUT("KOT")) D
 .I $D(%L1OUT("KOT"))#2 D
 ..N ST,ST1 S ST1=$TR($J("",$L(%L1OUT("KOT")))," ","-")
 ..;S ST=%L1OUT("KOT") D:$D(%L1OUT("S2V"))  D PC S I2=I2+1
 ..S ST=%L1OUT("KOT") D  D PC S I2=I2+1
 ...I '$$^%L1DISP(USTR),$D(%L1OUT("MDP","B")) S ST=%L1OUT("MDP","B")_$TR($TR($$CENTRB^%L1FRM(ST,%L1OUT("MDP","GWPC")),TS0,TSS),TS1,TSS)_%L1OUT("MDP","N") Q
 ...S ST=%CLI_$$CENTR^%L1FRM(ST,%L1OUT("MDP","GWPC"))_%CCL
 .N N S N="" F  S N=$O(%L1OUT("KOT",N)) Q:N=""  S ST=$TR($TR(%L1OUT("KOT",N),TS0,TSS),TS1,TSS) D PC S I2=I2+1
 I $D(SM) S %L1OUT("SM")=SM
 Q
SHAP1 ;
 Q:$D(%L1OUT("ARX"))
 I $G(%L1OUT("LOGO")) D
 .N %I,ST F %I=1:1:%L1OUT("LOGO") S ST="" D PC
 N ST,%AT S %TIM=$ZD($H,"24:60") S ST=" "_$TR($TR($$^%L1DC($H,1)_"  "_%TIM_" "_$$^%L1DC($H,9)_" mei : d`ved onf",TS0,TSS),TS1,TSS) D PC
 S %AT=$$^%L1HEAD("") I '$$^%L1DISP(USTR) S %AT=$TR($TR(%AT,TS0,TSS),TS1,TSS)
 I '$$^%L1DISP(USTR),$G(%L1OUT("SUG"))=7,$L(%AT) S ST=%CLI_$$CENTR^%L1FRM($TR($$SPC^%L1FRM(%AT),"#_",""),%L1OUT("MDP","GWPC"))_%CCL D PC S ST="" D PC Q
 I $L(%AT),USTR,USTR<51!(USTR>53),$D(%L1OUT("MDP","B")) S ST=%L1OUT("MDP","B")_$TR($TR($$CENTRB^%L1FRM($TR(%AT,"#_",""),%L1OUT("MDP","GWPC")),TS0,TSS),TS1,TSS)_%L1OUT("MDP","N") D PC S ST="" D PC Q
 I $L(%AT) S ST=%CLI_$$CENTRB^%L1FRM($TR(%AT,"#_",""),%L1OUT("MDP","GWPC"))_%CCL D PC S ST="" D PC
 Q
TS ;
 S TS=$C(68) F J=69:1:94 S TS=TS_$C(J)
 S TS0=$C(96) F J=97:1:122 S TS0=TS0_$C(J)
 S TS1=$C(160) F J=161:1:186 S TS1=TS1_$C(J)
 S TSS=$C(128) F J=129:1:154 S TSS=TSS_$C(J)
 S TSE=$C(64) F J=65:1:90 S TSE=TSE_$C(J)
 Q
DEFMDP(MDPS) K %L1OUT("MDP") S %L1OUT("MDP","BEEP")=""
 S MDPS=$TR(MDPS," ","")
 I MDPS=1 D
 .S %L1OUT("MDP","B")=$C(30),%L1OUT("MDP","N")=$C(31),%L1OUT("MDP","R")=$C(18)
 .S %L1OUT("MDP","RL")="",%L1OUT("MDP","P")=$C(7),%L1OUT("MDP","BEEP")="",%L1OUT("MDP","CUT")="",%L1OUT("MDP","GWPC")=40,%L1OUT("MDP","PRG")=$C(10,10,10,10,10,10),%L1OUT("MDP","PG")=%L1OUT("MDP","PRG") ; CITIZEN 3530
 .S %L1OUT("MDP","COND")="",%L1OUT("MDP","NOCOND")=""
 I MDPS=2 D
 .S %L1OUT("MDP","B")=$C(14),%L1OUT("MDP","N")=$C(20),%L1OUT("MDP","R")=$C(27,52),%L1OUT("MDP","RL")=$C(27,53)
 .S %L1OUT("MDP","P")=$C(29),%L1OUT("MDP","BEEP")="",%L1OUT("MDP","CUT")="",%L1OUT("MDP","PRG")=$C(10,10,10,10,10,10),%L1OUT("MDP","PG")=%L1OUT("MDP","PRG"),%L1OUT("MDP","GWPC")=22 ;-- STAR-24
 .S %L1OUT("MDP","COND")="",%L1OUT("MDP","NOCOND")=""
 I MDPS=3 D
 .S %L1OUT("MDP","B")=$C(14),%L1OUT("MDP","N")=$C(15),%L1OUT("MDP","R")=$C(19),%L1OUT("MDP","RL")=""
 .S %L1OUT("MDP","P")=$C(7),%L1OUT("MDP","BEEP")=$C(30),%L1OUT("MDP","CUT")=$C(27,80,0),%L1OUT("MDP","GWPC")=40,%L1OUT("MDP","PRG")=$C(10,10,10,10,10,10),%L1OUT("MDP","PG")=%L1OUT("MDP","PRG") ;-- CITIZEN 3540,3541
 .S %L1OUT("MDP","COND")="",%L1OUT("MDP","NOCOND")=""
 I MDPS=4 S %L1OUT("MDP","B")=$C(27,87,49),%L1OUT("MDP","N")=$C(27,87,48),%L1OUT("MDP","R")="" D
 .S %L1OUT("MDP","RL")="",%L1OUT("MDP","P")=$C(27,112,50,50),%L1OUT("MDP","CUT")=$C(27,105),%L1OUT("MDP","GWPC")=40,%L1OUT("MDP","PRG")=$C(10,10,10,10,10,10),%L1OUT("MDP","PG")=%L1OUT("MDP","PRG") ;-- CITIZEN 3540,3541 ;-- SENOR
 .S %L1OUT("MDP","COND")="",%L1OUT("MDP","NOCOND")=""
 I MDPS=5 S %L1OUT("MDP","B")=$C(27)_"W1",%L1OUT("MDP","N")=$C(27)_"W0",%L1OUT("MDP","R")="" D
 .S %L1OUT("MDP","RL")="",%L1OUT("MDP","P")="",%L1OUT("MDP","CUT")="",%L1OUT("MDP","GWPC")=80,%L1OUT("MDP","PRG")=$C(10,10,10,10,10,10),%L1OUT("MDP","PG")=$C(13,12) ;-- CITIZEN 3540,3541 ;-- CITIZEN 90,240
 .I $D(%L1OUT("PRINTER","SMALL")) S %L1OUT("MDP","GWPC")=128
 .S %L1OUT("MDP","COND")=$C(15),%L1OUT("MDP","NOCOND")=$C(18)
 I MDPS=6 S %L1OUT("MDP","B")=$C(27,33,40),%L1OUT("MDP","N")=$C(27,33,8),%L1OUT("MDP","R")="" D
 .S %L1OUT("MDP","RL")="",%L1OUT("MDP","P")=$C(27)_"p"_$C(0)_"14",%L1OUT("MDP","CUT")=$C(27)_"m",%L1OUT("MDP","GWPC")=40,%L1OUT("MDP","PRG")=$C(10,10,10,10,10,10),%L1OUT("MDP","PG")=%L1OUT("MDP","PRG") ;-- CITIZEN 3540,3541
 .S %L1OUT("MDP","COND")="",%L1OUT("MDP","NOCOND")=""
 ;;I MDPS=7 S %L1OUT("MDP","B")=$C(27)_"(s3B",%L1OUT("MDP","N")=$C(27)_"(s0B",%L1OUT("MDP","R")="" D
 I MDPS=7 S %L1OUT("MDP","B")="",%L1OUT("MDP","N")="",%L1OUT("MDP","R")="" D
 .S %L1OUT("MDP","B")=$C(27)_"(s3B",%L1OUT("MDP","N")=$C(27)_"(s0B"
 .S %L1OUT("MDP","RL")="",%L1OUT("MDP","P")="",%L1OUT("MDP","CUT")="",%L1OUT("MDP","GWPC")=80,%L1OUT("MDP","PRG")=$C(10,10,10,10,10,10),%L1OUT("MDP","PG")=$C(12)
 .;;S %L1OUT("MDP","N")=$C(27)_"&k2S",%L1OUT("MDP","B")=$C(27)_"&k4S"
 .;;S %L1OUT("MDP","COND")=$C(27)_"(s17H",%L1OUT("MDP","NOCOND")=$C(27)_"(s12H"
 .S %L1OUT("MDP","COND")=$C(27)_"(s16H",%L1OUT("MDP","NOCOND")=$C(27)_"(s10H"
 Q
UUSTR(N) ;
 I $$MDPNET(N) U "SCK$"_$J Q
 U N:(NOWRAP)
 Q
MDPNET(N) ;
 I $G(N)?1N.N1"."1N.E Q 1
 Q 0
CUSTR(N) ;
 I $$MDPNET(N) H 1 C "SCK$"_$J Q
 H 1 C N
 Q
