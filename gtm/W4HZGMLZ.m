W4HZGMLZ ; -- HAZAGAT MELZARIM [ 01.12.26 12:47 ] [ 06.05.26 12:15 ] [ 16.04.26 08:23 ] 
 N (JB,%ARG,%REM)
 ;
 D PUT^%W3DEB("W4HZGMLZ","ARG=[%ARG")
 ;
 I $$^W6 D  Q
 .I $$W6SCR&'$G(%ARG("KIOSKNAME")) D W6OPNSCR Q
 .D INPUTMAZMIN Q
 ;
 I '$$DLVCSR,$$GETP^%W1PRM("DLVCSR")="" D PUT^%W1PRM("DLVCSR",0)
 ;
 I $$DLVCSR D
 .I $$TELEPHONE^W4PRM D PUT^%W1PRM("DLVCSR",2) Q
 .I $$^W4MM D PUT^%W1PRM("DLVCSR",1) Q  ;; - MM
 .D PUT^%W1PRM("DLVCSR",$$DLVCSR) Q  ;; - MM
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 J CLEARFLAG^W4HZGSH(JB)
 S ^[$$^W3MAIN]POSJB(MYDVN)=JB
 S ^[$$^W3MAIN]POSJBI(JB)=MYDVN
 ;
 N LASTDZ S LASTDZ=$O(@$$^W4GL("Z")@(99999),-1)
 I $$^W4SNDEMV,'$$NOBDKTRN^W4PRM,LASTDZ,$G(@$$^W4GL("W4ERRTRN")@(LASTDZ)),'$D(^(LASTDZ,"ISHUR")) D MSGERTR Q
 ;
 D TMP
 N COLX,COLY,SH
 S COLX=6,COLY=7
 I $G(@$$^W4PRM@("COLXMLZ"))>2 S COLX=@$$^W4PRM@("COLXMLZ")
 I $G(@$$^W4PRM@("COLYMLZ"))>2 S COLY=@$$^W4PRM@("COLYMLZ")
 I $$^W4TABLET=2 S COLY=7 I COLX>5 S COLX=5
 ;
 I $$^W4SMALL D
 .S COLX=$$COLXMLZ^W4PRM,COLY=$$COLYMLZ^W4PRM
 .D PUT^%W1PRM("POSMALL",1)
 ;
 I $$NEW!'$G(@TMP@("PG")) D
 .D PUT^%W1PRM("URMENU",0)
 .K @TMP
 .S (LAST,@TMP@("LAST"))=0
 .S (GR,@TMP@("GR"))="ALL"
 .S (PG,@TMP@("PG"))=1
 ;
 I '$$NEW D
 .S LAST=+$G(@TMP@("LAST"))
 .S GR=$G(@TMP@("GR"))
 .S PG=$G(@TMP@("PG"))
 ;
LOOP ;
 W "<div align=""center"">",!
 D KOT ;
 ;
 I $G(%ARG("MGRBIO")) D BRBR,BRBR,^W4BIO G P10
 ;
 ;
 I '$$CHANGEWAITER,'$$MOVEFROM,'$$ASKWAITERNUMBER D MGR ; -- SHOW MANAGER BUTTON
 ;
 I '$$CHANGEWAITER,'$$MOVEFROM,$$ASKWAITERNUMBER D INPUTWAITER G P10
 ;
 D BODY
 ;
 I $$REST,'$$^W4SMALL D GROUP
 ;
 D FUNCTIONS
 ;
P1 D VIEW
P10 W !,"</div>",!
P2 ;
 D ^W4PCACNT
END ;
 Q
 ;
 ;
VIEW ;
 N GLHOV S GLHOV=$$GLHOV
 I $G(@GLHOV)?6N S @GLHOV=$$^%L1DC(@GLHOV,3)
 I $G(@GLHOV),$G(@GLHOV)>$H D
 .N KAMA S KAMA=@GLHOV-$H Q:KAMA>14
 .W "<div dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("CALL2PROGRAMMDESIGNER",KAMA)_"</div>"
 ;
 I $G(@GLHOV),$G(@GLHOV)'>$H D  Q
 .W "<div style=""font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("TIMEEXPIRED")_"</div>"
 ;
 S KOT=$$KOTTIME(KOT)
 ;
 S %ARG("GRAD")="#EFEFEF<>#FFFFFF"
 N TOP S TOP="" ;;"60px;500px"
 S KOT("MSD")="",KOT("MRQ")=""
 I $G(@GLHOV),$G(@GLHOV)>$H S KOT("MRQ")=$$^%W1DICT("CALL2PROGRAMMDESIGNER",@GLHOV-$H)
 ;
 N SUPER S SUPER="" I $$MNCUR^W4PRM S SUPER="SUPER"
 D ^W4SHEET(.KOT,$G(@TMP@("GR")),"",TOP,"74","",SUPER)
 D ^W4STAMP
 Q
 ;
 ;
PGDN(PRM) ;
 N LAST,PG,N
 D TMP
 S PG=$G(@TMP@("PG")) ;; I 'PG Q "END"
 I 'PG S PG=1
 S LAST=$G(@TMP@("LAST"))
 S @TMP@("LAST",PG)=LAST
 S PG=PG+1
 S @TMP@("PG")=PG
 Q 1
 ;
PGUP(PRM) ;
 N LAST,PG,N
 D TMP
 S PG=$G(@TMP@("PG"))
 I PG<2 Q "START"
 S @TMP@("PG")=PG-1
 S @TMP@("LAST")=$G(@TMP@("LAST",PG-1))
 Q 1
 ;
TMP S TMP="^[$$^W3MAIN]TMPMLZ(JB)"
 Q
 ;
KOT ;
 S KOT=$$CHOICE^W4WAITER
 I $$MOVEFROM D
 .S KOT=$$^%W1DICT("MOVINGITEMSFROMTABLE",$$MOVEFROM)_" : "_KOT
 I $$CHANGEWAITER D
 .S KOT=$$^%W1DICT("CHANGEWAITER",$$CHANGEWAITER)_" : "_KOT
 Q
 ;
MGR ;
 K MTXT
 I '$$^W4SMALL D
 .S MTXT(1,1)=$$^%W1DICT("MGR")
 .S MTXT(1,1,"TO")="ChoiceMgr()"
 .S MTXT(1,1,"FG")="red"
 .S MTXT(1,1,"BG")="white"
 .S J=1
 Q
 ;
TOMGRBIO ;
 D ^W4BIO
 Q
 ;
DRG(PRM) ; 
 S:PRM="" PRM=0 N DRG
 S DRG=$P($G(@$$^W4GL("W4PSWDRG")@(PRM)),"\") S:DRG="" DRG=0
 Q DRG
 ;
BODY ;
 N N,PG D TMP
 N K,K1 S K=0
 S I=1 S:'$D(J) J=0
 N CURGR S CURGR=$G(@TMP@("GR"))
 S N=LAST
 S PG=+$G(@TMP@("PG"))
 I 'PG S PG=1
 S K1=(PG-1)*(COLX*COLY-1)
 ;;S ^AA("W4HZGMLZ","LAST")=LAST
 F  S N=$O(@$$^W4GNAME@(N)) Q:N=""  I N?5N D
 .I '$$SHOW(N) Q
 .S K=K+1 I K'>K1 Q
 .I I>COLY Q
 .S J=J+1 I J>COLX S J=1,I=I+1 Q:I>COLY
 .S MTXT(I,J)="&nbsp;"_$$H2U^%L1FRM($$GET1^W4LEVPR(N,"SHEM"))
 .S MTXT(I,J,"I")=N
 .S MTXT(I,J,"TO")="ChoiceWaiter('"_N_"',"_I_","_J_")"
 .S MTXT(I,J,"BG")="white"
 .S K1=K1+1
 ;
 S @TMP@("LAST")=N
 S @TMP@("LASTK1")=K1
 S @TMP@("LASTK")=K
 Q
 ;
 ;
GROUP ;
 K MGROUP
 S MGROUP(1)=$$^%W1DICT("ALLKINDS")
 S MGROUP(1,"I")="ALL"
 S MGROUP(1,"TO")="ChoiceGroup('ALL',0)"
 ;
 N LEVKVZ
 N I1 S I1=1
 S LEVKVZ="" F I=2:1:COLY-1 S LEVKVZ=$O(@$$^W4GL("LEVKVZ")@(LEVKVZ)) Q:LEVKVZ=""  D
 .I '$$SUGTIP(LEVKVZ) Q
 .S I1=I1+1
 .S MGROUP(I1)=$$H2U^%L1FRM($G(@$$^W4GL("LEVKVZ")@(LEVKVZ)))
 .S MGROUP(I1,"I")=LEVKVZ
 .S MGROUP(I1,"TO")="ChoiceGroup('"_LEVKVZ_"',"_(I-1)_")"
 Q
 ;
SUGTIP(KVZ) ;
 N OK S OK=0
 N OV S OV="" F  S OV=$O(@$$^W4GNAME@(OV)) Q:OV=""  D  Q:OK
 .I $$SUG^W4LEVSUG(OV)'=KVZ Q
 .I $$OVTIP(OV) S OK=1
 Q OK
 ;
OVTIP(N) ;
 I $$GETP^%W1PRM("MMCC") Q 1
 I $$GET1^W4LEVPR(N,"MTIP") Q 1
 I $$MNL^W4SETSUG(N) Q 1
 Q 0
 ;
SETCURGR(GR) ;
 D TMP
 S @TMP@("GR")=GR
 Q
 ;
FUNCTIONS ;
 K MFUNC
 N NF S NF=0
 N MAX S MAX=$G(@TMP@("LASTK"))
 ;
 I MAX>((COLX*COLY-1)*$G(@TMP@("PG"))) D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PGDN")
 .S MFUNC(NF,"TO")="PageDown()"
 ;
 I $G(@TMP@("PG"))>1 D
 .S NF=NF+1 
 .S MFUNC(NF)=$$^%W1DICT("PGUP")
 .S MFUNC(NF,"TO")="PageUp()"
 ;
 I $$GETP^%W1PRM("MMCC") D  Q
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PRESENTWATCH")
 .S MFUNC(NF,"TO")="PresentWatch()"
 ;
 ;
 I $$^W4SMALL S MFUNC("NOEXIT")=""
 ;
FUNC1 ;
 I '$$^W4SMALL D
 .I $$DLV^W4DLVCSR,'$$CALLCENTER^W4PRM D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("WORKPROGRAMM")
 ..S MFUNC(NF,"TO")="WorkProgramm()"
 ..S MFUNC(NF,"BG")="orange"
 ..S MFUNC(NF,"FG")="black"
 ..
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("WORKPROGRAMM2DISPATH")
 ..S MFUNC(NF,"TO")="WorkProgramm2Dispath('0')"
 ..S MFUNC(NF,"BG")="orange"
 ..S MFUNC(NF,"FG")="black"
 ..
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("WORKPROGRAMM2DISPATHDEP")
 ..S MFUNC(NF,"TO")="WorkProgramm2Dispath('1')"
 ..S MFUNC(NF,"BG")="orange"
 ..S MFUNC(NF,"FG")="black"
 ..
 ..D
 ...I '$$PAPJ^W4PRM D
 ....S NF=NF+1
 ....S MFUNC(NF)=$$^%W1DICT("DMNREPORT")
 ....S MFUNC(NF,"TO")="DmnReport()"
 ....S MFUNC(NF,"BG")="orange"
 ....S MFUNC(NF,"FG")="black"
 ...
 ...I $$DPS^W4PRM!$$DELIS^W4PRM D
 ....S NF=NF+1
 ....S MFUNC(NF)=$$^%W1DICT("DPSREPORT")
 ....S MFUNC(NF,"TO")="DepositReport()"
 ....S MFUNC(NF,"BG")="orange"
 ....S MFUNC(NF,"FG")="black"
 ..
 .I '$$DLVWEB^W4DLVCSR D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("MISC")
 ..S MFUNC(NF,"TO")="Misc()"
 ..S MFUNC(NF,"BG")="orange"
 ..S MFUNC(NF,"FG")="black"
 .
 .I $$KUPA^W4PLUK D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("FINDORDER")
 ..S MFUNC(NF,"TO")="FindOrder()"
 ..S MFUNC(NF,"BG")="orange"
 ..S MFUNC(NF,"FG")="black"
 .
 .I '$$^W4DLVCSR&$$MSL^W4PRM D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("TODLV")
 ..S MFUNC(NF,"TO")="ToDlv()"
 ..S MFUNC(NF,"BG")="orange"
 ..S MFUNC(NF,"FG")="black"
 .
 .I $$DLV^W4DLVCSR,'$$CALLCENTER^W4PRM,'$$MM^W4PRM,$$MSDT^W4PRM D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("TOREST")
 ..S MFUNC(NF,"TO")="ToRest()"
 ..S MFUNC(NF,"BG")="orange"
 ..S MFUNC(NF,"FG")="black"
 ;
 I '$$HUTIM^W4PRM,$$SUPER^W3PRM=1!$$TAW^W4PRM!$$CREDFUNC^W4PRM D CREDFUNC^W4HZGSH
 ;
 I $$HUTIM^W4PRM D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("DAYCLOSING")
 .S MFUNC(NF,"TO")="DayClosing()"
 .S MFUNC(NF,"BG")="lightblue"
 .S MFUNC(NF,"FG")="black"
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("ZREPORT")
 .S MFUNC(NF,"TO")="ZReport()"
 .S MFUNC(NF,"BG")="lightblue"
 .S MFUNC(NF,"FG")="black"
 ;
 I '$$SHAONMGR^W4PRM D  ; -- WAS I $$CLKVWMLZ^W4PRM
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PRESENTWATCH")
 .S MFUNC(NF,"TO")="Shaon()"
 .S MFUNC(NF,"BG")="yellow"
 .S MFUNC(NF,"FG")="black"
 ;
 I $$MNCUR^W4PRM D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("DIARY")
 .S MFUNC(NF,"TO")="Diary()"
 .S MFUNC(NF,"BG")="darkgreen"
 .S MFUNC(NF,"FG")="white"
 ;
 I $$USBIO^W4PRM D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("MANAGER")
 .S MFUNC(NF,"TO")="ToMgrBio()"
 .S MFUNC(NF,"BG")="red"
 .S MFUNC(NF,"FG")="white"
 ;
 I $$NEWMLY^W3PRM D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("ITEMCARD")
 .S MFUNC(NF,"TO")="ItemCard()"
 .S MFUNC(NF,"BG")="darkgreen"
 .S MFUNC(NF,"FG")="white"
 .
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("SUPPLSYSTEMMLY")
 .S MFUNC(NF,"TO")="ToMly()"
 .S MFUNC(NF,"BG")="darkgreen"
 .S MFUNC(NF,"FG")="white"
 .
 .I $$DELIS^W4PRM D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("MLYSTATUS")
 ..S MFUNC(NF,"TO")="MzvMly()"
 ..S MFUNC(NF,"BG")="darkgreen"
 ..S MFUNC(NF,"FG")="white"
 ;
 I $$TIPMZM^W4PRM&'$$SG^W4KOTMLZ&'$$NOTIPALL^W4PRM D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("TIPMZ")
 .S MFUNC(NF,"TO")="ToTipMz()"
 .S MFUNC(NF,"BG")="yellow"
 .S MFUNC(NF,"FG")="red"
 ;
 Q
 ;
MOVEFROM(STAM) ;
 Q $$^W4MVFROM
 ;
CHANGEWAITER(STAM) ;
 Q $$^W4CHNWTR
 ;
 ;
KOTTIME(KOT) ;
 N KOT0 S KOT0=KOT
 I $$^W4SMALL Q $$^%W1DICT("POSNUMBER")_" : "_$$^W4MYDVN
 ;
 D ^W4IN
 ;;I $$^%L1DC(P1DZ,1)="01.08.12" S @$$^W4PRM@("MAM")=17
 ;
 N TM S TM=$$KOTTM
 ;
 I KOT'[$$^%W1DICT("CSRDATE") D
 .N FS S FS=14 I $$1024^W4WDSCR S FS=12
 .S KOT=TM_"<td style="""_$$FONTFM^W3CSS_";color:red;font-size:"_$$^W3FSZ(FS)_";text-align:center"">"
 .S KOT=KOT_KOT0_"</td><td width=""15%"">&nbsp;</td>"
 ;
 S KOT="<table dir="""_$$^%W1DIR_""" WIDTH=""100%""><tr>"_KOT_"</tr></table>"
 I $$^W4TABLET=2 S KOT="<br>"_KOT
 Q KOT
 ;
 ;
KOTTM() ;
 N SPC S SPC=$$NBSP^%L1FRM(3)
 N TM S TM="<td style=""width:"_$S($$1024^W4WDSCR:50,1:45)_"%;color:black;font-size:"_$$^W3FSZ(10)
 S TM=TM_";text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")
 S TM=TM_""">&nbsp;"
 S TM=TM_"SID "_JB_SPC
 S TM=TM_$$^%W1DICT("DATE")_" "_$ZD($H,"DD.MM.YY")_SPC
 I '$$DLVWEB^W4DLVCSR S TM=TM_$$^%W1DICT("CSRDATE")_" "_$ZD(P1DZ,"DD.MM.YY")_SPC
 I $$DLVWEB^W4DLVCSR S TM=TM_$$RPL^%L1FRM($J("",30)," ","&nbsp;")
 S TM=TM_$$^%W1DICT("POSNUMBER")_" : "_$$^W4MYDVN_SPC_"</td>"
 Q TM
 ;
REST(STAM) ;
 I '$$TAW^W4PRM&'$$MSD^W4PRM Q 0
 I $$^W4DLVCSR Q 0
 I $$POS^W4MTAW Q 0
 I $$^W4MTAW Q 0
 Q 1
 ;
NEW(STAM) ;
 I $G(%ARG("NEW"))!$G(%ARG("NEWPAGE")) Q 1
 Q 0
 ;
NOSG(STAM) ;
 I $G(@$$^W4PRM@("SETDZ")),$$^W4DZ<$H,$P($H,",",2)\3600>($$SHAAZ^W4PRM-1) D SETDZ
 I $G(@$$^W4PRM@("NOMSGSGZ")),$H-$$^W4DZ<2 Q 0
 ;
 I $H-$$^W4DZ>1 Q 1
 ; 
 I $H-$$^W4DZ=1,$P($H,",",2)\3600>($$SHAAZ^W4PRM-1) Q 1
 Q 0
 ;
SETDZ ;
 N LDAT S LDAT=$O(@$$^W4GL("Z1")@(999999),-1) Q:'LDAT
 N NP S NP=$O(@$$^W4GL("Z1")@(LDAT,999),-1) Q:'NP
 N A S A=$G(@$$^W4GL("Z1")@(LDAT,NP))
 N DAT,TM,DT S DAT=$P(A,"\"),TM=$P(A,"\",2)
 S DT=$$^%L1DC(DAT,3)
 I +DT=+$H S @$$^W4GL("P1DZ")=+$H
 Q
 ;
WRONGDATE(STAM) ;
 N LD S LD=$O(@$$^W4GL("Z")@(99999),-1) I 'LD Q 0
 N DTZ S DTZ=$G(@$$^W4PRM@("DATEZ"))
 I DTZ?5N S DTZ=$ZD(DTZ,"DD.MM.YY")
 I $H<LD,DTZ'=$ZD($H,"DD.MM.YY") Q 1
 Q 0
 ;
COLITGR(STAM) ;
 N NN,II S NN="",II=0
 F  S NN=$O(@$$^W4GL("PARSUG")@(NN)) Q:NN=""  D
 .I '$$^W4VWGR(NN) Q
 .S II=II+1
 Q II
FIRSTITGR(STAM) ;
 N NN,NN1,II
 S NN="",NN1="",II=0
 F  S NN=$O(@$$^W4GL("PARSUG")@(NN)) Q:NN=""  D  Q:NN1
 .I '$$^W4VWGR(NN) Q
 .S NN1=NN
 Q NN1
 ;
IN ;
 I $$MMCC^W4PRM,$$GETP^%W1PRM("MSDR0") D PUT^%W1PRM("MSDR",$$GETP^%W1PRM("MSDR0"))
 I $$MMCC^W4PRM,$$GETP^%W1PRM("MSD0") D PUT^%W1PRM("MSD",$$GETP^%W1PRM("MSD0"))
 Q
 ;
INIT ;
 N MYDVN S MYDVN=$$^W4MYDVN
 D ^W4BGBODY
 D PUT^%W1PRM("KUP",1)
 ;
 I $$TMPENG^%W1LNG D PUT^%W1PRM("LNG","H")
 ;
 I $L($G(%ARG("SMALL"))) D PUT^%W1PRM("SMALL",%ARG("SMALL"))
 I $G(%ARG("MSD")) S MSD=$G(%ARG("MSD"))
 D:+$G(MSD) PUT^%W1PRM("MSD",MSD)
 S:+$G(MSD)=0 MSD=$$GETP^%W1PRM("MSD")
 D:$D(%ARG("PR800")) PUT^%W1PRM("PR800",%ARG("PR800"))
 D:$G(%REM) PUT^%W1PRM("REM",%REM)
 ;
 D KILL^%W1PRM("W4BO")
 D KILL^%W1PRM("NMB")
 D KILL^%W1PRM("MZVHSB")
 D KILL^%W1PRM("PRSNLSET")
 D KILL^%W1PRM("PRSNLMENU")
 D KILL^%W1PRM("PRSNLCUR")
 D KILL^%W1PRM("MNL")
 ;
 D ^W4CLEAR
 K ^[$$^W3MAIN]TMPMKBL(MYDVN)
 K ^[$$^W3MAIN]TMPORDC(JB)
 ;
 ;;K @$$^W4PARCAT; -- 06.05.26
 ;
 I '$$MOVEFROM K ^[$$^W3MAIN]TMPS(JB)
 ;
 ;;I $$NOSND^W4SNDEMV,'$G(@$$^W4GL("W4REP4")@(+$H)),$P($H,",",2)>15000 D  ; -- 06/08/25
 I $$EMV4^W4SNDEMV,'$$OLDSND4^W4SNDEMV,'$G(@$$^W4GL("W4REP4")@(+$H)),$P($H,",",2)>15000 D
 .S @$$^W4GL("W4REP4")@(+$H)=$H
 .;;D CRREP4^W4CRTRN(+$H,$H-1)
 .D ^W4REPEMV(+$H-1,+$H)
 ;
 I $$PAPJ^W4PRM,$P($H,",",2)>20000,'$G(@$$^W4GL("W4RSTG")@(+$H)) D
 .D SNDWORK^W4RSTGSN($H-1,1)
 .;;D SNDWORK^W4RSTGSN(+$H,1)
 .S @$$^W4GL("W4RSTG")@(+$H)=$H
 ;
 I '$$CHANGEWAITER,'$G(%ARG("JUMP")) D
 .D KILL^%W1PRM("MLZR")
 ;
 I '$$MOVEFROM,'$$CHANGEWAITER D
 .D KILL^W4TMPPAY
 .D KILL^W4TMPANS("","")
 ;
 D SCANER
 ;
 I $G(MSD),$$GETP^%W1PRM("LNG")="" D
 .S %W1LNG=$$LNG^W3PRM(MSD)
 .D PUT^%W1PRM("LNG",%W1LNG)
 ;
 I $G(DLVCSR)?1N D PUT^%W1PRM("DLVCSR",DLVCSR)
 I $$^W4DLVCSR D INIT^W4DLVCSR
 ;
 D INITPOS
 Q
 ;
INITPOS ;
 D INIT^W4MYDVN
 Q
 ;
DLVCSR(STAM) ;
 I $G(%ARG("DLVCSR")) Q %ARG("DLVCSR")
 I $$GETP^%W1PRM("DLVCSR") Q $$GETP^%W1PRM("DLVCSR")
 Q 0
 ;
 ;
SHOW(N) ; 
 ;;I $$GETP^%W1PRM("MMCC") Q 1 ;  -- 02.07.24
 I N,N=$G(@$$^W4PRM@("PSW")) Q 2  ; MANAGER
 ;
 S N=$$DOP^W4NAME(N)
 ;
 N RES S RES=$$CHKRCVR(N) I 'RES Q RES
 ;
 N OKNH S OKNH=1
 ;
 I $G(@$$^W4PRM@("BDNOCH")) D  I 'OKNH Q "NOPRESENTINWORK"
 .I $$MNL^W4SETSUG(N),$$NOBDNOCHMNL^W4PRM S OKNH=1 Q
 .I $G(@$$^W4GL("FILE")@(N,"CIO"))'="I" S OKNH=0
 .I $$OLDDATIN(N) S OKNH=0
 ;
 I $$^W4CHNWTR>0,+$$MKBL^W4HZMST(+$$^W4CHNWTR)=+N Q "SAMEWORKER"
 D PUT^%W1PRM(N,"MLZR")
 Q 1
 ;
 ;
CHKRCVR(N) ;
 S N=$$DOP^W4NAME(N)
 I '$$GET1^W4LEVPR(N,"PAIL") Q "WORKERNOTACTIVE"  
 I $G(CURGR),$$SUG^W4LEVSUG(N)'=+$G(CURGR) Q "WORKERNOTINGROUP"
 ;
 I '$$OVTIP(N),'$$MNL^W4SETSUG(N) Q "NOWAITER"
 I $$DLV^W4DLVCSR,'$$MKBL^W4SETSUG(N) Q "NORECEIVER"
 I '$$DLV^W4DLVCSR,$$POS^W4MTAW!($$^W4DLVCSR=0&$$^W4MTAW),'$$CASHIER^W4SETSUG(N) Q "NOCASHIER"
 Q 1
 ;
 ;
OLDDATIN(N) ;
 N OK S OK=0
 N LDAT S LDAT=$O(@$$^W4GL("FILE")@(N,999999),-1) I LDAT="" Q OK
 N LD S LD=$$^%L1DC(LDAT,4)
 I LD<$$^W4DZ,'$G(@$$^W4PRM@("WORKAFTZ")) S OK=1
 Q OK 
 ;
ASKWAITERNUMBER(STAM) ; 
 Q $$ASKWAITERNUMBER^W4PRM 
 ;
INPUTWAITER ; 
 N P1DZ S P1DZ=$$^W4DZ
 ;
 I $$USBIO^W4PRM D  Q
 .W "<table width=""100%"" align=""center""><tr>"_$$KOTTM_"</tr></table>",!
 .D IW1
 .D BRBR,BRBR
 .D ^W4BIO
 ;
 S %ARG("MAXL")=18
 S %ARG("WIDTH")=30
 S %ARG("PSW")=1
 S %ARG("ASKWAITERNUMBER")=1
 N SPC S SPC=$$NBSP^%L1FRM(3)
 ;
  W "<table width=""100%"" hight=""100%"" cellspacing=""0"" style=""border:ridge lightgrey"" dir="""_$$^%W1DIR_""" >",!
   W "<tr class=""sheetheader"" >"
    W "<td width=""30%"" style=""color:grey;font-size:"_$$^W3FSZ(11)_""">"
       W $$^%W1DICT("DATE")_" "_$ZD($H,"DD.MM.YY")_SPC
       W $$^%W1DICT("CSRDATE")_" "_$ZD(P1DZ,"DD.MM.YY")_SPC
    W "</td>"
    W "<td style=""text-align:center;padding:2px;width:40%"">"
     W $$^%W1DICT("TYPEWAITERNUMBER")
    W "</td>",!
    N PADTD S PADTD=$S($$^%W1DIR="LTR":"padding-right:10px",1:"padding-left:10px")
    W "<td style=""color:grey;font-size:"_$$^W3FSZ(11)_";"_PADTD_""" "_$$INV^%W1ALIGN_">"
     W "SID "_JB
    W "</td>" 
   W "</tr>",!
  W "</table>",!
 ;
 W "<br><br><br><br>",!
 D ^W4KB
 D BRBR
 D IW1
 Q
 ;
IW1 ;
 N NF S NF=0
 D FUNC1
 N COLX S COLX=1
 N WDF S WDF=$S($$1024^W4WDSCR:90,1:60)
 W !,"<table width="""_WDF_"%"" height="""_$S($D(HZGULM):6,1:12)_"%"" "
  W " style=""text-align:center"
  W """ "
  W "border=""0"" dir="""_$$^%W1DIR_""" "
 W ">",!
 W "<tr>",!
  D FUNC^W4SHEET(WDF)
 W "</tr>",! 
 W "</table>",! 
 Q
 ;
BRBR ;
 W "<br><br><br><br><br><br>",!
 Q
 ;
BR ;
 W "<br><br><br><br>",!
 Q
 ;
GLHOV(STAM) ;
 Q $$^W4GL("HOV") 
 ;
SCANER ; 
 I $$SCANER^W4PRM D
 .N MYDVN S MYDVN=$$^W4MYDVN
 .I $G(@$$^W4PRM@("SCANER",MYDVN))=0 D PUT^%W1PRM("SCANER",0) Q
 .I +$G(@$$^W4PRM@("SCANER",MYDVN))'=.5 D PUT^%W1PRM("SCANER",1) Q
 Q
 ;
 ;
INPUTMAZMIN ; 
 ;;S ^AA("NOSGPRM")=$$NOSG^W4PRM
 ;;S ^AA("NOSG")=$$NOSG
 ;
 I +$$NOSG^W4PRM=0,$$NOSG D NOSGMSG Q
 ;
 D PUT^%W1PRM("W6","TFR")
 N VL S VL=$G(%ARG("VL"))
 N %ARG
 S %ARG("VL")=VL
 S TXT="~~<MAZMINNAME"
 S %ARG("FSZ")=21
 S %ARG("SZ")=21
 S %ARG("HGTR")=60
 S %ARG("NODIGIT")=1
 I '$$W6SCR S %ARG("NOBACK")=1
 S %ARG("CELLSPC")=7
 S %ARG("NOCAPS")=1
 ;
 W "POS "_$$^W4MYDVN,!
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""height:100%"">",!
 I '$$W6ENG^W4PRM F I=1:1:6 W "<br>"
 I $$W6ENG^W4PRM,'$$W6SCR D
 .W "<br>",!
 .D
 ..I $$ENG!($$^%W1LNG="E") D ^W4BTN("HEBREW","English('0')","red","",16,7) Q
 ..D ^W4BTN("!English","English('1')","red","",16,7) Q
 .W "<br><br><br>",!
 .
 ;
 D ^W4ABC(TXT)
 W "</div>",!
 Q
 ;
W6NEWORD(MAZMIN) ;
 S NMB=+$$W6NMB^W4PRM 
 S MLZR=$$W6MKBL^W4PRM 
 S SOAD=+$$W6SOAD^W4PRM 
 D PUT^%W1PRM("NMB",NMB) 
 D PUT^%W1PRM("MLZR",MLZR) 
 D PUT^W3HZMST(JB,"MKBL",MLZR)
 D PUT^W3HZMST(JB,"NMB",NMB)
 D PUT^W3HZMST(JB,"SOAD",SOAD)
 S @$$^W4TMPORD@("MZMNM")=$$INVH^%L1FRM($$CNWEB^%L1FRM(MAZMIN))
 D NEWORD^W4MENUHD
 Q 1
 ;
DECROV(SISMA) 
 N BG,OV S OV=SISMA 
 I $$PSWDRG^W4PRM D 
 .S BG=$$BGPSW^W4PRM 
 .S OV=$$DECR($E(SISMA,BG+1,BG+5)) 
 Q OV 
 ; 
DECR(OV) ; 
 Q $$DECR^W4SSM(OV) 
 ;
SETISHUR() ; 
 N LASTDZ S LASTDZ=$O(@$$^W4GL("Z")@(99999),-1)
 I LASTDZ,$D(@$$^W4GL("W4ERRTRN")@(LASTDZ)) S ^(LASTDZ,"ISHUR")=$H Q 1
 Q 0
 ;
ENG() ; 
 I $G(%ARG("ENG")) Q 1
 I $$GETP^%W1PRM("LNG")="E" Q 1
 Q 0 
 ;
W6OPNSCR ; 
 N PIC S PIC="./"_$$W6PICSCR
 W "<img src="""_PIC_""" width=""100%"" height=""100%"">",!
 W "<button style=""position:absolute;padding:14px;top:10%;left:70%;font-size:"_$$^W3FSZ(28)_""" onClick=""ToKiosk('1')"" >"
  W "English"
 W "</button>",!
 ;
 W "<button style=""position:absolute;padding:14px;top:10%;left:15%;font-size:"_$$^W3FSZ(28)_""" onClick=""ToKiosk('0')"">"
  W $$^%W1DICT("HEBREW")
 W "</button>",!
 Q
 ;
 ;
W6SCR() ; 
 Q $$EXIST^%L1ZOS($$WEBL^W3MAIN_$$W6PICSCR)
 Q $G(@$$^W4PRM@("W6OPNSCR")) 
 ;
W6PICSCR() ;
 Q "1/itp/w6opnscr.png"
 ;
NOSGMSG ;
 N I
 F I=1:1:5 W "<br>",! 
 W "<div style=""text-align:center;font-size:"_$$^W3FSZ(16)_""" >",!
 F I=1:1:3 W "<br>",! 
 W $$^%W1DICT("CLOSEDAY",$ZD($$^W4DZ,"DD.MM.YY"))
 F I=1:1:3 W "<br>",! 
 D ^W4BTN("TRYAGAIN","TryAgain()","","","",7)
 W "</div>",!
 Q
 ;
NOSGSL() ;
 N GLAU S GLAU=$$GLAU^W4AUTOUT
 N DT S DT=$$^W4DZ
 N MSG  S MSG=""
 N N S N="" F  S N=$O(@GLAU@(DT,N)) Q:N=""  I $$SL^W4LEVPR(N) D
 . I $$ITRASL^W4CLKVW(N)<1 Q
 .N NMSL S NMSL=$$^W4NAME(N)
 .S MSG=MSG_$$TV^%W1DICT($$^%W1LNG,"TAKEMANYFROMCOURIER",NMSL)_$C(10)
 Q MSG
 ;
 ; 
MSGERTR ;
 W "<div align=""center"" width=""100%"" >",!
 N I F I=1:1:8 W "<br>",!
 W "<div align=""center"" dir="""_$$^%W1DIR_""" ",!
  W " style=""background-color:yellow;color:red;font-size:"_$$^W3FSZ(18)
  W ";border:2px black solid" 
  W ";"_$$RAD^W3CSM(8)
  W ";width:"_$$^W4KF(500)_";height:"_$$^W4KF(350)_""" " 
 W ">",!  
  W "<p>&nbsp;</p>",!
  W $$^%W1DICT("CREDCARDSTRANSMISSIONFAILED"),!
  W "<p>&nbsp;</p>",! 
  D ^W4BTN("DOTRNCA","DoTrnCA()","darkblue","",18,5,"180")
  W "<p></p>",!
  D ^W4BTN("CONTINUEWORK","ContinueWork()","darkblue","",18,5,"180")
  W "</select>",!
 W "<p>&nbsp;</p>",!
 W "</div>",!
 W "</div>",! 
 Q
 ;
CLRPSL ; 
 K BADSL
 D ^W4CLRSL
 ;
 I $D(BADSL)>9,'$D(@$$^W4GL("W4BADSL")@(P1DZ)) D 
 .W "<div dir="""_$$^%W1DIR_" align=""center"">",!
 .W "<p style=""font-size:"_$$^W3FSZ(14)_";color:brown"">",!
 .  W $$^%W1DICT("DOUBLECOURIERLIST")
 .W "</p>",! 
 .W "<p></p>",!
 .W "<table>",!
 .W "<tr>",! 
 . W "<th>"_$$^%W1DICT("COURIERNUMBER")_"</th>"
 . W "<th>"_$$^%W1DICT("COURIERNAME")_"</th>"
 .W "</tr>",! 
 .
 .S N="" F  S N=$O(BADSL(N)) Q:N=""  D
 ..W "<tr>" 
 .. W "<td>"_N_"</td>"
 .. N SL1 S SL1=$G(@GL@(N))
 .. W "<td>"_$$H2U^%L1FRM(SL1)_"</td>"
 ..W "</tr>",!
 .
 .W "</table>",!
 .W "</div>",!
 .W "<p></p>",!
 .D ^W4BTN("CONTINUEWORK","self.location.reload()","darkblue","",18,5,"180")
 .M @$$^W4GL("W4BADSL")@(P1DZ)=BADSL 
 Q
 
 
 
 
 
 

