W4HZTH ; HAZAGAT TEUDAT MISHLOAH & HESBONIT  [ 03.11.26 11:17 ] [ 02.11.26 16:59 ] [ 31.08.26 11:43 ] 
 N (JB,%ARG,%REM,HZM,GLBV,GLBV1,%SCV,USK,P1HZHB,P1HZTM,P1HZHB1,P1HZHB2,P1HZHB3,P1HZHB5,BLIPR,MAKOR,TMASR,HSBENG,P1HZMM,PRBIT,ARGHSBRKZ,%W1LNG,NOPCLOAZ)
 N $ZT S $ZT="ZG "_$ZL_":SVER^%L1X"
 ;
 D ^W4IN,^W4INP D MDPPC
 ;
 I $G(PRINT)="L" G END
 ;
 I $$TODISPATH,$$MDPMSL^W4PRM>1 D
 .I $G(@$$^W4PRM@("MSLLOC")),$$HZMLAK^W4HZMST(HZM)'["W" Q
 .D ^W4MDPMSL($G(P1HZHB1("MSL")))
 ;
 I $D(P1HZHB1),P1HZHB1=1 D ^W4MDPJRF($P(@$$^W4ORD@(HZM),"\"))
 ;
 S LINEPC="S TXT="""" D S11"
 I '$D(%MDP) G END
 ;
 I $G(PRINT)'="" L +@$$^W4GL("P1LOCK")@("PCHZ",PRINT):5
 ;
 I $$MDP("SUG")=7!($$MDP("SUG")=5) D  S ST=$$MDP("NOCOND") D S12
 .S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 ;
 S %SCRN=HZSCR S I=0,SM=0 K PRINTF L +@$$^W4PC@(PRINT):2
 I $$MDP("GWPC")=80 S SM=10
 ;
 I $G(@$$^W4PRM@("LOGOMDP")) D
 .;;S @$$^W4MAIN("TMPS111")@(.1)=$C(28)_"p"_$C(1)_$C(1)
 .S @$$^W4MAIN("TMPS111")@(.1)=$C(28)_"p00"
 ;
 I $$^W6,$G(@$$^W4PRM@("HBHBR")) S NOPCLOAZ=""
 I $D(P1HZHB),$G(@$$^W4ORD@(HZM,"HSBENG")) S HSBENG=""
 I $$ENG D ENG^%W1LNG
 ;
 I $$INTERNET(HZM),'$$SF^W4PRM D
 .I $$TODISPATH,$$MSLKZR^W4PRM Q
 .I '$$ENG S TXT=$$MDP("B")_"!! hpxhpi` zpnfd !!"_$$MDP("N") D S1
 .I $$ENG S TXT=$$MDP("B")_"!! Order from Internet !!"_$$MDP("N") D S1
 ;
 I $$TAKEAWAY^W4HZMST(HZM),'$$SF^W4PRM D
 .N HR S HR=$$HRA^W4HZMST(HZM)
 .N GW S GW=40 ; 38
 .I '$$ENG S TXT=$J("! zgwl e`eaii",GW\2)
 .I $$ENG S TXT=$J("! Take Away",GW\2)
 .I $TR(HR,"-_","")["DINEIN" S TXT=$J("DINE IN",GW\2)
 .S TXT=$$MDP("B")_TXT_$$MDP("N")
 .D S1
 ;
 D ST ;-- PRINT HEADER ( FROM P1HZTM )
 ;
 K @$$^W4MAIN("TMPS111")
 S SM=0
 ;
 I $$MDP("GWPC")=80 D
 .S (TXT,TXT1)="      dxrd        :  mekq  :  xign  : zenk :         hixt xe`ze cew        "
 .S TXT=$TR($J("",$L(TXT1))," ","-") D S1
 .S TXT=TXT1 D S1
 .S TXT=$TR($J("",$L(TXT1))," ","-") D S1
 ;
 S ERMDP=0,NP=0 S NMB=$P($G(@$$^W4ORD@(HZM)),"\")
 N NOMHTM S NOMHTM=$$GETP^%W1PRM("NOMHTM")
 I NOMHTM="" D
 .N BLIMH S BLIMH=$$TMBLIMH^W4L(NMB)
 .I $$^W4MSL(NMB),$D(P1HZTM)!$D(P1HZHB2) S NOMHTM=$S('BLIMH:$$NOMHTM^W4PRM,BLIMH=1:1,1:0)
 ;
 S NOMH=0 I $D(P1HZTM),$$^W4MSL(NMB),NOMHTM S NOMH=1
 I $$DELIS^W4PRM,$$TODISPATH S NOMH=1
 I $G(@$$^W4PRM("NOMHHZMH")),$$^W4HZMH(HZM) S NOMH=1 ; -- 20/11/24
 ;;I $G(TMASR) S NOMH=1
 S DOPDL=0 I NOMH!NOMHTM S DOPDL=2
 ;
2 ;
21 G:$D(BLIPR) 22
 ;
 I $D(P1HZHB1("R")) D RIKUZQ G END ;------- RIKUZ LEFI KAMUT (BE-52)
 ;
 ;------- HADPASAT HESHBONIT RIKUZ -----
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 I $$RKZ(HZM),'$$PCDET(HZM),$G(P1HZHB1)'="B",$G(P1HZHB1)'="H",'$$KUPA^W4PLUK(MYDVN) D PCHSBRKZ G 210
 ;
 ;--------- HADPASAT TLUSH BITUL
 I $G(P1HZHB1)="B" D PCTLBIT G END
 I $G(P1HZHB1)="H" D PCTLHNH G END
 ;
 ;--------- HADPASAT HESB. RAGILA
 ;
 I $$TODISPATH D NOSHULAM(HZM)
 ;
 S SHNHP=0
 ;
 I '$$PCKV D
 .F N1=$S($$TODISPATH&$G(P1HZMM):P1HZMM,1:1):1 Q:'$D(@$$^W4ORD@(HZM,N1))  S OKPAR=1 D PCLN(HZM,N1) Q:ERMDP
 ;
 I $$PCKV D
 .N N,N0,KV0,PAR0 S N0=$S($$TODISPATH&$G(P1HZMM):P1HZMM,1:1),KV0=" ",PAR0=" "
 .
 .N TMPHZ S TMPHZ=$$^W4MAIN("TMPHZ") K @TMPHZ
 .S N0=$S(N0>1:N0-1,1:"")
 .S N=N0 F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 ..N PAR S PAR=$P($G(^(N)),"\")
 ..N KV S KV=+$$SUG^W4P(PAR)
 ..I $E(PAR)="-" S KV=KV0,PAR=PAR0
 ..M @TMPHZ@(KV,PAR,N)=@$$^W4ORD@(HZM,N)
 ..S KV0=KV,PAR0=PAR
 .
 .S ERMDP=0
 .S KV="" F  S KV=$O(@TMPHZ@(KV)) Q:KV=""  D
 ..S PAR="" F  S PAR=$O(@TMPHZ@(KV,PAR)) Q:PAR=""  D
 ...S N="" F  S N=$O(@TMPHZ@(KV,PAR,N)) Q:N=""  D
 ....S OKPAR=1 D PCLN(HZM,N)
 .K @TMPHZ
 ;
210 ;--------------- HEARA ----------------------------
 I $D(P1HZTM)!$D(P1HZHB1),$$^W4MSL(NMB)!$G(@$$^W4PRM@("HRA2")) D
 .S HRA2=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\") Q:'$L(HRA2)
 .S TXT("R")="",TXT=$TR($J("",$$WDKAV)," ","-") D S1
 .S TXT("R")="",TXT=$J(HRA2,33) D S1
 ;
 I $$HBHR D
 .S HRA2=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\") Q:'$L(HRA2)
 .S TXT("R")="",TXT=$TR($J("",$$WDKAV)," ","-") D S1
 .S TXT("R")="",TXT=$J(HRA2,33) D S1
 ;
 S TXT("R")="",TXT=$TR($J("",$$WDKAV)," ","-") D S1
 ;
 S OKBH=0 D
 .N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D  Q:OKBH
 ..S PAR=$P($G(^(I)),"\") I $L($$SMB^W4BLNMVC(PAR)) S OKBH=1
 .I OKBH,$$HNHAH^W4HZMST(HZM) D
 ..I '$$ENG S TXT="* dgpd `ll - ziakeka mipneqn mihixt *" D S1
 ..I $$ENG S TXT="* Items marked by asterisk - without discount *" D S1
 ..S TXT="" D S1
 ;
 ;-------------- HELEK TAHTON - HANAHOT, TOTALS, TASHLUMIM -----------------
 ;
 D
 .I $$PAPJ^W4PRM,$$HBMSL(HZM),$$PAPJ^W4PRM,'$D(P1HZHB1("R")) D RIKUZQ1(HZM) Q
 ;
22 D HEADN
 ;
 I $D(@$$^W4ORD@(HZM,"PCMVC")) D ^W4PCMVC ; -- HADPASAT TLUSHEY MIVCAIM
 ;
 I $D(P1HZHB)!$D(P1HZHB2),$$^W4DLPK(NMB),'$G(PRTAWS) D  G:$G(PRTAWS) 2 ;--- SEFAH
 .I $$^W4CLOSE(HZM),$D(BLIPR) Q
 .S MZMNM=$$MAZMIN(HZM)
 .I $G(@$$^W4PRM@("TAWS")) D
 ..K BLIPR,P1HZHB,P1HZHB2 S PRTAWS=1
 ..S P1HZTM="S",NOMH=1 D HEADS,HEAD4
 ;
 I $G(P1HZTM)="S" K P1HZTM
 ;
END ;
 D KILL^%W1PRM("HSBPOS")
 I $G(PRINT)'="" L -@$$^W4GL("P1LOCK")@("PCHZ",PRINT)
 L  Q
 ;-------------------- END OF BODY -----------------
 ;
HBMSL(HZM) ;
 ;;I $D(P1HZHB)!$D(P1HZHB2),$$TMMSL^W4PRM,$$NOTM^W4PRM,$$HZM^W4MSL(HZM),'$$TAKEAWAY^W4HZMST(HZM) Q 1
 I $D(P1HZHB)!$D(P1HZHB2),$$TMMSL^W4PRM,$$NOTM^W4PRM,$$HZM^W4MSL(HZM) Q 1
 Q 0
 ;
 ;
PCLN(HZM,N1) ;
 N ST,STHZ,ADOM,SUMT,REF,N2,N3,N2V,TXT,P1H,P1H1
 S (ST,STHZ)=$G(@$$^W4ORD@(HZM,N1))
 K ADOM S SUMT=0,ERMDP=0 S REF=$$^W4ORD_"(HZM,N1)"
 N PAR S PAR=$P(STHZ,"\")
 ;
 I $D(^(N1))>9,'$$PAR2KITCH(PAR) X LINEPC
 ;
 D LINE Q:ERMDP
 S N2="" K PRINTF1,N3
 ;
 D ^W4N2V(HZM,N1)
 ;
 S N2V="" F P1H=1:1 S N2V=$O(@$$^W4MAIN("VRMHZ")@(N2V)) Q:N2V=""  D
 .S N2=$G(^(N2V)) Q:N2=""
 .S OKPAR2=0
 .S ST=$G(@$$^W4ORD@(HZM,N1,N2)) D:$D(^(N2))<10 LINE2
 .S N3="" F P1H1=1:1 S N3=$O(@$$^W4ORD@(HZM,N1,N2,N3)) Q:N3=""  S ST=$G(^(N3)) D LINE3
 ;
 I $D(PRINTF1) D
 .S TXT=$TR($J("",$$MDP("GWPC")-7)," ","-") D S1
 ;
 I P1H>1!($G(P1H1)>1),$G(PAR),$G(OKPAR) S TXT="" D S1
 K @$$^W4MAIN("VRMHZ")
 Q
 ;
 ;
PCKV(STAM) ;
 I $$PCHZKV^W4PRM Q 1
 I $$MANA^W4PRM=3 Q 1
 Q 0
 ;
MDP(IND) ;
 I $G(IND)="" Q ""
 Q $G(%MDP(IND))
 ;
HEAD2 ;
 I '$$ENG S TXT=" 4 : 3 : 2 : 1 :--- zetqez xe`z ---"
 I $$ENG S TXT="--- Supplements ---: 1 : 2 : 3 : 4 "
 D S1
 Q
 ;
HEAD3 ;
 Q:$G(@$$^W4PRM@("NOKOTTSF"))
 S TXT=":----------- zetqez -------------:"
 I $$MDP("GWPC")=80 S TXT="-------------------------------   zetqez   ------------------------------"
 I $$ENG S TXT=":----------- Supplements ---------:"
 D S1
 Q
 ;
HEAD4 ;
 S TXT=": ---------- dgex` hexit ----------:"
 I $$MDP("GWPC")=80 S TXT="------------------------------- dgex` hexit ------------------------------"
 I $$ENG S TXT=":--------- Lunch Items ------:  Sum  "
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
 .S TXT=$$MDP("BEEP")_$$MDP("BEEP"),ST=TXT D S11
 ;
 I '$$ENG S TXT=$$MDP("B")_$$MDP("R")_"* * *  g t q  * * *"_$$MDP("RL")_$$MDP("N") D S11
 S TXT="" D S11
 ;
 I $G(@$$^W4ORD@(HZM,"ETHB")) D
 .I '$$ENG S TXT=$$MDP("B")_$J($G(@$$^W4ORD@(HZM,"ETHB")),6)_" zipeaygl "_$$MDP("N") D S11
 .I $$ENG S TXT=$$MDP("B")_"To Invoice "_$J($G(@$$^W4ORD@(HZM,"ETHB")),6)_$$MDP("N") D S11
 ;
 I $G(@$$^W4ORD@(HZM,"ETHB2")) D
 .I '$$ENG S TXT=$$MDP("B")_$J(+$G(@$$^W4ORD@(HZM,"ETHB2")),6)_" i`xy` oeaygl "_$$MDP("N") D S11
 .I $$ENG S TXT=$$MDP("B")_"To Credit Bill "_$J(+$G(@$$^W4ORD@(HZM,"ETHB2")),6)_$$MDP("N") D S11
 ;
 I '$$ENG S TXT=$$MDP("B")_$J($$HZM(HZM),9)_" dpnfd"_$$MDP("N") D S11
 I $$ENG S TXT=$$MDP("B")_"Order "_$J($$HZM(HZM),9)_$$MDP("N") D S11
 S TXT="" D S11
 ;
 I $L($G(MZMNM)),$$SEFAHNM^W4PRM,$$TAW^W4DLPK($$NMB^W4HZMST(HZM)) D
 .I $$^%W1HB S TXT=$$MDP("B")_"<H>"_$J(MZMNM,12)_": oinfnd"_$$MDP("N") D S11
 .I '$$^%W1HB S TXT=$$MDP("B")_"Customer : "_$$ENG^%L1FRM(MZMNM,12)_$$MDP("N") D S11
 .S TXT="" D S11
 ;
 I $G(MKBL) D
 .I $$^%W1HB S TXT=$$MDP("B")_"<H>"_$J($$SHORT^W4NAME(MKBL),12)_": cilwnd"_$$MDP("N") D S11
 .I '$$^%W1HB S TXT=$$MDP("B")_"Typed by : "_$$ENG^%L1FRM($$SHORT^W4NAME(MKBL),12)_$$MDP("N") D S11
 .S TXT="" D S11
 ;
 N %TIM
 S %TIM=$ZD($H,"24:60") D
 .I '$$ENG S TXT=%TIM_" "_$$^%L1DC($H,1)_" : dwtd onf"
 .I $$ENG S TXT="Issue Time : "_$$^%L1DC($H,1)_" "_%TIM
 .D S11
 Q
 ;
 ;
HEADN ;----------------- HAZAGAT TASHLUMIM & KOTERET TAHTONA
 ;
 I $D(P1TNOPR) Q
 ;
 D GET(HZSCR,GLBV)
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 I $$KUPA^W4PLUK(MYDVN)!$$TODISPATH!$D(P1HZTM) D
 .N QNACS,QNIU
 .S QNACS=$$TOTQNPAR^W4HZMST(HZM,"W4ITACS",1)
 .S QN1U=$$TOTQNPAR^W4HZMST(HZM,"W4IT1USE",1)
 .
 .I $$NOPCCNT^W4PRM D
 ..S QN=$G(@$$^W4GL("W4SAHMDB")@(HZM,"ALL"))
 .
 .I '$$NOPCCNT^W4PRM D
 ..S QN=$$TOTQN^W4HZMST(HZM,1)
 ..;;S ^AA("W4HZTH-HEADN","QN0")=QN
 ..;;S ^AA("W4HZTH-HEADN","QNACS")=QNACS
 ..;;S ^AA("W4HZTH-HEADN","QN1U")=QN1U
 ..I $$DELIS^W4PRM S QN=QN-QNACS-QN1U ;;S ^AA("W4HZTH-HEADN","QN")=QN
 .
 .I '$$ENG,QN S TXT=$$MDP("B")_$J(QN,5)_" :dpnfda mihixt"_$$MDP("N") D S1 S TXT="" D S1
 .I $$ENG,QN S TXT=$$MDP("B")_"Items amount : "_$J(QN,5)_$$MDP("N") D S1 S TXT="" D S1
 .
 .I $$NOPCCNT^W4PRM,$$TODISPATH D
 ..N QN S QN=$$TOTQNP^W4HZMST(HZM,1)
 ..I '$$ENG S TXT=$$MDP("B")_$J(QN,5)_" : zevit k""dq"_$$MDP("N") D S1 S TXT="" D S1
 ..I $$ENG S TXT=$$MDP("B")_"Pizza amount : "_$J(QN,5)_$$MDP("N") D S1 S TXT="" D S1
 ..
 ..S QN=$G(@$$^W4GL("W4SAHMDB")@(HZM)) ;;$$TOTQNP^W4HZMST(HZM,2) ; -- 15/11
 ..I '$$ENG S TXT=$$MDP("B")_$J(QN,5)_" : xepza k""dq"_$$MDP("N") D S1 S TXT="" D S1
 ..I $$ENG S TXT=$$MDP("B")_"Owen amount : "_$J(QN,5)_$$MDP("N") D S1 S TXT="" D S1
 .
 .I $$DELIS^W4PRM D
 ..I '$$ENG,QN1U S TXT=$$MDP("B")_$J(QN1U,5)_" : inrt cg"_$$MDP("N") D S1 S TXT="" D S1
 ..I $$ENG,QN1U S TXT=$$MDP("B")_"One Use Items : "_$J(QN1U,5)_$$MDP("N") D S1 S TXT="" D S1
 ..
 ..I '$$ENG,QNACS S TXT=$$MDP("B")_$J(QNACS,5)_" :fixeqqw`"_$$MDP("N") D S1 S TXT="" D S1
 ..I $$ENG,QNACS S TXT=$$MDP("B")_"Accessories : "_$J(QNACS,5)_$$MDP("N") D S1 S TXT="" D S1
 ..
 ;
 I $$MDP("GWPC")=80 S SM=14
 I $D(P1HZHB2),$G(TMASR) G HEADNA
 I NOMH D SLH,CUT Q
 N %SCRN S %SCRN=HZSCR
 ;
 N T S T=0 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D  ; -- T - SUM BE HAZMANA
 .S T=T+$P(^(I),"\",7)
 ;
 I $G(SHNHP) D
 .I '$$ENG D
 ..S TXT=$$MDP("B")_$J(T-SHNHP,7,2)_" :zegpd iptl"_$$MDP("N") D S1
 ..S TXT=$$MDP("B")_$J(SHNHP,7,2)_" :zepnl zegpd"_$$MDP("N") D S1
 .I $$ENG S TXT=$$MDP("N")_"Total dish discounts : "_$J(SHNHP,14,2)_$$MDP("N") D S1
 ;
 ;;I $$MSLKZR^W4PRM,$$TODISPATH D CUT Q
 ;
 N KOLEL
 I $D(P1HZHB1)!($D(P1HZHB2)&'$D(BLIPR))!$D(P1HZHB3)!$$^W4DLPK(NMB)!$D(P1HZTM)!($D(P1HZHB)) D
 .D PCHNTOT
 ;
 ;
 N VT S VT=$J("",5)
 ;
 I SHUL!SHULA,SHUL+SHULA'<TSHL D SHULAM1 ;--- SHULAM BSUG TASHLUM EHAD
 ;
 I $D(P1HZHB3)!$D(P1HZHB)!$D(P1HZHB1),'$G(KOLEL) D PCIGUL
 ;
 I SHUL!'SHULA D  ; ------------- LE TASHLUM ----
 .I '$$ENG S TXT=$$MDP("B")_$J(TSHL,7,2)_" : melyzl"
 .I $$ENG S TXT=$$MDP("B")_"Due     : "_$J(TSHL,7,2)_$$MDP("N")_" NIS"
 .D S1
 ;
 ;
 ;
 I $D(P1HZHB3),TSHL-SHULA+TIP D FICTHB ;---- FIKTIV. HMK (MISHLOHIM) - SUGEI TASHLUM
 ;
 I '$D(P1HZTM),'$D(P1HZHB3),SHUL+ODEF+ODEFTL D EREHHB ; -- HESBON OR HESBONIT
 ;
 I $D(P1HZHB)!$D(P1HZHB1)!($D(P1HZHB5)&'$D(P1HZHB))!$D(P1HZTM)!$$TODISPATH!($D(P1HZHB2)&$$NOTM^W4PRM) D PCSUGT S TXT="" D S1 ;-------- HESBONIT ! HESHBON (NE ASHRAJ)
 ;
HEADNA ;
 I TSHL>(SHUL+SHULA),$D(P1HZHB1) D
 .I '$$ENG D
 ..S TXT=$$MDP("B")_$J(TSHL-SHUL-SHULA,7,2)
 ..N TXITRA S TXITRA="dxzi"
 ..I $$CODTS^W4HZMST(HZM)=1 S TXITRA="onefna "_TXITRA
 ..S TXT=TXT_" :"_TXITRA_$$MDP("N") D S1
 .
 .I $$ENG D
 ..S TXT=$$MDP("B")_"Balance : "
 ..S TXT=TXT_$J(TSHL-SHUL-SHULA,7,2)_$$MDP("N")_" NIS"
 ..D S1
 ;
 S TXT="" D S1
 ;
 D HODAA ; --> CUT
 ;
 I $D(P1HZHB)!$D(P1HZHB3),'$D(P1TNOPR) D  ;
 .I CA S DCM="`ay" D  ; ---------- HADPASAT K-A
 ..N DD S DD=$P($G(@$$^W4ORD@(HZM,"CB")),"\",7)
 ..S DTCB=$$^%L1DC(DD,1),TTCB=$$T^%L1TIME($P(DD,",",2))
 ..N I S I="" F  S I=$O(@$$^W4ORD@(HZM,"CB","V",I)) Q:I=""  D
 ...N A S A=$G(^(I)) Q:A=""
 ...D ^W4GTVCH(A,"V") D CA(I)
 ;
 ;
 I $$RKZSUG D RIKUZQ1(HZM); -- HALLO TEIMAN
 ;
 I $$SHULA^W4HZMST(HZM) D  Q:$G(@$$^W4PRM@("ASR"))=1!$G(TMASR) ; -- TL HAKAFA
 .I '$G(MAKOR) D
 ..I $D(@$$^W4ORD@(HZM,"TB","PC")),'$$SF^W4PRM D PCTBETEK
 ..I $D(@$$^W4ORD@(HZM,"CB","VC")),'$$SF^W4PRM D PCVCETEK
 .I $D(P1HZHB)!$D(P1HZHB2) D ASRWR
 .I $G(TMASR),'$D(P1TNOPR) S TXT=$C(10,10,10,10,10) D S1
 ;
 I $$GCOUPIT^W4HZMST(HZM) D
 .D PC^W4TLMTN(HZM)
 ;
 ;;I $G(ODEFTL),$D(P1HZHB) D ^W4ODTL(TLN,NCAB,ODEFTL,DHB,MAKOR)
 ;
 I $G(@$$^W4PRM@("CARD")),$D(P1HZHB) D PCCARD ; -- HADPASAT KARTISIM
 ;
 I $$BSL^W4PRM,$$BSCARD^W4HZMST(HZM),$D(P1HZHB1) D PCBSL
 ;
 Q  ;----------------------- END KOT TAHTONA -------------
 ;
 ;
PCHNTOT ;
 S KOLEL=0
 ;;D ^W4HZMVC1(HZM,1); -- 02.03.23
 D PCET^W4HZMVC1(HZM)
 ;
 I '$$ENG D  ; -- HEBREW
 .S TXT=$$MDP("B")_$J(T,7,2)_" : k""dq"_$$MDP("N") D S1
 .
 .I DMSH D
 ..S TXT=$$MDP("B")_$J(DMSH,7,2)_" : "_$S($$^W4MSL(NMB):"gelyn ",1:"zexiy ")
 ..S TXT=TXT_$S($G(DMSAH):$J(DMSAH,1,1)_"%",1:"inc")_$$MDP("N") D S1
 ..S KOLEL=1
 .
 .I HNHAH D
 ..N HNHA S HNHA=$$HNHA^W4HZMST(HZM) I HNHA<0 S HNHA=-HNHA
 ..S TXT=$$MDP("B")_$J(-HNHA,6,2)_" = "_$J($S(HNHAH>0:HNHAH,1:-HNHAH),4,1)_"% "
 ..I HNHA>0 S TXT=TXT_"dgpd"_$$MDP("N")
 ..I HNHA<0 S TXT=TXT_"zexiy inc"_$$MDP("N")
 ..S KOLEL=1
 ..D S1
 .
 .I $$LKHNH^W4HZMST(HZM) D  ; -- HANAHAT LAKUAH
 ..N LKHNH S LKHNH=$$LKHNH^W4HZMST(HZM)
 ..S TXT=$$MDP("B")_$J(-LKHNH,7,2)_" : "
 ..S TXT=TXT_"dtwd zegpd"_$$MDP("N"),TXT("R")=1 D S1
 ..S KOLEL=1
 .
 .I $$HNH1^W4HZMST(HZM) D  ; -- HANAHOT NOSAFOT
 ..N HNH1 S HNH1=$$HNH1^W4HZMST(HZM)
 ..S TXT=$$MDP("B")_$J(-HNH1,7,2)_" : "
 ..S TXT=TXT_"ztqep dgpd"_$$MDP("N") D S1
 ..S KOLEL=1
 .
 .I $G(TIP),$$^W4TIPPD($$DTK(HZM)) D TIP(TIP) S KOLEL=2
 .
 .I KOLEL D
 ..D PCIGUL   
 ..S TXT=$$MDP("B")_$J(TSHL+$S(KOLEL=2:$G(TIP),1:0),7,2)
 ..S TXT=TXT_" : llek k""dq"_$$MDP("N") D S1
 ..I $G(TIP),KOLEL'=2 D TIP(TIP)
 ;
 ;
 I $$ENG D  ; ----- ENGLISH
 .S TXT=$$MDP("B")_"Total   : "_$J(T,7,2)_$$MDP("N")_" NIS" D S1
 .
 .I DMSH S TXT=$$MDP("B")_"Service : "_$J(DMSH,7,2)_" NIS"_$$MDP("N") D S1 S KOLEL=1
 .
 .I HNHAH D
 ..S TXT=$$MDP("B")_"Discount "_$J(HNHAH,4,1)_"% = "_$J(-$$HNHA^W4HZMST(HZM),7,2)_$$MDP("N") D S1 S KOLEL=1
 .
 .I $$HNH1^W4HZMST(HZM) D
 ..N HNH1 S HNH1=$$HNH1^W4HZMST(HZM)
 ..S TXT=$$MDP("B")_$S(HNH>0:"Discount",1:" Add.     ")_" : "
 ..S TXT=TXT_$J($S(HNH1>0:-HNH1,1:HNH1),7,2)_$$MDP("N")_" NIS" D S1
 ..S KOLEL=1
 .
 .I $G(TIP) D TIP(TIP) S KOLEL=1
 .I KOLEL S TXT=$$MDP("B")_"To pay  : "_$J(TSHL,7,2)_$$MDP("N")_" NIS" D S1
 Q
 ;
MVB(STAM) ;
 I $P($G(@$$^W4ORD@(HZM,"CB","CH",1)),"*",2)="B" Q 1
 Q 0
 ;
SHULAM1 ;
 I SHUL'>(MZM+ODEF),SHUL'<0,'SHULA S VT=$S($$ENG:"Cash",1:"onefn")
 I SHUL=CHK,'SHULA S VT=$S($$CODTS^W4HZMST(HZM)=12:" PAIDIT ",$$MVB:" "_$$BANK_" ",'$$ENG:"  wiy",1:"Check") Q
 I SHUL=CA,'SHULA S VT=$S($$ENG:"Cr.Card ",1:"  `""k") Q
 I SHUL=TL,'SHULA S VT=$S($$ENG:"Coupon ",1:" yelz") Q
 I SHULA,'SHUL S VT=$S($$ENG:"Credit ",1:" dtwd") Q
 Q
 ;
 ;
BANK(STAM) ;
 I $$ENG Q "BANK"
 Q " zi`wpa dxard"
 ;
PCIGUL ;
 I $G(MAKOR)!$D(P1HZHB1),$G(@$$^W4PRM@("IGUL")),+TSHL\1'=+TSHL&($G(@$$^W4PRM@("IGUL"))=1)!($G(@$$^W4PRM@("IGUL"))=2&(+TSHL'=$J(TSHL,1,1))),TSHL-SHUL-SHULA<-1!(TSHL-SHUL-SHULA>1) D
 .N PUTHNH D ^W4IGUL I HNH2 D
 ..N HNH S HNH=$$HNH^W4HZMST(HZM)+HNH2
 ..F PUTHNH="HNH2","HNH","TSHL" D
 ...D PUT^W4SCREF($$^W4ORD_"(HZM)","P1HZMS",1,PUTHNH)
 ..I $$D^W3TMPORD(JB)=11 D  ; -- ???
 ...F PUTHNH="HNH","TSHL" D
 ....D PUT^W3HZMST(HZM,PUTHNH,$G(@PUTHNH))
 ;
 I $G(HNH2),'SHUL!'SHULA!'$D(P1HZHB) D
 .S TXT=$$MDP("B")
 .I '$$ENG S TXT=TXT_$J(-HNH2,7,2)_" : lebir"
 .I $$ENG S TXT="Rounded : "_$J(-HNH2,7,2)
 .S TXT=TXT_$$MDP("N") D S1
 Q
 ;
 ;
 ;
FICTHB ;
 S TXT="" D S1
 I '$$SHUL^W4HZMST(HZM)<.5 Q  ; -- 25/11/25
 ;
 I '$$ENG D
 .N PAID S PAID=TSHL-SHULA+TIP
 .I $$SHUL^W4HZMST(HZM) S PAID=$$SHUL^W4HZMST(HZM)
 .S TXT=$C(10)_$$MDP("B")_$J(PAID,7,2)_" : mley"_$$MDP("N") D S1
 .N VT S VT="     "
 .I $G(CA) S VT="  `""k",TXT=$J("",18)_$J(CA,7,2)_" "_VT D S1P
 .
 .I TSHL-SHULA-$G(CA)>0.5 D
 ..S VT=$S($G(CODTS)=2&$$MVB:$$BANK,$G(CODTS)=2:"  wiy",1:"onefn")
 ..N SUM S SUM=TSHL-SHULA-$G(CA)
 ..D
 ...I VT["onefn",$$SMZ^W4HZMST(HZM)>0 S SUM=$$SMZ^W4HZMST(HZM)+SUM Q
 ...I $$SCH^W4HZMST(HZM)>0 S SUM=$$SCH^W4HZMST(HZM)
 ..S TXT=$J("",18)_$J(SUM,7,2)_" "_VT D S1P
 .
 .I $$SHUL^W4HZMST(HZM) D
 ..S TXT=$$MDP("B")_$J(TSHL-SHULA+TIP-$$SHUL^W4HZMST(HZM),7,2)_" : dxzi"_$$MDP("N")
 ..D S1
 ;
 I $$ENG D
 .S TXT=$$MDP("B")_"Paid       : "_$J(TSHL-SHULA+TIP,7,2)_$$MDP("N") D S1
 .N VT S VT="     "
 .I $G(CA) S VT="Credit Crad",TXT=$J(CA,7,2)_" "_VT D S1P
 .I TSHL-SHULA-$G(CA)>0.5 D
 ..S VT=$S($G(CODTS)=2:"Check      ",1:"Cash       ")
 ..S TXT=VT_" "_$J(TSHL-SHULA-$G(CA),7,2) D S1P
 Q
 ;
 ;
EREHHB ;
 N SUM,ZG S SUM=SHUL+ODEF+ODEFTL
 ;
 I '$$ENG D
 .I '$D(P1HZHB) D
 ..S TXT=$$MDP("B")_$J(SUM,7,2)_" : "_$$MDP("N") ; -- SUM
 ..S TXT=TXT_$G(VT)_" "_$$MDP("B")_"mley"_$$MDP("N") D S1
 .
 .I $D(P1HZHB) D
 ..S SUM=SHUL I '$$^W4TIPPD($$DTK(HZM))!$$^W4TIPCBU($$DTK(HZM)) S SUM=SUM-$G(TIP)
 ..N SUMHB S SUMHB=$$TSHL^W4HZMST(HZM)-$$SHULA^W4HZMST(HZM)
 ..I '$G(TIP),SUM>SUMHB S SUM=SUMHB
 ..S TXT=$$MDP("B")_$J(SUM,7,2)_" : "_$$MDP("N") ; -- SUM
 ..S TXT=TXT_$$MDP("B")_"z-ayg jxr"_$$MDP("N") D S1
 ..D PCMAM
 ..S TXT=$$MDP("B")_$J("",7)_" : mley"_$$MDP("N") D S1
 ;
 I $$ENG D
 .I '$D(P1HZHB) D
 ..S TXT=$$MDP("B")_"Paid "_VT_$$MDP("N")_VT_$$MDP("B")_$J(SUM,7,2)_$$MDP("N") D S1
 .
 .I $D(P1HZHB) D
 ..S SUM=SHUL I '$$^W4TIPPD($$DTK(HZM))!$$^W4TIPCBU($$DTK(HZM)) S SUM=SUM-$G(TIP)
 ..S TXT=$G(TXT)_$$MDP("B")_"Inv.value:"
 ..S TXT=TXT_$J(SUM,7,2)_$$MDP("N") D S1 ; -- SUM
 ..D PCMAM
 ..S TXT=$$MDP("B")_"Paid    "_$$MDP("N") D S1
 Q
 ;
 ;
PCSUGT ;
 I $$BIGVT!MZM S TXT="" D S1
 I CHK D
 .I $D(@$$^W4ORD@(HZM,"CB","CH"))#2 D ^W4GTVCH(^("CH"),"CH") D CH
 .N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,"CB","CH",I))  D ^W4GTVCH(^(I),"CH") D CH
 ;
 N CODTS S CODTS=$$CODTS^W4HZMST(HZM)
 N ITRA S ITRA=$$ITRA^W4HZMST(HZM)
 ;
 I MZM!ITRA,MZM<SHUL!SHULA!$D(P1HZHB)!$$BIGVT!$D(P1HZTM)!$$TODISPATH D
 .I 'MZM,'ITRA Q
 .I MZM D  Q
 ..S TXT=$J("",15)_$S($$ENG:" Cash",1:" onefn ")_$J(MZM+ODEF,7,2) D S1P
 .I $$HZM^W4MSD(HZM) Q
 .I $D(P1HZHB1) Q
 .I $$TODISPATH,'$$HZAFTPAY^W4PRM Q
 .S TXT=$J("",15)_$S($$ENG:" Cash",1:" onefn ")_$J(ITRA,7,2) D S1P Q
 ;
 I $G(@$$^W4PL@("MATB")),$D(@$$^W4ORD@(HZM,"CB","M")) D  ; ----MATBEA
 .N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","M",N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..I N>1 D
 ...S TXT="   g""y "_$J(A*$P(A,"!",2),7,2)_"  = "
 ...S TXT=TXT_$J($P(A,"!",2),6,3)_" * "_$P($G(@$$^W4GL("P1SUGM")@(N)),"\",2)
 ...S TXT=TXT_" "_$J(A,6,2) D S1
 ;
 I TL D
 .I '$$ENG S TXT=$J("",15)_"  yelz "_$J(TL+ODEFTL,7,2) D S1P
 .I $$ENG S TXT="Coupon   "_$J(TL+ODEFTL,7,2) D S1P
 ;
 I CA D
 .I '$$ENG S TXT=$J("",15)_"   `""k "_$J(CA,7,2) D S1P
 .I $$ENG S TXT=$J(CA,7,2)_" Cr.Card" D S1P
 ;
 I SHULA D
 .I '$$ENG S TXT=$J("",15)_"  dtwd "_$J(SHULA,7,2) D S1P
 .I $$ENG S TXT=$J(SHULA,7,2)_" Credit" D S1P
 ;
 D  ;  ---------- TIP, ODEF --------------
 .I $G(TIP),'$$^W4TIPPD($$DTK(HZM)) D TIP(TIP)
 .I $G(ODEFTL)>0 D ODEFTL(ODEFTL) Q
 .;;S ODEF=SHUL+SHULA-TSHL-$G(TIP)
 .;
 .I TSHL>0&(ODEF>0)!(TSHL<0&(ODEF<0)) D ODEF(ODEF) Q
 .;;I MZM,MZM<SHUL,MZM<0 D ODEF(-MZM) Q
 .I TL,TL<(SHUL+SHULA),TSHL<0,TL<0 D ODEFTL(-TL) Q
 .;;I TSHL+$G(TIP)<SHUL,TSHL>0 D ODEF(SHUL+SHULA-TSHL-$G(TIP)) Q
 Q
 ;
 ;
HODAA ;
 ;
 S MZMNM=$$MAZMIN(HZM)
 ;
 I FLAGSHVA<0,$D(P1HZHB1) D
 .I '$$ENG S TXT="       i`xy` iqihxk milawn `l ",TXT("R")=1 D S1
 .I $$ENG S TXT=" Don't accept credit cards ",TXT("R")=1 D S1
 ;
 I '$$TODISPATH,'$G(DMSH)!$$^W4MSL(NMB),'$$TAW(NMB),'$$^W4TAWMSL(HZM),'$D(P1HZHB)!$G(@$$^W4PRM@("BOTHB")),'$G(@$$^W4PRM@("NOHDSRV")) D
 .I '$$ENG S TXT=$$MDP("B")_" zexiy llek `l xignd"_$$MDP("N") D S1
 .S TXT=$$MDP("B")_"SERVICE NOT INCLUDED"_$$MDP("N") D S1
 ;
 I $D(P1HZHB)!$D(P1HZHB2),$$SUPER^W3PRM D
 .N ATAV,A S ATAV=0
 .N N S N="" F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 ..S A=$G(^(N)) I $P(A,"\",7)<0,$P(A,"\",5)'<0 S ATAV=ATAV-$P(A,"\",7)
 .I ATAV>0,'$$ENG D
 ..S TXT=$J("! g""y "_$J(ATAV,2,2)_" zkqg ef dipwa,xwi gewl",39) D S1
 .I ATAV>0,$$ENG D
 ..S TXT="Dear customer in this purchase you saved "_$J(ATAV,2,2)_" NIS" D S1
 ;  
 I $D(P1HZTM) D SLH
 ;
 I $$WOLT^W4HZPCHD(HZM) D
 .I $D(P1HZHB)!$D(P1HZHB2) Q
 .S TXT=$$MDP("BB")_$J($$NOMWOLT^W4HZPCHD(HZM),13)_" : WOLT"_$G(%MDP("N"))
 .D S1
 ;
 I $$HLTM G HODAA1
 ;
 D KAV2
 ;
 I '$$ENG S TXT=$$MDP("B")_$J(HZM,14)_" dpnfd"_$$MDP("N") D S1
 I $$ENG S TXT=$$MDP("B")_"Order "_$J(HZM,14)_$$MDP("N") D S1
 ;
 I MZMNM'="",$$SEFAHNM^W4PRM,$$TAW^W4DLPK(NMB) D
 .I '$$ENG S TXT=$$MDP("B")_$J(MZMNM,12)_" oinfn"_$$MDP("N") D S1
 .I $$ENG S TXT=$$MDP("B")_"Cust "_$J(MZMNM,12)_$$MDP("N") D S1
 .S TXT=$TR($J("",$$WDKAV)," ","-") D S1
 ;
HODAA1 ;
 I '$D(P1HZTM) D
 .I $G(@$$^W4PRM@("LAST")) N MKBL S MKBL=$G(@$$^W4GL("P1MLZ")@(HZM))
 .I $L($G(MKBL)) D
 ..S TXT=$$MDP("B")
 ..N TAFKID S TAFKID=$S($D(@$$^W4GL("P1BARMAN")@(MKBL)):" onxa",1:$$PC^W4WAITER)
 ..I $$^%W1HB S TXT=TXT_"<H>"_$$HBNAME($$SHORT^W4NAME(MKBL),18-$L(TAFKID))_" :"_TAFKID_"<H>"_$$MDP("N")
 ..I '$$^%W1HB S TXT=TXT_$S($D(@$$^W4GL("P1BARMAN")@(MKBL)):"Barman",1:"Waiter")_" "_$$ENGNAME($$SHORT^W4NAME(MKBL),12)_$$MDP("N")
 ..D S1
 ;
 I $$MSPYOM^W4PRM,$G(MAKOR),'$$ZAHI^W4PRM D
 .N NOM S NOM=$$^W4MSPYOM(HZM)
 .N TXT S TXT="" D S1
 .N RV1,RV2 S RV1=$J("",20-$L(NOM)\2)
 .S RV2=$J("",20-$L(NOM)-$L(RV1))
 .S TXT=$$MDP("I")_$$MDP("BB")_RV1_NOM_RV2_$$MDP("IE")_$$MDP("N")
 .D S1
 ;
 S SHEEL=0
 I $D(@$$^W4GL("P1HOD")@("D")),'$$PCDET(HZM)!$G(@$$^W4PRM@("KOTDMSL")) D KOTD ;---------------- SHEELON
 ;
 I $D(P1HZHB)!$D(P1HZHB3),$G(CA),$G(@$$^W4PRM@("NOCUTFIRST")) Q
 ;
 I $D(P1HZHB2),$G(@$$^W4PRM@("NOCUTFIRST")) Q  ;
 ;
 D CUT
 Q
 ;
 ;
TAW(NMB) ;
 I $$^W4DLPK(NMB) Q 1
 Q 0
 ;
KOTD ;
 N SD,ST,ST1,HESHBON
 N SOAD1 S SOAD1=SOAD I $G(@$$^W4PRM@("SHEELSD1")) S SOAD1=1
 ;
 F SD=1:1:SOAD1 D
 .K SS Q:SD>1&'SHEEL
 .N SS F I=1:1:25 Q:'$D(@$$^W4GL("P1HOD")@("D",I))  S ST=$G(^(I)) Q:ST?.P1"*".P  Q:ST="?"&'$D(P1HZHB1)  D
 ..I ST?1"?".P,$G(P1HZHB1),'$$HEADNHZ D  S SHEEL=I Q
 ...N PCN,ST S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 ...S ST=$C(10,10,10,10,10)_$$MDP("CUT") D S12
 ...S TXT=$J("",5)_$$MDP("B")_$$MDP("R")_" *** "_$S($$ENG:"Service Feedback",1:"zexy aeyn")_" *** "_$$MDP("RL")_$$MDP("N") D S1
 ...S TXT="" D S1
 ...S TXT=$$T^%L1TIME($P($H,",",2))_" "_$$^%L1DC($H,1) D S1
 ...I '$$ENG D
 ....S TXT=$J("",23)_$J($$SHORT^W4NAME(MKBL),8)_$S($D(@$$^W4GL("P1BARMAN")@(MKBL)):" onxa",1:$$PC^W4WAITER) D S1
 ....S TXT=$J("",5)_$$MDP("B")_$J($$HZM(HZM),6)_$$MDP("N")_" dpnfd "_$$MDP("B")_$J(NMB,3)_$$MDP("N")_" "_$$PC^W4DICTBL D S1
 ...I $$ENG D
 ....S TXT=$S($D(@$$^W4GL("P1BARMAN")@(MKBL)):"Barman",1:$$PC^W4WAITER)_" "_$J($$SHORT^W4NAME(MKBL),8) D S1
 ....S TXT=$$PC^W4DICTBL_$$MDP("B")_$J(NMB,3)_$$MDP("N")_" Order "_$$MDP("B")_$J($$HZM(HZM),6)_$$MDP("N") D S1
 ...S TXT="" D S1
 ...S SS=""
 ..
 ..Q:SD>1&'$D(SS)
 ..
 ..S ST1=$$SPA^%L1FRM(ST),HESHBON=0
 ..;
 ..I ST1["$" D
 ...S HESHBON=1
 ...S ST1=$TR(ST1,"$","")
 ..;
 ..I SHEEL,'$D(P1HZHB1) Q
 ..I SHEEL,HESHBON Q
 ..I 'SHEEL,HESHBON,'$D(P1HZHB1) Q
 ..I 'SHEEL,'HESHBON,$D(P1HZHB1),'$G(@$$^W4PRM@("KOTDMSL")) Q
 ..;
 ..S TXT=ST1_$J("",GWPC-$$L^%L1FRM(ST1,"#","#")\2) D PCST(TXT) Q
 .
 .D SETHEADN
 Q
 ;
 ;
CA(IND) ;------- CARTISEJ ASHRAJ
 N I D MDPPC
 D PUT^%W3DEB("W4HZTH-CA","HZM-HZM & FLP=FLP & MAKOR=MAKOR & PRINT=PRINT")
 I $G(HZM),FLP,MAKOR Q
 I MAKOR,$G(@$$^W4ORD@(HZM,"CB","V",IND,"NOCAPC")) Q
 ;
 N MAS S %TIM=$ZD($H,"24:60") S MAS(1)=$$^%L1DC($H,1)_" "_%TIM
CA1 ;--- T.VX FROM P1TZ
 Q:$D(P1TNOPR)
 I '$D(TSS) D ^%L1TS
 Q:$G(PRINT)<3
 I $L($G(NCA))<6!'$G(NCA) Q
 ;;I $G(HZM),$D(@$$^W4ORD@(HZM,"EMV")) D PCCAEMV(HZM,IND) Q   ; 03/03/19 -> COMMENT
 ;
 ;
 K NOCUT
 ;;**;;I $G(PRINT)<3 S %SAY=" ! dxcbed `l dtew zqtcn z`f dcnrl " X %XMSGV(1) Q
 S VVTS=VTS S:$E(VVTS)="$" VVTS=$E(VVTS,2,10)
 ;
 S MAS(2)=$$RPL^%L1FRM(SHEMCA,"Cal","CAL")
 S MAS(2)=$$RPL^%L1FRM(SHEMCA,"laC","CAL")
 S MAS(2)=$$RPL^%L1FRM(MAS(2),$TR("Cal",TS0,TSS),"CAL")
 S MAS(2)=$$RPL^%L1FRM(MAS(2),$TR("laC",TS0,TSS),"CAL")
 ;
 N PRM S PRM=$G(@$$^W4SG("PARMNEW"))
 S MAS(3)=$S('$G(MAKOR):"wzrd",1:"")
 S MAS(4)=NCAB
 S MAS(5)=$E($G(PRM),46,60)
 N VER S VER=$G(@$$^W4SG("VERSION"))
 S MAS(10)="ABS-"_$E(VER,1,3)
 S MAS(10)=MAS(10)_"-6S"
 S MAS(15)=$E($G(@$$^W4SG("START")),1,7)
 S MAS(5)=""
 S MAS(15)=$G(@$$^W4PRM@("ASH","MASOF"))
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
 I NCA D
 .S MAS(35)="..."_$E(NCA,$L(NCA)-3,$L(NCA))
 .S MAS(351)=$E(+NCA,1,4)_"-"_$E(+NCA,5,8)_"-"_$E(+NCA,9,12)_"-"_$E(+NCA,13,20)
 S MAS(351)=MAS(35) ; -- 24/11/24
 I 'NCA S (MAS(35),MAS(351))=""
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
 S MAS(90)="" I $G(HZM) S MAS(90)=$$HZM(HZM)_" dpnfd"
 I $G(TZK) S MAS(90)=$J(TZK,5)_" iekif 'z"
 I $G(DCM)["dlaw" S MAS(90)=$J(NCAB,5)_" dlaw"
 I $D(PRG) S MAS("PRG")=1 ;-- PROGON V KONCE
 N NMB I $G(HZM) S NMB=$P(@$$^W4ORD@(HZM),"\")
 ;
 I $G(HZM),$G(NMB),'$G(DMSH)!$$^W4MSL(NMB),'$$TAW(NMB),'$$^W4TAWMSL(HZM),'$D(P1HZHB)!$G(@$$^W4PRM@("BOTHB")),$G(@$$^W4PRM@("HDSRV")) D
 .S MAS(95)="    zexy llek `l "
 .S MAS(96)="   SERVICE NOT INCLUDED"
 .;;S MAS(97)="INCLUDED"
 ;
 I $G(HZM),$G(NMB),$$^W4MSD(NMB),$G(MAKOR) D
 .N MLZ S MLZ=$P($G(@$$^W4ORD@(HZM)),"\",18)
 .I $G(@$$^W4PRM@("LAST")),$G(@$$^W4PRM@("MLZ")),$G(@$$^W4GL("P1MLZ")@(HZM)) S MLZ=@$$^W4GL("P1MLZ")@(HZM)
 .S MAS(91)=$$SHORT^W4NAME(MLZ)_" "_$$PC^W4WAITER
 ;
 I $G(HZM),$G(TIPCA) S MAS(98)=TIPCA
 ;
 S MAS("NOPTH")=1
 S LAB="SHV96"
 ;;S ^PETEK=5.4
 D ^W4CB K PRG
CACUT I '$$^W6 D CUT ; -- 25/10/23 $$^W6
 Q
 ;
 ;
CH ;
 N SUGPAY S SUGPAY=$S($$CODTS^W4HZMST(HZM)=12:"PAIDIT",$$MVB:$$BANK,$$ENG:"Check",1:" wiy")
 S TXT=$J("",15)_$J(SUGPAY,6)_" "_$J(CHS,7,2)
 I $$ENG S TXT=SUGPAY_" "_$J(CHS,7,2)
 D S1
 Q
 ;
PCTBETEK ;
 N RECID,TXT S RECID=""
 F  S RECID=$O(@$$^W4ORD@(HZM,"TB","PC",RECID)) Q:RECID=""  D
 .S TXT=$$MDP("B")_$S($$ENG:"Copy",1:"wzrd")_$$MDP("N") D S1
 .N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"TB","PC",RECID,N)) Q:N=""  D
 ..S TXT=$G(^(N)) D S1
 .D CUT
 Q
 ;
 ;
PCVCETEK ;
 N RECID,TXT S RECID=""
 F  S RECID=$O(@$$^W4ORD@(HZM,"VC",RECID)) Q:RECID=""  D
 .S TXT=$$MDP("B")_$S($$ENG:"Copy",1:"wzrd")_$$MDP("N") D S1
 .S TXT=$$GETBON^WV(HZM,RECID,"PRINTMSG")
 .D ^WVPC(TXT,1,1)
 Q
 ;
 ;
PCBSL ;
 I $$BSNOPCHB^W4PRM Q
 N A,TMP S TMP=$$TMP^WBSTAT K @TMP
 N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,"BSL","INVPC",I))  D
 .S A=$G(^(I))
 .S @TMP@(I)=A
 D PCTL^WBSTAT($$HDFUNC^WBSTAT("STAT")_"!")
 Q
 ;
 ;
ASRWR ;
 N MAKOR0 S MAKOR0=$G(MAKOR)
 N LKHN,LKAH,LKHNH,ASR,HRA1,LKHR,HZMLK,TLUSH,KMTL,FLP,LKHN1,LKHR1,CIBVT,CIBCARD,CIBCID,CIBUID,CIBUIC,TSFMH,TIPAS,TBCARD,TBRECID,COUPNMB,COUPNM,COUPTEL,MAKOR
 I '$D(HZSCR) D ^W4IN
 ;
 D GET(HZSCR,GLBV) Q:'SHULA
 ;
 I SHULA D
 .N I S I="" F  S I=$O(@$$^W4ORD@(HZM,"CB","ASR",I)) Q:I=""  D  Q:$L($G(LKHN))<4
 ..D ^W4GTVCH(^(I),"ASR") Q:$L($G(LKHN))<4
 ..S MAKOR=$S($P($G(@$$^W4ORD@(HZM,"ETHB2")),",",I):0,1:1)
 ..I 'FLP!('MAKOR&'$D(PRBIT)) D
 ...I 'FLP,$D(PRBIT) N MAKOR S MAKOR=1
 ...D ASR(I) Q:$D(P1TNOPR)
 ...S $P(@$$^W4ORD@(HZM,"CB","ASR",I),"*",11)=1 ; -- PECH
 Q
 ;
 ;
ASR(MSAS) ;
 N $ZT S $ZT="ZG "_$ZL_":SVER^%L1X"
 N HBASR I '$D(P1DZ) D ^W4IN
 D PUT^%W3DEB("W4HZTH-ASR","MSAS=MSAS & FLP=FLP & MAKOR=MAKOR & LKHN=LKHN & HZM=HZM")
 ;
 I FLP,$G(MAKOR0),'$$HBNOW(LKHN)!$D(@$$^W4ORD@(HZM,"HBNOW")) Q
 I FLP,$G(MAKOR0) S HBASR=$$^W4LHBZ(LKHN,HZM) I HBASR D  Q  ; -- HB MIYAD HELKIT
 .N RESPRN S RESPRN=$$PRINT^W4LHBZ(LKHN,HBASR,HZM)
 .S @$$^W4ORD@(HZM,"HBNOW")=HBASR
 .S @$$^W4ORD@(HZM,"HBNOW",MSAS)=HBASR
 ;
 N MAS,MSP,OK,HNH
 S %TIM=$ZD($H,"24:60") S MAS(1)=$$^%L1DC($H,1)_"  "_%TIM
 ;
 I MAKOR D
 .N HB2 S HB2=$P($G(@$$^W4ORD@(HZM,"ETHB2")),",",MSAS)
 .I HB2 Q  ;,$P($G(@$$^W4GL("P1HB2")@(HB2)),"\")=HZM Q
 .S (MAS(2),MSP)=$O(@$$^W4GL("P1HB2")@(9999999),-1)+1
 .I MSP<1 S MSP=1
 .S $P(@$$^W4ORD,"\",4)=MSP
 .D SETHB2
 ;
 I 'MAKOR S MAS(2)=$P($G(@$$^W4ORD@(HZM,"ETHB2")),",",MSAS)
 ;
 ;;S ^AA("W4HZTH","MAKOR")=MAKOR
 I '$$HBNOW(LKHN)!'MAKOR Q:$D(P1TNOPR)
 ;
 I $$^W4TBLKH,$D(@$$^W4ORD@(HZM,"TB"))>9 Q  ; -- WAS LKHN=$$^W4TBLKH
 ;
 I 'MAKOR,$$HBNOW(LKHN),'$$HBNOWBIG^W4PRM D PCHBNOWETEK
 ;
 ;;S ^AA("W4HZTH","HBNOWBIG")=$$HBNOWBIG^W4PRM
 I MAKOR,$$HBNOW(LKHN),'$$HBNOWBIG^W4PRM D  ; PRINT HESB MIYADIT
 .I $$BSL^W4PAYVW("ASR",MSAS) Q
 .N P1TNOPR
 .;;S ^AA("W4HZTH","HBASR")=$G(HBASR)
 .I $G(HBASR) S RESPRN=$$PRINT^W4LHBZ(LKHN,HBASR,HZM)
 .
 .I $$TSHL^W4HZMST(HZM)'<0 Q
 .; --- BITUL
 .N PRM S PRM=+$G(@$$^W4ORD@(HZM,"HBNOW",MSAS))_";1;TZ"
 .S RESPCHB=$$PRINTCSR^W4HSBYVW(PRM) ; ---- ?????
 ;
 Q:$D(P1TNOPR)
 ;
 I $$^WVLKH,LKHN=$$^WVLKH,$G(@$$^W4PRM@("VCARD")) Q
 ;
 I $$HBNOW(LKHN) Q
 ;
 ; ---------------------- PRINT TLUSH ASHRAI --------------
 S MAS(3)=LKHN,MAS(4)=$$HBR^%L1FRM($$LKH^W4L(LKHN),16)
 N LKHR S LKHR=$$LKHR^W4L(LKHN)
 N LKHR1 S LKHR1=$$LKHR1^W4L(LKHN)
 I $G(LKHR) D
 .S MAS(20)=LKHR,MAS(21)=$$HBR^%L1FRM(LKHR1,16)
 ;
 I $G(@$$^W4PRM@("ASRITRA")) D
 .I 'MAKOR S MAS(5)="" Q
 .S MAS(5)=$J($$ITRA^W4L(LKHN),2,2)
 ;
 S MAS(6)=+LKAH
 S HNH=LKHNH ;$P(@$$^W4ORD@(HZM),"\",8)
 S MAS(7)=$J(ASR+HNH,2,2)
 I MAS(6)<100,$J(MAS(7),1,1)'=$J(100*ASR/(100-MAS(6)),1,1) S MAS(6)=0
 S MAS(8)=$J(HNH,2,2)
 I '$$ENG S MAS(10)=$S('$G(MAKOR):"wzrd",1:"xewn")
 I $$ENG S MAS(10)=$S('$G(MAKOR):"Copy",1:"Original")
 S MAS(11)=HZM
 S (MAS(12),MAS(35))=$S($L($G(HZMLK)):HZMLK,$L($G(HZMLAK)):HZMLAK,1:"")
 S MAS(13)=$$TOCUSNAME^W4HZMST(HZM)
 S MAS(15)=$J(ASR,2,2)
 I $G(CIBCARD) S MAS(25)=$$^WCKBCARD(CIBCARD)
 I '$G(CIBCARD),$G(CIBUID) S MAS(25)=CIBUID
 I $G(CIBCID) S MAS(30)=CIBCID
 I $$TIP^W4HZMST(HZM) S MAS(98)=$$TIP^W4HZMST(HZM)
 I $G(@$$^W4PRM@("ASR"))=1 S MAS("EHAD")=""
 S MAS("NOPTH")=1
 ;
 I '$G(TMASR) S LAB="ASR",OK=1 D  D:OK>0 ^W4CB,SIGNPC(HZM,"ETHB2",MSAS) D:OK>0 CUT Q  ;-- OK>0 BIMKOM OK - 25/05/25 ;; CUT - 07/08/17
 .I $G(@$$^W4PRM@("ASR"))=-1 S OK=-1 Q
 .I $$IFVC^WV(HZM,MSAS),$$VCNOPC^W4PRM Q
 .I $D(@$$^W4ORD@(HZM,"CB","ASR",1)) D
 ..S TLUSH=$P(^(1),"*",8),KMTL=$P(^(1),"*",9)
 ..I TLUSH,KMTL>0,'$G(@$$^W4PRM@("PCTL")) S OK=0
 ;
 Q  ; ---- 24/07/22
 Q:$L($G(LKHN))=0&($$LKHN1^W4HZMST(HZM)?.P)
 ;
 ;---------------- TM --?
 S TXT=$$MDP("B")_$J(LKHN_" 'qn gewl",GWPC-2\2)_$$MDP("N") D S1
 S TXT=$$MDP("B")_$J($$LKH^W4L(LKHN),GWPC-2\2)_$$MDP("N") D S1
 I $G(MAKOR) D PROGON^W4CUT(PRINT,$$MDP("CUT")) Q
 S TXT="" D S1
 S TXT=$$MDP("B")_$J("_________ : dnizg",GWPC-2\2)_$$MDP("N") D S1
 ;
 D CUT
 Q
 ;
 ;
SETHB2 ;
 L +@$$^W4ORD@(HZM):1
 S @$$^W4ORD@(HZM,"ETHB2")=$G(@$$^W4ORD@(HZM,"ETHB2"))_MSP_","
 S $P(@$$^W4ORD@(HZM,"CB","ASR",MSAS),"*",10)=MSP
 ;
 D
 .N HZM1 S HZM1=HZM
 .I HZM1<0 S HZM1=+$G(@$$^W4ORD@(HZM,"ORDNOM"))
 .S @$$^W4GL("P1HB2")@(MSP)=HZM1_"\"_P1DZ_"\"_$H_"\"_LKHN_"\"_ASR_"\"_$G(@$$^W4GL("P1EZL")@(LKHN))_"\"_$G(TLUSH)_"\"_$G(KMTL)
 .S @$$^W4GL("P1HB2I")@(P1DZ,MSP)=$H
 ;
 N NOW S NOW=$$HBNOW(LKHN)
 ;
 I NOW S HBASR=$$^W4LHBZ(LKHN,HZM) I HBASR D
 .S @$$^W4ORD@(HZM,"HBNOW")=HBASR
 .S @$$^W4ORD@(HZM,"HBNOW",MSAS)=HBASR
 ;
 D PUT^%W3DEB("W4HZTH-ASR","NOW=NOW & HBASR=HBASR")
 L  ;
 Q
 ;
 ;
PCHBNOWETEK ;
 S MAS(2)=$P($G(@$$^W4ORD@(HZM,"ETHB2")),",",MSAS)
 ;
 I $D(@$$^W4ORD@(HZM,"HBNOW"))=1 D  Q
 .S HBASR=$G(@$$^W4ORD@(HZM,"HBNOW"))
 .D PCHBCBNOW(HZM,HBASR,MAKOR)
 ;
 I $D(@$$^W4ORD@(HZM,"HBNOW"))>9 D  Q
 .Q:'$G(MSAS)
 .S HBASR=$G(@$$^W4ORD@(HZM,"HBNOW",MSAS))
 .D PCHBCBNOW(HZM,HBASR,MAKOR,MSAS)
 Q
 ;
 ;
HBNOW(LKH) ;
 I $D(HBNOW) Q 1
 I $$GET^%W1PRM("HBNOW") Q 1
 I $$HBNOW^W4L(LKH)>1 Q 1
 I $$HBNOWMONTH^W4PRM Q 0
 I $$HBNOW^W4L(LKH)=1 Q 1
 I $$HBNOWDFL^W4PRM,$$HBNOW^W4L(LKH)="" Q 1
 Q 0
 ;
PCHBCBNOW(HZM,HBASR,MAKOR,IND) ;
 Q:'$G(HBASR)
 I $$TSHL^W4HZMST(HZM)'<0 D  Q
 .S RESPRN=$$PRINT^W4LHBZ(LKHN,HBASR,HZM)
 .D ^W4HSBGET(HBASR,"HB")
 .D PUT^%W3DEB("W4HZTH","W4HSB=[W4HSB")
 .N CB S CB=$G(W4HSB("NCB")) Q:'CB
 .N RESCB S RESCB=$$^W4PCCB(CB)
 ;
 S RESPCHB=$$PRINTCSR^W4HSBYVW(HBASR_";"_MAKOR_";TZ")
 D ^W4HSBGET(HBASR,"TZ")
 N CB I '$G(IND) S CB=$G(@$$^W4ORD@(HZM,"CBNOW")) Q:CB'>0
 I $G(IND) S CB=$G(@$$^W4ORD@(HZM,"CBNOW",IND)) Q:CB'>0
 N RESCB S RESCB=$$^W4PCCB(CB)
 Q
 ;
 ;
SIGNPC(HZM,IET,NOM) ;
 Q:$D(P1HZHB3)
 Q:'$G(NOM)
 S @$$^W4ORD@(HZM,IET,NOM,"PC")=$H_"*"_$$^W4MYDVN
 I IET="ETHB2" D SETIND^W4HZMST(HZM,"ASR",NOM,1,"FLP")
 Q
 ;
 ;
LINE ; --
 N (JB,%ARG,%REM,%MBG,ADOM,NP,ST,PRINT,%MDP,TS0,TSS,SM,KAM,SUMT,P1HZHB,P1HZTM,P1HZHB1,P1HZHB2,NOMH,HSBENG,P1HZMM,REF,NMB,HZM,SHNHP,N1,PRTAWS,ARGHSBRKZ,%W1LNG,OKPAR,DOPDL) D ^W4IN
 S LINEPC="S TXT="""" D S11"
 S NP=NP+1
 F I=1:1 Q:'$D(@$$^W4SCR@(HZSCR,"G","NM",I))  D
 .S NM=^(I) S @NM=$P(ST,"\",I)
 ;
 S OKPAR=1
 ;
 I PAR?1":"1N.N S TXT="" D S1 S TXT("R")=1
 ;
 I $L($G(HRP)) S HRP=$$^W4CLRMN(HRP) ; -- BEZ -I-
 ;
 I PAR["%",$E(PAR)="-" D  Q
 .N AHP S AHP=+$E(PAR,2,5)
 .S SHNHP=$G(SHNHP)+$G(SUM)
 .
 .I $TR(HRP," ","")="",+AHP=100,$$NOMHOTHP(N1-1) D  Q
 ..N HRPC S HRPC=$S('$$ENG:" * ziad oeayg lr *",1:"* On The House *")
 ..D PCHR(HRPC,$$WDHR)
 .
 .S TXT("R")=1,ADOM=1
 .;
 .I '$$ENG D
 ..S TXT=$S('NOMH:$J(SUM,7,2)_" ",1:$J("",8))
 ..S TXT=$$MDP("B")_TXT_"="_AHP_"% "_$S(AHP=100&'$$DELIS^W4PRM:"O.T.H",1:"dgpd")_%MDP("N")_$J("",5)
 ..;;I $$NOSUMOTH^W4PRM,+AHP=100 S TXT=" O.T.H zgpd"
 .I $$ENG D
 ..S TXT=$S(AHP=100:" O.T.H Discount",1:"Discount")_" = "_AHP_"% "
 ..S TXT=TXT_$S('NOMH:$J(SUM,7,2)_" ",1:$J("",8))
 ..;;I $$NOSUMOTH^W4PRM,+AHP=100 S TXT=" O.T.H Discount"
 .D S1
 .
 .I $$PCHRHB(HRP) D  Q
 ..S HRP=$$CLRHRHB(HRP) I HRP?.P Q
 ..D PCHRP(HRP,$$WDHR)
 .;
 .S HRP=$$CLRHR(HRP)
 .S HRP=$$SPA^%L1FRM(HRP)
 .I HRP'?.P D PCHRP(HRP,$$WDHR)
 ;
 I PAR,PAR=$$PRMSHEMZ D  Q
 .X LINEPC S TXT=$$MDP("B")_"--- "_$S('$$ENG:$$HBR^%L1FRM(HRP,8),1:$$ENG^%L1FRM(HRP,8))_" ---"_$$MDP("N") D S1
 ;
 I HRP["dqtcd `ll" S HRP=$$RPL^%L1FRM(HRP,"[dqtcd `ll]","")
 I $$PRMSHEMZ,HRP["<" S HRP=$P(HRP,"<")
 ;
 I $G(REF)["VRM1(",'$$^W4OTH(HRP),HRP'["[[",HRP'["]]" S HRP=""
 ;
 I +KAM=0,'SUM G LINEND
 ;
 I $$PAR2KITCH(PAR) S OKPAR=0 G LINEND
 ;
 I $$TODISPATH S TXT="" D S1
 ;
 I $$USROLI(PAR,$G(PAR1),HRP) S TXT("I")=""
 ;
 I KAM["." S KAM=$J(KAM,3,3)
 ;
 I NOMH,'$$ENG S TXT=$J(KAM,4)_"  "_$$PAR(PAR) D S1 D  G LINEH
 .I $L($G(NMPAR2)) S TXT=$J("",4)_NMPAR2_$J("",8) D S1
 ;
 I NOMH,$$ENG S TXT=$$PAR(PAR)_"  "_$J(KAM,4) D S1 D  G LINEH
 .I $L($G(NMPAR2)) S TXT=$J("",8)_NMPAR2_$J("",4) D S1
 ;
 N AHP S AHP=$$AHNHP^W4HZMST(HZM,N1)
 ;;I +AHP=100!(+AHP=-100),$$NOSUMOTH^W4PRM S MH=0
 ;
 I $$MDP("GWPC")=80 D  Q
 .S TXT=$$HBR^%L1FRM(HRP,18)_" "_$J(MH*KAM,8,2)_" "_$J(MH,7,2)_" "_$J(KAM,5)_"  "_$$PAR(PAR) D S1
 ;
 N NMPAR,NMPAR1,NMPAR2
 S NMPAR2="",NMPAR3=""
 S NMPAR1=$$PAR(PAR)
 ;
 I KAM=1!(KAM=-1) D  G LINEH; -- WAS +KAM=1
 .I '$$ENG D
 ..S TXT=$S(MH&'$$NOMHOTHP(N1):$J(MH*KAM,7,2),1:$J(MH,7,2))_" "_NMPAR1 D S1
 ..I $L(NMPAR2) S TXT=$J("",7)_NMPAR2 D S1
 ..I $L(NMPAR3) S TXT=$J("",7)_NMPAR3 D S1
 .
 .I $$ENG D
 ..S TXT=NMPAR1_" "_$S(MH&'$$NOMHOTHP(N1):$J(MH*KAM,7,2),1:$J(MH,7,2)) D S1
 ..I $L(NMPAR2) S TXT=NMPAR2 D S1
 ..I $L(NMPAR3) S TXT=NMPAR3 D S1
 .
 .I $L(NMPAR2)!$L(NMPAR3) S TXT="" D S1
 ;
 I +KAM'=0,KAM'=1,KAM'=-1 D  G LINEH; -- WAS +KAM=-1
 .N KM S KM=$J(KAM,3)
 .I $$TODISPATH S KM=$$MDP("B")_KAM_$$MDP("N") S TXT="" D S1
 .
 .I '$$ENG D
 ..;;S ^AA("W4HZTH-LINE",N1,"NMPAR1")=NMPAR1
 ..;;S ^AA("W4HZTH-LINE",N1,"NMPAR2")=NMPAR2
 ..;;S ^AA("W4HZTH-LINE",N1,"NMPAR3")=NMPAR3
 ..S TXT=$J("",7)_" "_NMPAR1 D S1
 ..I $L(NMPAR2) S TXT=$J("",7)_NMPAR2 D S1
 ..I $L(NMPAR3) S TXT=$J("",7)_NMPAR3 D S1
 .
 .I $$ENG D
 ..S TXT=NMPAR1 D S1
 ..I $L(NMPAR2) S TXT=NMPAR2 D S1
 ..I $L(NMPAR3) S TXT=NMPAR3 D S1
 .
 .D  D S1
 ..I '$$ENG D
 ...;;I MH,'$$NOMHOTHP(N1) S TXT=$J(MH*KAM,7,2)_" = "_$J(MH,5,2)_" X "_KM Q
 ...I MH S TXT=$J(MH*KAM,7,2)_" = "_$J(MH,5,2)_" X "_KM Q
 ...S TXT=$J("",18)_KM
 ..I $$ENG D
 ...I MH,'$$NOMHOTHP(N1) S TXT=$J("",17)_$J(MH,5,2)_" X "_$J(KM,2)_" = "_$J(MH*KAM,7,2) Q
 ...S TXT=KM
 ;
LINEH ;
 ;;S ^AA("W4HZTH-HBHR")=$$HBHR
 ;;S ^AA("W4HZTH-HRP")=HRP
 ;
 I $$HBHR,$L($$SPA^%L1FRM(HRP)),KAM'<0 D  G LINEND
 .S HRP=$$SPA^%L1FRM(HRP)
 .I HRP'?.P D
 ..D PCHRP(HRP,$$WDHR)
 ;
 N HRPC S HRPC=$$CLRHR(HRP)
 I HRPC'?.P,'$D(P1HZHB),'$D(P1HZHB1)!$$DETAIL!$$^W4OTH(HRP)!$$PCHRHB(HRP),'$D(P1HZHB2) D
 .I $$PCHRHB(HRP),HRP["1+1" Q
 .D PCHRP(HRPC,$$WDHR)
 ;
 I $$PCHRHB(HRP) D
 .S HRP=$$CLRHRHB(HRP)
 .D PCHRP(HRP,$$WDHR)
 ;
 I KAM<0,$$DETAIL S HRP="CANCELED - lhea" D PCHR(HRP,$$WDHR)
 ;
LINEND Q
 ;
 ;
PCHRHB(HRP) ;
 I HRP["[[",HRP["]]" Q 1
 I $$HBHR Q 1
 Q 0
 ;
CLRHRHB(HRP) ;
 S HRP=$$^W4CLRMN(HRP)
 S HRP=$P($P(HRP,"[[",2),"]]")
 Q HRP
 ;
CLRHR(HRP) ;
 S HRP=$$^W4CLRMN(HRP)
 I HRP'["[[" Q HRP
 N BG S BG=$P(HRP,"[[") I $L(BG),$E($L(BG))'=" " S BG=BG_" "
 S HRP=BG_$P(HRP,"]]",2)
 Q HRP
 ;
ERMDP ;
 S ERMDP=1
 Q
 ;
PCDET(HZM) ;
 I $$TODISPATH!$G(PRTAWS) Q 1
 I $$DETTM^W4PRM,$D(P1HZTM) Q 1 
 I $$PRINTDET^W4PRM,$D(P1HZHB)!$D(P1HZHB2) Q 1
 I '$G(@$$^W4PRM@("HSBRKZ")),$D(P1HZHB1) Q 1
 I $G(HZM),$$HZM^W4MSL(HZM),$$NOTM^W4PRM,$$DETTM^W4PRM!$$TMMSL^W4PRM,$D(P1HZHB)!$D(P1HZHB2) Q 1 
 I $$HBHR Q 1
 Q 0
 ;
 ;
PAR(PAR) ;
 S PAR=$G(PAR),PAR1=$$SPA^%L1FRM($G(PAR1))
 I $$SHEM^W4P(PAR)'="",$$CDNM^W4MDBPC S PAR1=$$SHEM^W4P(PAR)
 N SMB S SMB=$$SMB^W4BLNMVC(PAR)
 ;
 I '$$ENG D  G PARH
 .N A S A="" I PAR S A=$$SPA^%L1FRM($P($G(@$$^W4GL("PAR")@(PAR)),"**"))
 .I $$CDNM^W4MDBPC,PAR,PAR1'="" S PAR1=A
 ;
 N SHEML S SHEML=$$SHEML^W4P(PAR)
 I SHEML?.P!'$$ENG S SHEML=PAR1
 S SHEML=$$SPA^%L1FRM(SHEML)
 S PAR=$$PRTCD^W4ORDVW(PAR)
 I SHEML'?.E1U.E,$$^%W1HB S SHEML="<H>"_SHEML 
 ;
 ;;I $$HBHBR^W4PRM S SHEML=$P($G(@$$^W4GL("PAR")@(PAR)),"**"),PAR1=SHEML
 I $$NOMAM^W4P(PAR),SHEML'["**" S SHEML="**"_SHEML
 ;
 N NMPAR1,ST,ST0,DL S DL=31+$G(DOPDL)
 ;
 I '$G(@$$^W4PRM@("NOHZMPAR")) D  Q ST
 .S ST0=SMB_PAR_" "_SHEML
 .D DLG(ST0,DL) ; --> NMPAR1,2,3
 .S ST=$$ENG^%L1FRM(NMPAR1,DL)
 ;
 S ST0=SMB_SHEML
 D DLG(ST0,DL) ; --> NMPAR1,2,3
 S ^AA("W4HZTH","ST0")=ST0
 M ^AA("W4HZTH","CHAST")=%CHAST
 Q NMPAR1
 ;
 ;
DLG(ST0,DL) ;
 I '$$ENGST(ST0) D  Q
 .D DLG^%L1FRM(ST0,DL)
 .S NMPAR1=$G(%CHAST(1,1))
 .S NMPAR2=$G(%CHAST(1,2))
 .S NMPAR3=$G(%CHAST(1,3))
 ;
 I $$ENGST(ST0) D  Q
 .D DLGE^%L1FRM(ST0,DL)
 .S NMPAR1=$G(%CHAST(1,1))
 .S NMPAR2=$G(%CHAST(1,2))
 .S NMPAR3=$G(%CHAST(1,3))
 Q
 ;
 ;
PARH ;
 N NMP,ST
 I $G(PAR),$$NOMAM^W4P(PAR),$E(PAR1,$L(PAR1)-1,$L(PAR))'="**"  S PAR1=PAR1_"**"
 ;
 I '$G(@$$^W4PRM@("NOHZMPAR")) D  Q ST
 .I $$BIGNMIT(PAR) D  Q
 ..N DLN S DLN=12
 ..D DLG(PAR1,DLN)
 ..S ST=$$MDP("B")_$$HBR^%L1FRM(%CHAST(1,1),DLN)_$$MDP("N")_" "_$J($G(SUG)_" "_PAR_SMB,7)
 ..N J F J=2:1 Q:'$D(%CHAST(1,J))  D
 ...N C S C=$$SPA^%L1FRM(%CHAST(1,J))
 ...S ST=ST_$C(10)_$$DOPSP_$$MDP("B")_$$HBR^%L1FRM(C,DLN)_$$MDP("N")
 .
 .N DL S DL=24+$G(DOPDL)
 .D DLG(PAR1,DL)
 .S ST=$$HBR^%L1FRM(NMPAR1,DL)_" "_$J($G(SUG)_" "_PAR_SMB,7)
 ;
 ;
 I $$BIGNMIT(PAR) D  Q ST
 .N DLN S DLN=15
 .D DLG^%L1FRM(PAR1,DLN)
 .S ST=$$MDP("B")_$$HBR^%L1FRM(%CHAST(1,1),DLN)_$$MDP("N")
 .N J F J=2:1 Q:'$D(%CHAST(1,J))  D
 ..N C S C=$$SPA^%L1FRM(%CHAST(1,J))
 ..S ST=ST_$C(10)_$$DOPSP_$$MDP("B")_$$HBR^%L1FRM(C,DLN)_$$MDP("N")
 ;
 N DL S DL=31+$G(DOPDL)
 D DLG(PAR1_SMB,DL)
 Q %CHAST(1,1)
 ;
 ;
BIGNMIT(PAR) ;
 I $$BIGNMIT^W4PRM,$D(P1HZTM)!$$TODISPATH Q 1 
 I $G(PAR),$D(@$$^W4GL("W4ITDGSH")@(PAR)),$D(P1HZTM)!$$TODISPATH!$$NOTM^W4PRM Q 1
 Q 0
 ;
DOPSP(STAM) ;
 Q $J("",8)
 ;
 ;
LINE2 ; --
 N (JB,%ARG,%REM,ADOM,NP,PRINT,PRINTF1,ST,HZM,N1,N2,N23,N3,%MDP,TS0,TSS,SM,SUMT,REF,KAM,NOMH,P1HZHB1,P1HZHB2,P1HZTM,HSBENG,LINEPC,NMB,HZM,LINE3,PRTAWS,ARGHSBRKZ,%W1LNG,OKPAR,OKPAR2,DOPDL)
 S DLT2=22 I $D(LINE3) S DLT2=18
 S PAR=$P($G(@REF),"\")
 I '$G(N23) S OKPAR2=0
LINE21 ;;
 S NP=NP+1
 ;
 I $G(PRINT)="" Q
 N OKPCT S OKPCT=1
 ;
 N PAR S PAR=$P($G(@$$^W4ORD@(HZM,N1)),"\")
 ;
 I '$$PAR2KTCH^W4PRM G LINE21N
 ;
 N PR31 I $L(REF,",")=4,$P($G(@REF),"\") S PR31=""
 I $G(PAR),'$$DD^W4EZA(PAR),$$TODISPATH,'$G(OKPAR) Q 
 I $G(PAR),$$DD^W4EZA(PAR),$G(N2),'$G(N23),$$PAR2KITCH(N2) Q 
 I $G(PAR),$$DD^W4EZA(PAR),$G(N23),$D(PR31),$$PAR2KITCH(N23) Q 
 ;
 I $D(PR31) S OKPAR2=1
 ;
 I '$D(PR31),$G(N23),'$G(OKPAR2) Q
 ;
LINE21N ;
 N NMT S NMT=$P(ST,"\")
 N QNT S QNT=$P(ST,"\",3)
 ;
 N OKPC S OKPC=1
 ;
 I $G(N1) D
 .N ST0 S ST0=$G(@$$^W4ORD@(HZM,N1))
 .N NMPAR S NMPAR=$P(ST0,"\",3)
 .S SUGPZ=$$SUG^W4PIZZA(NMPAR)
 ;
 I '$$ENG,$G(N2) D
 .I '$$CDNM^W4MDBPC Q
 .S NMT=$P($G(@$$^W4GL("PAR")@(N2)),"**")
 
 I $$MDP("GWPC")=80,$D(P1HZTM) D MDP80 Q
 ;
 N QNPIZZA
 ;
 S KAM2=+QNT
 I QNT["+" D
 .S QNPIZZA=$$QN^W4PIZZA(QNT)
 .S KAM2=+QNT_" ["_QNPIZZA_"]"
 ;
 S MHT=$P(ST,"\",2)
 N NOPC S NOPC=0
 ;
 I 'MHT,$$RKZ(HZM) D
 .I $$RKZ(HZM)=1&'$$PCDET S NOPC=1 Q
 .I '$D(P1HZHB1),'$$PCDET S NOPC=1
 Q:NOPC
 ;
 I '$D(PRINTF1(PRINT)) Q:PAR=""  D
 .D @$S($$DD^W4EZA(PAR):"HEAD4",1:"HEAD3")
 .S PRINTF1(PRINT)=1
 ;
 I $D(PR31) X LINEPC
 ;
 I 'KAM2,KAM S KAM2=KAM
 ;
 N HNT S HNT="" D
 .I MHT[";",$P(MHT,";",2) S HNT=MHT Q
 .I $D(REF),$G(N1)'="",$G(N23)'="",$G(N3)'="" S HNT=$G(@REF@("HNT"))
 ;
 I $$USROLI(N2,NMT,$P(ST,"\",4)) S TXT("I")=""
 I $$ROLI^W4PRM,$$TODISPATH,MHT S TXT("I")=""
 ;
 I +KAM2=1!NOMH,KAM2'["+" D  S SUMT=SUMT+MHT Q  ; ---- KAMUT=1 OR LO LEHAZIG MAHIR
 .;;I HNT,$P(HNT,";",2) S MHT=$P(HNT,";",2); --- 17.05.26 --> COMMENT
 .S TXT=""
 .
 .I '$$ENG D
 ..S TXT=$S(NOMH&(+KAM2'=1):$J(KAM2,7),NOMH:$J("",7),1:$J(MHT,7,2))
 ..I 'MHT,$$PCDET,KAM2'["+" S TXT=$J("",7)
 ..S TXT=TXT_" "
 ..
 ..I '$G(@$$^W4PRM@("NOHZMPAR")) D
 ...S TXT=TXT_$$PAR2(NMT,N2,21) ; --- DLT2
 ...S TXT=TXT_$S(N2?1N.N1"-"1N.N:"",1:" "_$J(N2,4)) D S1
 ..
 ..S:$G(N2)="" N2=0
 ..
 ..I $G(@$$^W4PRM@("NOHZMPAR")) S TXT=TXT_$$PAR2(NMT,N2,26) D S1 ; -- DLT2+5
 ..I $L(NMPAR2) S TXT=$J("",7)_NMPAR2 D S1
 ..I $L(NMPAR3) S TXT=$J("",7)_NMPAR3 D S1
 ..I $L(NMPAR2)!$L(NMPAR3) S TXT="" D S1
 .
 .I $$ENG D
 ..I '$G(@$$^W4PRM@("NOHZMPAR")) D
 ...S TXT=$S(N2?1N.N1"-"1N.N:"",1:$J(N2,4)_" ")
 ...S TXT=TXT_$$PAR2(NMT,N2,DLT2)
 ..
 ..I $G(@$$^W4PRM@("NOHZMPAR")) S TXT=TXT_$$PAR2(NMT,N2,DLT2+5)
 ..
 ..S TXT=TXT_" "_$S(NOMH&(+KAM2'=1):$J(KAM2,7),NOMH:$J("",7),1:$J(MHT,7,2))
 ..D S1
 ..I $L(NMPAR2) S TXT=NMPAR2 D S1
 ..I $L(NMPAR3) S TXT=NMPAR3 D S1
 ..I $L(NMPAR2)!$L(NMPAR3) S TXT="" D S1
 .
 .I HNT,'$$PCDET D PCHNT
 .
 .N HRPT S HRPT=$P(ST,"\",4)
 .I $$PRMSHEMZ,HRPT["<" S $P(ST,"\",4)=$P(HRPT,"<")
 .
 .N HRPTC S HRPTC=$$CLRHR(HRPT)
 .;
 .I $$PCDET,HRPTC'?.P D
 ..I '$$ENG S TXT=$$HBR^%L1FRM(HRPTC,20) D S1
 ..I $$ENG S TXT=$$ENG^%L1FRM(HRPTC,20) D S1
 .
 .I $$PCHRHB(HRPT) D
 ..S HRPT=$$CLRHRHB(HRPT)
 ..I '$L(HRPT) Q
 ..D PCHRP(HRPT,$$WDHR)
 ;
 ;---------- KAM2>1
 S TXT=""
 N HRPT S HRPT=$P(ST,"\",4)
 I 'MHT,+KAM2'=1 S TXT=$S($$ENG:" X "_$J(KAM2,8),1:$J(KAM2,8)_" X ")
 I MHT,+KAM2'=1,KAM2'["+" S TXT=$J("",11)
 I KAM2["+" S TXT=$J(KAM2,11)
 ;
 I '$G(@$$^W4PRM@("NOHZMPAR")) D
 .I '$$ENG D
 ..S TXT=TXT_$$PAR2(NMT,N2,16)_" "_$J(N2,5) D S1
 .I $$ENG S TXT=$J(N2,5)_" "_$$PAR2(NMT,N2,16)_TXT D S1 ;  -- 14
 ;
 I $G(@$$^W4PRM@("NOHZMPAR")) D
 .I '$$ENG S TXT=TXT_$$PAR2(NMT,N2,22) D S1
 .I $$ENG S TXT=$J("",3)_$$PAR2(NMT,N2,22)_TXT D S1 ;  -- 14
 ;
 I '$$ENG D
 .I $L(NMPAR2) S TXT=$J("",7)_NMPAR2 D S1
 .I $L(NMPAR3) S TXT=$J("",7)_NMPAR3 D S1
 .I $L(NMPAR2)!$L(NMPAR3) S TXT="" D S1
 ;
 I $$ENG D
 .I $L(NMPAR2) S TXT=NMPAR2 D S1
 .I $L(NMPAR3) S TXT=NMPAR3 D S1
 .I $L(NMPAR2)!$L(NMPAR3) S TXT="" D S1
 ;
 I $G(HNT) S MHT=$P(HNT,";",2)
 I $G(NOMH) S MHT=""
 ;
 I MHT D
 .I '$$ENG S TXT=$J(MHT*KAM2,7,2)_$S(KAM2>1!(KAM2<-1):" = "_$J(MHT,5,2)_" X  "_$J(+KAM2,3),1:"")
 .I $$ENG S TXT=$S(KAM2>1!(KAM2<-1):$J("",17)_$J(+KAM2,3)_" X "_$J(MHT,5,2)_" = ",1:"")_$J(MHT*KAM2,7,2)
 .D S1
 .I HNT,'$$PCDET D PCHNT
 ;
 I $$PRMSHEMZ,ST["<" S $P(ST,"\",4)=$P($P(ST,"\",4),"<")
 ;
 I $$PCDET,$$CLRHR(HRPT)'?.P D
 .S TXT("R")=1,TXT=$$HBR^%L1FRM($$CLRHR(HRPT),20) D S1
 ;
 I $$PCHRHB(HRPT) D
 .S HRPT=$$CLRHRHB(HRPT)
 .I '$L(HRPT) Q
 .D PCHRP(HRPT,$$WDHR)
 ;
 I MHT,'NOMH S SUMT=SUMT+(MHT*KAM2)
 Q
 ;
 ;
MDP80 ;
 I '$D(PRINTF1(PRINT)) Q:PAR=""  D
 .D @$S($$DD^W4EZA(PAR):"HEAD4",1:"HEAD3")
 .S PRINTF1(PRINT)=1
 N HRP,MH,KAM,SUG,PAR1,PAR
 S PAR=N2 D PAR^W4P
 S HRP=$S(N2["A-":QNT,1:$P(ST,"\",4))
 I $G(REF)["VRM1(" S HRP=""
 I $$PRMSHEMZ,HRP["<" S HRP=$P(HRP,"<")
 S MH=$P(ST,"\",2)
 S KAM=+QNT
 S SUG="",PAR1=$P(ST,"\")
 I '$$ENG D
 .S TXT=$$HBR^%L1FRM(HRP,18)_" "_$J(MH*KAM,8,2)
 .S TXT=TXT_" "_$J(MH,7,2)_" "_$J(KAM,5)_"  "_$$PAR(PAR) D S1
 I $$ENG D
 .S TXT=$$PAR(PAR)_"  "_$J(KAM,5)_" "_$J(MH,7,2)_" "
 .S TXT=$J(MH*KAM,8,2)_" "_$$ENG^%L1FRM(HRP,18) D S1
 Q
 ;
 ;
PRMSHEMZ(STAM) ;
 Q $G(@$$^W4PRM@("SHEMZ"))
 ;
LINE22 N (JB,%ARG,%REM,ADOM,NP,PRINT,PRINTF1,ST,HZM,N1,N2,%MDP,TS0,TSS,SM,SUMT,REF,KAM,NOMH,P1HZHB1,P1HZTM,HSBENG,PAR,N23,N3,LINEPC,DLT2,PRTAWS,ARGHSBRKZ,%W1LNG,OKPAR,OKPAR2,DOPDL)
 G LINE21
 ;
 ;
LINE3 ;
 N PR31
 N N23,DLT2,REF,REF2,ST,PAR,MHT,CD,COL0
 S DLT2=16 S N23=N2
 S REF=$$^W4ORD_"(HZM,N1,N23,N3)",ST=$G(@REF)
 S REF2=$$^W4ORD_"(HZM,N1,N23)"
 ;
 S COL0=1
 I $P(ST,"\")'="" S PAR=$P(ST,"\"),COL0=$P(ST,"\",3) D  S PR31="" D LINE22 K PR31 Q
 .N N2
 .I '$P(ST,"\",3) S $P(ST,"\",3)=$P($G(@REF2),"\",3)
 .S ST=$P(ST,"\",2)_"\"_$P(ST,"\",7)_"\"_$P(ST,"\",3)_"\"_$P(ST,"\",6)
 .S N2=PAR
 ;
 S CD=$P($G(@$$^W4ORD@(HZM,N1)),"\")
 S PAR=$P(ST,"\",4)
 S MHT=$P(ST,"\",7)
 ;
 S ST=$P(ST,"\",5)_"\"_MHT_"\"_$P(ST,"\",3)_"\"_$P(ST,"\",6)
 N N2 S N2=PAR
 D LINE22
 Q
 ;
 ;
PCHNT ;
 N TXT
 S TXT=$J(-MHT*HNT*.01,6,2)_" = "_$J(HNT,6,2)_"% dgpd" D S1
 Q
 ;
PAR2(NP,CD,DL) ;
 N SHEML
 I $$ENG S SHEML=$$SPA^%L1FRM($$SHEML^W4P(CD)) D  Q NMPAR1
 .I SHEML="" S SHEML=NP
 .D DLG(SHEML,DL)
 .I $$^%W1HB,SHEML'?.E1U.E S SHEML="<H>"_SHEML
 ;
 I $$LEHEM^W4HZMPC(CD) D
 .S NP=$C(27,45,2)_NP_$C(27,45,0),DL=DL+6
 ;
 D DLG(NP,DL)
 Q NMPAR1
 ;
 ;
LINER(CODP,SHEM,KAM,OFF) ; --
 ;;I $$PAPJ^W4PRM,$D(PRTSF),$P(CODP,"-")=3038,KAM>1 S KAM=KAM\2 ; -- SAKIT LAKOAH
 I $$PAPJ^W4PRM,$P(CODP,"-")=3038,KAM>1 S KAM=KAM\2 ; -- SAKIT LAKOAH
 ;
 I '$$ENG D
 .I $$RKZSUG D  Q
 ..S TXT=$$MDP("B")_$J(KAM,2)_$$MDP("N")_"  "_$$MDP("B")_$$HBR^%L1FRM($G(SHEM),16)_$$MDP("N")
 .
 .I KAM S TXT=$$MDP("B")_$J(KAM,2)_$$MDP("N")_" <----"
 .I 'KAM S TXT=$J("",10)
 .S TXT=TXT_$$HBR^%L1FRM($G(SHEM),OFF)_" "
 .S TXT=TXT_$S('$G(@$$^W4PRM@("NOHZMPAR")):$J($P(CODP,"-"),5),1:"")
 ;
 I $$ENG D
 .S TXT=$S('$G(@$$^W4PRM@("NOHZMPAR")):$J($P(CODP,"-"),5),1:"")
 .S TXT=TXT_$$ENG^%L1FRM($G(SHEM),OFF)_" "
 .I KAM S TXT=TXT_" ----> "_$$MDP("B")_$J(KAM,2)_$$MDP("N")
 .I 'KAM S TXT=TXT_$J("",10)
 D S1
 Q
 ;
TXT(TXT)
 S TXT=$$RPL^%L1FRM(TXT,"<I>",$$MDP("I"))
 S TXT=$$RPL^%L1FRM(TXT,"<IE>",$$MDP("IE"))
 S TXT=$$RPL^%L1FRM(TXT,"<B>",$$MDP("B"))
 S TXT=$$RPL^%L1FRM(TXT,"<BB>",$$MDP("BB"))
 S TXT=$$RPL^%L1FRM(TXT,"<N>",$$MDP("N"))
 S TXT=$$RPL^%L1FRM(TXT,"<U>",$$MDP("U"))
 S TXT=$$RPL^%L1FRM(TXT,"<UE>",$$MDP("UE"))
 Q TXT
 ;
TXT1(TXT) ;
 N TXT1 S TXT1=TXT
 S TXT1=$$RPL^%L1FRM(TXT1,"<I>","")
 S TXT1=$$RPL^%L1FRM(TXT1,"<IE>","")
 S TXT1=$$RPL^%L1FRM(TXT1,"<B>","")
 S TXT1=$$RPL^%L1FRM(TXT1,"<BB>","")
 S TXT1=$$RPL^%L1FRM(TXT1,"<N>","")
 S TXT1=$$RPL^%L1FRM(TXT1,"<U>","")
 S TXT1=$$RPL^%L1FRM(TXT1,"<UE>","")
 S TXT1=$$RPL^%L1FRM(TXT1,$$MDP("B"),"")
 S TXT1=$$RPL^%L1FRM(TXT1,$$MDP("BB"),"")
 S TXT1=$$RPL^%L1FRM(TXT1,$$MDP("N"),"")
 S TXT1=$$RPL^%L1FRM(TXT1,$$MDP("U"),"")
 S TXT1=$$RPL^%L1FRM(TXT1,$$MDP("UE"),"")
 Q TXT1
 ;
S1 ;
 Q:$G(PRINT)<3
 Q:$D(P1TNOPR)
 ;
 N TXT1 S TXT1=$$TXT1(TXT)
 S TXT=$$TXT(TXT)
 ;
 ;;W "S1.TXT="_TXT,!
 ;
S11 Q:$G(PRINT)<3
 Q:$D(P1TNOPR)
 S SM=+$G(SM)
 N PCN,ST S PCN=$O(@$$^W4PC@(PRINT,999999),-1)+1
 ;
 I TXT'["<H>",'$D(TS0)!'$D(TSS) D ^%L1TS
 ;
 I TXT["<H>" N TSS,TS1 D TSS^%L1TS S TXT=$$RPL^%L1FRM(TXT,"<H>","")
 ;
 S ST=$$MDP("N")_$J("",SM)_$TR(TXT,TS0,TSS)
 ;
 I TS0'=TSS D
 .S ST=$$RPL^%L1FRM(ST,$TR($$MDP("B"),TS0,TSS),$$MDP("B"))
 .S ST=$$RPL^%L1FRM(ST,$TR($$MDP("BB"),TS0,TSS),$$MDP("BB"))
 ;
 I TS0'=TSS S ST=$$RPL^%L1FRM(ST,$TR($$MDP("N"),TS0,TSS),$$MDP("N"))
 ;
 I $D(TXT("I")) D
 .S ST=$$MDP("I")_ST_$$MDP("IE")
 ;
S12 Q:$G(PRINT)<3  I PRINT=54,$$^%L1T2P(ST) G ES11
 Q:$D(P1TNOPR)
 I '$D(PCN) S PCN=$ZP(@$$^W4PC@(PRINT,999999))+1
 ;
 ;;W "N="_$G(N)_"  PCN="_$G(PCN)_"  ST="_$G(ST),!
 S @$$^W4PC@(PRINT,PCN)=ST
ES11 K TXT L -@$$^W4PC@(PRINT) Q
 ;
 ;
S1VT ;
 I $$BIGVT S TXT=$$MDP("BB")_TXT_$$MDP("N")
 D S1
 Q
 ;
S1P ;
 I $$BIGVT D
 .N MDPI,MDPIE S (MDPI,MDPIE)=""
 .I $$HZM^W4MSL(HZM) S MDPI=$$MDP("I"),MDPIE=$$MDP("IE") 
 .N VL S VL=$$SPA^%L1FRM(TXT) D
 ..I VL?.E1N.N.1"."1N.E S VL=$J(VL,14) S TXT=MDPI_$$MDP("BB")_VL_$$MDP("N")_MDPIE Q
 ..S TXT=$J("",14)_MDPI_$$MDP("BB")_" "_VL_" "_$$MDP("N")_MDPIE
 D S1
 Q
 ;
ST ;
 N N,ST,SOF,SK,OK S N="",SK=0 S:'$D(SM) SM=0
 ; --- DO 1 ? - SLUJ INF
 F  S N=$O(@$$^W4MAIN("TMPS111")@(N)) Q:N=""  Q:N'<1  S ST=$G(^(N)) D
 .L +@$$^W4PC@(PRINT):1
 .D S12
 ;
 S N=.9 F  S N=$O(@$$^W4MAIN("TMPS111")@(N)) Q:N=""  D
 .S ST=$G(^(N)),OK=1
 .I $L($$MDP("CUT")),ST[$$MDP("CUT") H:$D(W4DELAY) 1 D S12 H:$D(W4DELAY) .5 Q
 .;
 .I $TR(ST," <BN>","")="",$D(@$$^W4MAIN("TMPS111")@(N,"MAS")) Q
 .S TXT=$J("",SM)_$$SPR^%L1FRM(ST)
 .S SOF=$E(TXT,$L(TXT)-1,$L(TXT))
 .I SOF["_"!(SOF["@") D
 ..S TXT=$E(TXT,1,$L(TXT)-2)
 ..I SOF["@" S SK=SK+1 I '$D(USK(SK)) S OK=0
 .I OK D S1
 Q
 ;
CUT ;
 I $D(NOCUT) K NOCUT Q
 I $D(P1TNOPR) Q
 I '$D(%MDP("CUT")) D MDPPC
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
ODEF(ODF) ;
 I '$$ENG S TXT=$C(10)_$$MDP("B")_$J(ODF,7,2)_" : scer"_$$MDP("N"),TXT("R")="" D S1
 I $$ENG S TXT=$$MDP("B")_"Change : "_$J(ODF,7,2)_$$MDP("N"),TXT("R")="" D S1
 Q
ODEFTL(ODF) ;
 I '$$ENG S TXT=$$MDP("B")_$J(ODF,7,2)_" : yelza scer"_$$MDP("N"),TXT("R")="" D S1
 I $$ENG S TXT=$$MDP("B")_"Change by coupon : "_$J(ODF,7,2)_$$MDP("N"),TXT("R")="" D S1
 Q
 ;
TIP(ODF) ;
 I '$$ENG S TXT=$$MDP("B")_$J(ODF,7,2)_" : "_$$TIPPS_$$MDP("N") D S1
 I $$ENG S TXT=$$MDP("B")_"Tip     : "_$J(ODF,7,2)_$$MDP("N") D S1
 Q
 ;
TIPPS(STAM)
 I $G(@$$^W4PRM@("TIPPSHB")) Q $G(@$$^W4PRM@("TIPPS"))
 I '$$ENG Q "tih"
 Q "Tip"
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
 Q:$D(P1TNOPR)
 S (TLUSH,KMTL)=0
 ;
 I $D(@$$^W4ORD@(HZM,"CB","ASR",1)) D
 .S TLUSH=$P(^(1),"*",8),KMTL=$P(^(1),"*",9)
 ;
 I $$TLUSH^W4L(NMB),'TLUSH S TLUSH=$$TLUSH^W4L(NMB)
 ;
 N AS S AS=$G(SHULA) I 'AS S AS=TSHL
 I 'KMTL,TLUSH S KMTL=AS\TLUSH+(AS#TLUSH>(TLUSH/3))
 I KMTL,TLUSH D
 .I '$$ENG S TXT=" g""y "_$J(TLUSH,2,2)_" ieeya miyelz "_KMTL_" ribn gilyl" D S1
 .I $$ENG S TXT="To courier do owe "_KMTL_" coupons in amount "_$J(TLUSH,2,2)_" NIS" D S1
 ;
 N PSL S PSL=$P($G(@$$^W4ORD@(HZM,"TM")),"\") ;;Q:'PSL
 I PSL S TXT=$J($G(@$$^W4GL("P1SL")@(PSL))_" gily",36) D S1
 
 I $D(@$$^W4ORD@(HZM,"ETTM")) D
 .S TXT="" D S1
 .I '$$ENG S TXT=$J("",15)_" _________ dnizg" D S1
 .I $$ENG S TXT="Sign _________" D S1
 .S TXT="" D S1
 Q
 ;
PCHRP(HR,DLT2H) ;
 N SMALL S SMALL=0 I $G(@$$^W4PRM@("NOBIGHRA")) S SMALL=1
 I $TR(HRP," ","")="" D  Q
 .I $G(REF)'="" D 
 ..N ST S ST=$G(@REF) ;;S ^AA("W4HZTH","REF")=REF_"~"_$G(@REF)
 ..I $P(ST,"\",14)["MVC" S TXT="" D S1
 ;
 D PCHR(HRP,$$WDHR,SMALL) S TXT="" D S1
 Q
 ;
 ;
PCHR(HR,DLT2H,SMALL) ;
 S HR=$G(HR)
 S HR=$$^W4CLRMN(HR)
 N %CHAST
 S HR=$$SPA^%L1FRM(HR)
 S HR=$$RPL^%L1FRM(HR,"[ ","-")
 S HR=$$RPL^%L1FRM(HR," ]","-")
 I $G(SMALL) S DLT2H=DLT2H*2
 D DLG^%L1FRM(HR,DLT2H)
 ;
 N N,TXT S N="" F  S N=$O(%CHAST(1,N)) Q:N=""  D
 .I '$G(SMALL) S TXT=$$MDP("B")_%CHAST(1,N)_$$MDP("N") D S11 Q
 .S TXT=%CHAST(1,N) D S11 Q
 Q
 ;
 ;
WDHR(STAM) ;
 Q 16 ; 19
 ;
DETAIL(DUMP) ;
 I $$TODISPATH Q 1
 I $G(P1HZHB1)="B" Q 1
 I $G(P1HZHB1)="H" Q 1
 I $G(P1HZTM)="S"&($G(@$$^W4PRM@("TAWS"))<3) Q 1
 I $G(@$$^W4PRM@("DETAIL")) Q 1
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
 ;
 N N1,N2,N3,A,A2,A3,CD,CD2,CD3,FIRST
 ;
 I $D(@$$^W4MAIN("VRM0")@("P"))<10 Q
 ;
 D
 .I '$$ENG S TXT=$$MDP("B")_" ** "_$S($$PAPJ^W4PRM:"   fekix   ",1:"mihixt fekix")_" **" D S1
 .I $$ENG S TXT=$$MDP("B")_"** Items Concentration **" D S1
 ;
 I $$PAPJ^W4PRM D SORTRKZSUG
 ;
 S N1="" F  S N1=$O(@$$^W4MAIN("VRM0")@("P",N1)) Q:N1=""  S A=$G(^(N1)),CD=$P(N1,"^") D
 .N DL S DL=23+$G(DOPDL)
 .I A S TXT="" D S1 D LINER(CD,$G(@$$^W4MAIN("VRM0")@("N",N1)),+A,DL) D
 ..S N2="",FIRST=1
 ..F  S N2=$O(@$$^W4MAIN("VRM0")@("P",N1,N2)) Q:N2=""  D
 ...S A2=$G(^(N2)),CD2=$P(N2,"^")
 ...I '$$USVIB($P(CD2,"-")) Q
 ...N PRTSF S PRTSF=""
 ...N DL S DL=19+$G(DOPDL)
 ...D LINER(CD2,$G(@$$^W4MAIN("VRM0")@("N",N1,N2)),$S($G(@$$^W4PRM@("TSFNEW")):"",1:+A2),DL)
 ;
 S SM=0 S TXT=$TR($J("",$$WDKAV)," ","-") D S1
 S TXT="" D S1
 S TXT="" D S1
 K @$$^W4MAIN("VRM0"),@$$^W4MAIN("VRM1") 
 Q
 ;
 ;
RIKUZQ1(HZM) ;-- RIKUZ LEFI KAMUT
 N N1,N2,N3,A,A2,A3,CD,CD2,CD3,CDT,FIRST,QN,QNT
 ;
 N VRM0 S VRM0=$$^W4MAIN("VRM0") K @VRM0
 N CD
 ;
 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,N1)) Q:N1=""  I N1 D
 .S CD=$P($G(^(N1)),"\"),QN=$P($G(^(N1)),"\",5) Q:CD=""
 .D SETRKZ(CD,QN)
 .S N2="" F  S N2=$O(@$$^W4ORD@(HZM,N1,N2)) Q:N2=""  I N2 D
 ..I $D(^(N2))<10 D  Q
 ...S CDT=N2,QNT=$P($G(^(N2)),"\",3) Q:CDT=""
 ...D SETRKZ(CDT,QNT)
 ..
 ..S N3="" F  S N3=$O(@$$^W4ORD@(HZM,N1,N2,N3)) Q:N3=""  I N3 D
 ...N A S A=$G(^(N3))
 ...S CDT=$P(A,"\")
 ...I CDT D  Q
 ....S QNT=$P(A,"\",3)
 ....D SETRKZ(CDT,QNT)
 ...
 ...S CDT=$P(A,"\",4) Q:'CDT
 ...S QNT=$P(A,"\",3)
 ...D SETRKZ(CDT,QNT)
 ;
 I $D(@VRM0@("P"))<10 Q
 ;
 I $$PAPJ^W4PRM D SORTRKZSUG
 ;
 D
 .I $$RKZSUG D  Q; -- HALLO TEIMAN 
 ..S TXT=$$MDP("B")_$J(HZM,7)_" : dpnfd 'qn"_$$MDP("N") D S1
 ..D KAV
 .
 .I '$$ENG S TXT=$$MDP("B")_"** "_$S($$PAPJ^W4PRM:"   fekix   ",1:"mihixt fekix")_" **" D S1
 .I $$ENG S TXT=$$MDP("B")_"** Items Concentration **" D S1
 ;
 N IND
 S IND="" F  S IND=$O(@VRM0@("P",IND)) Q:IND=""  D
 .S QN=$G(^(IND)) Q:'QN
 .S CD=IND I IND["^" S CD=$$SPA^%L1FRM($P(CD,"^",2))
 .S TXT="" D S1 D LINER(CD,$$SHEM^W4P(CD),QN,22)
 ;
 S SM=0 S TXT=$TR($J("",$$WDKAV)," ","-") D S1
 D
 .S TXT="" D S1
 .S TXT="" D S1
 ; 
 I $$RKZSUG D
 .D KAV
 .N TIME S TIME=$$DATCB^W4HZMST(HZM)
 .S TXT=$$MDP("B")_"    "_TIME_$$MDP("N") D S1
 .D CUT
 ;;K @$$^W4MAIN("VRM0")
 Q
 ;
 ;
HLTM()
 Q $$TAIMAN^W4PRM
 ;
PCHSBRKZ ;
 N P1HZTH,N1,N2,N3,REF,P1H,P1H1,ADOM
 S P1HZTH="" D HSBRKZ($$^W4ORD_"("_HZM_")")
 N HSBRKZ S HSBRKZ=$$RKZ(HZM)
 S N1="" F  S N1=$O(@$$^W4MAIN("VRM1")@(N1)) Q:N1=""  D
 .K ADOM S SUMT=0,ERMDP=0,(ST,STHZ)=$G(^(N1))
 .S REF=$$BG^W4MAIN("VRM1")_"N1)" D LINE I 'ERMDP D
 ..S N2="" K PRINTF1
 ..;
 ..F P1H=1:1 S N2=$O(@$$^W4MAIN("VRM1")@(N1,N2)) Q:N2=""  S ST=$G(^(N2)) D
 ...S REF1=$$BG^W4MAIN("VRM1")_"N1,N2)" D:$D(@REF1)<10!HSBRKZ LINE2 ; -- WAS !HSBRKZ
 ...Q:HSBRKZ
 ...S N3="" F P1H1=1:1 S N3=$O(@$$^W4MAIN("VRM1")@(N1,N2,N3)) Q:N3=""  D
 ....S ST=$G(^(N3)) D LINE3
 ..
 ..I $D(PRINTF1) D
 ...I $$DD^W4EZA(+$P(STHZ,"\")) D  Q
 ....S TXT=$TR($J("",$$WDKAV-2)," ","-") D S1
 ...I '$G(@$$^W4PRM@("NOKOTTSF")) D
 ....S TXT=$TR($J("",$$MDP("GWPC")-7)," ","-") D S1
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
 .N HR S HR=$P(ST,"\",8) I HR["οημεωμ ψας" Q
 .I $P(ST,"\",2)[">" S OUT=1
 .S SUMB=SUMB+$P(ST,"\",7)
 .S LINEPC="S TXT="""" D S2" D LINE
 .S LINEPC="S TXT="""" D S11"
 .S @$$^W4ORD@(HZM,"BIT",N1,"PC")=""
 .S N2="" F  S N2=$O(@$$^W4ORD@(HZM,N1,N2)) Q:N2=""  D
 ..S ST=$G(@$$^W4ORD@(HZM,N1,N2)) D:$D(^(N2))<10 LINE2 D
 ...S N3="" F  S N3=$O(@$$^W4ORD@(HZM,N1,N2,N3)) Q:N3=""  D
 ....S ST=$G(@$$^W4ORD@(HZM,N1,N2,N3)) D LINE3
 .I '$$ENG S TXT=$J(": lehia zaiq ---",GWPC-4) D S11
 .I $$ENG S TXT="Cancellation reason ---" D S11
 .S TXT=$J("<B>"_$$SIBA1^W4HZMST(HZM,N1),GWPC-4/2)_"<N>" D S1
 .N EX S EX=$$EX2KITCH^W4HZMST(HZM,N1)
 .I '$$ENG S TXT=$J("<B>"_$S(EX:"ok",1:"`l")_"<N>: gahndn `vi m`d ---",GWPC-6) D S1
 .I $$ENG S TXT="Out from kitchen : <B>"_$S(EX:"Yes",1:"No")_"<N>" D S1
 ;
 I '$$ENG D
 .S TXT="  "_$TR($J("",GWPC-4)," ","-") D S11
 .S TXT=$$MDP("B")_$J(-SUMB,7,2)_$$MDP("N")_" : mekqa lhea k""dq" D S11
 .S TXT="" D S11
 .S TXT=$C(10,10)_"        ________ dnizg " D S11
 .I OUT S TXT="  * gahndn `vi hixty onqn '>' oniq * " D S11
 ;
 I $$ENG D
 .S TXT="  "_$TR($J("",GWPC-4)," ","-") D S11
 .S TXT=$$MDP("B")_"Total of cancellations : "_$J(-SUMB,7,2)_$$MDP("N") D S11
 .S TXT="" D S11
 .S TXT=$C(10,10)_"Sign  ________ " D S11
 .;
 .I OUT S TXT="  * Symbol ">" show that dish out from kitchen * " D S11
 ;
 D CUT
 Q
 ;
 ;
PCTLHNH ;
 N DLT,DLT2,DLT2H,ERMDP,LINEPC,ST,N1,N2,N3,TXT,PAR,SUMH,TXT,HNP,AHP
 S DLT=23,DLT2=19,DLT2H=18,OUT=0
 S SUMH=0,ERMDP=0
 ;
 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"HNH",N1)) Q:N1=""  D
 .Q:$D(@$$^W4ORD@(HZM,"HNH",N1,"PC"))
 .S ST=$G(@$$^W4ORD@(HZM,N1)),REF=$$^W4ORD_"(HZM,N1)",PAR=$P(ST,"\")
 .S STH=$G(@$$^W4ORD@(HZM,N1+1)),REFH=$$^W4ORD_"(HZM,N1+1)"
 .S HNP=$P(STH,"\",7)
 .S AHP=$P(STH,"\",1)
 .I $$HNHSHAA^W4DPHNH(STH) Q
 .S SUMH=SUMH+$P(STH,"\",7)
 .D LINE
 .I '$$ENG S TXT=$$MDP("B")_$J(HNP,7,2)_" = "_AHP_" dgpd" D S1
 .I $$ENG S TXT=$$MDP("B")_"Discount "_AHP_" = "_$J(HNP,7,2) D S1
 .S LINEPC="S TXT="""" D S11"
 .S @$$^W4ORD@(HZM,"HNH",N1,"PC")=""
 ;
 I '$G(GWPC) S GWPC=40
 S TXT="  "_$TR($J("",GWPC-4)," ","-") D S11
 I '$$ENG S TXT=$$MDP("B")_$J(SUMH,7,2)_$$MDP("N")_" : mekqa zepnl zegpd k""dq" D S11
 I $$ENG S TXT="Total of dish discounts "_$$MDP("B")_$J(SUMH,7,2)_$$MDP("N") D S11
 S TXT="" D S11
 ;
 N HNHA S HNHA=$$HNHA^W4HZMST(HZM) I HNHA D
 .N HNHAH S HNHAH=$$HNHAH^W4HZMST(HZM)
 .I '$$ENG S TXT=$J(-HNHA,7,2)_$S(HNHAH:" = "_$J(HNHAH,5,2)_"%",1:"")_" :   %-a dgpd " D S11
 .I $$ENG S TXT="Discount in %  :"_$S(HNHAH:$J(HNHAH,5,2)_"%",1:"")_$J(-HNHA,7,2) D S11
 .S TXT="" D S11
 ;
 N HNH1 S HNH1=$$HNH1^W4HZMST(HZM)
 I HNH1 D
 .I '$$ENG S TXT=$J(-HNH1,7,2)_$J("",5)_" :  g""ya zegpd" D S1
 .I $$ENG S TXT="Discount   :  "_$J(-HNH1,7,2)
 ;
 S TXT="  "_$TR($J("",GWPC-4)," ","-") D S11
 I '$$ENG S TXT=$J(SUMH-HNHA-HNH1,7,2)_"     : ldpn zegpd k""dq" D S11
 I $$ENG S TXT="Total of discounts : "_$J(SUMH-HNHA-HNH1,7,2) D S11
 ;
 S TXT="" D S11
 I '$$ENG S TXT=$C(10,10)_"   ___________ dnizg" D S11
  I $$ENG S TXT=$C(10,10)_"    __________ oetlh" D S11
 ;
 D CUT
 Q
 ;
 ;
PCCARD ;
 N P1HZTH
 S P1HZTH="" D HSBRKZ($$^W4ORD_"(HZM)") K P1HZTH
 N N1,KAM,II,TXT,DAT
 S DAT=$$^%L1DC(P1DZ,1)
 S N1="" F  S N1=$O(@$$^W4MAIN("VRM1")@(N1)) Q:N1=""  K ADOM S ST=$G(^(N1)) D
 .N PRT S PRT=$P(ST,"\") Q:'PRT  I '$G(@$$^W4PRM@("CARD",PRT)) Q
 .S KAM=$P(ST,"\",5) Q:KAM'>0
 .F II=1:1:KAM D  D CUT
 ..S TXT=$$MDP("B")_" "_$TR($J("",19)," ","*")_$$MDP("N") D S1 S TXT="" D S1
 ..I '$$ENG D
 ...S TXT=$$MDP("B")_"   '"_$$^%L1DC(P1DZ,9)_" mei "_DAT D S1 S TXT="" D S1
 ...S TXT=$$MDP("B")_" "_$$CENTRB^%L1FRM($$SPA^%L1FRM($P(ST,"\",3)),40)_$$MDP("N") D S1
 ..I $$ENG D
 ...S TXT=$$MDP("B")_"Date   "_DAT D S1 S TXT="" D S1
 ...S TXT=$$MDP("B")_" "_$$CENTRB^%L1FRM($$SPA^%L1FRM($P(ST,"\",3)),40)_$$MDP("N") D S1
 ..S TXT="" D S1
 ..S TXT=$$MDP("B")_" "_$TR($J("",19)," ","*")_$$MDP("N") D S1
 Q
 ;
 ;
PCMAM ;
 N TOMAM,LMAM,MAM
 N DTK S DTK=$$DTK(HZM)
 I $$NCAB^W4HZMST(HZM) S TOMAM=$S(SHUL>TSHL:TSHL+$S($$^W4TIPPD(DTK)&'$$^W4TIPCBU(DTK):$G(TIP),1:""),1:SHUL)
 I '$$NCAB^W4HZMST(HZM) S TOMAM=TSHL
 N AHMAM S AHMAM=$$MAMD^W4L(DTK)
 S MAM=$J((TOMAM*AHMAM)/(100+AHMAM),2,2)
 S LMAM=TOMAM-MAM
 ;
 I $$NOMAM^W4PRM D
 .N SUMCMAM,SUMNOMAM
 .N DT S DT=$$^%L1DC($$DATK^W4HZMST(HZM),3)
 .;
 .D SMAM^W4DMAM(DT,HZM)
 .N KMAM S KMAM=$G(@$$^W4ORD@(HZM,"KMAM"))
 .I KMAM<1 D
 ..S NOMAM=TOMAM-(TOMAM*KMAM)
 ..S MAM=MAM*KMAM
 ..S LMAM=TOMAM*KMAM-MAM
 ..I '$$ENG S TXT=$J(NOMAM,14,2)_"  : n""rn `ll" D S1
 ..I $$ENG S TXT="Before VAT : "_$J(NOMAM,14,2) D S1
 ;
 I $$NOMAM^W4L(NMB) S MAM=0
 ;
 I SHUL D
 .I '$G(@$$^W4PRM@("NOPCMAM")) D
 ..I '$$ENG D
 ...S TXT=$J(LMAM,14,2)_"  : n""rn iptl" D S1
 ...S TXT=$J(MAM,14,2)_"  : "_AHMAM_"% n""rn " D S1
 ..I $$ENG D
 ...S TXT="Before VAT : "_$J(LMAM,14,2) D S1
 ...S TXT="VAT "_$$MAMD^W4L($$DTK(HZM))_"%    : "_$J(MAM,14,2) D S1
 ;
 Q
 ;
DTK(HZM) ;
 Q $$^%L1DC($$DATK^W4HZMST(HZM),3)
 ;
INTERNET(HZM) ;
 I $E($$HZMLAK^W4HZMST(HZM))="W" Q 1
 Q 0
 ;
TODISPATH(STAM) ;
 I $G(P1HZHB1)="M" Q 1
 Q 0
 ;
MAZMIN(HZM) ;
 N MZMNM
 S MZMNM=$G(@$$^W4ORD@(HZM,"MZMNM"))
 I MZMNM?.P S MZMNM=$$MAZMIN^W4HZMST(HZM)
 I MZMNM?.P,$$HZM^W4MSL(HZM) S MZMNM=$$MAZMIN^W4HZMST(HZM)
 I MZMNM?.P,$$HZM^W4MSL(HZM) S MZMNM=$$NAME^W4HZMST(HZM)
 Q MZMNM
 ;
NOMHOTH(STAM) ;
 Q $G(@$$^W4PRM@("NOMHOTH"))
 ;
NOMHOTHP(IND) ;
 I '$$NOMHOTH Q 0
 N ST S ST=$G(@$$^W4ORD@(HZM,IND+1))
 N AHP S AHP=$P(ST,"\")
 I AHP'="-100%" Q 0
 Q 1
 ;
HZM(HZM) ;
 I $G(HZM)<0 D
 .S HZM=+$G(@$$^W4ORD@(HZM,"NOMORD"))
 Q HZM
 ;
RKZ(HZM) 
 I $G(HZM),$$HZM^W4MSL(HZM),$D(P1HZHB)!$D(P1HZHB2),$$TMMSL^W4PRM Q 0
 I $G(ARGHSBRKZ)?1N Q ARGHSBRKZ
 Q $G(@$$^W4PRM@("HSBRKZ"))
 ;
ENG(STAM) ; 
 I $D(HSBENG) Q 1
 I $D(NOPCLOAZ) Q 0
 ;;I $$^W6,$G(@$$^W4PRM@("HBHBR")) S NOPCLOAZ="" Q 0  ; -- 20/10/24
 I $G(@$$^W4PRM@("HBHBR")) S NOPCLOAZ="" Q 0  ; -- 20/10/24
 I $$^%W1LNG="E" Q 1 
 Q 0 
 ;
MDPPC ; 
 D MDPPC^W4HZTM 
 Q 
 ;
PC(TXT) ; 
 N ST1,ST2
 S ST1=$P(TXT,":",1,$L(TXT,":")-1),ST2=$P(TXT,":",$L(TXT,":"))
 I ST2["=" S ST2=$P(ST2,"=")
 Q $$PC1(ST1,25)_" : "_$$PC1($$HBR^%L1FRM(ST2,11))
 ;
PC1(ST,LN) ;
 I '$G(LN) S LN=$L(ST)
 I $E(ST)?1U S ST=$$FUNC^%UCASE(ST)
 S ST=$TR(ST,TS0,TSS) 
 S ST=$J(ST,LN)
 Q ST
 ;
PCCAEMV(HZM,IND)
 I '$$PCCA1^W4PRM!($$PCCA1^W4PRM=2) D
 .D ^%L1TS
 .N N,A,ST S N="" F  S N=$O(@$$^W4ORD@(HZM,"EMV",IND,1,N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S TXT=$$PC(A)
 ..D S11
 .D CUT
 ;
 I '$$PCCA1^W4PRM!($$PCCA1^W4PRM=1) D
 .S N="" F  S N=$O(@$$^W4ORD@(HZM,"EMV",IND,2,N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S TXT=$$PC(A)
 ..D S11
 .S TXT=$C(10,10)_"___________ 'lh" D S11
 .S TXT=$C(10,10)_"___________ dnizg" D S11
 .D CUT
 Q
 ;
ENGNAME(TX,LN) ; 
 S TX=$$ENG^%L1FRM(TX,LN)
 I TX["-" D
 .N TX1 S TX1=$$SPA^%L1FRM($P(TX,"-",1))
 .I $E(TX1)?1U S TX=TX1
 Q TX
 ;
HBNAME(TX,LN) ;
 S TX=$$HBR^%L1FRM(TX,LN)
 I TX["-" D
 .N TX1 S TX1=$$SPA^%L1FRM($P(TX,"-",1))
 .I $E(TX1)?1U S TX=$P(TX,"-",2,20)
 Q TX
 ;
BIGVT(STAM) ; 
 Q $G(@$$^W4PRM@("BIGVT"))
 ;
ROLI(STAM) ; 
 ;I $G(@$$^W4PRM@("ASH","MASOF"))=5070647015 Q 1
 I $G(@$$^W4PRM@("ROLI"))=1 Q 1
 Q 0 
 ; 
USROLI(CD,NM,HR) ;
 I '$G(@$$^W4PRM@("ROLI")) Q 0
 I '$$TODISPATH Q 0
 N PR S PR=0
 N CAD S CAD="cva"
 I NM[CAD!($G(HR)[CAD) S PR=1  
 N SUG1 S SUG1=$$SUG1^W4P(CD)
 I SUG1["dizy"!(SUG1["diizy") S PR=1
 I SUG1["gepiw" S PR=1
 ;;I SUG1[CAD S PR=1
 I NM["gepiw" S PR=1
 I NM["min" S PR=1
 I NM["dizy" S PR=1
 I NM["dcpenil" S PR=1
 Q PR  
 ;
KAV ; 
 N SM,TXT S SM=0 S TXT=$TR($J("",$$WDKAV)," ","-") D S1
 Q
KAV2 ; 
 N SM,TXT S SM=0 S TXT=$TR($J("",$$WDKAV)," ","=") D S1
 Q
KAVB ; 
 N SM,TXT S SM=0 S TXT=$$MDP("B")_$TR($J("",$$MDP("GWPC")\2)," ","-")_$$MDP("N") D S1
 Q
KAV2B ; 
 N SM,TXT S SM=0 S TXT=$$MDP("B")_$TR($J("",$$MDP("GWPC")\2)," ","=")_$$MDP("N") D S1
 Q
 ;
NOSHULAM(HZM) ; 
 N HZML S HZML=$$HZMLAK^W4HZMST(HZM)
 I $E(HZML)="W",$$CODTS^W4HZMST(HZM)=3,$$ITRA^W4HZMST(HZM)>.5,'$P($G(@$$^W4ORD@(HZM,"CB")),"\",4) D
 .N TXT D KAV 
 .S TXT=$$MDP("BB")_"! dnley  `l  dpnfd"_$$MDP("N") D S1
 .S TXT="" D S1
 .S TXT=$$MDP("BB")_"! xeyi` lawl dpkdl"_$$MDP("N") D S1
 .D KAV
 Q 
 ;
WDKAV(STAM) ; 
 Q 40 ; 39 
 ;
USVIB(PAR) ;
 I $G(PAR),$$CONC(PAR) Q 1
 Q 0
 ;
CONC(PAR) ; 
 I $$PAPJ^W4PRM,PAR=648 Q 0
 N SUGP S SUGP=$$SUG^W4P(PAR)
 I $$PAPJ^W4PRM,SUGP=6!(SUGP=48) Q 1
 I $$PAPJ^W4PRM,SUGP=8!(SUGP=5)!(SUGP=53) Q 1
 I $$PAPJ^W4PRM Q 0
 ;
 N SUGC S SUGC=$G(@$$^W4PRM@("RKZSUG"))
 I SUGC,(","_SUGC_",")[(","_SUGP_",") Q 1
 ;
 I $G(PAR)="" Q 0
 I $D(@$$^W4GL("W4ITCNC")@(PAR)) Q 1
 Q 0  
 ;
SETRKZ(CD,QN) 
 I $G(CD)="" Q
 I 'QN Q
 I '$$USVIB(CD) Q
 S @VRM0@("P",CD)=$G(@VRM0@("P",CD))+QN
 Q 
 ;
HBHR(STAM) ;
 I '$G(HZM) Q 0
 I $$HBHR^W4PRM=2,$$HZM^W4MSL(HZM),$D(P1HZHB)!$D(P1HZHB2) Q 1
 I $$HBHR^W4PRM=1,$D(P1HZHB)!$D(P1HZHB2) Q 1
 I $$NOTM^W4PRM,$$TMMSL^W4PRM,$$HZM^W4MSL(HZM),$D(P1HZHB)!$D(P1HZHB2) Q 1
 Q 0 
 ;
ENGST(ST) ; 
 I $$^%W1LNG'="H" Q 1
 N I,OK S OK=1
 F I=1:1:$L(ST) I $A(ST,I)>96,$A(ST,I)<123 S OK=0 Q 
 Q OK
 ;
PAR2KITCH(PAR) ;
 I $G(@$$^W4PRM@("PAR2KTCH")),$$TODISPATH,$$PRINTIG^W3PRMDP(PAR) Q 1
 Q 0
 ;
 ;
SORTRKZSUG ;
 N N1,CD
 N VRM00 S VRM00=$$^W4MAIN("VRM00") K @VRM00
 ;
 S N1="" F  S N1=$O(@$$^W4MAIN("VRM0")@("P",N1)) Q:N1=""  S A=$G(^(N1)),CD=$P(N1,"^") D
 .N SUG S SUG=+$$SUG^W4P(CD)
 .N IND S IND=$J(SUG,5)_"^"_$J(N1,9)
 .M @VRM00@("P",IND)=@$$^W4MAIN("VRM0")@("P",N1)
 .M @VRM00@("N",IND)=@$$^W4MAIN("VRM0")@("N",N1)
 ;
 K @$$^W4MAIN("VRM0")@("P"),@$$^W4MAIN("VRM0")@("N")
 ;
 M @$$^W4MAIN("VRM0")@("P")=@VRM00@("P")
 M @$$^W4MAIN("VRM0")@("N")=@VRM00@("N")
 K @VRM00
 Q
 ;
 ;
RKZSUG() ; 
 I $G(@$$^W4PRM@("RKZSUG"))?.E1N.E Q 1
 Q 0  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
