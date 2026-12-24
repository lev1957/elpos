W4HZTSF(STPAR) ; [ 24.06.26 08:59 ] [ 13.04.26 09:46 ] [ 19.03.26 15:36 ] 
 N (JB,%REM,NMB,STPAR,FOCUS,%ARG)
 ;; STPAR - OR 0~PRT~....
 ;;         OR SET;PRT;CM;MH --> W4HZAIN
 ;----------------------------------------------------------------------
 I $G(%ARG("SHOW"))=0 Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(NMB) S NMB=$$GETP^%W1PRM("NMB")
 ;
 ;;S ^AA("W4HZTSF","STPAR")=STPAR
 ;
 N UR S UR=$$UR^W4MENU
 ;
 I $$^W4AIN,UR=4,$E(STPAR)'="A" D  ; --- 30/08/22
 .S UR=5
 .D SETUR^W4MENU(UR)
 ;
 D TMPTFUR(UR)
 ;
 I 'UR D RESTUR^W4SCASK
 D PUT^%W3DEB("W4HZTSF","UR0=UR&STPAR=STPAR")
 ;
 D TMPS^W4MENU
 I '$$^W4AIN!(UR'=3) D
 .D PUT^%W1PRM("URMENU",UR)
 ;
 I $$AIP D
 .D COLXY
 .D PUT^%W1PRM("TXT2",$G(STPAR))
 .
 ;
 I STPAR="STPAR0" S STPAR=$$^W4RSTPAR
 I STPAR="STPAR" S STPAR=$$GETP^%W1PRM("STPAR")
 I STPAR="STPAR4" S STPAR=$$GETP^%W1PRM("STPAR4")
 I STPAR="STPAR40" S STPAR=$$GETP^%W1PRM("STPAR40")
 ;
 D PUT^%W3DEB("W4HZTSF-1","STPAR=STPAR & UR=UR")
 ;
 S STPAR=$$CNWEB^%L1FRM(STPAR)
 S SHEDIT=0
 S SHID=$$SHID
 I SHID'="" S SHEDIT=$$FINDSH^W4HZORD(SHID)
 D GORD
 ;
 D PUT^%W3DEB("W4HZTSF-2","SHEDIT=SHEDIT")
 ;
 ;
 I $E(STPAR)="A",UR<5 D ^W4HZAIN(STPAR) Q  ; --- SHOW AIP FOR AI !!!!!!!!!!!!!!
 ;
 N PRA,EQA,CDA S PRA=0,EQA=0,CDA=""
 Q:'$G(JB)
 I $L($G(NMB))<4 S NMB=$$NMB^W3HZMST(JB)
 ;
 D KILL^%W3DEB("W4HZTSF")
 D PUT^%W3DEB("W4HZTSF-3","JB=JB & STPAR0=STPAR &NMB=NMB & ARG=[%ARG")
 Q:$G(STPAR)=""
 N I,N2,MH
 N W3HZTSF S W3HZTSF="" D INIT^W3HZTFR
 ;
 N PRT S PRT=$$CD(STPAR)
 D PUT^%W3DEB("W4HZTSF-4","PRT=PRT")
 Q:PRT=""
 ;
 S KOT(3)=$$SHEM^W4P(PRT)_"~"_PRT
 ;
 I '$G(%ARG("BACK")),$G(UR)'="",$$FIRST!($D(@$$^W3TMPTF@($$^%W1JB,UR))<10) D
 .D CRTMP(PRT,$$^W3TMPTF,UR)
 ;
 I $$AIG D
 .D CRTMPIND(STPAR)
 .
 .I $D(@$$^W4MAIN("TMPORDIT"))>9,'$D(@$$^W4TMPORD@("OLD")) D
 ..M @$$^W4TMPORD@("OLD")=@$$^W4MAIN("TMPORDIT")
 .;
 .I $D(@$$^W4MAIN("TMPORDIT"))<10,$D(@$$^W4TMPORD@("OLD"))>9 D
 ..M @$$^W4MAIN("TMPORDIT")=@$$^W4TMPORD@("OLD")
 ..K @$$^W4MAIN("TMPORDIT")@("OLD")
 ;
 D TMPTFUR(UR)
 ;
 I '$G(%ARG("BACK")),$G(SHEDIT),$G(@TMPTFUR)'="QN" D SETQN(SHEDIT,UR) ; ^TMPORD --> QN --> ^TMPTF
 I '$G(%ARG("BACK")),'$G(SHEDIT),$G(@TMPTFUR)'="QN",UR=3,'$$^W4EZAT(PRT) D SETFIRST(PRT) ; ^TMPORD --> QN --> ^TMPTF
 ;
 D VIEW(UR,STPAR)
 ;
 I $$FIRST,$$GETP^%W1PRM("SHID0")="",$$^W4EZAT(PRT),UR<5 D  ; -- KAMA AI LEHAZMIN
 .I $$GETP^%W1PRM("QNAT") Q
 .D PUT^%W1PRM("NOFUNC",1)
 .W "<script>",!
 .W " QnEzat('"_PRT_"')",!
 .W "</script>",!
 .S %ARG("FIRST")=0
 ;
 Q
 ;
 ;
COLXY ;
 D COLXY^W4HZAIN
 Q
 ;
CRTMPIND(STPAR) ;
 D PUT^%W1PRM("TXT1",$G(STPAR))
 D NEWSET(STPAR)
 D ^W4INDSET($$CD^W3HZMST($$^W4RSTPAR))
 Q
 ;
CRTMP(PRT,GL,UR) ;
 ;;S ^AA("W4HZTSF-CRTMP","UR")=UR
 ;;S ^AA("W4HZTSF-CRTMP","GL")=GL
 ;;S ^AA("W4HZTSF-CRTMP","PRT")=PRT
 ;
 N I,K,MH,N2,KOT,OK S I=0,K=0,OK=""
 I $G(PRT)="" Q
 ;
 N PRMHNMB D PRMHNMB
 ;
 K @GL@($$^%W1JB,UR)
 S @GL@($$^%W1JB,UR)=PRT
 ;
 N DLT S DLT=30
 ;
 I $$OLDMVC11^W4PRM,$D(@$$^W4GL("W4MVC11")),'$$^W4AIN D  Q:$L(OK)&(OK'["!")
 .S OK=$$BELONG11^W4TSF(PRT) Q:OK=""  Q:OK["!"
 .D CRTMP11(PRT,OK)
 ;
 I $D(@$$^W4GL("P1EZT")@(PRT))>9 D  Q
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZT")@(PRT,N2)) Q:N2=""  I N2?1"A"1N.E D
 ..I '$$D^W3SETA(N2) Q
 ..S I=+$G(@$$^W4GL("P1EZT")@(PRT,N2))
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_$$HBR^%L1FRM($$NM^W3SETA(N2),DLT)_"~"
 ;
 I $D(@$$^W4GL("P1EZA")@(PRT))>9 D  Q
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZA")@(PRT,N2)) Q:N2=""  I N2?1"A"1N.E D
 ..I '$$D^W3SETA(N2) Q
 ..S I=+$G(@$$^W4GL("P1EZA")@(PRT,N2))
 ..S @GL@($$^%W1JB,UR,I)=N2_"~"_$$HBR^%L1FRM($$NM^W3SETA(N2),DLT)_"~"
 ;
 K @$$^W4MAIN("VRM")
 ;
 I $D(@$$^W4GL("P1EZI")@(PRT))>9 D  Q
 .S I=I+1
 .S @GL@($$^%W1JB,UR,I)="A~"_$$TV^%W1DICT($$^%W1LNG,"ADDITIONS")
 .;
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZI")@(PRT,N2)) Q:N2=""  D
 ..Q:$$NOHZG(N2) ;
 ..S K=+$G(@$$^W4GL("P1EZI")@(PRT,N2)) Q:'K
 ..S @$$^W4MAIN("VRM")@(K)=N2
 .
 .S K="" F  S K=$O(@$$^W4MAIN("VRM")@(K)) Q:K=""  D
 ..S N2=$G(^(K))
 ..S MH=+$$MH($G(NMB),N2,PRT)
 ..S I=I+1,@GL@($$^%W1JB,UR,I)=N2_"~"_$$HBR^%L1FRM($$SHEM^W4P(N2),DLT)_"~"_$J(MH,2,2)
 .K @$$^W4MAIN("VRM")
 ;
 I $$P1EZKI(PRT) D  Q
 .N SUGP S SUGP=+$$SUG^W4P(PRT)
 .S I=I+1
 .S @GL@($$^%W1JB,UR,I)="A~"_$$TV^%W1DICT($$^%W1LNG,"ADDITIONS")
 .
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZKI")@(SUGP,N2)) Q:N2=""  D
 ..Q:$$NOHZG(N2)
 ..S K=$G(@$$^W4GL("P1EZKI")@(SUGP,N2))
 ..S @$$^W4MAIN("VRM")@(K)=N2
 .
 .S K="" F  S K=$O(@$$^W4MAIN("VRM")@(K)) Q:K=""  D
 ..S N2=$G(^(K))
 ..S MH=+$$MH(+$G(NMB),N2,"G"_SUGP)
 ..S I=I+1,@GL@($$^%W1JB,UR,I)=N2_"~"_$$HBR^%L1FRM($$SHEM^W4P(N2),DLT)_"~"_$J(MH,2,2)
 ;
 Q
 ;
 ;
CRTMP11(PAR,BELONG) ;
 K @$$^W4MAIN("VRM")
 N PRMHNMB D PRMHNMB
 N MHPAR S MHPAR=$$MH^W4P(PAR)
 ;
 I $E(BELONG)="S" D  Q
 .N SET S SET=$E(BELONG,2,20) Q:SET=""
 .N CD,MH,IND,N
 .
 .S CD="" F  S CD=$O(@$$^W4GL("P1SETM")@(SET,CD))  Q:CD=""  D
 ..S MH=$$MH^W4P(CD)
 ..I MH>MHPAR Q
 ..S IND=$J(MH,7,2)_$J(CD,8)
 ..S @$$^W4MAIN("VRM")@(IND)=CD_"\"_MH
 .
 .D CRTMP111
 ;
 I $E(BELONG)="G" D  Q
 .N I,CD,MH,IND
 .S I="" F  S I=$O(@$$^W3TMPTF@($$^%W1JB,2,I)) Q:I=""  I I D
 ..S TXT=$G(^(I))
 ..S CD=$P(TXT,"~") Q:'CD  ;;Q:CD=PAR
 ..S MH=$P(TXT,"~",3)
 ..I MH>MHPAR Q
 ..S IND=$J(MH,7,2)_$J(CD,8)
 ..S @$$^W4MAIN("VRM")@(IND)=CD_"\"_MH
 .
 .D CRTMP111
 Q
 ;
 ;
CRTMP111 ;
 N I,K,CD,MH
 N DLT S DLT=20
 S I=0
 S K="" F  S K=$O(@$$^W4MAIN("VRM")@(K),-1) Q:K=""  D
 .S CD=$P($G(^(K)),"\")
 .S MH=$P($G(^(K)),"\",2)
 .S I=I+1,@GL@($$^%W1JB,3,I)=CD_"~"_$$HBR^%L1FRM($$SHEM^W4P(CD),DLT)_"~0.00 ["_$J(MH,2,2)_"]"
 ;
 S @GL@($$^%W1JB,3)="1+1"
 K @$$^W4MAIN("VRM")
 Q
 ;
 ;
GORD ;
 S GORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
 ;
 ;
SETQN(SHED,UR) ; -- SHED -- NOM STROKI NACH SETA
 D PUT^%W3DEB("W4HZTSF-SETQN","SHED=SHED")
 N GORD,A,MQN,MCMNT
 D TMPTFUR(UR)
 D GORD
 ;
 S LVO=""
 ;
 N SH F SH=SHED+1:1 Q:'$D(@GORD@(SH))  S A=$G(^(SH)) Q:$P(A,"~")=0  Q:$$CDA($$CD(A))  D
 .S CD=$$CD(A)
 .S QN=$$QN(A)
 .I QN["*" S QN=$P(QN,"*",2)
 .I CD["-C",'QN S QN=1
 .I CD["-C",LVO=1 S MCMNT($P(CD,"-C"))=CD_"~"_$$NM(A)
 .S CMNT=$$GETP^%W1PRM("CMNT")
 .I CD["-C",LVO=0,CMNT="",'$$EZAT^W3HZMST(JB,SH) D PUT^%W1PRM("CMNT",$$NM(A))
 .S MQN(CD)=QN-$G(@GORD@("MRG",SH))
 .I MQN(CD) S MQN(CD)=$$QNP(QN)
 .S LVO=$P(A,"~")
 ;
 D PUT^%W3DEB("W4HZTSF-SETQN-1","MQN=[MQN")
 ;
 ;;M ^AA("SETQN","MQN")=MQN
 ;
 N I,CDT
 S I="" F  S I=$O(@TMPTFUR@(I)) Q:I=""  I I D
 .S CDT=$$CDI(I,UR)
 .I $D(MQN(CDT)) S @TMPTFUR@(I,"QN")=MQN(CDT) D
 ..I $D(MCMNT(CDT)) S @TMPTFUR@(I,"CMNT")=MCMNT(CDT)
 ;
 S @TMPTFUR="QN"
 K MQN,MCMNT
 Q
 ;
 ;
SETFIRST(PRT)
 I $G(PRT)="" Q
 N A,MQN,CD,QN,TMPTFUR,UR
 S UR=3
 D TMPTFUR(UR)
 N MQN,N
 N NM S NM=$$SHEM^W4P(PRT)
 N PRPZ S PRPZ=0
 N N S N="" F  S N=$O(@$$^W4GL("QNDEF")@(PRT,N)) Q:N=""  D
 .I $G(^(N)) D
 ..S MQN(N)=^(N)
 ;
 N I,CDT S I="" F  S I=$O(@TMPTFUR@(I)) Q:'I  I I D
 .S CDT=$$CDI(I,UR)
 .I $D(MQN(CDT)) S @TMPTFUR@(I,"QN")=MQN(CDT)
 Q
 ;
 ;
QNP(QN) ;
 Q $$QNP^W4PIZZA(QN)
 ;
NOHZG(N2) ;
 I '$D(@$$^W4GL("PAR")@(N2)) Q 1
 I $$NOPAR^W4PRTVW(N2) Q 1
 Q 0
 ;
 ;
PRMHNMB ;
 S PRMHNMB=$$GETP^%W1PRM("NMB")
 Q
 ;
PROCMH(MH) ;
 I $G(PRMHNMB),$$AH^W4L(PRMHNMB),$$^W4MSD(PRMHNMB),$$^W4PRMAHP(PRMHNMB) D
 .S MH=$J(MH*(100-$$AH^W4L(PRMHNMB))*.01,2,2)
 Q MH
 ;
MHT(PRT,SUB)
 I $G(PRT)="" Q ""
 I $G(SUB)="" Q ""
 N MH
 N PRMHNMB D PRMHNMB
 I PRT?1"G"1N.E D  Q $$PROCMH(MH)
 .S MH=$G(@$$^W4GL("MHTG")@($E(PRT,2,20),SUB))
 ;
 S MH=$G(@$$^W4GL("MHT")@(PRT,SUB))
 I MH'="" Q $$PROCMH(MH)
 N GR S GR=$$SUG^W4P(PRT)
 I GR S MH=$$PROCMH($G(@$$^W4GL("MHTG")@(GR,SUB)))
 Q MH
 ;
 ;
LI(STAM) D TMPTFUR(UR)
 Q $O(@TMPTFUR@(99999),-1)
 ;
SHID(STAM) ;
 N A
 S A=$$GETP^%W1PRM("SHID")
 I A'["LV" Q ""
 Q A
 ;
HASCMNT(I,UR) ;
 D TMPTFUR(UR)
 I $D(@TMPTFUR@(I,"CMNT")) Q 1
 Q 0
 ;
COMMENT(I,UR) ;
 D TMPTFUR(UR)
 Q $P($G(@TMPTFUR@(I,"CMNT")),"~",2)
 ;
 ;
VIEW(UR,STPAR) ;
 D TMPTFUR(UR)
 K MTOT,MQ,NEWGR
 N PRT S PRT=$$CD(STPAR)
 N QNPRT S QNPRT=$$QN($$GETP^%W1PRM("STPAR0"))
 ;
 D TMPS^W4MENU
 ;
 I '$$^W4AIN!(UR'=3),$$FIRST D
 .D TMPSNEW^W4MENUBT
 ;
 I '$$^W4AIN&(UR=3),$$^W4PIZZA(PRT) D  Q
 .S %ARG("CSR")=1
 .D ^W3HZTSF(STPAR)
 ;
 I $$^W4AIN,UR=5,$$^W4PIZZA(PRT) D  Q
 .S %ARG("CSR")=1
 .D ^W3HZTSF(STPAR)
 ;
 N KOT,TXT
 N COMMENT S COMMENT=$P($$CMNT(PRT),"~",3)
 ;
 S KOT=$$H2U^%L1FRM($$SHEM^W4P(PRT))
 ;
 I $$^W4SMALL,QNPRT D
 .S KOT=KOT_$$NBSP^%L1FRM(3)_"<span style=""color:green"">"_QNPRT_"</span>"
 ;
 I $L(COMMENT) D
 .S KOT=KOT_" <span style=""font-size:"_$$^W3FSZ(10)_""">"
 .S KOT=KOT_$$H2U^%L1FRM(COMMENT)_"</span>"
 .I $L($$SHID) S KOT=KOT_"<CP-"_$$SHID
 ;
 N PRCMT,BGA S BGA=0,PRCMT=0 S SELPAR=0
 ;
 D COLXY
 ;
 N K,L,I0 S K=1,L=0
 S I0=$$LASTUR(UR)
 I I0<1 S I0=1
 ;
 N I,CD S I=I0-.5 S:I<0 I=""
 F  S I=$O(@TMPTFUR@(I)) Q:I=""  D  Q:K>COLY
 .N VALUE,TXT,HRF S TXT=$G(@TMPTFUR@(I)) S HRF=0
 .S CD=$P(TXT,"~")
 .I '$P(TXT,"~"),'$$P1EZAT(PRT) Q
 .I $P(TXT,"~"),$$P1EZAT(PRT) Q
 .I $G(%ARG("AIG")),CD Q
 .I $G(%ARG("AIP")),'CD Q
 .N TXT1 S TXT1=$$^W4CLWTXT(TXT)
 .S TXT1="1~"_TXT1
 .S L=L+1 I L>COLX S L=1,K=K+1 Q:K>COLY
 .N MAX S MAX=$$MAXADD(PRT)
 .D SHOWADD(TXT,PRT,I,MAX,UR)
 ;
 S I0=$S(I="":"END",1:I)
 I UR'="" S @TMPS@(UR,"LAST")=I0
 ;
 S %ARG("GRAD")="#EFEFEF<>#FFFFFF"
 S KOT("NOTIME")=""
 I '$$OPNWND D ^W4SHEET(.KOT,"","")
 I $$OPNWND D ^W4SHEET(.KOT,"","",0,80)
 Q
 ;
 ;
OPNWND(STAM) I $G(%ARG("OPNWND")) Q 1
 I $$^W4OPNWND Q 1
 Q 0
 ;
TMPTFUR(UR) S TMPTFUR="^[$$^W3MAIN]TMPTF($$^%W1JB,"_+UR_")"
 Q
 ;
 ;
SHOWADD(TXT,PRT,I,MAX,UR) ;
 N FSZ S FSZ=12 I $$1700^W4WDSCR S FSZ=FSZ+2
 D PUT^%W3DEB("W4HZTSF-SHOWADD","TXT=TXT & PRT=PRT & I=I & MAX=MAX")
 N NM,MH,CD,QN,ST
 S CD=$P(TXT,"~",1)
 S NM=$P(TXT,"~",2)
 ;
 S MH=$P(TXT,"~",3)
 I MH'["[" S MH=$J(MH,2,2)
 I MH["[" D
 .S MH=$J(MH,2,2)_"<span style=""color:brown;font-size:"_$$^W3FSZ(FSZ-3)_"""><br>["_$P($P(MH,"[",2),"]")_"]</span>"
 ;
 S QN=$$QNDEF(CD,PRT,I,UR)
 ;;W "CD="_CD_"  PRT="_PRT_"  I="_I_"  UR="_UR_" QN="_QN_" ",! ; ***
 I QN["*" S QN=$P(QN,"*",2)
 ; --------- NAME
 S ST="<table dir="""_$$^%W1DIR_""" width=""100%"" height=""100%"" border=""0"">"
 S ST=ST_"<tr>"
 ;
 I $$CDA(CD)&($$UR^W4MENU<5) D  ; ---- P1EZA & P1EZT - SUBGROUPS
 .S ST=ST_"<td id=""tdid"_CD_""""
 .S ST=ST_" "_$$^W4TOUCH_"=""ClickTree('"_CD_";"_PRT_";"_$$CM0(STPAR)_";"_$$MHPAR(STPAR)_"')"""
 .N COLOR S COLOR=$$BGCOLOR^W4CSS
 .I $$FGADDCOLOR(CD) S COLOR=$$FGIT^W4P(CD)
 .S ST=ST_" style=""color:"_COLOR_";font-weight:bold"
 .S ST=ST_" ;font-size:"_$$^W3FSZ(FSZ)
 .I $$CHOICESET(CD,SHEDIT),'$$ADDCOLOR S ST=ST_";background-color:#eaeaea"
 .I $$BGADDCOLOR(CD) S ST=ST_";background-color:"_$$BGIT^W4P(CD)
 .D
 ..N STSET S STSET=$P($$CURGRAI^W4HZAIN,";")
 ..I CD=STSET S ST=ST_";border:solid 2px red"
 .S ST=ST_";cursor:pointer"
 .
 .S ST=ST_""" >"_$$H2U^%L1FRM(NM)_"</td>"
 ;
 I '$$CDA(CD) D  ; ---- NORMAL ADDITIONS
 .S ST=ST_"<td id=""tdid"_CD_""""
 .S ST=ST_" "_$$^W4TOUCH_"=""ClickAdd('"_CD_"','+','"_$G(MAX)_"')"""
 .N COLOR S COLOR="black"
 .I $$FGADDCOLOR(CD) S COLOR=$$FGIT^W4P(CD)
 .S ST=ST_" style=""color:"_COLOR_";font-weight:bold;cursor:pointer"
 .S ST=ST_" ;font-size:"_$$^W3FSZ(FSZ)
 .I $$BGADDCOLOR(CD) S ST=ST_";background-color:"_$$BGIT^W4P(CD)
 .I $G(SHEDIT),QN,'$$ADDCOLOR S ST=ST_";background-color:#eaeaea"
 .S ST=ST_""" >"_$$H2U^%L1FRM(NM)
 .
 .I $$HASCMNT(I,UR) D
 ..S ST=ST_"<br /><span style=""color:red;font-size:"_$$^W3FSZ(FSZ-3)_";font-weight:normal"">"_$$H2U^%L1FRM($$COMMENT(I,UR))_"</span>"
 .S ST=ST_"</td>"
 .
 .S ST=ST_"<td width=""22%"" style=""color:black;font-weight:bold;background-color:#eaeaea;cursor:pointer"" align=""center"""
 .S ST=ST_" "_$$^W4TOUCH_"=""ClickAdd('"_CD_"','-')"""
 .S ST=ST_"><input type=""text"" size="""_$S($$^W4TABLET=2:1,1:2)_""" style=""font-size:"_$$^W3FSZ(FSZ)_""" maxlength=""3"" readonly=""readonly"" id=""qnid"_CD_""" value="""_QN_""" />"
 .S ST=ST_"<br /><span style=""font-size:"_$$^W3FSZ(22)_";color:red;text-align:center"">--</span></td>"
 .
 .D
 ..S ST=ST_"<td id=""mhid"_CD_""" width=""25%"" "
 ..S ST=ST_" style=""color:green;font-size:"_$$^W3FSZ(FSZ)_";font-weight:bold;"
 ..S ST=ST_" background-color:"_$S(MH:"lightgreen",1:"white")_";text-align:center"" "
 ..I $$SHOWCMNT(CD) S ST=ST_" "_$$^W4TOUCH_"=""ShowCmn("_JB_",'1~"_$P(TXT,"~")_"','"_$$SHID_"')"""
 ..S ST=ST_">"_MH
 ..I '$$SHOWCMNT(CD) S ST=ST_"</td>" Q
 ..S ST=ST_"<br/><span id=""cmnt"_CD_""" "
 ..S ST=ST_"style=""color:red"
 ..S ST=ST_$S('$$HIDECMNT(CD,QN):";visibility:visible;cursor:pointer",1:";visibility:hidden;cursor:default")_""">"
 ..S ST=ST_$$^%W1DICT("COMMENT")_"</span></td>"
 ;
 S ST=ST_"</tr></table>"
 ;
 K MTXT(K,L,"BG") ;
 N ITRAT S ITRAT=$$^W4ITEND(CD)
 S MTXT(K,L)=ST
 S MTXT(K,L,"I")=CD
 N BGC S BGC="white"
 N BG,FG S BG=$$BGIT^W4P(CD),FG=$$FGIT^W4P(CD)
 ;;I BG'="" S BGC=BG
 ;;I FG'="" S MTXT(K,L,"FG")=FG
 I $$AIG S BGC="#FFD51E<>#FFFFFF"
 S MTXT(K,L,"BG")=BGC
 I ITRAT'="NO",'ITRAT S MTXT(K,L,"BG")="pink"
 Q
 ;
 ;
CHOICESET(CD,SHED) ;
 N GORD,A D GORD
 S SHED=$G(SHED)
 I $$GET^%W1PRM("NEWPRT")'=0&'SHED Q 0
 N OK S OK=0
 I SHED D
 .N I1 F I1=SHED:1 Q:'$D(@GORD@(I1))  S A=$G(@GORD@(I1)) Q:$P(A,"~")=0&(I1>SHED)  D
 ..I $$CD(A)=CD S OK=1 Q
 I 'SHED D
 .N LI S LI=$O(@GORD@(9999),-1)
 .F I1=LI:-1:1 S A=$G(@GORD@(I1)) Q:$P(A,"~")=0  I $$CD(A)=CD S OK=1 Q
 Q OK
 ;
QNDEF(CD,PRT,I,UR) ;
 D TMPTFUR(UR)
 Q $G(@TMPTFUR@(I,"QN"))
 ;;I $G(SHEDIT)!$G(%ARG("BACK")) Q $G(@TMPTFUR@(I,"QN"))
 Q ""
 ;
MH(NMB,COD,MAIN) ;
 N PRTSF S PRTSF=""
 N PRMHNMB,ZMANK,LKHN,MH,CD0,PRMHNMB
 S ZMANK=$$DATCB^W3HZMST(JB)
 I 'ZMANK S ZMANK=$ZD($H,"DD.MM.YY  24:60")
 I ZMANK="" K ZMANK
 S LKHN=$$LKHN^W3HZMST(JB)
 S PRMHNMB=NMB S MH=$$MH^W4P(COD)
 ;
 I '$$^W4AIN,$G(COD) D
 .S CD0=$G(MAIN) Q:CD0=""
 .I $E(CD0)'="G" D  Q
 ..I $$MHT(CD0,COD)'="" S MH=$J($$MHT(CD0,COD),2,2)
 .N SUGP S SUGP=$E(MAIN,2,20) Q:SUGP=""
 .I $G(@$$^W4GL("MHTG")@(SUGP,COD))'="" S MH=$$PROCMH($G(^(COD)))
 ;
 I MH'["%" S MH=$J(MH,2,2)
 ;
 I $$^W4AIN D
 .N CD0 S CD0=$$CD^W3HZMST($$^W4RSTPAR) Q:CD0=""
 .
 .I $$UR^W4MENU>4,$G(COD) D  Q
 ..I $G(@$$^W4PRM@("AINOTSF"))!$G(@$$^W4PRM@("AINOTSFMH")) S MH=0 Q
 ..I $$MHT(CD0,MAIN)[";NO" S MH=0 Q
 ..N MHT S MHT=$$MHT(MAIN,COD)
 ..I MHT=""!(MAIN="") S MH=$$MH^W4P(COD) Q
 ..S MH=$J(MHT,2,2)
 .
 .S MH=$J($$MHT(CD0,COD),2,2)
 ;
 Q MH
 ;
 ;
MHVIEW(TXT) ;
 N MH S MH=$$MH^W3TMPTF(TXT)
 I 'MH,$$NOMHTSF^W3PRM S MH=""
 Q MH
 ;
ORDERED(I1)
 I $G(@$$^W3TMPTF@($$^%W1JB,UR,I1,"QN")) Q 1
 Q 0
 ;
P1EZKI(COD) ;
 Q $$^W4EZKI(COD)
 ;
P1EZAT(COD) ;
 I $D(@$$^W4GL("P1EZA")@(COD))>9 Q 1
 I $D(@$$^W4GL("P1EZT")@(COD))>9 Q 1
 Q 0
 ;
 ;
SETVL(PRM) ;
 N UR S UR=$$UR^W4MENU
 N CD,VL,I
 D TMPTFUR(UR)
 S CD=$P(PRM,";")
 S I=$$GETI(CD,UR) I 'I Q 0
 S VL=$P(PRM,";",2)
 S @TMPTFUR@(I,"QN")=VL
 N N,SQN S SQN=0
 S N="" F  S N=$O(@TMPTFUR@(N)) Q:N=""  I $D(@TMPTFUR@(N,"QN")) D
 .S SQN=SQN+@TMPTFUR@(N,"QN")
 Q SQN
 ;
GETI(CD,UR) ;
 D TMPTFUR(UR)
 S I="" F  S I=$O(@TMPTFUR@(I)) Q:I=""  I I,$P(^(I),"~")=CD Q
 I I="" Q 0
 I '$D(@TMPTFUR@(I)) Q 0
 Q I
 ;
CDI(I,UR) ;
 D TMPTFUR(UR)
 Q $P($G(@TMPTFUR@(I)),"~")
 ;
CDA(CD) ;
 I $E(CD)="A" Q 1
 Q 0
 ;
GRA(TXT) I $E(TXT)="A" Q 1
 Q 0
CMT(TXT) I $P(TXT,"~")["-C" Q 1
 Q 0
 ;
TMPTFI(I,UR) Q "^[$$^W3MAIN]TMPTF($$^%W1JB,"_UR_","_I_")"
 ;
 ;
SETGR(PRM); --- AFTER SUBMIT (AI OR ADDONS) ;
 ; --- PRM =  SHID ("LV0"+N)
 D PUT^%W3DEB("W4HZTSF-SETGR","PRM=PRM")
 ;
 ;;S ^AA("W4HZTSF","PRM")=PRM
 ;
 N GORD D GORD
 N I,LI S LI=0
 ;
 N STPAR S STPAR=$$GETP^%W1PRM("STPAR")
 S PRT=$$CD^W3HZMST(STPAR)
 ;
 N EDIT S EDIT=0
 N FLRZB S FLRZB=0
 N CMNT0 S CMNT0=""
 ;
 I $$LV^W3HZMST(STPAR)=0,$$CD^W3HZMST(STPAR) D
 .S CMNT0=$$CMNT^W4HZTSF(PRT)
 ;
 I $$EDIT(PRM) D  I LI<1 Q "0:NOTEDITLINE"
 .S LI=$$FINDSH^W3HZORD(PRM) Q:LI=""
 .S CMNT0=$$CMST0^W3HZMST(JB,LI)
 .S STPAR=$G(@GORD@(LI))
 .S EDIT=1
 .I $$NOMOD(LI),$$EZATI(LI),'$$^W4AIN S EDIT=2
 ;
 ;;S ^AA("W4HZTSF","STPAR")=STPAR
 I STPAR'?1"0~"1N.E Q "0:ISNOTITEM"
 ;
 N CDPAR S CDPAR=$$CD(STPAR)
 I CDPAR="" Q "0:NOTITEMCODE"
 ;
 N ITRA S ITRA=$$^W4ITEND(CDPAR)
 ;
 N CM0 S CM0=$$CM0(STPAR)
 S ITM=$$^W4ITM(STPAR)
 I 'CM0 S CM0=1,$P(ITM,"^",5)=1
 I $L($G(CMNT0)) D SETMAIN^W4ITM("ITM","CMNT",$P(CMNT0,"~",3))
 D PUT^%W3DEB("W4HZTSF-SETGR-1","CMNT0=CMNT0 & ITM=ITM")
 ;
 N OK S OK=0
 ;
 N MSG S MSG=""
 ;
 ;;S ^AA("W4HZTSF-SETGR","UR")=$$UR^W4MENU
 I $$UR^W4MENU>3 G SETGRED
 ;
 N QNADD S QNADD=$$QNADD
 N MAX S MAX=$$MAXADD(CDPAR)
 N MAXN S MAXN=$$QNMAXNA^W3SET(MAX) ; -- *CM0 ?
 N EQ S EQ=$$EQA^W3SET(MAX)
 D PUT^%W3DEB("W4HZTSF","MAX=MAX&MAXN=MAXN&EQ=EQ")
 ;
 I MAXN,QNADD<MAXN,EQ=2 Q "0:CHOICEMINIMUM;"_MAXN
 I MAXN,QNADD'=MAXN,EQ=1 Q "0:CHOICEEXACTLY;"_MAXN
 I MAXN,QNADD>MAXN,'EQ Q "0:QNTOOMUCH"
 ;
SETGRED ;
 I EDIT,'$$^W4AIN D  ; ------------- ITEM EDIT -----------
 .N CMOLD S CMOLD=$$QNST^W3HZMST(JB,LI)
 .N ST S ST=$P(STPAR,"~",1,4)_"~"_CM0_"~"_$P(STPAR,"~",6,20)
 .S ITM=$$^W4ITM(ST,LI)
 .S MSG=$$MSG^W4ITEND("SH="_LI,CM0) I MSG'="" Q
 .D SETSH^W4ITEND(LI,CM0)
 .I $P($G(@GORD@(LI+1)),"~",2)["-C" D
 ..D PUT^%W1PRM("CMNT",$P(^(LI+1),"~",3))
 .N GLIST S GLIST=$G(@GORD@(LI,"GLIST"))
 .N MANA S MANA=$G(@GORD@(LI,"MANA"))
 .D DELROW^W3HZORD(PRM) ; -- DEL KOLEL TOSAFOT
 .I EDIT=2 S $P(ST,"~",12)=$P($G(@$$^W4TMPORD@(LI)),"~",12)
 .D ADD^%L1GSEQ(GORD,LI,ST,1) ;-- DOBAV GLAV STROKU
 .I $L(GLIST) S @GORD@(LI,"GLIST")=GLIST
 .I $L(MANA) S @GORD@(LI,"MANA")=MANA
 .
 .N CMNT S CMNT=$$CMNT(CDPAR)
 .I $L(CMNT) D
 ..S LI=LI+1
 ..D ADD^%L1GSEQ(GORD,LI,CMNT,1)
 ..;;S @GORD@(LI)=CMNT
 ;
 I $L(MSG) Q "0:"_MSG
 ;
 N NOCHK S NOCHK=0
 ;
 I EDIT,$$^W4AIN D
 .I '$$NOMOD(LI) D
 ..;;S ^AA("W4HZTSF","LI")=LI
 ..D SET^W4ITEND(LI,-$$QNR^W3HZMST(JB,LI))
 ..D DELROW^W3HZORD(PRM)
 ..
 ..I $L($G(CMNT0)) D PUT^%W1PRM("CMNT",CMNT0) D
 ...I $P($G(@GORD@(LI+1)),"~",2)["-C",$P($G(@GORD@(LI+1)),"~",3)?.P,$L($G(CMNT0)) D
 ....S $P(@GORD@(LI+1),"~",3)=CMNT0
 .
 .I $$UR^W4MENU>4 S NOCHK=1
 .S EDIT=0 ; --> NEWST
 .D PUT^%W1PRM("NEWPRT",1)
 ;
 ;;S ^AA("W4HZTSF-SETGR","NEWPRT")=$$GETP^%W1PRM("NEWPRT")
 I 'EDIT,$$GETP^%W1PRM("NEWPRT")!$$^W4AIN D NEWST(STPAR,CM0,NOCHK) ; -- NEW PRT - FIRST ADD-S
 ;
 I $L(MSG) Q "0:"_MSG
 ;
 D SETGR3($$UR^W4MENU,$G(ITM))
 ;
 I FLRZB D
 .D SBR(STPAR,$G(CM0))
 ;
 D KILLCMNT
 Q 1
 ;
 ;
NEWST(STPAR,CM0,NOCHK) ;
 D GORD
 N CDPAR S CDPAR=$$CD(STPAR)
 D PUT^%W3DEB("W4HZTSF-NEWST","STPAR=STPAR&CM0=CM0&NOCHK=NOCHK&CDPAR=CDPAR&GORD=GORD")
 I CDPAR="" G NEWSTE
 ;
 I $$^W4AIN D
 .D RZB S FLRZB=1; --> ^TMPORD -- ^TMPA
 ;
 S LI=$O(@GORD@(9999),-1)
 D PUT^%W3DEB("W4HZTSF-NEWST","LI=LI")
 ;
 N NEWST S NEWST=STPAR S $P(NEWST,"~",5)=CM0
 ;
 ;;S ^AA("W4HZTSF","NEWST")=NEWST
 ;
 I '$G(NOCHK) S MSG=$$MSG^W4ITEND("CD="_$$CD(STPAR),CM0) I MSG'="" G NEWSTE
 ;
 I $G(LI),$$NOMOD(LI),'$$^W4AIN D PUT^%W1PRM("FIRSTNEW",1)
 I '$G(LI),'$$^W4AIN D PUT^%W1PRM("FIRSTNEW",1)
 ;
 I $P(NEWST,"~")=0,$$^W4AIN D
 .N STPAR0 S STPAR0=$$^W4RSTPAR
 .Q:STPAR0=""
 .;;S ^AA("W4HZTSF","STPAR0")=STPAR0
 .S STPAR0=$TR(STPAR0,"~","^")
 .S $P(NEWST,"~",15)=STPAR0
 ;
 I $P(NEWST,"~") D  ; ADDONS
 .N SH0 S SH0=$$SH0^W3HZMST(JB) Q:'SH0
 .N ITM S ITM=$$^W4ITM($G(@GORD@(SH0)),SH0)
 .N CMNT S CMNT=$P($$CMNT(CDPAR),"~",3)
 .S $P(ITM,"^",7)=CMNT
 .;;S ^AA("W4HZTSF","ITM")=ITM
 .D SET^W4ITM("NEWST",ITM)
 ;
 S @GORD@(LI+1)=NEWST ; --- !!!!
 ;
 N MYDVN S MYDVN=$$^W4MYDVN
 S PORTDISP=$$DISP^W4PLUK(MYDVN)
 I PORTDISP D PCPAR^W4TX2DSP(PORTDISP,NEWST)
 ;
 I $$PRMANA1^W4HZORD,'$$^W4AIN D
 .N DEFMANA
 .S DEFMANA=$$DEFMANA^W4P(CDPAR)
 .I DEFMANA S @GORD@(LI+1,"MANA")=DEFMANA
 ;
 I '$G(FLRZB) D SET^W4ITEND(CDPAR,CM0)
 ;
 I $P(STPAR,"~")=0,'$$^W4AIN D SETHNHSHAA^W3HZMST(LI+1)
 ;
 N CMNT S CMNT=$$CMNT(CDPAR)
 I $L(CMNT) D
 .S LI=LI+2
 .S @GORD@(LI)=CMNT
 ;
NEWSTE D KILLCMNT
 Q
 ;
 ;
KILLCMNT ;
 D KILL^%W1PRM("CMNT")
 D KILL^%W1PRM("CDCMNT")
 Q
 ;
CMNT(CDPAR) ;
 S CMNT=$$SPA^%L1FRM($$GETP^%W1PRM("CMNT"))
 N HRA S HRA=$$SPA^%L1FRM($$HRA^W4P(CDPAR))
 I '$L(CMNT),$L(HRA) S CMNT=HRA
 ;;D KILL^%W1PRM("CMNT")
 I $L(CMNT) Q "1~"_CDPAR_"-C0~"_CMNT
 ;
 N CDCMNT S CDCMNT=$$GETP^%W1PRM("CDCMNT")
 ;;D KILL^%W1PRM("CDCMNT")
 S CDCMNT=$P(CDCMNT,";")
 I '$L(CDCMNT) Q ""
 N CMNT S CMNT=$G(@$$^W4GL("P1CODH")@(CDCMNT))
 Q "1~"_CDPAR_"-C"_CDCMNT_"~"_CMNT
 ;
 ;
CM0(STPAR) ;
 I $$QNR($G(STPAR)) Q $$QNR(STPAR)
 N STP S STP=$$GET^%W1PRM("STPAR")
 Q $P(STP,"~",5)
 ;
MHPAR(STPAR)
 Q $P(STPAR,"~",4)
 ;
THISGR(I) ;
 D GORD
 I $P($G(@GORD@(I)),"~",1)=0 Q 0
 I $$CDA($$CD($G(@GORD@(I)))) Q 0
 Q 1
 ;
EDIT(PRM) ;
 I PRM["LV" Q 1
 Q 0
 ;
 ;
SETGR3(UR,ITM) ; -- CENA ???  AHST ???
 ; -- INP: LI - LAST IND
 ;         CM0 - KOL-VO GL PARITA
 ;------------------------------------
 D PUT^%W3DEB("W4HZTSF-SETGR3","UR=UR&ITM=ITM")
 ;
 N STPAR S STPAR=$$GETP^%W1PRM("STPAR")
 N CDPAR S CDPAR=$P(STPAR,"~",2)
 N NMPAR S NMPAR=$P(STPAR,"~",3)
 N DIV S DIV=$S(NMPAR["()":2,NMPAR["[]":4,1:1)
 ;
 N MXHINAM S MXHINAM=$$ADDSFREE(CDPAR)
 ;
 N I,STT,QN,QN1,K,MSG
 S K=0 S MSG=""
 D TMPTFUR(UR)
 ;
 N PRPRC S I="",K1=0,PRPRC=1
 N SQN S SQN=0
 ;
 ;;S ^AA("W4HZTSF-SETGR3","UR")=UR
 ;;S ^AA("W4HZTSF-SETGR3","TMPTFUR")=TMPTFUR
 ;
 F  S I=$O(@TMPTFUR@(I)) Q:I=""  I I S STT=$G(^(I)) I $G(^(I,"QN"))!($G(^("QN"))["+") D
 .S QN=$G(^("QN"))
 .S CMNTCDTXT=$G(^("CMNT"))
 .;;S ^AA("W4HZTSF-SETGR3",I,"QN")=QN
 .
 .I QN["+",QN'[$$RZD(DIV) D
 ..N J,J1 S J1=0 F J=1:1:DIV I $E(QN,J)="+" S J1=J1+1,K1=K1+1
 ..S PRPRC=1 I '$$WEBORD^W3HZMST(JB),MXHINAM,K1'>(MXHINAM*DIV) S PRPRC=0
 ..S QN=J1_$S(DIV=4:":",1:"|")_$TR(QN_$J("",DIV-$L(QN))," ","-")
 .
 .S QN1=QN
 .
 .I $$^W4MULTY!('$$^W4EZAT(CDPAR)&'$$^W4AIN)!$$^W4AIN D
 ..S QN1=CM0_"*"_QN
 .
 .;;S ^AA("W4HZTSF-SETGR3",I,"QN1")=QN1
 .
 .N LV S LV=1
 .
 .S K=K+1
 .
 .I QN'["+" D
 ..S SQN=SQN+QN
 ..I QN>1,MXHINAM,SQN-QN'>MXHINAM,SQN>MXHINAM D  Q
 ...N MHO S MHO=$P(STT,"~",3)
 ...N MHN S MHN=MHO*(SQN-MXHINAM)/QN
 ...S $P(STT,"~",3)=$J(MHN,4,4)
 ..
 ..I SQN'>MXHINAM S $P(STT,"~",3)=0
 .
 .I QN["+",'PRPRC S $P(STT,"~",3)=0
 .
 .N ST S ST=LV_"~"_$P(STT,"~",1,3)_"~"_QN1
 .I $L($G(ITM)) D SET^W4ITM("ST",ITM)
 .D PUT^%W3DEB("W4HZTSF-SETGR3","CM0=CM0 & QN=QN & QN1=QN1")
 .
 .I 'EDIT D  Q  ;-- NOT EDIT
 ..I $P(ST,"~",4)["[" D  ; 1+1
 ...N MHN S MHN=$P($P($P(ST,"~",4),"[",2),"]")
 ...N CMNT11 S CMNT11="[["_$$TV^%W1DICT($$^%W1LNG,"SALE1+1",MHN)_"]]"
 ...I CMNTCDTXT'="" D
 ....S $P(CMNTCDTXT,"~",2)=CMNT11_$P(CMNTCDTXT,"~",2)
 ...I CMNTCDTXT="" D
 ....S CMNTCDTXT=$P(ST,"~",2)_"-C0~"_CMNT11
 ....S @TMPTFUR@(I,"CMNT")=1
 ...S $P(ST,"~",4)=0
 ..
 ..N NEWSH S NEWSH=$O(@GORD@(99999),-1)+1
 ..S @GORD@(NEWSH)=ST
 ..D SETMANA(NEWSH)
 ..D SET^W4ITEND($$CD(ST),$$QNR(ST))
 ..
 ..I $D(@TMPTFUR@(I,"CMNT"))#2 D
 ...I $P(@TMPTFUR@(I,"CMNT"),"~")["-CNO" Q
 ...S @GORD@($O(@GORD@(99999),-1)+1)="1~"_CMNTCDTXT
 ...K @TMPTFUR@(I,"CMNT")
 .
 .;------------------ EDIT ---------------
 .
 .I EDIT=2 D
 ..S QNDIF=$$QNDIF(ST,CMNTCDTXT)
 ..S $P(ST,"~",11)=QNDIF
 ..S STO=$$STO(ST)
 ..I STO'="" S $P(ST,"~",12)=$P(STO,"~",12)
 ..D PUT^%W3DEB("W4HZTSF-SETGR3","STO=STO & ST=ST & QNDIF=QNDIF")
 .;
 .D ADD^%L1GSEQ(GORD,LI+K,ST,1)
 .D SETMANA(LI+K)
 .D SET^W4ITEND($$CD(ST),$$QNR(ST))
 .
 .I $D(@TMPTFUR@(I,"CMNT"))#2 D
 ..I $P(@TMPTFUR@(I,"CMNT"),"~")["-CNO" Q
 ..S K=K+1
 ..D ADD^%L1GSEQ(GORD,LI+K,"1~"_CMNTCDTXT)
 ..K @TMPTFUR@(I,"CMNT")
 ;
 ;-------- LEHORID OLD ( OLD AI )
 I $D(@$$^W4MAIN("TMPOAI")) D DELOLD
 Q
 ;
 ;
LV0(SH) ;
 I $$LVI^W4HZORD(SH)=0 Q 1
 Q 0
 ;
RZD(DIV)
 I $G(DIV)=4 Q ":"
 Q "|"
 ;
NOMOD(SH) Q $$NOMOD^W4HZORD(SH)
EZATI(SH) Q $$EZATI^W4HZORD(SH)
 ;
FINDCMNT(PRM) ;
 D PUT^%W3DEB("W4HZTSF-FINDCMNT","PRM=PRM")
 N RES S RES="NOK"
 N SHID S SHID=$P(PRM,";") I SHID="" Q RES
 N ST S ST=$P(PRM,";",2) I ST="" Q RES
 N CD S CD=$$CD(ST) I CD="" Q RES
 N SH S SH=$$FINDSH^W4HZORD(SHID) I 'SH Q RES
 N SH1 F SH1=SH+1:1 Q:'$D(@$$^W4TMPORD@(SH1))  Q:$$LVST^W3HZMST(JB,SH1)=0  D  Q:RES'="NOK"
 .I $$CDST^W3HZMST(JB,SH1)=CD S RES=$$CMST^W3HZMST(JB,SH1) S:RES="" RES="NOK"
 Q RES
 ;
FNDCMNT3(PRM,UR) ;
 D PUT^%W3DEB("W4HZTSF-FNDCMNT3","PRM=PRM")
 D TMPTFUR(UR)
 N CD S CD=$$CD(PRM)
 N RES S RES="NOK"
 S I="" F  S I=$O(@TMPTFUR@(I)) Q:I=""  I I,$P(^(I),"~")=CD,$$HASCMNT(I,UR) S RES=$$COMMENT(I,UR) Q
 I RES="" S RES="NOK"
 Q RES
 ;
 ;
QNAT(QN) ;
 N RES,STPAR
 ;
 S STPAR=$$GETP^%W1PRM("STPAR0")
 ;
 I STPAR["<UNDEF" Q "0:LUNCHNOTSAVED"
 I $E(STPAR,1,2)'="0~" Q "0:LUNCHNOTSAVED"
 I $G(QN)<1 Q "QNNOTVALID"
 N MSG S MSG=$$MSG^W4ITEND("CD="_$P(STPAR,"~",2),QN,"NOCHK")
 I MSG'="" Q "0:"_MSG
 ;
 S $P(STPAR,"~",5)=QN
 ;
 S RES=1
 ;
 ;
 D  Q RES
 .I $$MXOVR^W4AIMAX(QN) S RES="0:AIMAXOVR;"_QN Q
 .D PROCQN
 .I $$ISSTPAR0^W4RSTPAR(STPAR) D
 ..D PUT^%W1PRM("STPAR0",STPAR)
 ..D PUT^%W1PRM("STPAR00",STPAR)
 ;
 Q 1
 ;
 ;
QNDA(PRM)
 D PUT^%W1PRM("W4HZTSF-QNDA","PRM=PRM")
 N QND,QNO,QN0,QNNEW,IND
 S QND=$P(PRM,";") ; -- SK UD-T'
 S IND=$P(PRM,";",2)
 I 'QND!'IND Q 0
 S STPAR=$$GET^%W1PRM("STPAR")
 S QNO=$P(STPAR,"~",5) ; -- SK BYLO
 N QN0 S QN0=""
 I QNO["*" S QN0=+QNO,QNO=$P(QNO,"*",2)
 S QNNEW=QNO-QND
 ;
 I '$$^W4MULTY,'$$QNCHKGR(IND,QNNEW) Q "QNNOTMATCH2GROUPS"
 ;
 D KILL3^W4MENU
 I QN0 S QNNEW=QN0_"*"_QNNEW
 D PUT^%W1PRM("W4HZTSF-QNDA","IND=IND& QNO=QNO & QND=QND & QNNEW=QNNEW")
 D GORD
 D SETSH^W4ITEND(IND,QNNEW)
 S $P(@GORD@(IND),"~",5)=QNNEW
 ;;I $$NOMOD(IND) S $P(@GORD@(IND),"~",11)=-QND
 Q "OK"
 ;
 ;
QNCHKGR(IND,QNP) ;
 N A,SH,QN,SQN,SET
 D GORD S SET=""
 N QNM S QNM=$$QNR($G(@GORD@(IND)))
 D PUT^%W3DEB("W4HZTSF-QNCHKGR","IND=IND & QNP=QNP & QNM=QNM")
 I $E(QNP,$L(QNP))="-" S QNP=QNM-QNP
 ;
 F SH=IND+1:1 Q:'$D(@GORD@(SH))  S A=$G(^(SH)) Q:$P(A,"~")=0  D
 .S CD=$$CD(A)
 .I $$CDA(CD) S SET=CD Q
 .S QN=$$QN(A)
 .I QN["*" S QN=$P(QN,"*",2)
 .I $L(SET) S SQN(SET)=$G(SQN(SET))+QN
 ;
 N OK S OK=1
 N N S N="" F  S N=$O(SQN(N)) Q:N=""  D  Q:'OK
 .I SQN(SET)>($$MAXSET^W4HZTSFA(N)*QNP) S OK=0
 ;
 Q OK
 ;
 ;
QNDIF(ST,CMNTCDTXT) ;
 N A,A1,CD,I,QN,QN1,QNO,QNO1,QNDIF
 S QNDIF=""
 S CD=$$CD^W4HZORD(ST)
 S QN=$$QNV^W4HZORD(ST)
 S QN1=QN
 I QN["*" S QN1=QN*$P(QN,"*",2)
 ;
 N OK S OK=0
 S I="" F  S I=$O(@$$^W4MAIN("TMPOAI")@(I)) Q:I=""  I I D  Q:OK
 .S A=$G(^(I))
 .S A1=$G(^(I+1))
 .S CDO=$$CD(A) Q:CDO'=CD
 .S CMNTO="" I $$CD(A1)[(CDO_"-C") S CMNTO=$P(A1,"~",3)
 .S QNO=$$QN(A)
 .S QNO1=QNO
 .I QNO["*" S QNO1=QNO*$P(QNO,"*",2)
 .I $J(QNO1,0)=$J(QN1,0) Q
 .I QN'["*",QNO'["*" S QNDIF=QN-QNO G QNDE
 .I QN["*",QNO["*" S QNDIF=$P(QN,"*",2)-$P(QNO,"*",2) G QNDE
 .I (QN["*"&(QNO'["*"))!(QN'["*"&(QNO["*")) D  G QNDE
 ..S QNDIF=QN1-QNO1
QNDE .S OK=1
 .S QNDIF=QNDIF_";"_$$SPA^%L1FRM($P(CMNTCDTXT,"~",2))
 ;
 Q QNDIF
 ;
 ;
STO(ST) ;
 N A,OK,I,STO S OK=0,STO=""
 S I="" F I=$O(@$$^W4MAIN("TMPOAI")@(I)) Q:I=""  I I D  Q:OK
 .S A=$G(^(I))
 .I $$CD(A)=$$CD(ST) S STO=A,OK=1
 ;
 Q STO
 ;
SHOWCMNT(CD) ;
 I $G(CD)="" Q 0
 ;;I $$^W4SMALL,'$$D^W4EZH(CD) Q 0
 Q 1
 ;
HIDECMNT(CD,QN)
 I '$G(QN) Q 1
 N I,OK S OK=0,A=""
 S I="" F  S I=$O(@$$^W4MAIN("TMPOAI")@(I)) Q:I=""  I I D  Q:OK
 .S A=$G(^(I)) I $$CD(A)=CD S OK=1
 ;
 I OK,$P(A,"~",12)["@@",$G(QN)'>$$QNR(A) Q 1
 Q 0
 ;
LV(A) Q $P(A,"~",1)
CD(A) Q $P(A,"~",2)
CDC(A) Q $$CD(A)["-C"
NM(A) Q $P(A,"~",3)
PRC(A) Q $P(A,"~",4)
QN(A) Q $P(A,"~",5)
 ;
ONESET(STAM) ;
 N STPAR S STPAR=$$GET^%W1PRM("STPAR")
 N CD S CD=$$CD(STPAR)
 I '$$^W4EZAT(CD) Q 0
 N N,I,CDA S N="",I=0,CDA=""
 F  S N=$O(@$$^W4GL("P1EZA")@(CD,N)) Q:N=""  S I=I+1,CDA=N
 I I=1,$L(CDA) Q CDA_";"_CD_";"_$$QN(STPAR)_";"_$$PRC(STPAR)
 Q 0
 ;
ALLSETS(STAM) ;
 N STPAR S STPAR=$$GET^%W1PRM("STPAR")
 N CD S CD=$$CD(STPAR)
 I '$$^W4EZAT(CD) Q 0
 N N,OK S N="",OK=1
 F  S N=$O(@$$^W4GL("P1EZA")@(CD,N)) Q:N=""  D
 .I '$$CHOICESET(N,0) S OK=0
 Q OK
 ;
 ;
SETMANA(SH) ;
 N MANA S MANA=$$^W4DMANA(SH,$$^W4TMPORD)
 I MANA S @$$^W4TMPORD@(SH,"MANA")=MANA
 Q
 ;
SAVEIT(TXT) ;
 D PUT^%W3DEB("W4HZTSF-SAVEIT","TXT=TXT")
 N STPAR
 S STPAR=$$CNWEB^%L1FRM(TXT)
 D PUT^%W1PRM("STPAR",STPAR)
 N UR S UR=$$UR^W4MENU
 ;
 I UR<4,$$^W4EZAT($$CD(STPAR)) D
 .N SHED S SHED=$$GET^%W1PRM("SHID0")
 .D PUT^%W3DEB("W4HZTSF-SAVEIT","UR=UR& SHED=SHED")
 .D SAVEIT3(STPAR,SHED)
 Q UR
 ;
 ;
SAVEIT3(STPAR,SHED) ;--- AI -> NEW ^TMPORD
 ;;S ^AA("SAVEIT3","STPAR")=STPAR
 ;;S ^AA("SAVEIT3","SHED")=SHED
 N TMPORDIT S TMPORDIT=$$^W4MAIN("TMPORDIT")
 D PROCQN
 ;
 I $$ISSTPAR0^W4RSTPAR(STPAR) D
 .D PUT^%W1PRM("STPAR0",STPAR)
 .D PUT^%W1PRM("STPAR00",STPAR)
 ;
 K @TMPORDIT
 M @TMPORDIT=@$$^W4TMPORD
 K @TMPORDIT@("OLD")
 K @$$^W4TMPORD
 ;
 S @$$^W4TMPORD=$G(@TMPORDIT)
 ;
 I $E(SHED,1,2)="LV" D
 .N I,I0 S I0=$$SHORD^W4HZORD(+$E(SHED,4,6))
 .N QN0 S QN0=$$QN(STPAR)
 .;
 .N ITRA0 S ITRA0=$$ITRAST^W3HZMST(JB,I0,TMPORDIT)
 .N K,ST,END,LV,ST1,QN1
 .S K=0,END=0,ST1="",QN1=""
 .N MULTY S MULTY=$$^W4MULTY
 .;
 .F I=I0+1:1 Q:'$D(@TMPORDIT@(I))  D  Q:END
 ..S ST=$G(@TMPORDIT@(I))
 ..I I=(I0+1),$$CDC(ST) D  Q
 ...D PUT^%W1PRM("COMMENT0",ST)
 ..S LV=$$LV(ST) I LV=0 S END=1 Q
 ..N CD S CD=$$CD(ST)
 ..N QN S QN=$$QN(ST)
 ..S K=K+1
 ..M @$$^W4TMPORD@(K)=@TMPORDIT@(I)
 ..;;M ^AA("TMPORD",K)=@TMPORDIT@(I)
 ..;;S ^AA("TMPORD",K,"LV")=LV
 ..I LV=1 S QN1=$$^W4QNR(QN)_$$DOP^W4PIZZA(QN) ; *** 02/08/20
 ..I QN["*" D
 ...I LV=2,$L(QN,"*")=3 S QN=$P(QN,"*",2,3) Q
 ...I LV=2,$L(QN,"*")=2,$G(QN1) S QN=QN1*$P(QN,"*",2)_$$DOP^W4PIZZA(QN) Q
 ...I MULTY S QN=$P(QN,"*",2,3) Q
 ..;;S ^AA("TMPORD",K,"QN")=QN
 ..S $P(ST,"~",5)=QN
 ..
 ..I $P(ST,"~")=1 D
 ...I $$CDC(ST) Q
 ...S ST1=ST,$P(ST,"~",15)=$TR(STPAR,"~","^")
 ..
 ..I $P(ST,"~")=2 D
 ...I $$CDC(ST) Q
 ...S $P(ST,"~",15)=$TR(ST1,"~","^")
 ..
 ..S @$$^W4TMPORD@(K)=ST
 ..
 ..D ^W4SRVTO(TMPORDIT,I,$$^W4TMPORD,K)
 ..I MULTY D
 ...N MRG S MRG=$G(@$$^W4TMPORD@("MRG",K))
 ...I $G(ITRA0) S @$$^W4TMPORD@("MRG",K)=MRG\ITRA0
 ..
 ..N LVN S LVN=$$LV(ST)-1
 ..I $$CDC(ST),LVN=0 S LVN=1
 ..S $P(@$$^W4TMPORD@(K),"~")=LVN
 Q
 ;
 ;
AIG(STAM) ;
 Q $G(%ARG("AIG"))
 ;
AIP(STAM) ;
 Q $G(%ARG("AIP"))
 ;
NEWSET(STPAR) ;
 S ^AA("W4HZTSF-NEWSET")=STPAR
 N SET S SET=$P(STPAR,";")
 I SET["^" S SET=$P(SET,"^")
 N OLDSET S OLDSET=$P(STPAR,"^",2)
 ;
 N OK S OK=0
 N I S I="" F  S I=$O(@$$^W4TMPORD@(I)) Q:I=""  I I D  Q:OK
 .I $P($G(^(I)),"~",2)=SET S OK=1
 Q:OK
 D PUT^%W1PRM("NEWSET",1)
 Q
 ;
TMPA(STAM) Q $$^W4MAIN("TMPA")
 ;
INDSET ;
 N N,TMPIND K IND
 S TMPIND=$$^W4MAIN("TMPIND")
 S N="" F  S N=$O(@TMPIND@(N)) Q:N=""  D
 .S SET=$P($G(^(N)),"~") Q:$E(SET)'="A"
 .S IND(SET)=N
 Q
 ;
RZB ;
 N A,TMPA,I,IND
 S TMPA=$$TMPA K @TMPA
 N TMPORD S TMPORD=$$^W4TMPORD
 N TMPIND S TMPIND=$$^W4MAIN("TMPIND")
 ;
 D ^W4INDSET($$CD^W3HZMST($$^W4RSTPAR))
 ;
 D INDSET
 ;
 N N S N="" F  S N=$O(@TMPIND@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S @TMPA@(N)="0~"_A
 ;
 N K,CDA,SET,I S IND="",K=0
 S I="" F  S I=$O(@TMPORD@(I)) Q:I=""  I I D
 .S A=$G(^(I))
 .I $$CDA($$CD(A)) S K=0 Q
 .I $$LV(A)=0 D
 ..S SET="A"_$$NSET($$CD(A))
 ..I SET?1"A"1N.N S IND=$G(IND(SET))
 .Q:IND=""
 .S K=K+1
 .M @TMPA@(IND,K)=@TMPORD@(I)
 .S @TMPA@(IND,K,"I")=I
 ;
 N SET S SET=$P($$GET^%W1PRM("STPAR40"),";") Q:SET=""
 S IND=$G(IND(SET)) Q:IND=""
 S GORD=$E(TMPA,1,$L(TMPA)-1)_","""_IND_""")"
 Q
 ;
 ;
SBR(STPAR,QN) ;
 ;;S ^AA("W4HZTSF-SBR","STPAR")=STPAR
 ;;S ^AA("W4HZTSF-SBR","QN")=QN
 N TMPA S TMPA=$$TMPA 
 ;
 ;;I '$D(@TMPA@(1,1)) Q
 ;
 N OK S OK=0 
 N A,N S N="" F  S N=$O(@TMPA@(N)) Q:N=""  S A=$G(^(N)) D
 .I $E($P(A,"~",2))="A",$D(@TMPA@(N))>9 S OK=1 Q
 .I $P(A,"~")=0,$P(A,"~",2) S OK=1
 ;;S ^AA("W4HZTSF-SBR","OK")=OK
 Q:'OK
 ;
 N TMPORD S TMPORD=$$^W4TMPORD
 N TMPORDS S TMPORDS=$$^W4MAIN("TMPORDS") K @TMPORDS
 M @TMPORDS=@TMPORD
 K @TMPORD
 N N,N1,K,IND
 ;
 D SBRA
TV S K=0
 ;
 S N="" F  S N=$O(@TMPA@(N)) Q:N=""  D
 .Q:$D(@TMPA@(N))<10
 .S K=K+1,@TMPORD@(K)=$G(@TMPA@(N))
 .S N1="" F  S N1=$O(@TMPA@(N,N1)) Q:N1=""  D
 ..S K=K+1,@TMPORD@(K)=$G(@TMPA@(N,N1))
 ..N IO S IO=$G(@TMPA@(N,N1,"I"))
 ..;
 ..I $L(IO) D ^W4SRVTO(TMPORDS,IO,TMPORD,K)
 ;
 K @TMPORD@("OLD")
 M @TMPORD@("OLD")=@TMPORDS@("OLD")
 K @TMPA,@TMPORDS
 ;
 I $L($G(STPAR)) D
 .N CD S CD=$$CD(STPAR) Q:'CD
 .D SET^W4ITEND(CD,QN)
 Q
 ;
SBRA ;
 N N,N1,K,K1,IND,TMPA1,A,SET,NSET
 S TMPA1=$$^W4MAIN("TMPA1")
 K @TMPA1 S K=0,K1=0
 ;
 S N="" F  S N=$O(@TMPA@(N)) Q:N=""  D
 .S @TMPA1@(N)=$G(@TMPA@(N))
 .S A=$G(^(N)),SET=$$CD(A),NSET=$E(SET,2,6)
 .S N1="" F  S N1=$O(@TMPA@(N,N1)) Q:N1=""  D
 ..I $$LV($G(^(N1)))=0 D  Q
 ...D SBRAIND($G(^(N1)),NSET)
 ...S K1=1
 ...M @TMPA1@(N,IND,K1)=@TMPA@(N,N1)
 ..Q:'K1
 ..S K1=K1+1
 ..M @TMPA1@(N,IND,K1)=@TMPA@(N,N1)
 ;
 K @TMPA
 S N="" F  S N=$O(@TMPA1@(N)) Q:N=""  D
 .S K=0
 .S @TMPA@(N)=$G(@TMPA1@(N))
 .S IND="" F  S IND=$O(@TMPA1@(N,IND)) Q:IND=""  D
 ..S K1="" F  S K1=$O(@TMPA1@(N,IND,K1)) Q:K1=""  I K1 D
 ...S K=K+1 M @TMPA@(N,K)=@TMPA1@(N,IND,K1)
 ;
 K @TMPA1
 Q
 ;
 ;
SBRAIND(A,NSET) ;
 N LV,CD
 S LV=$$LV(A)
 S CD=$$CD(A)
 I LV'=0 Q
 I 'NSET!'CD D SBRAINDK Q
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 S IND=$G(@$$^W4GLSET(HZM)@(NSET,CD))
 I 'IND D SBRAINDK Q
 I $D(@TMPA1@(N,IND)) D  Q
 .N IND1 F IND1=IND:.01 Q:'$D(@TMPA1@(N,IND1))
 .S IND=IND1
 Q
 ;
SBRAINDK ;
 S K=K+1,IND=100+K
 Q
 ;
DELOLD ;
 N A,A1,I,J,OK,CD,CMA,STT
 S I="" F  S I=$O(@$$^W4MAIN("TMPOAI")@(I)) Q:I=""  I I D
 .S A=$G(^(I))
 .S A1=$G(^(I+1))
 .S CD=$$CD(A),CMA=$$QNR(A) Q:'CMA
 .S CMNTA=""
 .I $$CD(A1)[($$CD(A)_"-C") S CMNTA=$P(A1,"~",3)
 .S OK=0
 .F J=1:1 Q:'$D(@TMPTFUR@(J))  S STT=$G(^(J)) I $G(^(J,"QN")) D  Q:OK
 ..I $P(STT,"~")=CD S OK=1
 .I 'OK D
 ..S K=K+1
 ..S ST=A
 ..S $P(ST,"~",11)=-CMA_";"_CMNTA
 ..S $P(ST,"~",5)=0
 ..D ADD^%L1GSEQ(GORD,LI+K,ST,1)
 ;
 K @$$^W4MAIN("TMPOAI")
 Q
 ;
QNR(A)
 N QN S QN=$$QN(A)
 I QN["*" S QN=QN*$P(QN,"*",2)
 Q QN
 ;
NSET(CD) ;
 N SETOK S SETOK=""
 N STPAR0 S STPAR0=$$^W4RSTPAR
 N CD0 S CD0=$$CD(STPAR0)
 N REF S REF=$$REF^W4EZAT(CD0)
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 N SET,NSET S SET="" F  S SET=$O(@REF@(SET)) Q:SET=""  D  Q:SETOK
 .S NSET=$E(SET,2,6) Q:NSET=""
 .I $D(@$$^W4GLSET(HZM)@(NSET,CD)) S SETOK=NSET
 Q SETOK
 ;
PROCQN ;
 N SHED,SH
 S SHED=$$GETP^%W1PRM("SHID0")
 I SHED="" Q
 S SH=$P(SHED,";")
 I SH'["LV0" Q
 S SH=$E(SH,4,6) I 'SH Q
 N QN,IT
 S QN=$$QNST^W3HZMST(JB,SH)
 S IT=$$ITRAST^W3HZMST(JB,SH)
 I +IT'=+QN S $P(STPAR,"~",5)=IT_"/"_QN
 Q
 ;
MAXADD(MAIN) ;
 I '$G(UR) S UR=$$UR^W4MENU
 D TMPTFUR(UR)
 N MAX I $G(MAIN)="" Q 0
 I $G(@TMPTFUR)="1+1" Q 1
 N NM
 I $D(@$$^W4GL("P1EZI")@(MAIN))=11 S MAX=$$MAX($G(@$$^W4GL("P1EZI")@(MAIN))) I MAX Q MAX
 Q $$MAX($$G^W4EZKI(MAIN))
 ;
MAX(ST) ;
 N QNMAX S QNMAX=$$SPA^%L1FRM($P(ST,"\"))
 Q $TR(QNMAX,"!^<> ","")_$TR(QNMAX,"1234567890","")
 ;
ADDSFREE(MAIN)
 I '$G(MAIN) Q ""
 N NM,AF
 I $D(@$$^W4GL("P1EZI")@(MAIN))=11 S AF=$$AF($G(@$$^W4GL("P1EZI")@(MAIN))) I AF Q AF
 Q $$AF($$G^W4EZKI(MAIN))
 ;
AF(ST) ;
 N AF S AF=$$SPA^%L1FRM($P(ST,"\",4))
 Q AF
 ;
QNADD(STAM) ;
 N (JB)
 N UR S UR=$$UR^W4MENU
 D TMPTFUR(UR)
 S QNADD=0
 S I="" F  S I=$O(@TMPTFUR@(I)) Q:I=""  I I S STT=$G(^(I)) I $G(^(I,"QN")) D
 .S QN=$G(^("QN"))
 .S QNADD=QNADD+QN
 Q QNADD
 ;
 ;
LASTUR(UR) ;
 N TMPS D TMPS^W4MENU
 S:UR="" UR=0
 Q $G(@TMPS@(UR,"LAST"))
 ;
FIRST(STAM) ;
 Q +$G(%ARG("FIRST"))
 ;
TOAI(PRM) ;
 ;N FIRST,AIP
 ;S FIRST=$P(PRM,";")
 ;S AIP=$P(PRM,";",2)
 S OKTOAI=0
 ;
 I '$$TOAICD^W4PRM Q 0
 N TOAI S TOAI=$$GETP^%W1PRM("TOAI") I 'TOAI Q 0
 I $$GETP^%W1PRM("WASTOAI") Q 0
 ;
 I $D(@$$^W4MAIN("TMPORDIT"))>9,'$D(@$$^W4TMPORD@("OLD")) D
 .M @$$^W4TMPORD@("OLD")=@$$^W4MAIN("TMPORDIT")
 ;
 N TMPOLD S TMPOLD="^[$$^W3MAIN]TMPORD(JB,""OLD"")"
 N CDFROM S CDFROM=$$CDST^W3HZMST(JB,TOAI,TMPOLD)
 ;
 N NMFROM S NMFROM=$$NMST^W3HZMST(JB,TOAI,TMPOLD) Q:NMFROM="" 0
 N QNFROM S QNFROM=$$QNST^W3HZMST(JB,TOAI,TMPOLD) Q:QNFROM'>0 0
 ;
 N BDAIA S BDAIA=$$^W4BDAIA(CDFROM,QNFROM)
 ;
 N RES
 ;
 I $L($$GETP^%W1PRM("SHID0"))!$$GETP^%W1PRM("QNAT"),$$UR^W4MENU<5,BDAIA!$$BDMAX(BDAIA) D  Q RES
 .S RES="1;"_$$CLWEB^%L1FRM(NMFROM) 
 .N QN S QN=QNFROM
 .I $$BDMAX(BDAIA) S QN=$$BDMAX(BDAIA)
 .S RES=RES_";"_QN
 Q 0
 ;
 ;
BDMAX(BDAIA) ; 
 I $E(BDAIA,1,3)="MAX",$E(BDAIA,4,10) Q $E(BDAIA,4,10) 
 Q 0
 ;
ADDWND ; 
 N UR S UR=$$UR^W4MENU
 W "<table id=""TblBtn"" dir="""_$$^%W1DIR_""" width=""90%"" >",!
  
  W "<tr height="""_$$^W4KF(80)_"px"" align=""center"" >",!
   D PGUPDN(UR)
   W "<td onClick=""SubmitAdd()"" style=""width:25%;background-color:green;color:white;font-size:"_$$^W3FSZ(14)_";border:3px white ridge"" >"
    W $$^%W1DICT("SUBMIT")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td onClick=""Exit()"" style=""width:25%;background-color:red;color:white;font-size:"_$$^W3FSZ(14)_";border:3px white ridge"" >"
    W $$^%W1DICT("BACK")
   W "</td>",!
  W "</tr></table>",!
 Q
 ;
ADDWNDPZ ;
 W "<table id=""TblBtn"" dir="""_$$^%W1DIR_""" width=""90%"" >",!
  W "<tr height="""_$$^W4KF(80)_"px"" >",!
   W "<td onClick=""SubmitAdd()"" style=""text-align:center;background-color:green;color:white;font-size:"_$$^W3FSZ(14)_";border:3px white ridge"" >"
    W $$^%W1DICT("SUBMIT")
   W "</td>"
  W "</tr>",!
  ;
  W "<tr height="""_$$^W4KF(80)_"px"" >",!
   W " <td onClick=""Exit()"" style=""text-align:center;background-color:red;color:white;font-size:"_$$^W3FSZ(14)_";border:3px white ridge"" >"
    W $$^%W1DICT("BACK")
   W " </td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
PGUPDN(UR) ;
 I $$ORDSMALLAIN^W4MENU Q
 N STPAR S STPAR=$$GETP^%W1PRM("STPAR")
 N CD S CD=$$CD^W3HZMST(STPAR)
 I $$^W4PIZZA(CD),UR>2 Q
 ;
 N TMPS D TMPS
 I $G(@TMPS@(UR,"LAST"))'="END",'$$^W4DLVNPR(JB) D
 .I UR<3,$$GRITVW^W4PRM Q
 .W "<td "_$$^W4TOUCH_"=""PageDown()"" "
 . W "style=""width:25%;background-color:yellow;color:brown;font-size:"_$$^W3FSZ(14)_";border:3px brown ridge"" "
 .W ">"
 . W $$^%W1DICT("PGDN")
 .W "</td>"
 .W "<td>&nbsp;</td>"
 ;
 I $G(@TMPS@(UR,"PG"))'=1!$$^W4SMALL D
 .W "<td>&nbsp;</td>"
 .W "<td "_$$^W4TOUCH_"=""PageUp()"" "
 . W "style=""width:25%;background-color:yellow;color:brown;font-size:"_$$^W3FSZ(14)_";border:3px brown ridge"" "
 .W ">"
 . W $$^%W1DICT("PGUP")
 .W "</td>"
 .W "<td>&nbsp;</td>"
 Q
 ;
TMPS ;
 S TMPS="^[$$^W3MAIN]TMPS(JB)"
 Q
 ;
ADDCOLOR(STAM) ;  
 Q $G(@$$^W4PRM@("ADDCOLOR")) 
 ;
BGADDCOLOR(CD) ; 
 I '$$ADDCOLOR Q 0 
 I $$BGIT^W4P(CD)="" Q 0 
 Q 1 
 ;
FGADDCOLOR(CD) ; 
 I '$$ADDCOLOR Q 0 
 I $$FGIT^W4P(CD)="" Q 0 
 Q 1 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
