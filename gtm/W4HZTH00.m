W4HZTH ; HAZAGAT TEUDAT MISHLOAH & HESBONIT                                                  [ 31.10.12 10:19 ] [ 30.08.12 17:44 ] [ 29.08.12 08:49 ]
 N (JB,%ARG,%REM,HZM,GLBV,GLBV1,%SCV,USK,P1HZHB,P1HZTM,P1HZHB1,P1HZHB2,P1HZHB3,P1HZHB5,BLIPR,MAKOR,TMASR,HSBENG,P1HZMM,PRBIT)
 N $ZT S $ZT="ZG "_$ZL_":SVER^%L1X"
 ;
 D ^W4IN,^W4INP D ^W4MDPPC
 ;
 I $G(P1HZHB1)="M",$G(@$$^W4PRM@("MDPMSL")) D ^W4MDPMSL($G(P1HZHB1("MSL")))
 ;
 I $D(P1HZHB1),P1HZHB1=1 D ^W4MDPJRF($P(@$$^W4ORD@(HZM),"\"))
 ;
 S LINEPC="S TXT="""" D S11"
 I '$D(%MDP) Q
 ;;**;; I '$D(%MDP) U 0 S %SAY=" ! "_$P_" seqnl zxcben `l zqtcn " X %XMSGV(1) K @$$^W4MAIN("TMPS111") Q
 ;
 I $G(%MDP("SUG"))=7!($G(%MDP("SUG"))=5) D  S ST=$G(%MDP("NOCOND")) D S12
 .S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 ;
 S %SCRN=HZSCR S I=0,SM=0 K PRINTF L +@$$^W4PC@(PRINT):2
 I %MDP("GWPC")=80 S SM=10
 ;
 I $G(@$$^W4PRM@("LOGOMDP")) D
 .S @$$^W4MAIN("TMPS111")@(.1)=$C(28)_"p"_$C(1)_$C(1)
 ;
 I $E($$HZMLAK^W4HZMST(HZM))="W" D
 .S TXT=$G(%MDP("B"))_"!! hpxhpi` zpnfd !!"_$G(%MDP("N")) D S1
 ;
 D ST ;-- PRINT HEADER ( FROM P1HZTM )
 K @$$^W4MAIN("TMPS111") S SM=0
 ;
 I %MDP("GWPC")=80 D
 .S (TXT,TXT1)="      dxrd        :  mekq  :  xign  : zenk :         hixt xe`ze cew        "
 .S TXT=$TR($J("",$L(TXT1))," ","-") D S1
 .S TXT=TXT1 D S1
 .S TXT=$TR($J("",$L(TXT1))," ","-") D S1
 ;
 S ERMDP=0,NP=0 S NMB=$P(@$$^W4ORD@(HZM),"\")
 S NOMH=0 I $D(P1HZTM),$$^W4MSL(NMB),$$SHIVUK^W4L(NMB) S NOMH=1
 I $G(TMASR) S NOMH=1
 I $D(P1HZHB),$G(@$$^W4ORD@(HZM,"HSBENG")) S HSBENG=""
 ;
2 ;
21 G:$D(BLIPR) 22
 ;
 I $D(P1HZHB1("R")) D RIKUZQ G END ;------- RIKUZ LEFI KAMUT (BE-52)
 ;
 ;------- HADPASAT HESHBONIT RIKUZ -----
 ;
 I $G(@$$^W4PRM@("HSBRKZ")),$G(P1HZHB1)'="M",$G(P1HZHB1)'="B" D PCHSBRKZ G 210
 ;
 ;--------- HADPASAT TLUSH BITUL
 I $G(P1HZHB1)="B" D PCTLBIT G END
 ;
 ;--------- HADPASAT HESB. RAGILA
 ;
 F N1=$S($G(P1HZHB1)="M"&$G(P1HZMM):P1HZMM,1:1):1 Q:'$D(@$$^W4ORD@(HZM,N1))  D
 .S (ST,STHZ)=$G(^(N1))
 .K ADOM S SUMT=0,ERMDP=0 S REF=$$^W4ORD_"(HZM,N1)"
 .I $D(^(N1))>9 X LINEPC
 .D LINE Q:ERMDP
 .S N2="" K PRINTF1,N3
 .
 .F P1H=1:1 S N2=$O(@$$^W4ORD@(HZM,N1,N2)) Q:N2=""  S ST=$G(^(N2)) D:$D(^(N2))<10 LINE2 D
 ..S N3="" F P1H1=1:1 S N3=$O(@$$^W4ORD@(HZM,N1,N2,N3)) Q:N3=""  S ST=$G(^(N3)) D LINE3
 .
 .I $D(PRINTF1) D
 ..I $D(@$$^W4GL("P1EZA")@(+$P(STHZ,"\"))) D  Q
 ...S TXT=$TR($J("",%MDP("GWPC")-7)," ","-") D S1
 ..I '$G(@$$^W4PRM@("NOKOTTSF")) S TXT=$TR($J("",%MDP("GWPC")-7)," ","-") D S1
 ..I '$$NOPIZA^W4P(+$P(STHZ,"\")) D
 ...S TXT=$J(KAM*SUMT,7,2)
 ...S TXT=TXT_$S(KAM>1!(KAM<-1):" ="_$J(SUMT,6,2)_" X "_$J(KAM,3),1:"")
 ...S TXT=TXT_": zetqez k""dq" D S1
 .
 .I P1H>1!($G(P1H1)>1) S TXT="" D S1
 ;
 ;
210 ;--------------- HEARA ----------------------------
 I $D(P1HZTM)!$D(P1HZHB1),$$^W4MSL(NMB)!$G(@$$^W4PRM@("HRA2")) D
 .S HRA2=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\") Q:'$L(HRA2)
 .S TXT("R")="",TXT=$TR($J("",%MDP("GWPC")-3)," ","-") D S1
 .S TXT("R")="",TXT=$J(HRA2,33) D S1
 ;
 S TXT("R")="",TXT=$TR($J("",%MDP("GWPC")-3)," ","-") D S1
 ;
 I $D(@$$^W4GL("PRTBH")) S OKBH=0 D
 .N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D  Q:OKBH
 ..S PAR=$P($G(^(I)),"\") I $L(PAR),$D(@$$^W4GL("PRTBH")@(PAR)) S OKBH=1
 .I OKBH S TXT="* dgpd `ll - ziakeka mipneqn mihixt *" D S1 S TXT="" D S1
 ;
 ;------------------ HELEK TAHTON ----------------------
 ;
22 D HEADN
 ;
 I $D(@$$^W4ORD@(HZM,"PCMVC")) D ^W4PCMVC
 ;
 ;;S MAC1=$$^W4ORD_"(HZM)",MAC2=$$^W4GL("P1HZ0")_"(HZM)" D ^%S1GC1 ; -- GIBUY
 ;;S @$$^W4GL("P1HZ0")=$G(@$$^W4ORD)
 ;
 I $D(P1HZHB)!$D(P1HZHB2),$$^W4DLPK(NMB) D  I $G(@$$^W4PRM@("TAWS")) K BLIPR,P1HZHB,P1HZHB2 S P1HZTM="S",NOMH=1 D HEADS,HEAD4 G 2 ;--- SEFAH
 .S MZMNM=$G(@$$^W4ORD@(HZM,"MZMNM"))
 .;;**;;I $G(@$$^W4PRM@("SEFAHNM")),$G(@$$^W4ORD@(HZM,"MZMNM"))="" S %GET="oinfnd my++24,60,HH,,,C#++12,H,I" D ^%L1GET S MZMNM=%S I %S'="",%TO="" S @$$^W4ORD@(HZM,"MZMNM")=%S
 ;
 I $G(P1HZTM)="S" K P1HZTM
 ;
END L  Q
 ;-------------------- END OF BODY -----------------
 ;
 ;
HEAD2 ;
 S TXT=" 4 : 3 : 2 : 1 :--- ztqez xe`z ---:"
 I $D(HSBENG) S TXT=" 4 : 3 : 2 : 1 :--- SUPPLEMENTS --:"
 D S1
 Q
 ;
HEAD3 ;
 Q:$G(@$$^W4PRM@("NOKOTTSF"))
 S TXT=":------------------ ztqez xe`z ---:"
 I %MDP("GWPC")=80 S TXT="-------------------------------   zetqez   ------------------------------"
 I $D(HSBENG) S TXT=":----------- SUPPLEMENTS ---------:"
 D S1
 Q
 ;
HEAD4 ;
 S TXT=": zenk :----------- dgex` hext -----:"
 I %MDP("GWPC")=80 S TXT="------------------------------- dgex` hexit ------------------------------"
 I $D(HSBENG) S TXT=": QUAN :--------- LUNCH ITEMS ------:"
 D S1
 Q
 ;
 ;
HEADS ;----------------------- PRINT SEFAH -----------
 I $G(@$$^W4PRM@("MDPSEF")) D  ; -- TO SPECIAL PRINTER
 .S PRINT=@$$^W4PRM@("MDPSEF")
 .N SUG S SUG=$G(@$$^W4PRM@("MDPSEF","SUG"),6)
 .S %MDP("SUG")=SUG
 .D TV^W4MDP(SUG)
 .N PCN,TXT,ST S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 .S TXT=$G(%MDP("BEEP"))_$G(%MDP("BEEP")),ST=TXT D S11
 ;
 S TXT=%MDP("B")_%MDP("R")_"* * *  g t q  * * *"_%MDP("RL")_%MDP("N") D S11
 S TXT="" D S11
 ;
 I $G(@$$^W4ORD@(HZM,"ETHB")) D
 .S TXT=%MDP("B")_$J($G(@$$^W4ORD@(HZM,"ETHB")),6)_" zipeaygl "_%MDP("N") D S11
 ;
 I $G(@$$^W4ORD@(HZM,"ETHB2")) D
 .S TXT=%MDP("B")_$J(+$G(@$$^W4ORD@(HZM,"ETHB2")),6)_" i`xy` oeaygl "_%MDP("N") D S11
 ;
 S TXT=%MDP("B")_$J(HZM,9)_" dpnfd"_%MDP("N") D S11 S TXT="" D S11
 ;
 I $L($G(MZMNM)) D
 .S TXT=%MDP("B")_$J(MZMNM,12)_": oinfnd"_%MDP("N") D S11 S TXT="" D S11
 ;
 I $G(MKBL) D
 .S TXT=%MDP("B")_$J($$SHORT^W4NAME(MKBL),12)_": cilwnd"_%MDP("N") D S11
 .S TXT="" D S11
 ;
 N %TIM
 S %TIM=$ZD($H,"24:60") S TXT=%TIM_" "_$$^%L1DC($H,1)_" : dwtd onf" D S11
 Q
 ;
 ;
HEADN ;----------------- HAZAGAT TASHLUMIM & KOTERET TAHTONA
 D GET(HZSCR,GLBV)
 I %MDP("GWPC")=80 S SM=14
 I $D(P1HZHB2),$G(TMASR) G HEADNA
 I NOMH D SLH,CUT Q
 N %SCRN S %SCRN=HZSCR
 ;
 N T S T=0 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .S T=T+$P(^(I),"\",7)
 ;
 I $D(P1HZHB1)!($D(P1HZHB2)&'$D(BLIPR))!$D(P1HZHB3)!$$^W4DLPK(NMB)!$D(P1HZTM)!($D(P1HZHB)&'$D(BLIPR)) D
 .I '$D(HSBENG) D  ; -- HEBREW
 ..S TXT=%MDP("B")_$J(T,7,2)_" :  k""dq"_%MDP("N") D S1
 ..
 ..I DMSH D
 ...S TXT=%MDP("B")_$J(DMSH,7,2)_" : "_$S($$^W4MSL(NMB):"gelyn ",1:"zexiy ")
 ...S TXT=TXT_$S($G(DMSAH):$J(DMSAH,1,1)_"%",1:"inc")_%MDP("N") D S1
 ..
 ..I HNHAH D
 ...N HNHA S HNHA=$$HNHA^W4HZMST(HZM) I HNHA<0 S HNHA=-HNHA
 ...S TXT=%MDP("B")_$J(HNHA,7,2)_" = "_$J($S(HNHAH>0:HNHAH,1:-HNHAH),6,1)_"% "
 ...I HNH>0 S TXT=TXT_"dgpd"_%MDP("N")
 ...I HNH<0 S TXT=TXT_"zexiy inc"_%MDP("N")
 ...S TXT("R")=1 D S1
 ..
 ..I $$LKHNH^W4HZMST(HZM) D  ; -- HANAHAT LAKUAH
 ...N LKHNH S LKHNH=$$LKHNH^W4HZMST(HZM)
 ...S TXT=%MDP("B")_$J(LKHNH,7,2)_" :(g""y)"
 ...S TXT=TXT_" dtwd zegpd"_%MDP("N"),TXT("R")=1 D S1
 ..
 ..I $$HNH1^W4HZMST(HZM) D  ; -- HANAHOT NOSAFOT
 ...N HNH1 S HNH1=$$HNH1^W4HZMST(HZM)
 ...S TXT=%MDP("B")_$J(HNH1,7,2)_" :(g""y)"
 ...S TXT=TXT_"ztqep dgpd"_%MDP("N"),TXT("R")=1 D S1
 ..
 ..I HNH!DMSH S TXT=%MDP("B")_$J(TSHL,7,2)_" : llek k""dq"_%MDP("N") D S1
 .
 .
 .I $D(HSBENG) D  ; ----- ENGLISH
 ..S TXT=%MDP("B")_"TOTAL : "_$J(T,7,2)_" NIS"_%MDP("N") D S1
 ..
 ..I DMSH S TXT=%MDP("B")_"NIS "_$J(DMSH,7,2)_" : SERVICE"_%MDP("N") D S1
 ..
 ..I HNHAH D
 ...S TXT=%MDP("B")_"DISCOUNT "_$J(HNHAH,6,1)_"% = "_$$HNHA^W4HZMST(HZM)_" NIS",TXT("R")=1 D S1
 ..
 ..I $$HNH1^W4HZMST(HZM) D
 ...N HNH1 S HNH1=$$HNH1^W4HZMST(HZM)
 ...S TXT=$S(HNH>0:"DISCOUNT",1:"ADDIT.")_%MDP("N"),TXT("R")=1 D S1
 ...S TXT=%MDP("B")_$J($S(HNH1>0:HNH1,1:-HNH1),7,2)_" NIS "
 ..
 ..I DMSH!HNH S TXT=%MDP("B")_$J(TSHL,7,2)_" NIS "
 ;
 ;
 N VT S VT=$J("",5)
 ;
 I SHUL!SHULA,SHUL+SHULA'<TSHL D  ;--- SHULAM BSUG TASHLUM EHAD
 .I SHUL'>(MZM+ODEF),SHUL'<0,'SHULA S VT=$S($D(HSBENG):"CASH",1:"onefn")
 .I SHUL=CHK,'SHULA S VT=$S($D(HSBENG):"  wiy",1:"CHECK")
 .I SHUL=CA,'SHULA S VT=$S($D(HSBENG):"CR.CARD",1:"  `""k")
 .I SHUL=TL,'SHULA S VT=" yelz"
 .I SHULA,'SHUL S VT=$S($D(HSBENG):"CREDIT",1:" dtwd")
 ;
 ;
 I $D(P1HZHB3)!$D(P1HZHB)!$D(P1HZHB1) D  ;--- HESBON OR HESHBONIT
 .;----------- IGUL ---------------
 .I $G(MAKOR)!$D(P1HZHB1),$G(@$$^W4PRM@("IGUL")),+TSHL\1'=+TSHL&($G(@$$^W4PRM@("IGUL"))=1)!($G(@$$^W4PRM@("IGUL"))=2&(+TSHL'=$J(TSHL,1,1))),TSHL-SHUL-SHULA<-1!(TSHL-SHUL-SHULA>1) D
 ..N PUTHNH D ^W4IGUL I HNH2 D
 ...N HNH S HNH=$$HNH^W4HZMST(HZM)+HNH2
 ...F PUTHNH="HNH2","HNH","TSHL" D
 ....D PUT^W4SCREF($$^W4ORD_"(HZM)","P1HZMS",1,PUTHNH)
 ...I $$D^W3TMPORD(JB)=11 D  ; -- ???
 ....F PUTHNH="HNH","TSHL" D
 .....D PUT^W3HZMST(HZM,PUTHNH,$G(@PUTHNH))
 .
 .I $G(HNH2),'SHUL!'SHULA!'$D(P1HZHB) D
 ..S TXT=%MDP("B")_$J(-HNH2,7,2)_" : "_$S($D(HSBENG):"ROUND.",1:"lebir")_%MDP("N") D S1
 .
 .Q:$D(P1HZHB1)
 .
 .;----------------- HAKAFA, LIFN MAM ------
 ;
 I SHUL!'SHULA D  ; ------------- LE TASHLUM ----
 .;;S TXT=%MDP("B")_$J(TSHL-SHULA+TIP,7,2)_$S($D(HSBENG):" : DUE",1:" :  melyzl")_%MDP("N") D S1
 .S TXT=%MDP("B")_$J(TSHL+TIP,7,2)_$S($D(HSBENG):" : DUE",1:" :  melyzl")_%MDP("N") D S1
 ;
 ;
 I $D(P1HZTM),'$G(NOMH) D  ; -------------- TEUDAT MISHLOAH
 .I SHULA S TXT=$J("",15)_$J(SHULA,7,2)_" dtwd" D S1
 .I $G(CA),CA<TSHL S TXT=$J("",15)_$J(CA,7,2)_"     `""k" D S1
 .N VT S VT=$S($G(CODTS)=2:"  wiy",1:"onefn")
 .I TSHL-SHULA-$G(CA)>0 D
 ..S TXT=$J("",15)_$J(TSHL-SHULA-$G(CA),7,2)_" "_VT D S1
 ;
 I $D(P1HZHB3),TSHL-SHULA+TIP D  ;---- FIKTIV. HMK (MISHLOHIM) - SUGEI TASHLUM
 .S TXT=%MDP("B")_$J(TSHL-SHULA+TIP,7,2)_" : "_%MDP("N")_VT_%MDP("B")_" mley"_%MDP("N") D S1
 .I $G(CA) S TXT=$J("",18)_$J(CA,7,2)_"     `""k" D S1
 .N VT I $G(CODTS)=1 S VT="  onefn"
 .I $G(CODTS)=2 S VT="    wiy"
 .I TSHL-SHULA-$G(CA)>0.5 D
 ..S TXT=$J("",18)_$J(TSHL-SHULA-$G(CA),7,2)_"   "_VT D S1
 ;
 ;
 I '$D(P1HZTM),'$D(P1HZHB3),SHUL+ODEF+ODEFTL D  ; -- HESBON OR HESBONIT
 .I '$D(HSBENG) D
 ..S TXT=%MDP("B")_$J(SHUL+ODEF+ODEFTL,7,2)_" : "_%MDP("N")
 ..N ZG S ZG="mley"
 ..I $D(P1HZHB) S ZG="z-ayg jxr",VT=""
 ..E  S VT=VT_" "
 ..S TXT=TXT_VT_%MDP("B")_ZG_%MDP("N") D S1
 ..I $D(P1HZHB) D
 ...D PCMAM
 ...S TXT=%MDP("B")_$J(": mley",19)_%MDP("N") D S1
 .I $D(HSBENG) D
 ..N ZG S ZG="PAID"
 ..I $D(P1HZHB) S ZG="INVOICE VALUE",VT=""
 ..S TXT=%MDP("B")_$J(SHUL+ODEF+ODEFTL,7,2)_" : "_ZG_VT_%MDP("N") D S1
 ..I $D(P1HZHB) S TXT=%MDP("B")_$J(": PAID",19)_%MDP("N") D S1
 ;
 ;
 I $D(P1HZHB)!$D(P1HZHB1)!($D(P1HZHB5)&'$D(P1HZHB)) D  ;-------- HESBONIT ! HESHBON (NE ASHRAJ)
 .I CHK D
 ..I $D(@$$^W4ORD@(HZM,"CB","CH"))#2 D ^W4GTVCH(^("CH"),"CH") D CH
 ..N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,"CB","CH",I))  D ^W4GTVCH(^(I),"CH") D CH
 .
 .I MZM,MZM<SHUL!SHULA!$D(P1HZHB) D
 ..S TXT=$J("",15)_$S($D(HSBENG):" CASH",1:" onefn ")_$J(MZM+ODEF,7,2) D S1
 .
 .I $G(@$$^W4PL@("MATB")),$D(@$$^W4ORD@(HZM,"CB","M")) D  ; ----MATBEA
 ..N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","M",N)) Q:N=""  D
 ...N A S A=$G(^(N))
 ...I N>1 D
 ....S TXT="   g""y "_$J(A*$P(A,"!",2),7,2)_"  = "
 ....S TXT=TXT_$J($P(A,"!",2),6,3)_" * "_$P($G(@$$^W4GL("P1SUGM")@(N)),"\",2)
 ....S TXT=TXT_" "_$J(A,6,2) D S1
 .
 .I TL,TL<SHUL!SHULA,TL>0 S TXT=$J("",15)_"  yelz "_$J(TL+ODEFTL,7,2) D S1
 .I TL,TL>SHUL!SHULA,TL<0 S TXT=$J("",15)_"  yelz "_$J(TL+ODEFTL,7,2) D S1
 .
 .I CA S TXT=$J("",15)_$S($D(HSBENG):" CR.CARD ",1:"   `""k ")_$J(CA,7,2) D S1
 .
 .I SHULA,SHUL D
 ..D  Q
 ...S TXT=$J("",15)_$S($D(HSBENG):" CREDIT",1:"  dtwd ")_$J(SHULA,7,2) D S1
 .
 .D  ;  ---------- TIP, ODEF --------------
 ..I $G(TIP) D TIP(TIP)
 ..I ODEF>0 D ODEF(ODEF) Q
 ..I ODEFTL>0 D ODEFTL(ODEFTL) Q
 ..I MZM,MZM<SHUL,MZM<0 D ODEF(-MZM) Q
 ..I TL,TL<SHUL,TL<0 D ODEFTL(-TL) Q
 ..I TSHL+$G(TIP)<SHUL,TSHL>0 D ODEF(SHUL+SHULA-TSHL-$G(TIP)) Q
 ..I TSHL>SHUL,TSHL<0 D ODEF(SHUL+SHULA-TSHL-$G(TIP)) Q
 ;
 ;;I MAKOR,$D(P1HZHB) D
 .N SUM5 S SUM5=$$SUM5^W4T1(HZM)
 .I SUM5,TSHL-SUM5-SHULA>.9 D
 ..S P1HZHB5(1)=TSHL-SUM5-SHULA D MSP5^W4MKR
 ;
HEADNA ;
 I TSHL>(SHUL+SHULA),$D(P1HZHB1) D
 .S TXT=%MDP("B")_$J(TSHL-SHUL-SHULA,7,2)
 .S TXT=TXT_$S($D(HSBENG):" : BALANCE",1:" :  dxzi")_%MDP("N") D S1
 ;
 S TXT="" D S1
 ;
 I FLAGSHVA<0,$D(P1HZHB1) S TXT="       i`xy` iqihxk milawn `l ",TXT("R")=1 D S1
 ;
 I '$G(DMSH)!$$^W4MSL(NMB),HZSCR'="P1HZTA",HZSCR'="P1HZT1",'$$^W4TAWMSL(HZM),'$D(P1HZHB)!$G(@$$^W4PRM@("BOTHB")),'$G(@$$^W4PRM@("NOHDSRV")) D
 .S TXT=%MDP("B")_" zexiy llek `l xignd"_%MDP("N"),TXT("R")=1 D S1
 .S TXT=%MDP("B")_"SERVICE NOT INCLUDED"_%MDP("N"),TXT("R")=1 D S1
 ;
 I '$$HEADNHZ S SM=0 S TXT=$TR($J("",%MDP("GWPC")-3)," ","=") D S1
 I $E($G(@$$^W4SG("START")),1,7)=2520400 D  ;--- PAPAGAYO T-A 2
 .S TXT="" D S1 S TXT=%MDP("B")_"** "_$J(HZM,6)_" dpnfd **" D S1 S TXT="" D S1
 ;
 I '$D(P1HZTM) D
 .I $G(@$$^W4PRM@("LAST")) N MKBL S MKBL=$G(@$$^W4GL("P1MLZ")@(HZM))
 .I $$^W4MSD(NMB),$L($G(MKBL)) D
 ..S TXT=$J("",8)_%MDP("B")_$$SHORT^W4NAME(MKBL)
 ..S TXT=TXT_$S($D(@$$^W4GL("P1BARMAN")@(MKBL)):" onxa",1:$$PC^W4WAITER)_%MDP("N")
 ..D S1
 ;
 S SHEEL=0
 I $D(@$$^W4GL("P1HOD")@("D")),'$$HEADNHZ D  ;---------------- SHEELON
 .Q:$G(P1HZHB1)="M" ; --- LE HESHBON BILVAD
 .N SOAD1 S SOAD1=SOAD I $G(@$$^W4PRM@("SHEELSD1")) S SOAD1=1
 .N SD F SD=1:1:SOAD1 D
 ..K SS Q:SD>1&'SHEEL
 ..N SS F I=1:1:25 Q:'$D(@$$^W4GL("P1HOD")@("D",I))  Q:^(I)?.P1"*".P  Q:^(I)="?"&'$D(P1HZHB1)  D
 ...I @$$^W4GL("P1HOD")@("D",I)?1"?".P,$G(P1HZHB1) D  S SHEEL=I Q
 ....N PCN,ST S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 ....S ST=$C(10,10,10,10,10)_%MDP("CUT") D S12
 ....S TXT=$J("",5)_%MDP("B")_%MDP("R")_" *** zexy aeyn *** "_%MDP("RL")_%MDP("N") D S1
 ....S TXT="" D S1
 ....S TXT=$$T^%L1TIME($P($H,",",2))_" "_$$^%L1DC($H,1) D S1
 ....S TXT=$J("",23)_$J($$SHORT^W4NAME(MKBL),8)_$S($D(@$$^W4GL("P1BARMAN")@(MKBL)):" onxa",1:$$PC^W4WAITER) D S1
 ....S TXT=$J("",5)_%MDP("B")_$J(HZM,6)_%MDP("N")_" dpnfd "_%MDP("B")_$J(NMB,3)_%MDP("N")_" "_$$PC^W4DICTBL D S1
 ....S TXT="" D S1
 ....S SS=""
 ...Q:SD>1&'$D(SS)
 ...S TXT=$G(@$$^W4GL("P1HOD")@("D",I))_$J("",GWPC-$$L^%L1FRM(^(I),"#","#")\2) D PCST(TXT) Q
 ..D SETHEADN
 ;
 I $D(P1HZHB)!$D(P1HZHB3),'$D(P1TNOPR) D  ; ----------- HESHBONIT --------------
 .D:SHEEL CUT
 .
 .I CA S DCM="`ay" D  ; ---------- HADPASAT K-A
 ..N DD S DD=$P($G(@$$^W4ORD@(HZM,"CB")),"\",7)
 ..S DTCB=$$^%L1DC(DD,1),TTCB=$$T^%L1TIME($P(DD,",",2))
 ..N I S I="" F  S I=$O(@$$^W4ORD@(HZM,"CB","V",I)) Q:I=""  D
 ...D ^W4GTVCH(^(I),"V") D CA
 ...I 'FLP!'MAKOR,I<$O(@$$^W4ORD@(HZM,"CB","V",9999),-1) D CUT
 .
 .I $G(TIP) D TIP(TIP)
 ;
 ;
 I $$SHULA^W4HZMST(HZM) D  Q:$G(@$$^W4PRM@("ASR"))=1!$G(TMASR) ; -- TL HAKAFA
 .I '$D(P1TNOPR) D:SHEEL CUT
 .D ASRWR
 .I $G(TMASR),'$D(P1TNOPR) S TXT=$C(10,10,10,10,10) D S1
 ;
 ;;I '$D(P1HZTM) D
 .I $G(@$$^W4PRM@("LAST")) N MKBL S MKBL=$G(@$$^W4GL("P1MLZ")@(HZM))
 .I $$^W4MSD(NMB),$L($G(MKBL)) D
 ..S TXT=$J("",8)_%MDP("B")_$$SHORT^W4NAME(MKBL)
 ..S TXT=TXT_$S($D(@$$^W4GL("P1BARMAN")@(MKBL)):" onxa",1:$$PC^W4WAITER)_%MDP("N")
 ..D S1
 ;
 I $D(P1HZTM) D SLH ;----- SHALIAH,HATIMA
 ;
 I $G(P1HZHB1)="M",$G(@$$^W4PRM@("MM"))!$G(@$$^W4PRM@("MMZZ")) D
 .S TXT=%MDP("B")_$J($G(@$$^W4GL("P1CODTS")@(CODTS)),7)_" : melyz zxev"_%MDP("N") D S1
 .D KHZ
 .S TXT=%MDP("B")_$J(KHZ,7)_" : zepnfd k""dq"_%MDP("N") D S1
 ;
 D CUT
 ;
 I $G(ODEFTL),$D(P1HZHB) D ^W4ODTL(TLN,NCAB,ODEFTL,DHB,MAKOR)
 ;
 I $G(@$$^W4PRM@("CARD")),$D(P1HZHB) D PCCARD ; -- HADPASAT KARTISIM
 ;
 ;;I '$D(P1HZHB2),'$G(MAKOR),'$D(PRBIT),$G(TSHL)>0 D
 .I '$D(P1HZHB3),$G(@$$^W4ORD@(HZM,"ETHB5")) D ^W4HB5(HZM,MAKOR) ;--------- PICUL HESBONIT
 Q  ;----------------------- END KOT TAHTONA -------------
 ;
 ;
KOTD ;
 N SS F I=1:1:25 Q:'$D(@$$^W4GL("P1HOD")@("D",I))  Q:^(I)?.P1"*".P  Q:^(I)="?"  D
 .S TXT=$G(@$$^W4GL("P1HOD")@("D",I))_$J("",GWPC-$$L^%L1FRM(^(I),"#","#")\2) D PCST(TXT) Q
 Q
 ;
CA ;------- CARTISEJ ASHRAJ
 I $G(HZM),FLP,MAKOR Q
 N MAS S %TIM=$ZD($H,"24:60") S MAS(1)=$$^%L1DC($H,1)_" "_%TIM
CA1 ;--- T.VX FROM P1TZ
 Q:$D(P1TNOPR)
 I '$D(TSS) D ^%L1TS
 Q:$G(PRINT)<3
 ;;**;;I $G(PRINT)<3 S %SAY=" ! dxcbed `l dtew zqtcn z`f dcnrl " X %XMSGV(1) Q
 S VVTS=VTS S:$E(VVTS)="$" VVTS=$E(VVTS,2,10)
 ;
 S MAS(2)=$$RPL^%L1FRM(SHEMCA,"Cal","CAL")
 S MAS(2)=$$RPL^%L1FRM(MAS(2),$TR("Cal",TS0,TSS),"CAL")
 I SUG1="" S TXT=$J("",16)_$J(MAS(2),7)_" "_$J(CAV,2,2) D S1 Q  ; JADANI
 ;
 N PRM S PRM=$G(@$$^W4SG("PARMNEW"))
 S MAS(3)=$S('$G(MAKOR):"wzrd",1:"")
 S MAS(4)=NCAB
 S MAS(5)=$E($G(PRM),46,60)
 N VER S VER=$G(@$$^W4SG("VERSION"))
 S MAS(10)="ABS-"_$E(VER,1,3)
 S MAS(10)=MAS(10)_$S(VER>595:"-6S",1:"-4S")
 S MAS(15)=$E($G(@$$^W4SG("START")),1,7)
 I $$WEBSRV D
 .S MAS(5)=""
 .S MAS(15)=$G(@$$^W4PRM@("ASH","MASOF"))
 ;
 S MAS(20)=$S(VVTS="V1"!(VVTS="V5"):$E(PRM,101,107),VVTS="V2":$E(PRM,136,142),VVTS="V3":$E(PRM,171,177),VVTS="V4":$E(PRM,206,212),VVTS="V6":$E(PRM,241,247),1:"       ")
 I $G(@$$^W4SG("VERSION"))<570,VVTS="V6",$E($G(@$$^W4SG("PARMA")))=1 D
 .S MAS(20)=$E(PRM,136,142)
 ;
 S MAS(25)=""
 I $G(MAKOR) S MAS(25)=$$^%L1DC($H,1)_"  "_$$T^%L1TIME($P($H,",",2))
 I '$G(MAKOR),$G(DTCB) D
 .S MAS(25)=DTCB_"  "_$G(TTCB)
 ;
 S MAS(30)=$$SPA^%L1FRM(MAS(2)) ;I '$L(MAS(30)) S MAS(30)=MAS(2)
 S MAS(35)="..."_$E(NCA,$L(NCA)-3,$L(NCA))
 ;;S MAS(351)=$E(+NCA,1,4)_"-"_$E(+NCA,5,8)_"-"_$E(+NCA,9,12)_"-"_$E(+NCA,13,20)
 S MAS(351)=MAS(35)
 S MAS(40)=$E(TKFCA,1,2)_"/"_$S($E(TKFCA,3,4)<19:20,1:"")_$E(TKFCA,3,4)
 S MAS(45)=NISKA ;-- ADD N FILE
 S MAS(47)=$S($$^W4ZHUT(SUG21):"iekif",1:"aeig")
 I $G(HUZCA),MAS(47)="aeig",$G(OFENCA)<50 S MAS(47)="MSR"
 S MAS(50)=$S(MIAUTH=1:"`ay",MIAUTH=2:"dxag",MIAUTH=3:"ipci",1:"")_"  "
 S SIBA=$G(SIBA)
 S MAS(50)=MAS(50)_$S(SIBA=7:"0",SIBA=1:"`",SIBA=2:"z",SIBA=3:"n",SIBA=4:"y",SIBA=8:"i",SIBA=6:"g",1:"")_"  "_$G(AUTHNO)
 S MAS(53)=$G(MOAD)
 S MAS(55)=$S(OFENCA="00":"libx",OFENCA="01":"invr zexy",OFENCA="02":"wlc zepgz",OFENCA="03":"zvle`n",OFENCA=50:"zipetlh dwqr",OFENCA=51:"cala dnizg",1:"")
 S MAS(60)=$S(SUGMTB=1:$S(HUZCA:"NIS",1:"g""y"),SUGMTB=2:"USD",SUGMTB=4:"xlec cenv",SUGMTB=8:"ccn cenv",1:"")
 S MAS(65)=""
 I VVTS="V1" S MAS(65)=$S(SUG1=2:"hicxw`xyi",SUG1=3:"iciin aeig",SUG1=4:"oecren",SUG1=5:"hicxwxteq",SUG1=6:"minelyza hicxw",SUG1=8:"minelyz",SUG1=9:"minelya oecren",1:"")
 I VVTS="V2"!(VVTS="V3") S MAS(65)=$S(SUG1=2:"30+/sicr",SUG1=3:"iciin aeig",SUG1=4:"oecren",SUG1=6:$S($E(NCA)=3:"hicxw qxpiic",1:"hicxw"),SUG1=8:"minelyz",1:"")
 I VVTS="V4" S MAS(65)=$S(SUG1=2:"hicxw qwn`",SUG1=4:"oecren",SUG1=5:"hicxwxteq",SUG1=6:"minelyza hicxw",SUG1=8:"minelyz",9:"minelyza oecren",1:"")
 I VVTS="V6" S MAS(65)=$S(SUG1=2:"30+/sicr",SUG1=3:"iciin aeig",SUG1=4:"oecren",SUG1=5:"hicxw xteq",SUG1=6:"hicxw",SUG1=8:"minelyz",1:"")
 I SUG1=1 S MAS(65)="libx"
 S MAS(70)=$J(CAV-KHVCA,8,2)
 S MAS(72)="" I KHVCA S MAS(72)=$J(KHVCA,8,2)_" miakeka mekq"
 I P1 S MAS(75)=$J(P1*.01,8,2)
 I PN S MAS(80)=$S(P1:"mitqep",1:"")_" minelyz "_PN_$S(P1:" cere",1:"")
 I PC S MAS(85)=$J(PC*.01,8,2)
 S MAS(90)="" I $G(HZM) S MAS(90)=HZM_" dpnfd"
 I $G(TZK) S MAS(90)=$J(TZK,5)_" iekif 'z"
 I $G(DCM)["dlaw" S MAS(90)=$J(NCAB,5)_" dlaw"
 I $D(PRG) S MAS("PRG")=1 ;-- PROGON V KONCE
 N NMB I $G(HZM) S NMB=$P(@$$^W4ORD@(HZM),"\")
 ;
 I $G(HZM),$G(NMB),'$G(DMSH)!$$^W4MSL(NMB),HZSCR'="P1HZTA",HZSCR'="P1HZT1",'$$^W4TAWMSL(HZM),'$D(P1HZHB)!$G(@$$^W4PRM@("BOTHB")),'$G(@$$^W4PRM@("NOHDSRV")) D
 .S MAS(95)=" zexy llek `l "
 .S MAS(96)="SERVICE NOT"
 .S MAS(97)="INCLUDED"
 ;
 I $G(HZM),$G(NMB),$$^W4MSD(NMB),$G(MAKOR) D
 .N MLZ S MLZ=$P($G(@$$^W4ORD@(HZM)),"\",18)
 .I $G(@$$^W4PRM@("LAST")),$G(@$$^W4PRM@("MLZ")),$G(@$$^W4GL("P1MLZ")@(HZM)) S MLZ=@$$^W4GL("P1MLZ")@(HZM)
 .S MAS(91)=$$SHORT^W4NAME(MLZ)_" "_$$PC^W4WAITER
 ;
 S MAS("NOPTH")=1
 S LAB="SHV96"
 D ^W4CB K PRG
 Q
 ;
 ;
CH S TXT=$J("",15)_"   wiy "_$J(CHS,7,2)
 I $D(HSBENG) S TXT=$J("",15)_" CHECK "_$J(CHS,7,2)
 D S1
 Q
 ;
ASRWR ;
 D GET(HZSCR,GLBV) Q:'SHULA
 I SHULA D
 .N I S I="" F  S I=$O(@$$^W4ORD@(HZM,"CB","ASR",I)) Q:I=""  D  Q:'$G(LKHN)
 ..D ^W4GTVCH(^(I),"ASR") Q:'$G(LKHN)
 ..I 'FLP!('MAKOR&'$D(PRBIT)) D
 ...I 'FLP,$D(PRBIT) N MAKOR S MAKOR=1
 ...D ASR(I) Q:$D(P1TNOPR)
 ...S $P(@$$^W4ORD@(HZM,"CB","ASR",I),"*",11)=1 ; -- PECH
 ..I I<$O(@$$^W4ORD@(HZM,"CB","ASR",9999),-1),$G(@$$^W4PRM@("ASR"))'=1 D
 ...I '$D(P1TNOPR) D CUT
 Q
 ;
ASR(MSAS) ;
 K HBASR I '$D(P1DZ) D ^W4IN
 D PUT^%W3DEB("W4HZTH-ASR","MSAS=MSAS & FLP=FLP & MAKOR=MAKOR & LKHN=LKHN & HZM=HZM")
 I FLP,MAKOR Q
 N MAS,MSP,OK,HNH
 S %TIM=$ZD($H,"24:60") S MAS(1)=$$^%L1DC($H,1)_"  "_%TIM
 ;
 I MAKOR S (MAS(2),MSP)=$P($G(@$$^W4ORD),"\",4)+1 S $P(@$$^W4ORD,"\",4)=MSP D
 .L +@$$^W4ORD@(HZM):1
 .S @$$^W4ORD@(HZM,"ETHB2")=$G(@$$^W4ORD@(HZM,"ETHB2"))_MSP_","
 .S $P(@$$^W4ORD@(HZM,"CB","ASR",MSAS),"*",10)=MSP
 .S @$$^W4GL("P1HB2")@(MSP)=HZM_"\"_P1DZ_"\"_$H_"\"_LKHN_"\"_ASR_"\"_$G(@$$^W4GL("P1EZL")@(LKHN))_"\"_$G(TLUSH)_"\"_$G(KMTL)
 .S @$$^W4GL("P1HB2I")@(P1DZ,MSP)=$H
 .N NOW S NOW=$$HBNOW(LKHN)
 .I NOW S HBASR=$$^W4LHBZ(LKHN,HZM) I HBASR>0 D
 ..S @$$^W4ORD@(HZM,"HBNOW")=HBASR
 ..S @$$^W4ORD@(HZM,"HBNOW",MSAS)=HBASR
 .D PUT^%W3DEB("W4HZTH-ASR","NOW=NOW & HBASR=HBASR")
 .L  ;
 ;
 Q:$D(P1TNOPR)
 ;
 I $$^W4TBLKH,LKHN=$$^W4TBLKH,$D(@$$^W4PRM@("10BIS"))>9 Q
 I MAKOR,$G(HBASR),$$HBNOW(LKHN) S RESPRN=$$PRINT^W4LHBZ(LKHN,HBASR) Q
 I $$^WVLKH,LKHN=$$^WVLKH,$G(@$$^W4PRM@("VCARD")) Q
 ;
 I 'MAKOR D  Q:$G(HBASR)
 .S MAS(2)=$P($G(@$$^W4ORD@(HZM,"ETHB2")),",",MSAS)
 .I $D(@$$^W4ORD@(HZM,"HBNOW"))=1 D  Q
 ..S HBASR=$G(@$$^W4ORD@(HZM,"HBNOW"))
 ..I HBASR S RESPRN=$$PRINT^W4LHBZ(LKHN,HBASR) Q
 .I $D(@$$^W4ORD@(HZM,"HBNOW"))>9 D  Q
 ..S HBASR=$G(@$$^W4ORD@(HZM,"HBNOW",MSAS))
 ..I HBASR S RESPRN=$$PRINT^W4LHBZ(LKHN,HBASR) Q
 ;
 S MAS(3)=LKHN,MAS(4)=$$HBR^%L1FRM($$LKH^W4L(LKHN),16)
 ;
 I $G(@$$^W4PRM@("ASRITRA")) D
 .I 'MAKOR S MAS(5)="" Q
 .S MAS(5)=$J($$ITRA^W4L(LKHN),2,2)
 ;
 S MAS(6)=LKAH
 S HNH=LKHNH ;$P(@$$^W4ORD@(HZM),"\",8)
 S MAS(7)=$J(ASR+HNH,2,2)
 I MAS(6)<100,$J(MAS(7),1,1)'=$J(100*ASR/(100-MAS(6)),1,1) S MAS(6)=0
 S MAS(8)=$J(HNH,2,2)
 S MAS(10)=$S('$G(MAKOR):"wzrd",1:"xewn")
 S MAS(11)=HZM
 S (MAS(12),MAS(35))=$S($L($G(HZMLK)):HZMLK,$L($G(HZMLAK)):HZMLAK,1:"")
 S MAS(15)=$J(ASR,2,2)
 I $G(CIBCARD) S MAS(25)=$$^WCKBCARD(CIBCARD)
 I '$G(CIBCARD),$G(CIBUID) S MAS(25)=CIBUID
 I $G(CIBCID) S MAS(30)=CIBCID
 I $G(@$$^W4PRM@("ASR"))=1 S MAS("EHAD")=""
 S MAS("NOPTH")=1
 ;
 I '$G(TMASR) S LAB="ASR",OK=1 D  D:OK ^W4CB,SIGNPC(HZM,"ETHB2",MSAS) Q
 .I $G(@$$^W4PRM@("ASR"))=-1 S OK=0 Q
 .I $D(@$$^W4ORD@(HZM,"CB","ASR",1)) D
 ..S TLUSH=$P(^(1),"*",8),KMTL=$P(^(1),"*",9)
 ..I TLUSH,KMTL>0,'$G(@$$^W4PRM@("PCTL")) S OK=0
 ;
 Q:'$G(LKHN)
 ;
 ;---------------- TM --?
 S TXT=%MDP("B")_$J(LKHN_" 'qn gewl",GWPC-2\2)_%MDP("N") D S1
 S TXT=%MDP("B")_$J($$LKH^W4L(LKHN),GWPC-2\2)_%MDP("N") D S1
 I $G(MAKOR) D PROGON^W4CUT(PRINT,%MDP("CUT")) Q
 S TXT="" D S1
 S TXT=%MDP("B")_$J("_________ : dnizg",GWPC-2\2)_%MDP("N") D S1
 ;
 D PROGON^W4CUT(PRINT,%MDP("CUT"))
 Q
 ;
 ;
HBNOW(LKH) ;
 I $D(HBNOW) Q 1
 I $$HBNOW^W4L(LKH) Q 1
 I $$GET^%W1PRM("HBNOW") Q 1
 Q 0
 ;
 ;
SIGNPC(HZM,IET,NOM) ;
 S @$$^W4ORD@(HZM,IET,NOM,"PC")=$H_"*"_$$^W4MYDVN
 I IET="ETHB2" D SETIND^W4HZMST(HZM,"ASR",NOM,1,"FLP")
 Q
 ;
LINE ; --
 N (JB,%ARG,%REM,%MBG,ADOM,NP,ST,PRINT,%MDP,TS0,TSS,SM,KAM,SUMT,P1HZHB,P1HZTM,P1HZHB1,P1HZHB2,NOMH,HSBENG,P1HZMM,REF,NMB,HZM) D ^W4IN
 S LINEPC="S TXT="""" D S11"
 S NP=NP+1
 F I=1:1 Q:'$D(@$$^W4SCR@(HZSCR,"G","NM",I))  D
 .S NM=^(I) S @NM=$P(ST,"\",I)
 ;
 I $G(REF)["VRM1(",'$$^W4OTH(HRP) S HRP=""
 I PAR?1":"1N.N S TXT="" D S1 S TXT("R")=1
 ;
 I PAR,PAR=$G(@$$^W4PRM@("SHEMZ")) D  Q
 .X LINEPC S TXT=%MDP("B")_"--- "_$$HBR^%L1FRM(HRP,8)_" ---"_%MDP("N") D S1
 ;
 I PAR["%" D  Q
 .S TXT("R")=1,ADOM=1
 .S TXT=$S('NOMH:$J(SUM,7,2)_" ",1:$J("",8))_$$PAR(PAR)
 .I PAR="-100%" S TXT="O.T.H.  "_TXT
 .D S1
 .I HRP'?.P,HRP["dry itl" S TXT=HRP,TXT("R")=1 D S1
 .S TXT="" D S1
 ;
 I HRP["dqtcd `ll" S HRP=""
 I $G(@$$^W4PRM@("SHEMZ")) S HRP=$P(HRP,"<")
 I KAM<0!(PAR["%") S TXT("R")=2,ADOM=1
 ;
 I NOMH S TXT=$J(KAM,4)_"  "_$$PAR(PAR) D S1 G LINEH
 ;
 I %MDP("GWPC")=80 D  Q
 .S TXT=$$HBR^%L1FRM(HRP,18)_" "_$J(MH*KAM,8,2)_" "_$J(MH,7,2)_" "_$J(KAM,5)_"  "_$$PAR(PAR) D S1
 ;
 I +KAM=1!(+KAM=-1) D
 .S TXT=$S(MH:$J(MH*KAM,7,2),1:$J("",7))_" "_$$PAR(PAR) D S1
 ;
 I +KAM'=0,+KAM'=1,+KAM'=-1 D  D S1
 .S TXT=$J("",7)_" "_$$PAR(PAR) D S1
 .I MH S TXT=$J(MH*KAM,7,2)_" = "_$J(MH,5,2)_" X "_$J(KAM,3) Q
 .S TXT=$J("",18)_$J(KAM,3)
 ;
LINEH I HRP'?.P,'$D(P1HZHB),'$D(P1HZHB1)!$$DETAIL!$$^W4OTH(HRP),'$D(P1HZHB2) D
 .I $$^W4OTH(HRP) S HRP=$S('$D(HSBENG):" * ziad oeayg lr *",1:"* ON THE HOUSE *")
 .D PCHR(HRP,18)
 Q
 ;
 ;
ERMDP ;;**;;I HZSCR'="P1HZTA",HZSCR'="P1HZT1" S %SAY=$$SHEM^W4P(PAR)_" "_PAR_" hixtl zexcben `l gahn zqtcn mixhnxt " U 0 X %XMSGV(1)
 S ERMDP=1
 Q
 ;
PAR(PAR) ;
 N SMB S SMB="" I $L(PAR),$D(@$$^W4GL("PRTBH")@(PAR)) S SMB="*"
 I '$D(HSBENG) G PARH
 N SHEML S SHEML=$$SHEML^W4P(PAR)
 I '$G(@$$^W4PRM@("NOHZMPAR")) Q " "_SHEML_$J(SUG_" "_PAR_SMB,30-$L(SHEML))
 Q " "_SHEML_SMB
 ;
PARH I '$G(@$$^W4PRM@("NOHZMPAR")) Q $$HBR^%L1FRM(PAR1,25)_$J(SUG_" "_PAR_SMB,5)
 Q $$HBR^%L1FRM(PAR1_SMB,30)
 ;
 ;
LINE2 ; --
 N (JB,%ARG,%REM,ADOM,NP,PRINT,PRINTF1,ST,HZM,N1,N2,%MDP,TS0,TSS,SM,SUMT,REF,KAM,NOMH,P1HZHB1,P1HZTM,HSBENG,LINEPC,NMB,HZM,LINE3)
 S DLT2=22 I $D(LINE3) S DLT2=18
 S PAR=$P($G(@REF),"\") N N1
LINE21 ;;**;;I $G(PRINT)=54 D ^%L1C
 S NP=NP+1
 I $G(PRINT)="" Q
 ;
 I '$D(PRINTF1(PRINT)) Q:PAR=""  D
 .D @$S($$D^W4EZA(PAR):"HEAD4",$$NOPIZA^W4P(PAR):"HEAD3",1:"HEAD2")
 .S PRINTF1(PRINT)=1
 ;
 I %MDP("GWPC")=80,$D(P1HZTM) D  Q
 .N HRP,MH,KAM,SUG,PAR1,PAR
 .S PAR=N2 D PAR^W4P
 .S HRP=$S(N2["A-":$P(ST,"\",3),1:$P(ST,"\",4))
 .I $G(REF)["VRM1(" S HRP=""
 .I $G(@$$^W4PRM@("SHEMZ")) S HRP=$P(HRP,"<")
 .S MH=$S(N2["A-":"",1:$P(ST,"\",2))
 .S KAM=$S(N2["A-":$P(ST,"\",2),1:$P(ST,"\",3))
 .S SUG="",PAR1=$P(ST,"\")
 .
 .S TXT=$$HBR^%L1FRM(HRP,18)_" "_$J(MH*KAM,8,2)
 .S TXT=TXT_" "_$J(MH,7,2)_" "_$J(KAM,5)_"  "_$$PAR(PAR) D S1
 ;
 S KAM2=0 I ST["\+\" S KAM2=$L(ST,"+\")-1
 S MHT=$P(ST,"\",2)
 ;
 S TXT=""
 I KAM2 F I=6:-1:3 S TXT=TXT_$$CENTR^%L1FRM($P(ST,"\",I),3)_" " ; - PIZA
 ;
 I 'KAM2 S TXT=$J("",16) S KAM2=$P(ST,"\",3) S:'KAM2 KAM2=KAM
 I $G(ADOM)!(KAM2<0) S TXT("R")=2
 ;
 I +KAM2=1!NOMH D  S SUMT=SUMT+MHT Q
 .S TXT=$S(NOMH&(+KAM2'=1):$J(KAM2,7),NOMH:$J("",7),1:$J(MHT,7,2))
 .I 'MHT,$G(P1HZHB1)="M" S TXT=$J("",5)
 .
 .I '$G(@$$^W4PRM@("NOHZMPAR")) D
 ..S TXT=TXT_$$PAR2($P(ST,"\"),N2,DLT2)
 ..S TXT=TXT_$S(N2?1N.N1"-"1N.N:"",1:" "_$J(N2,4)) D S1
 .
 .I $G(@$$^W4PRM@("NOHZMPAR")) S TXT=TXT_$$PAR2($P(ST,"\"),N2,DLT2+5) D S1
 .
 .I $G(@$$^W4PRM@("SHEMZ")) S $P(ST,"\",4)=$P($P(ST,"\",4),"<")
 .
 .I $G(P1HZHB1)="M",$P(ST,"\",4)'?.P,ST'["\+\" D
 ..S TXT("R")=1,TXT=$$HBR^%L1FRM($P(ST,"\",4),20) D S1
 ;
 ;
 I '$G(@$$^W4PRM@("NOHZMPAR")) D
 .S TXT=TXT_$$PAR2($P(ST,"\"),N2,14)_" "_$J(N2,4) D S1
 ;
 I $G(@$$^W4PRM@("NOHZMPAR")) S TXT=TXT_$$PAR2($P(ST,"\"),N2,19) D S1
 ;
 I 'MHT,$G(P1HZHB1)="M" S TXT=$J("",19)_$J(KAM2,3) D S1
 ;
 I MHT S TXT=$J(MHT*KAM2,7,2)_$S(KAM2>1!(KAM2<-1):" = "_$J(MHT,5,2)_" X  "_$J(KAM2,3),1:"") D S1
 ;
 I $G(@$$^W4PRM@("SHEMZ")) S $P(ST,"\",4)=$P($P(ST,"\",4),"<")
 ;
 I $G(P1HZHB1)="M",$P(ST,"\",4)'?.P,ST'["\+\" D
 .S TXT("R")=1,TXT=$$HBR^%L1FRM($P(ST,"\",4),20) D S1
 ;
 I MHT,'NOMH D:'$G(@$$^W4PRM@("MM"))  S SUMT=SUMT+(MHT*KAM2)
 .;;S TXT="" D S1
 Q
 ;
 ;
LINE22 N (JB,%ARG,%REM,ADOM,NP,PRINT,PRINTF1,ST,HZM,N2,%MDP,TS0,TSS,SM,SUMT,REF,KAM,NOMH,P1HZHB1,P1HZTM,HSBENG,PAR,N23,N3,LINEPC,DLT2)
 G LINE21
 ;
 ;
LINE3 ;
 Q:$G(@$$^W4PRM@("HSBRKZ"))&($G(P1HZHB1)'="M")
 ;
 N N23,DLT2,REF,REF2,ST,PAR,MHT,CD,COL0
 S DLT2=16 S N23=N2
 S REF=$$^W4ORD_"(HZM,N1,N23,N3)",ST=$G(@REF)
 S REF2=$$^W4ORD_"(HZM,N1,N23)"
 ;
 S COL0=1
 I $P(ST,"\") S PAR=$P(ST,"\"),COL0=$P(ST,"\",3) D  X LINEPC D LINE22 Q
 .N N2
 .I '$P(ST,"\",3) S $P(ST,"\",3)=$P($G(@REF2),"\",3)
 .S ST=$P(ST,"\",2)_"\"_$P(ST,"\",7)_"\"_$P(ST,"\",3)_"\"_$P(ST,"\",6)
 .S N2=PAR
 ;
 S CD=$P($G(@$$^W4ORD@(HZM,N1)),"\")
 S PAR=$P(ST,"\",4)
 S MHT=$P(ST,"\",7)
 S ST=$P(ST,"\",5)_"\"_MHT_"\"_$G(COL0,1)_"\"_$P(ST,"\",6)
 N N2 S N2=PAR
 D LINE22
 Q
 ;
 ;
PAR2(NP,CD,DL) ;
 N SHEML
 I $D(HSBENG) S SHEML=$$SHEML^W4P(CD) Q "     "_SHEML_$J("",DL-$L(SHEML))
 Q $$HBR^%L1FRM(NP,DL)
 ;
LINER(CODP,SHEM,KAM,OFF) ; --
 I KAM S TXT=%MDP("B")_$J(KAM,2)_%MDP("N")_" <----"
 I 'KAM S TXT=$J("",10)
 S TXT=TXT_$$HBR^%L1FRM($G(SHEM),OFF)_" "
 S TXT=TXT_$S('$G(@$$^W4PRM@("NOHZMPAR")):$J($P(CODP,"-"),5),1:"")
 D S1
 Q
 ;
 ;
S1 ;
 Q:$G(PRINT)<3
 S TXT=$$RPL^%L1FRM(TXT,"<B>",%MDP("B"))
 S TXT=$$RPL^%L1FRM(TXT,"<N>",%MDP("N"))
 ;
 I $$L^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),%MDP("N"))>40,%MDP("GWPC")'>40 D
 .S TXT=$$RPL^%L1FRM($$SPA^%L1FRM(TXT),%MDP("B"),"")
 ;
 I $G(TXT("R"))>1 S TXT=%MDP("R")_TXT_%MDP("RL")
 ;
S11 Q:$G(PRINT)<3
 L +@$$^W4PC@(PRINT):1
 N PCN,ST S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 S ST=%MDP("N")_%MDP("RL")_$J("",SM)_$TR(TXT,TS0,TSS)
 S ST=$$RPL^%L1FRM(ST,$TR(%MDP("B"),TS0,TSS),%MDP("B"))
 S ST=$$RPL^%L1FRM(ST,$TR(%MDP("N"),TS0,TSS),%MDP("N"))
S12 Q:$G(PRINT)<3  I PRINT=54,$$^%L1T2P(ST) G ES11
 I '$D(PCN) S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 S @$$^W4PC@(PRINT,PCN)=ST
 ;;S ^AA(PRINT,PCN)=$$CLST^%L1FRM(ST)
ES11 K TXT L -@$$^W4PC@(PRINT) Q
 ;
ST ;
 N N,ST,SOF,SK,OK S N="",SK=0 S:'$D(SM) SM=0
 ; --- DO 1 ? - SLUJ INF
 F  S N=$O(@$$^W4MAIN("TMPS111")@(N)) Q:N=""  Q:N'<1  S ST=$G(^(N)) D
 .L +@$$^W4PC@(PRINT):1
 .D S12
 ;
 S N=.9 F  S N=$O(@$$^W4MAIN("TMPS111")@(N)) Q:N=""  D
 .S ST=$G(^(N)),OK=1 S TXT=$J("",SM)_$$SPR^%L1FRM(ST)
 .S SOF=$E(TXT,$L(TXT)-1,$L(TXT)) D:SOF["_"!(SOF["@")  I OK D S1
 ..S TXT=$E(TXT,1,$L(TXT)-2)
 ..I SOF["@" S SK=SK+1 I '$D(USK(SK)) S OK=0
 Q
 ;
CUT ;
 D ^W4CUT(PRINT,%MDP("CUT"))
 Q
 ;
ODEF(ODF) ;
 S TXT=%MDP("B")_$J(ODF,7,2)_" : scer"_%MDP("N"),TXT("R")="" D S1
 Q
ODEFTL(ODF) ;
 S TXT=%MDP("B")_$J(ODF,7,2)_" : yelza scer"_%MDP("N"),TXT("R")="" D S1
 Q
TIP(ODF) ;
 S TXT=$J("",8)_%MDP("B")_$J(ODF,7,2)_": tih"_%MDP("N"),TXT("R")="" D S1
 Q
 ;
EQ(MC1,MC2) ;
 N N,OK S OK=1
 S N="" F  S N=$O(@MC1@(N)) Q:N=""  I '$D(@MC2@(N)) S OK=0 Q
 I 'OK Q OK
 S N="" F  S N=$O(@MC2@(N)) Q:N=""  I '$D(@MC1@(N)) S OK=0 Q
 Q OK
 ;
INDTSF(MC,IND) ;
 N N,IND1 S IND1=$G(IND)
 S N="" F  S N=$O(@MC@(N)) Q:N=""  S IND1=$G(IND1)_"+"_N
 Q IND1
 ;
HSBRKZ(GLB) ; --- GLB -> ^VRM1($J)
 D ^W4HSBRKZ(GLB,"")
 Q
 ;
 ;
SLH ;
 Q:$G(P1HZTM)="S"  ; --- SEFAH
 Q:'$D(P1TNOPR)
 S (TLUSH,KMTL)=0
 ;
 I $D(@$$^W4ORD@(HZM,"CB","ASR",1)) D
 .S TLUSH=$P(^(1),"*",8),KMTL=$P(^(1),"*",9)
 ;
 I $$TLUSH^W4L(NMB),'TLUSH S TLUSH=$$TLUSH^W4L(NMB)
 ;
 N AS S AS=$G(SHULA) I 'AS S AS=TSHL
 I 'KMTL,TLUSH S KMTL=AS\TLUSH+(AS#TLUSH>(TLUSH/3))
 I KMTL,TLUSH S TXT=" g""y "_$J(TLUSH,2,2)_" ieeya miyelz "_KMTL_" ribn gilyl" D S1
 N PSL S PSL=$P($G(@$$^W4ORD@(HZM,"TM")),"\") ;;Q:'PSL
 I PSL S TXT=$J("",22)_$G(@$$^W4GL("P1SL")@(PSL))_" gily" D S1
 I '$G(MAKOR) S TXT="" D S1 S TXT=$J("",15)_" _________ dnizg" D S1 S TXT="" D S1
 Q
 ;
PCHR(HR,DLT2H) ;
 S TXT="" I '$G(@$$^W4PRM@("NOBIGHRA")) S TXT=%MDP("B")
 S HR=$$SPA^%L1FRM(HR),HR1=""
 ;
 I $L(HR)>DLT2H,'$G(@$$^W4PRM@("NOBIGHRA")) D
 .S HR1=$E(HR,$L(HR)-(2*DLT2H)+1,$L(HR)-DLT2H)
 ;
 I $L(HR1) S HR=$E(HR,$L(HR)-DLT2H+1,$L(HR))
 ;
 S TXT=TXT_HR_%MDP("N") D S11
 I $L(HR1) S TXT=%MDP("B")_$J(HR1,DLT2H)_%MDP("N") D S11
 Q
 ;
 ;
DETAIL(DUMP) ;
 I $G(P1HZHB1)="M" Q 1
 I $G(P1HZHB1)="B" Q 1
 I $G(P1HZTM)="S"&($G(@$$^W4PRM@("TAWS"))<3) Q 1
 Q 0
 ;
GET(HZSCR,GLBV)
 D GA^W4SCREF(HZSCR,GLBV)
 Q
 ;
HEADNHZ(STAM)
 Q $D(@$$^W4MAIN("THZ")@("HEADN"))#2
 ;
SETHEADN ;
 S @$$^W4MAIN("THZ")@("HEADN")="" ;---------------- SHEELON
 Q
 ;
PCST(ST) ;
 S %L1STPC("RIGHT")="",%L1STPC("NOSHP")=""
 D ^%L1STPC(ST,$$^W4PC_"(PRINT)","%MDP")
 Q
 ;
KHZ Q:'$G(NMB)  Q:$$^W4MSD(NMB)
 N N,I S N="",I=0
 F  S N=$O(@$$^W4GL("P1HL")@(NMB,N)) Q:N=""   I N'>HZM!(HZM=$$NEW^W4KLNEW) S I=I+1
 S KHZ=I+$G(@$$^W4GL("P1CHZM")@(NMB))
 Q
 ;
WEBSRV(STAM) ;
 I $$^W4SRVWIN(JB)=2 Q 1
 Q 0
 ;
RIKUZQ ;-- RIKUZ LEFI KAMUT
 D ^W4HSBRKZ($$^W4ORD_"("_HZM_")","Q")
 N N1,N2,N3,A,A2,A3,CD,CD2,CD3,FIRST
 ;
 S N1="" F  S N1=$O(@$$^W4MAIN("VRM0")@("P",N1)) Q:N1=""  S A=$G(^(N1)),CD=$P(N1,"^") D
 .I A S TXT="" D S1 D LINER(CD,$G(@$$^W4MAIN("VRM0")@("N",N1)),+A,22) D
 ..S N2="",FIRST=1
 ..F  S N2=$O(@$$^W4MAIN("VRM0")@("P",N1,N2)) Q:N2=""  D
 ...S A2=$G(^(N2)),CD2=$P(N2,"^")
 ...D LINER(CD2,$G(@$$^W4MAIN("VRM0")@("N",N1,N2)),$S($G(@$$^W4PRM@("TSFNEW")):"",1:+A2),18)
 ;
 S SM=0 S TXT=$TR($J("",%MDP("GWPC")-3)," ","=") D S1
 S TXT="" D S1 S TXT=%MDP("B")_"** mihixt fekix **" D S1
 S TXT="" D S1 S TXT=%MDP("B")_"** "_$J(HZM,6)_" dpnfd **" D S1 S TXT="" D S1
 K @$$^W4MAIN("VRM0"),@$$^W4MAIN("VRM1") D CUT
 Q
 ;
 ;
PCHSBRKZ ;
 N P1HZTH,N1,N2,N3,REF,P1H,P1H1,ADOM
 S P1HZTH="" D HSBRKZ($$^W4ORD_"("_HZM_")")
 S N1="" F  S N1=$O(@$$^W4MAIN("VRM1")@(N1)) Q:N1=""  D
 .K ADOM S SUMT=0,ERMDP=0,(ST,STHZ)=$G(^(N1))
 .S REF=$$BG^W4MAIN("VRM1")_"N1)" D LINE I 'ERMDP D
 ..S N2="" K PRINTF1
 ..F P1H=1:1 S N2=$O(@$$^W4MAIN("VRM1")@(N1,N2)) Q:N2=""  S ST=$G(^(N2)) D
 ...S REF1=$$BG^W4MAIN("VRM1")_"N1,N2)" D LINE2
 ...S N3="" F P1H1=1:1 S N3=$O(@$$^W4MAIN("VRM1")@(N1,N2,N3)) Q:N3=""  D
 ....S ST=$G(^(N3)) D LINE3
 ..
 ..I $D(PRINTF1) D
 ...I $$D^W4EZA(+$P(STHZ,"\")) D  Q
 ....S TXT=$TR($J("",%MDP("GWPC")-4)," ","-") D S1
 ...I '$G(@$$^W4PRM@("NOKOTTSF")) D
 ....S TXT=$TR($J("",%MDP("GWPC")-7)," ","-") D S1
 ..
 ..I P1H>1 S TXT="" D S1
 ;
 K @$$^W4MAIN("VRM0"),@$$^W4MAIN("VRM1")
 Q
 ;
 ;
PCTLBIT ;
 N DLT,DLT2,DLT2H,ERMDP,LINEPC,ST,N1,N2,N3,TXT,PAR,OUT,MANA
 S DLT=23,DLT2=19,DLT2H=18,OUT=0
 S SUMB=0,SUMT=0,ERMDP=0
 ;
 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"BIT",N1)) Q:N1=""  D
 .Q:$D(@$$^W4ORD@(HZM,"BIT",N1,"PC"))
 .S ST=$G(@$$^W4ORD@(HZM,N1)),REF=$$^W4ORD_"(HZM,N1)",PAR=$P(ST,"\")
 .I $P(ST,"\",2)[">" S OUT=1
 .S SUMB=SUMB+$P(ST,"\",7)
 .S LINEPC="S TXT="""" D S2" D PCLP^W4HZMPC
 .S TXT=$J($P(ST,"\",4)*$P(ST,"\",5),7,2) D S1
 .S LINEPC="S TXT="""" D S11"
 .S @$$^W4ORD@(HZM,"BIT",N1,"PC")=""
 .S N2="" F  S N2=$O(@$$^W4ORD@(HZM,N1,N2)) Q:N2=""  D
 ..S ST=$G(@$$^W4ORD@(HZM,N1,N2)) D:$D(^(N2))<10 LINE2 D
 ...S N3="" F  S N3=$O(@$$^W4ORD@(HZM,N1,N2,N3)) Q:N3=""  D
 ....S ST=$G(@$$^W4ORD@(HZM,N1,N2,N3)) D LINE3
 ;
 S TXT="  "_$TR($J("",GWPC-4)," ","-") D S11
 S TXT=%MDP("B")_$J(SUMB,7,2)_%MDP("N")_" : mekql lhea k""dq" D S11
 S TXT="" D S11
 ;
 I OUT S TXT="  * gahndn `vi hixty onqn '>' oniq * " D S11
 S TXT=$C(10,10) D S11
 Q
 ;
PCCARD ;
 N P1HZTH
 S P1HZTH="" D HSBRKZ($$^W4ORD_"(HZM)") K P1HZTH
 N N1,KAM,II,TXT,DAT
 S DAT=$$^%L1DC(P1DZ,1)
 S N1="" F  S N1=$O(@$$^W4MAIN("VRM1")@(N1)) Q:N1=""  K ADOM S ST=$G(^(N1)) D
 .I $D(@$$^W4PRM@("CARD"))=1 N PRT S PRT=$P(ST,"\") Q:'PRT  I '$D(@$$^W4PRM@("CARD",PRT)) Q
 .S KAM=$P(ST,"\",5) Q:KAM'>0
 .F II=1:1:KAM D  D KOTD,CUT
 ..S TXT=%MDP("B")_" "_$TR($J("",19)," ","*")_%MDP("N") D S1 S TXT="" D S1
 ..S TXT=%MDP("B")_"   '"_$$^%L1DC(P1DZ,9)_" mei "_DAT D S1 S TXT="" D S1
 ..S TXT=%MDP("B")_" "_$$CENTRB^%L1FRM($$SPA^%L1FRM($P(ST,"\",3)),40)_%MDP("N") D S1
 ..S TXT="" D S1
 ..S TXT=%MDP("B")_" "_$TR($J("",19)," ","*")_%MDP("N") D S1
 Q
 ;
 ;
PCMAM ;
 N TOMAM S TOMAM=$S(SHUL>TSHL:TSHL+$G(TIP),1:SHUL)
 N MAM S MAM=$J(TOMAM*@$$^W4PRM@("MAM")/(100+@$$^W4PRM@("MAM")),2,2)
 I $$NOMAM^W4L(NMB) S MAM=0
 ;;S TXT="" D S1
 ;
 I '$D(HSBENG),SHUL D
 .I '$G(@$$^W4PRM@("NOPCMAM")) D
 ..S TXT=$J(TOMAM-MAM,14,2)_"  : n""rn iptl" D S1
 ..S TXT=$J(MAM,14,2)_"  : n""rn " D S1
 ;
 I $D(HSBENG),SHUL D
 .I '$G(@$$^W4PRM@("NOPCMAM")) D
 ..S TXT=$J(TSHL-MAM-SHULA+TIP,14,2)_"  : BEFORE TAX" D S1
 ..S TXT=$J(MAM,14,2)_"  : TAX " D S1
 Q
