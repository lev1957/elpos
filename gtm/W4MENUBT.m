W4MENUBT ; [ 28.12.26 06:31 ] [ 20.10.26 11:22 ] [ 19.10.26 15:15 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$D(JB) S JB=$G(%ARG("JB"))
 S PR800=$$GET^%W1PRM("PR800")
 D KILL^%W1PRM("NOPRINT")
 D KILL^%W1PRM("COPYTO")
 S NMB=$$GETP^%W1PRM("NMB")
 ;;D NOSELECT^%W1JS
 ;
 S TMPORD=$$^W4TMPORD
 ;;S ^AA("W4MENUBT","TMPORD")=$G(@TMPORD)
 ;
 I $G(@$$^W4PRM@("BDNOCH")),'$$^W4HUZ,'$D(@TMPORD@(1)),'$$^W4SMALL,'$$^W4AIN,'$$^W4ZAG,'$$^W6 D 
 .I +$G(@$$^W4PRM@("NODLVBDN")) Q
 .N MLZ S MLZ=$$GETP^%W1PRM("MLZR")
 .I MLZ,$G(@$$^W4GL("FILE")@(MLZ,"CIO"))'="I" D
 ..W "<script>",!
 .. W "MsgA(""NOPRESENTINWORK"")",!
 .. W "LevelUp(GetJB())",!
 ..W "</script>",!
 ;
 N STPAR S STPAR=$$GETP^%W1PRM("STPAR")
 ;
 W "<table dir=""RTL"" "
 D
 .N BRDCLR S BRDCLR=$$BRDCLR^W4BGBODY
 .W " style=""position:absolute;top:0;left:0;width:100%;height:98%;"_$S($$ZAG:"",1:"border-top:"_BRDCLR_" solid 1px")_"""" Q
 .;;W " style=""position:absolute;top:0;left:0;width:100%;height:98%;"" "
 W " class=""hdord"" "
 W " id=""TblBot"""
 W ">",!
 ;
 S UR=$$UR
 I UR<3,'$$^W4SMALL,'$$^W6,'$$NOFUNC,'$$POPUP,'$$ABC,$$^W4TABLET D
 .W "<tr><td width=""60%"" >"
 . W $$NBSP^%L1FRM(3) 
 . W "<input type=""button"" value="""_$$^%W1DICT("SEARCHBYNAME")_""" onClick=""SearchByName()"" />"
 .W "</td>",!
 .I $$^W4TABLET=2 N SUMEXIT S SUMEXIT="" D SUM
 .W "</tr>",!
 ;
  W "<tr "
   I $$COLOR^W3PRM="RW" D
    .W " style=""color:white"
    .W """"
  W " >",!
 ;
 K MFUNC
 S NF=0
 ;
 D TMPS
 S UR=$$UR
 D PUT^%W3DEB("W4MENUBT","UR=UR")
 ;
 I $$ZAG D  Q
 .N SZFLD S SZFLD=6
 .W "<td width=""70%"">&nbsp;</td>",!
 .I $$AHUZ^W3HZMST(JB)="" D PUT^W3HZMST(JB,"AHUZ",$$AHUZ)
 .N AHUZ S AHUZ=$$AHUZ^W3HZMST(JB)
 .D HNH
 .N NMB S NMB=$$GET^%W1PRM("NMB")
 .D DMSH
 .D FLDTOT("TOPAYMENT","sum","idsum",$J($$TSHL^W3HZMST(JB),2,2),7)
 .W "</tr></table>",!
 ;
 I $$POPUP G SHOWFNC
 ;
 I $$TLMTN^W4L($$GETP^%W1PRM("NMB")) D  G SUM
 .D EXIT^W4SHEET("60%")
 ;
 ;;S ^AA("W4MENUBT","HIDEBTN")=$$HIDEBTN
 ;
 I $$HIDEBTN D  G SUM
 .N WD S WD=60
 .W "<td width="""_WD_"%"">&nbsp;</td>"
 ;
 I $$ORDSMALL!$$ORDSMALLAIN G TOPMENU
 ;
 I UR>2,UR'["C" G SMALL:$$^W4SMALL,ADDONS
 ;
 N LAB S LAB=""
 ;
 I '$$SCANER,UR>0 D  I $L(LAB) G @LAB
 .I $$SCANER^W4PRM D GOSCANER
 .Q:$$DLVNPR
 .D PGUPDN(UR)
 ;
 I $$SCANER D GOMENU
 ;
 ;
TOPMENU ;
 I UR<3!$$ORDSMALL,'$$ORDSMALLAIN D  ; --------------- GROUPS OR ITEMS
 .
 .N HZ S HZ=$$HZM
 .
 .I $$^W4POSMSK(NMB),'$$^W6 D POSMSKFN Q
 .
 .I $$SUPER^W3PRM!($$TAW^W4DLPK(NMB)&(HZ>0))!$$TAW^W4PRM!$$NOSAVED(HZ),'$$NOCONTENT!(HZ>0),'$$DLVCSR,'$$^W6,('$$DEL^W4DEL(HZ)&(HZ>0))!(HZ<1) D DELORD
 .
 .I '$$^W6 D SNDNOPRINT
 .
 .I '$$FAST,'$$DLVCSR,'$$^W6 D GUESTQN
 .I $$DLVCSR,$$SDMSL^W4PRM D GUESTQN
 .
 .I '$$DLVCSR,'$$SHORT,'$$^W6 D CUSTCODE
 .
 .I '$$^W4SMALL,'$$^W6 S NF=NF+1 D MISC(NF)
 .
 .I $$DLVCSR,$$NOCONTENT D
 ..D COPYORDER
 ..D CUSTHIST
 .;
 .I $$HZM'<1,$$STAGE^W4HZMST($$HZM)=1 D SAVEANDSHOWORD G EX
 .
 .I $$MOTH^W4PRM,'$$^W4AIN,'$$FAST,'$$^W4SMALL,'$$HZMH,'$$WW^W6 D MOTH
 .
 .I '$$FAST!$$ACNTAW^W4PRM,'$$DLVCSR,'$$NEWLINES!'$$^W4SMALL,'$$^W6 D PRINTBILL
 .;
 .I '$$NOPAY^W4POSPRM,'$$^W4SMALL,'$$HZMH,'$$NOCONTENT D PAY
 .
 .I ('$$SHORT&'$$KUP)!$$CMNT2CUS^W4PRM,$$BAR(NMB)!$$TAW^W4DLPK(NMB)!$$CMNT2CUS^W4PRM,'$$^W4MSL(NMB),'$$^W4SMALL,'$$^W6 D CMNT2CUS
 .
 .I $$DLVCSR&(UR>2) Q
 .
 .I $G(@$$^W4PRM@("MSKCOMP")),'$$^W4POSMSK(NMB),'$$^W6 D HZMMSK
 .
 .I '$$^W4DLPK(NMB)!($$ACNTAW^W4PRM=1),'$$^W6,'$$SUPER^W3PRM,'$$^W4SMALL,'$$DLVCSR D SAVEANDSHOWORD
 .
 .I $$NOPRINT($$^W4MYDVN),'$$DLVCSR,$$FAST^W4MTAW($$GETP^%W1PRM("NMB")) Q
 .
EX .
 .I '$$SUPER^W3PRM!$$DLVCSR,'$$^W6 D
 ..I $$HZMH D SAVEPRCORD Q
 ..D SAVEANDEXIT
 .
 .I $$DLVCSR D BACK2HEADER
 ;
SMALL ;
 I $$^W4SMALL!$$^W6 D SMALLFNC
 ;
 I $$ORDSMALL G SHOWFNC
 ;
 ;
ADDONS ;
 I UR>2 D MENUADDS ; -- ADDONS
 ;
 ;
SHOWFNC ; -- SHOW FUNCTIONS LINE
 N WD S WD=60
 I $$LMAM^W4PRM S WD=50
 W "<td "
 I $$^W4TABLET=2 W "colspan=""2"" "
 W "width="""_WD_"%"" align="""_$S($$^%W1DIR="LTR":"left",1:"right")_""">",!
 ;
 I $$NOFUNC W "&nbsp;</td>" K MFUNC G:$$^W4SMALL SUME G SUM
 I '$G(@$$^W4PRM@("ABCFUNC")),$$ABC W "&nbsp;</td>" K MFUNC G:$$^W4SMALL SUME G SUM
  ;
 W " <table width=""100%"" height="""_$S($$1024^W4WDSCR:70,1:80)_"%"" ><tr>",!
 ;
EXIT ;
 I $$POPUP D  W "</tr></table>",! G:$$^W4SMALL SUME G SUM
 .W "<td width=""85%"">&nbsp;</td>"
 .S MFUNC("EXIT")="BACK"
 .S MFUNC("EXIT","TO")="Back2Menu('"_%ARG("SOPT")_"')"
 .D EXIT^W4SHEET("15%")
 .W "</tr>"
 ;
 I $$ORDSMALL D  G SUM ;;G SUME ; -- 23/12/21
 .D FUNC^W4SHEET("100%")
 .W "</tr></table>",!,"</td>"
 ;
 I $$^W4AIN,UR>3 D  G:$$^W4SMALL SUME G SUM
 .D AICANCEL
 .W "</tr></table>",!
 ;
 I '$$TOPLEVEL(UR) S WD1=$S($$^W4SMALL:85,1:85) D FUNC^W4SHEET(WD1_"%")
 ;
 S MFUNC("EXIT")="BACK"
 ;
 I $$^W4SMALL,$$UR=2 S MFUNC("EXIT")="BACK2MENU"
 ;
 I $$TOPLEVEL(UR),$$MVFROM D  G SUM
 .D FUNC^W4SHEET("100%")
 .W "</tr></table>",!,"</td>"
 ;
 I UR<3 D  G EX1
 .S MFUNC("EXIT","BG")="red"
 .S MFUNC("EXIT","FG")="white"
 .S MFUNC("EXIT")="BACK"
 .S MFUNC("EXIT","TO")="Exit1()"
 .I $$TOPLEVEL(UR),$$NEWLINES D
 ..S MFUNC("EXIT")="CANCELUPDATES"
 ;
 I UR>3 G EX1
 ;
 I UR>2 D
 .N CD S CD=$P($$GET^%W1PRM("STPAR"),"~",2) Q:CD=""
 .I '$$^W4EZAT(CD) S MFUNC("EXIT")="CANCELACTION"
 ;
EX1 ;
 N WD1 S WD1=10 I $$^W4SMALL S WD1=15
 ;
 D EXIT^W4SHEET(WD1_"%")
 ;
EX2 I $$TOPLEVEL(UR) D FUNC^W4SHEET((100-WD1)_"%")
EX21 W "</tr></table>",!,"</td>"
 I $$^W4SMALL!($$^W4TABLET=2) G SUME
 ;
SUM ;
 S SZFLD=$S($$1024^W4WDSCR:4,1:6)
 ;;W "<td colspan=""5"">",!
 W "<td >",!
  W "<table width=""100%"" height=""100%"" class=""hdord"" border=""0"">",!
   W "<tr>",! 
   ;
   I $$LMAM D  G TOPAY
   .N TOT S TOT=$$TOTORD^W3HZMST(JB)
   .N DT S DT=$$^W4DZ
   .N HZM S HZM=$$HZM
   .I HZM>0 S DT=$$^%L1DC($$DATK^W4HZMST(HZM),3)
   .N AHMAM S AHMAM=$$MAMD^W4L(DT)
   .S TOT=$J(TOT*100/(100+AHMAM),2,2)
   .N MAM S MAM=$J(TOT*AHMAM/(100+AHMAM),2,2)
   .I HZM>0 S MAM=$$MAM^W4HZMST(HZM)
   .D FLDTOT("BEFORETAX","bftax","idbftax",TOT,SZFLD)
   .N AHUZ S AHUZ=$$AHUZ^W3HZMST(JB)
   .D HNH
   .D DMSH
   .
   .D FLDTOT("TAX<>"_+AHMAM_"%","tax","idtax",$J(MAM,2,2),SZFLD)
   ;
   D FLDTOT($S($$LMAM:"AFTERTAX",1:"TOTAL"),"total","idtotal",$J($$TOTORD^W3HZMST(JB),2,2),SZFLD)
   ;
   I $$AHUZ^W3HZMST(JB)="" D PUT^W3HZMST(JB,"AHUZ",$$AHUZ)
   N AHUZ S AHUZ=$$AHUZ^W3HZMST(JB)
   ;
   I AHUZ!$$HNH^W3HZMST(JB) D HNH
   ;
   N NMB S NMB=$$GET^%W1PRM("NMB")
   ;
   ;;S ^AA("W4MENUBT","TMPORD2")=$G(@TMPORD)
   D DMSH
   ;;S ^AA("W4MENUBT","TMPORD3")=$G(@TMPORD)
   ;
TOPAY ;
   I $$^W4AIN W "<td>&nbsp;</td>",! 
   I '$$^W4AIN D FLDTOT("TOPAYMENT","sum","idsum",$J($$TOTORD^W3HZMST(JB),2,2),SZFLD+1)
   ;
   N PRQN S PRQN=0
   N PRTODLV S PRTODLV=0
   ;
   I $$^W4MSD($$NMB^W3HZMST(JB)),'$$^W6,$$COLFN<$$MAXFN D
   .I $$^W4AIN W "<td>&nbsp;</td>",!  Q
   .I '$$FAST^W4MTAW(NMB),$$^W4TABLET'=2 D
   . .D FLDTOT("AVMSD","avmsd","idavmsd","",SZFLD,"grey")
   .I $$FAST^W4MTAW(NMB),$$^W4TABLET'=2 D TDQNITEMS
   ;
   I $G(@$$^W4PRM@("JMP2MSL")),'$$JUMPTBL^W4PRM,'$$INPCODE^W4PRM,$$^W4MSD($$NMB^W3HZMST(JB)),'$$^W6,'$$^W4AIN,$$MSL^W4PRM D
   .I '$$INPCODE^W4PRM D:'$G(PRQN) TDQNITEMS
   .D:'$G(PRTODLV) TODLV
   ;
   I $$^W4MSL($$NMB^W3HZMST(JB)),$$COLFN<$$MAXFN,'$$^W6,'$$^W4AIN D:'$G(PRQN) TDQNITEMS
   ;
   I $$1700^W4WDSCR D TOTAVQN
   ;
   W "</tr>",!
   ;
   I '$$^W4TABLET,'$$DELIS^W4PRM D
   .W "<tr>"
   . D DOPINF1
   .W "</tr>",!
  W "</table>",!
 W "</td>"
 ;
SUME ;
 I $D(SUMEXIT) Q
 W "</tr>",!
 ;
 I UR<3,'$$^W4SMALL,'$$^W6,'$$NOFUNC,'$$POPUP,'$$ABC,$$INPCODE^W4PRM D TRINPCODE
 ;
 W "</table>",!
 ;
 Q
 ;
 ;
TDQNITEMS ;
 D FLDTOT("QNITEMS","qnitems","qnitems",$$TOTQN^W3HZMST(JB),SZFLD,"grey")
 S PRQN=1
 Q
 ;
POSMSKFN(NMB) ;
 N NF S NF=1
 D MISC(NF)
 ;
 S NF=NF+1
 S MFUNC(NF,"BG")="darkgreen"
 S MFUNC(NF,"FG")="white"
 S MFUNC(NF)=$$^%W1DICT("TERMORDER")
 S MFUNC(NF,"TO")="TermPosMsk()"
 ;
 S MFUNC("EXIT","BG")="red"
 S MFUNC("EXIT","FG")="white"
 S MFUNC("EXIT")="BACK"
 S MFUNC("EXIT","TO")="Exit1()"
 I $$NEWLINES D
 .S MFUNC("EXIT")="CANCELORDER"
 Q
 ;
TRINPCODE ;
 ;;I $$HZM'<1,$$STAGE^W4HZMST($$HZM) Q
 I $G(%ARG("ITEMSHOW")),$$DLVCSR,$$NODLVORD^W4PRM!$$MM^W4PRM Q
 D INPCODE
 N NMB S NMB=$$NMB^W3HZMST(JB)
 I $$^W4MSD(NMB),$$COLFN>($$MAXFN-1),'$$^W4AIN,'$$1700^W4WDSCR D TOTAVQN
 ;
 I $G(@$$^W4PRM@("JMP2MSL")),$$MSL^W4PRM,$$FAST,'$$^W4AIN,'$$^W6,'$$^W4POSMSK(NMB) D
 .I '$G(PRTODLV) D TODLV W "<td>&nbsp;</td>"
  ;
  D DOPINF2
 W "</tr>"
 Q
 ;
 ;
TOTAVQN ;
 I '$$FAST^W4MTAW(NMB),$$^W4TABLET'=2 D
 .D FLDTOT("AVMSD","avmsd","idavmsd","",SZFLD,"grey")
 Q
 ;
MAXFN() Q 12
 ;
DLVNPR(STAM) ;
 I $$^W4DLVNPR(JB) Q 1 
 I $$MM^W4PRM Q 1
 Q 0
 ;
HIDEBTN(STAM) ;
 I $G(%ARG("HIDEBTN")) Q 1
 I $$MM^W4PRM,$G(%ARG("ITEMSHOW")) Q 1
 I $$DLVMOUSE^W4PRM,$G(%ARG("ITEMSHOW")) Q 1
 I $$DLVCSR,$G(%ARG("ITEMSHOW"))!($$GETP^%W1PRM("SHID")'=""),$$NODLVORD^W4PRM,$$HZMH Q 1
 I $$CHNORDOPT^W4HZORHD Q 1
 I $$GETP^%W1PRM("ORDEND") Q 1
 Q 0
 ;
NOCONTENT(STAM) ;
 I $G(^P1PRM("ASH","MASOF"))=1702016 Q 0  ; --- HALLO TAIMAN
 I $G(^P1PRM("ASH","MASOF"))=1702228 Q 0  ; --- SAMBOSA KLAZ
 N LI S LI=$O(@$$^W4TMPORD@(99999),-1)
 I LI<1 Q 1
 I LI=1,$$HZMH^W3PRM,$$CDST^W3HZMST(JB,1)=$$HZMH^W3PRM Q 1
 Q 0
 ;
GOSCANER ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("GOTOSCANER")
 S MFUNC(NF,"BG")="white"
 S MFUNC(NF,"FG")="blue"
 S MFUNC(NF,"TO")="GoToScaner()"
 Q
 ;
GOMENU ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("GOTOMENU")
 S MFUNC(NF,"TO")="GoToMenu()"
 S MFUNC(NF,"BG")="white"
 S MFUNC(NF,"FG")="blue"
 Q
 ;
FLDTOT(RKV,NM,ID,VL,SZ,COLOR,DOP)
 I '$G(SZ) S SZ=6
 I $$^W4TABLET=1 S SZ=SZ*1.4
 I $$^W4TABLET=2 S SZ=SZ*1.4
 W "<td>"
  I RKV["<>" D
  .W $$^%W1DICT($P(RKV,"<>"),$P(RKV,"<>",2))
  I RKV'["<>" D
  .W $$^%W1DICT(RKV)
  ;
  W " <br />",!
  W "<input type=""text"" dir=""LTR"" name="""_NM_""" id="""_ID_""" "
   W $$^%W1ALIGN
   W " size="""_SZ_""" class=""botinp"" "
   W " style=""font-size:"_$$^W3FSZ(14)_";font-weight:bold"
   I $L($G(COLOR)) W ";color:"_COLOR
   W """ "
   W "value="""_$G(VL)_""" "
   W "readonly=""readonly"" "
   I $G(DOP)'="" W DOP
  W ">"
 W "</td>",!
 Q
 ;
GUESTQN ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("GUESTSQN")
 S MFUNC(NF,"TO")="GuestsQn()"
 Q
 ;
CUSTCODE ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("CUSTCODE")
 S MFUNC(NF,"TO")="CustomerNumber()"
 Q
 ;
COPYORDER ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("COPYORDER")
 S MFUNC(NF,"TO")="CopyOrder()"
 Q
 ;
CUSTHIST ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("CUSTHIST")
 S MFUNC(NF,"TO")="CustHist()"
 Q
 ;
MOTH ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("MOTH")
 S MFUNC(NF,"TO")="ClickMOTH()"
 S MFUNC(NF,"BG")="white"
 S MFUNC(NF,"FG")="black"
 Q
 ;
 ;
PRINTBILL ;
 I $$HZM'>0 Q
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("PRINTACCOUNT")
 S MFUNC(NF,"TO")="Account()"
 ;
 I $$HSBENG^W4PRM,'$$^W4HSPART($$HZM) D
 .S NF=NF+1
 .S MFUNC(NF)="Print Bill"
 .S MFUNC(NF,"TO")="Account('1')"
 .S MFUNC(NF,"FG")="Red"
 Q
 ;
PAY ;
 D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PAY")
 .I $$^W6 S MFUNC(NF)=$$^%W1DICT("PAYMDIVIDE")
 .S MFUNC(NF,"TO")="TermOrd()"
 .S MFUNC(NF,"BG")="white"
 .S MFUNC(NF,"FG")="green"
 ;
 I $$BAR(NMB)!$$FAST^W4MTAW(NMB)!$$DLVCSR!$$FASTPAY^W4PRM!$$^W6,'$$NOCONTENT D
 .I '$$DLVCSR!$$NOWILLPY^W4PRM,$$^W4TABLET'=2,'$$^W6,$$MZM^W4PLUK($$^W4MYDVN) D
 ..I $$NOMZMDLV^W4PRM,'$$MGR^W4KOTMLZ,$$^W4MSL(NMB),$$TSHL^W3HZMST(JB)>0,'$$TAKEAWAY^W3HZMST(JB) Q
 ..N DT S DT=$$^%L1DC($$DAT^W3HZMST(JB),3)
 ..I $$SHAA^W3HZMST(JB)<$$SHAAZ^W4PRM S DT=DT-1
 ..I DT>+$H Q
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("FASTCASH")
 ..I $$^W6 S MFUNC(NF)=$$^%W1DICT("CASH")
 ..S MFUNC(NF,"TO")="TermOrd('1')"
 ..S MFUNC(NF,"BG")="lightgreen"
 ..S MFUNC(NF,"FG")="black"
 ..S MFUNC(NF,"IMG")="w4cash1.png"
 .;
 .;;I $$EMV^W4PRM'=1!'$$DLVCSR!$$TAKEAWAY^W3HZMST(JB)!'$$EMVNUM^W4POSEMV($$^W4MYDVN),$$^W4TABLET'=2 D
 .I $$^W4TABLET'=2 D
 ..I $G(@$$^W4PRM@("NOFASTCA")) Q
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("FASTCAPAY")
 ..I $$^W6 S MFUNC(NF)=$$^%W1DICT("CRCARD")
 ..S MFUNC(NF,"TO")="TermOrd('3')"
 ..S MFUNC(NF,"BG")="lightblue"
 ..S MFUNC(NF,"FG")="black"
 ..S MFUNC(NF,"IMG")="w4crcard1.png"
 .
 .I $$^W4CIBLKH,$$^W4TABLET'=2 D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("FASTCIBUS")
 ..I $$^W6 S MFUNC(NF)=$$^%W1DICT("CIBUS")
 ..S MFUNC(NF,"TO")="TermOrd('7')"
 ..S MFUNC(NF,"BG")="white"
 ..S MFUNC(NF,"FG")="green"
 .
 .I $G(@$$^W4PRM@("10BIS","USER"))'="",$$^W4TABLET'=2 D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("FASTTB")
 ..I $$^W6 S MFUNC(NF)=$$^%W1DICT("TENBIS")
 ..S MFUNC(NF,"TO")="TermOrd('10')"
 ..S MFUNC(NF,"BG")="white"
 .
 .I $$VCPREPAY^W4PRM,$$^W4TABLET'=2 D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("BONUSVC")
 ..S MFUNC(NF,"TO")="TermOrd('81')"
 ..S MFUNC(NF,"BG")="lightblue"
 .
 .I '$$^W6,$$KUP,$$^W4TABLET'=2,$G(@$$^W4PRM@("FASTASR")) D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("FASTASR")
 ..S MFUNC(NF,"TO")="TermOrd('4')"
 ..S MFUNC(NF,"BG")="lightpink"
 Q
 ;
 ;
CMNT2CUS ;
 S NF=NF+1
 N HD S HD="COMMENT2CUSTOM"
 I $$^W4MSL(NMB) S HD="COMMENT2ORDER"
 S MFUNC(NF)=$$^%W1DICT(HD)
 S MFUNC(NF,"TO")="Comment('<"_HD_"')"
 S MFUNC(NF,"BG")="white"
 S MFUNC(NF,"FG")="red"
 I $$^W4MSL(NMB) S MFUNC(NF,"WD")="20"
 Q
 ;
HZMMSK ;
 S NF=NF+1
 N HD S HD="HZMMSK"
 S MFUNC(NF)=$$^%W1DICT(HD)
 S MFUNC(NF,"TO")="HzmMsk()"
 S MFUNC(NF,"BG")="lightgreen"
 S MFUNC(NF,"FG")="darkgreen"
 Q
 ;
SAVEANDSHOWORD ;
 I $$^W6 Q
 I $$NEWLINES,$$NOSVSHOW^W4PRM Q
 S NF=NF+1
 N SHOWORD S SHOWORD=$$^%W1DICT("SAVEANDSHOWORD")
 I $$STAGE^W4HZMST($$HZM)=1 S SHOWORD=$$^%W1DICT("SAVEANDSHOW")
 ;;I '$$NEWLINES S SHOWORD=$$^%W1DICT("SHOWORD")
 I '$D(@$$^W4TMPORD@(1)) S SHOWORD=$$^%W1DICT("SEARCHORDER")
 S MFUNC(NF)=SHOWORD
 S MFUNC(NF,"TO")="SaveAndShowOrd()"
 I '$$NEWLINES S MFUNC(NF,"BG")="brown"
 I $$NEWLINES S MFUNC(NF,"BG")="darkgreen"
 S MFUNC(NF,"FG")="yellow"
 Q
 ;
SAVEANDEXIT ;
 ;;I $$SUPER^W3PRM Q
 ;
 S NF=NF+1
 N SHOWORD
 N WORD S WORD="PRINT"
 ;
 I $$DLVCSR,'$$NOCONTENT,+$$STAGE^W4HZMST($$HZM)=0!($$STAGE^W4HZMST($$HZM)=2) D  Q  ; --MISHLOHIM
 .N CODTS S CODTS=$$CODTS^W3HZMST(JB)
 .I $G(@$$^W4PRM@("NOWILLPY")) Q
 .
 .;;I '$$D^W4PIZUL($$GETP^%W1PRM("HZM")) D
 .D
 ..S MFUNC(NF)=$$^%W1DICT("WILLPAYCASH")
 ..S MFUNC(NF,"TO")="PaymInLocal('1')"
 ..D COLORTS(CODTS,1)
 ..
 ..I '$$NOCHK^W4POSPRM D
 ...S NF=NF+1
 ...S MFUNC(NF)=$$^%W1DICT("WILLPAYCHECK")
 ...S MFUNC(NF,"TO")="PaymInLocal('2')"
 ...D COLORTS(CODTS,2)
 ..
 ..;;I $$DLVMOUSE^W4PRM,'$$NODLVORD^W4PRM Q; -- 01.01.26 --> COMMENT
 ..
 ..I $G(@$$^W4PRM@("WILLPAYCA")) D
 ...S NF=NF+1
 ...S MFUNC(NF)=$$^%W1DICT("WILLPAYCA")
 ...S MFUNC(NF,"TO")="PaymInLocal('3')"
 ...D COLORTS(CODTS,3)
 ..
 ..I $$ISCR^W4L($$NMB^W3HZMST(JB)),$G(@$$^W4PRM@("WILLPAYASR")) D
 ...S NF=NF+1
 ...S MFUNC(NF)=$$^%W1DICT("WILLPAYASR")
 ...S MFUNC(NF,"TO")="PaymInLocal('4')"
 ...D COLORTS(CODTS,4)
 ;
 I $$SUPER^W3PRM!$$TAW^W4PRM Q
 I $$STAGE^W4HZMST($$HZM)=2 Q
 ;
 S WORD="PRINT" ; -- MISSADA
 I $$STAGE^W4HZMST($$HZM)=1 S WORD="SUBMIT"
 ;
 S MFUNC(NF,"TO")="SaveAndExit(this)"
 ;
 S SHOWORD=$$^%W1DICT(WORD)
 S MFUNC(NF)=SHOWORD
 S MFUNC(NF,"BG")="lightgreen"
 S MFUNC(NF,"FG")="black"
 Q
 ;
COLORTS(CODTS,KIND)
 I CODTS=KIND D
 .S MFUNC(NF,"BG")="red"
 .S MFUNC(NF,"FG")="white"
 Q
 ;
BACK2HEADER ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("BACK2ORDHEADER")
 S MFUNC(NF,"TO")="Back2OrdHeader()"
 S MFUNC(NF,"BG")="darkred"
 S MFUNC(NF,"FG")="white"
 Q
 ;
SAVEPRCORD ;
 I $$GETP^%W1PRM("STAGE")=1 D  Q
 .S NF=NF+1
 .S MFUNC(NF,"TO")="SaveAndShowOrd('2',this)"
 .S MFUNC(NF)=$$^%W1DICT("CHANGE2ORDER")
 .S MFUNC(NF,"BG")="lightgreen"
 .S MFUNC(NF,"FG")="black"
 ;
 S NF=NF+1
 S MFUNC(NF,"TO")="SaveAndShowOrd('1')"
 S MFUNC(NF)=$$^%W1DICT("SAVEANDSHOWOFRPRC")
 S MFUNC(NF,"BG")="lightgreen"
 S MFUNC(NF,"FG")="black"
 ;
 I $$NODLVORD^W4PRM!$$VVMSK^W4PRM D
 .S NF=NF+1
 .S MFUNC(NF,"TO")="SaveAndShowOrd('2')"
 .S MFUNC(NF)=$$^%W1DICT("CHANGE2ORDER")
 .S MFUNC(NF,"BG")="white"
 .S MFUNC(NF,"FG")="green"
 Q
 ;
 ;
SMALLFNC ;
 I '$$ORDSMALL,'$$ORDSMALLAIN,(UR<5&$$^W4AIN)!(UR<3&'$$^W4AIN) D  Q
 .;;Q:$D(@$$^W4TMPORD)<10&$$^W4AIN ; --> CMNT 24/03/21 
 .Q:'$D(@$$^W4TMPORD@(1))
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("SHOWORD")
 .S MFUNC(NF,"TO")="SmallShowOrd()"
 .S MFUNC(NF,"BG")="green"
 .S MFUNC(NF,"FG")="yellow"
 ;
 I $$ORDSMALL!$$ORDSMALLAIN D  Q
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("SHOWMENU")
 .I $$^W4AIN S MFUNC(NF)=$$^%W1DICT("UPDATE")
 .S MFUNC(NF,"TO")="SmallShowMenu()"
 .S MFUNC(NF,"BG")="green"
 .S MFUNC(NF,"FG")="yellow"
 .Q:$$ORDSMALLAIN
 .
 .I $$^W6 D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("DELETEORDER")
 ..S MFUNC(NF,"TO")="CancelOrd()"
 ..S MFUNC(NF,"BG")="red"
 ..S MFUNC(NF,"FG")="white"
 .
 .I $$GET^%W1PRM("CDKV"),'$$^W6 D
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("BACK2LASTGROUP")
 ..S MFUNC(NF,"TO")="SmallShowMenu('"_$$GET^%W1PRM("CDKV")_"')"
 ..S MFUNC(NF,"BG")="green"
 ..S MFUNC(NF,"FG")="yellow"
 .
 .Q:$$^W6
 .
 .S NF=NF+1
 .I '$$NEWLINES D
 ..S MFUNC(NF)=$$^%W1DICT("BACK")
 ..S MFUNC(NF,"BG")="red"
 ..S MFUNC(NF,"FG")="white"
 .
 .I $$NEWLINES D
 ..S MFUNC(NF)=$$^%W1DICT("PRINT")
 ..S MFUNC(NF,"BG")="lightgreen"
 ..S MFUNC(NF,"FG")="black"
 .
 .S MFUNC(NF,"TO")="SaveSmallOrder()"
 Q
 ;
 ;
MENUADDS ;
 N SHID S SHID=$$GETP^%W1PRM("SHID")
 I SHID="",$$GETP^%W1PRM("SHID0")'="" S SHID=$$GETP^%W1PRM("SHID0")
 ;;S ^AA("W4MENUBT","UR")=UR
 ;;S ^AA("W4MENUBT","W4OPWND")=$$^W4OPNWND
 ;;S ^AA("W4MENUBT","SHID")=SHID
 ;;I (UR=3&'$$^W4AIN),$$^W4OPNWND Q  ;*** 12.07.20 -> COMMENT
 ;
 I (UR=3&'$$^W4AIN)!(UR=4) D PGUPDN(UR)
 N STPAR0 S STPAR0=$$^W4RSTPAR
 ;
 I $$^W4AIN&(UR=4),'$$ORDSMALLAIN,'$$QAI1^W4PRM D
 .I $$^W4MULTY,STPAR0["~@@" Q
 .I $$^W4AIN,$L(SHID),$$NOMODST^W4HZORD(STPAR0) Q
 .N PAR S PAR=$P(STPAR0,"~",2) Q:'PAR
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("AIQN")
 .S MFUNC(NF,"TO")="parent.tfr.aig.QnEzat('EDQN')"
 .S MFUNC(NF,"BG")="white"
 .S MFUNC(NF,"FG")="green"
 
 I $E(SHID,1,2)="LV",UR=3!$$^W4AIN D
 .I $$^W4AIN,$$^W4SMALL,$L(SHID),$$NOMODST^W4HZORD(STPAR0) Q
 .I $$^W4AIN,$$^W4MULTY,$L(SHID),$$NOMODST^W4HZORD(STPAR0) Q
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("DELETEITEMFROMORDER")
 .S MFUNC(NF,"TO")="DelRow('"_SHID_"')"
 .S MFUNC(NF,"BG")="orange"
 .I $L($$GETP^%W1PRM("SHID0"))&'$L($$GETP^%W1PRM("SHID")) D
 ..S MFUNC(NF)=$$^%W1DICT("DELETEMAINITEM")
 ..S MFUNC(NF,"TO")="DelYesNoMain()"
 ..S MFUNC(NF,"BG")="red"
 .S MFUNC(NF,"FG")="black"
 .
 .I '$$^W4AIN,'$$^W4SMALL D
 ..N STPAR S STPAR=$$GET^%W1PRM("STPAR")
 ..N CD S CD=$P(STPAR,"~",2) Q:'CD
 ..N QN S QN=$P(STPAR,"~",5) Q:QN<2
 ..Q:'$$^W4EZAT(CD)
 ..S NF=NF+1
 ..S MFUNC(NF)=$$^%W1DICT("PARTDELETING")
 ..S MFUNC(NF,"TO")="parent.ord.PartDeleting('"_SHID_"','"_QN_"')"
 ..S MFUNC(NF,"BG")="orange"
 ..S MFUNC(NF,"FG")="black"
 
 I UR=3!(UR=5) D  ; *** WAS UR=5
 .D PGUPDN(UR)
 .
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("CANCELACTION")
 .S MFUNC(NF,"TO")="Exit()"
 .S MFUNC(NF,"BG")="white"
 .S MFUNC(NF,"FG")="red"
 ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("SUBMIT")
 S MFUNC(NF,"TO")="SubmitAdd()"
 S MFUNC(NF,"BG")="green"
 S MFUNC(NF,"FG")="white"
 Q
 ;
AICANCEL ;
 S MFUNC("EXIT")="CANCELALL"
 S MFUNC("EXIT","TO")="CancelYesNo()"
 D EXIT^W4SHEET("25%")
 D FUNC^W4SHEET("75%") ; --- SHOW FUNC
 Q
 ;
HNH ;
 I $$HZM D
 .N HZM S HZM=$$HZM
 .I $$SLKHNH^W4PAYVW(HZM)!$$SHNH1^W4PAYVW(HZM) S AHUZ=""
 N TOT S TOT=$$TOTORD^W3HZMST(JB) 
 N HNAH S HNAH=0 I AHUZ,TOT S HNAH=$J(TOT*AHUZ*.01,2,2)
 D FLDTOT("DISC<>"_$S(AHUZ="":" ",1:+AHUZ_"%"),"discont","iddiscont",HNAH,$G(SZFLD),"red","onClick=""ShowPswDisc()"" ")
 Q
 ;
DMSH ;
 N NMB S NMB=$$NMB
 ;
 I $$^W4MSL(NMB)!$$DMSHMSD^W4PRM!$$DMSHMSD^W3HZMST(JB),'$$^W4AIN D
 .N DMSH,DMSAH
 .S DMSAH=$$DMSAH^W3HZMST(JB)
 .D
 .. I $$HZM,$$CLOSE^W4HZMST($$HZM) Q
 .. I DMSAH="",$$^W4MSD(NMB) S DMSAH=$$DMSHMSD^W4PRM
 .. I $$TAKEAWAY^W3HZMST(JB)!$$TAWM^W4DLPK($$NMB) D
 ... S DMSAH="",DMSH=0 D PUT^W3HZMST(JB,"DMSH",DMSH)
 .. ;;S ^AA("W4MENUBT","DMSH1")=$G(DMSH)
 .. D PUT^W3HZMST(JB,"DMSAH",DMSAH)
 .
 .I $$^W4MSL(NMB) D
 .. S DMSH=$$DMSHMSD^W3HZMST(JB)
 .. ;;S ^AA("W4MENUBT","DMSH2")=$G(DMSH)
 .. I $$LMAM S DMSH=$J(DMSH*100/(100+$$AHMAM),2,2)
 .;
 .I $$^W4MSD(NMB) D
 .. I DMSAH?1N.E D
 ... N TOTORD S TOTORD=$$TOTORD^W3HZMST(JB)
 ... S DMSH=$J(TOTORD*DMSAH*.01,2,2)
 ... ;;S ^AA("W4MENUBT","DMSH3")=$G(DMSH)
 ... D PUT^W3HZMST(JB,"DMSH",DMSH)
 ... D PUT^W3HZMST(JB,"TSHL",TOTORD+DMSH-$$HNH^W3HZMST(JB))
 .
 .I '$G(DMSAH),'$G(DMSH) Q
 .W "<td>"
 .W $$^%W1DICT($S($$^W4MSD(NMB):"SRVFEES",1:"DLVPAY"),+DMSAH)
 .
 . W " <br />",!
 . W "<input type=""text"" dir=""LTR"" name=""dlvpay"" id=""iddlvpay"" "
 .  W " onClick=""ClickDlvPay()"" "
 . W " size=""6"" class=""botinp"" style=""color:green""/>",!
 .W "</td>",!
 Q
 ;
 ;
SAVE(STAM) ;
 N HZM
 S HZM=$$HZM
 N NMB S NMB=$$NMB
 ;
 ;;I NMB D ^W4KLFL(NMB)
 D PUT^%W3DEB("W4MENUBT-SAVE-1","HZM=HZM")
 ;
 I $$^W4ISORD(HZM),$D(^[$$^W3MAIN]TMPORD(JB))'=11,$$^W4HZFULL(HZM) D PUT^%W1PRM("HZM",HZM) Q HZM
 ;
 S NOPRINT=0
 I $$GETP^%W1PRM("NOPRINT") S NOPRINT=1
 ;
 N LAST S LAST=$$LASTI0^W3HZMST(JB)
 ;
 I HZM'<1,'$$CLOSE^W4HZMST(HZM) D
 .I $D(@$$^W4TMPORD@("MVC2")),'$$MVC2^W3HZMST(JB,LAST) D CLRMVC2^W3MVC
 ;
 I $$ADDMVC2^W3MVC
 ;
 S A=$$GETSUM^W3HZMST(JB,1)
 ;
 S HZM=$$^W4NEWHZ(JB,HZM,NOPRINT)
 ;
 D  ;I $$ZAHI^W4PRM=2 D
 .N N1 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,N1)) Q:N1=""  I N1 D
 ..I '$D(@$$^W4ORD@(HZM,"ST",N1)) D
 ...N MLZL,MLZBG S MLZL=$G(@$$^W4GL("P1MLZ")@(HZM))
 ...S MLZBG=$$GET1^W4SCREF(@$$^W4ORD@(HZM),"P1HZMS",1,"MKBL")
 ...I (MLZBG&$$MLZBGPAR^W4PRM)!(MLZL="") S MLZL=MLZBG
 ...N DV S DV=$$^W4MYDVN
 ...S @$$^W4ORD@(HZM,"ST",N1)=MLZL_"\"_$$^%L1TM($P($H,",",2))_"\"_DV_"\JB="_$G(JB)_"\"_$H
 ;
 D PUT^%W3DEB("W4MENUBT-SAVE-2","HZM=HZM")
 D KILL^%W1PRM("NOPRINT")
 ;
 ;;S ^AA("W4MENUBT-SAVE","HZM")=HZM
 ;
 D
 .I $$^W4ISORD(HZM) D PUT^%W1PRM("HZM",HZM),PUT^%W1PRM("LASTORD",HZM) Q
 .I '$$^W4ISORD(HZM),'$$DLVCSR D KORD(JB)
 Q HZM
 ;
 ;
CHKMIN(STAM) ;
 N HZM S HZM=$$HZM
 N NMB S NMB=$$NMB
 N TOTORD I $D(@$$^W4TMPORD)=11 S TOTORD=$$TOTORD^W3HZMST(JB)
 I $D(@$$^W4TMPORD)<11,HZM>0 S TOTORD=$$TOT^W4HZMST(HZM)
 I '$$DEL^W4DEL(HZM),$$BAR^W4DLPK(NMB),$$MINMHB^W4PRM,TOTORD'<0,TOTORD<$$MINMHB^W4PRM Q "ER:TOTORDLTMINBAR;"_$$MINMHB^W4PRM
 I '$$DEL^W4DEL(HZM),$$^W4MSD(NMB),$$MINMH^W4PRM,TOTORD'<0,TOTORD<$$MINMH^W4PRM Q "ER:TOTORDLTMIN1;"_$$MINMH^W4PRM
 N OK,MIN S OK=1
 ;
 I $$^W4MSL(NMB),'$$TAKEAWAY^W3HZMST(JB) D
 .I $G(HZM)>0,$$DEL^W4DEL(HZM) Q
 .S MIN=$$MHMIN^W3SP($$CITY^W3HZMST(JB))
 .I MIN,TOTORD'<0,TOTORD<MIN S OK="ER:TOTORDLTMIN1;"_MIN
 ;
 Q OK
 ;
 ;
PRINTBON(PRM) ;
 N HZM,PART,P1HZMET,LOCAL,NOPCMDB
 S HZM=$P(PRM,";")
 S PART=$P(PRM,";",2)
 S LOCAL=$P(PRM,";",3)
 S NOPCMDB=1-$P(PRM,";",4)
 ;
 I 'HZM Q -1
 I $D(@$$^W4ORD@(HZM))<11 Q -2
 ;
 S P1HZMET=""
 S P1HZMET("ETEK")=$S($G(PART):"LAST",1:"")
 I $$^W4HZMH(HZM) S P1HZMET("ETEK")=2
 N NMB S NMB=$$NMB^W4HZMST(HZM)
 I LOCAL D PUT^%W1PRM("PRINTLOCAL",1)
 ;
 D ^W4HZMPC
 ;
 D KILL^%W1PRM("PRINTLOCAL")
 N DT,TM S DT=+$H,TM=$P($H,",",2)
 S @$$^W4GL("W4BONTIM")@(DT,TM)=HZM_"\"_$$GETP^%W1PRM("MLZR")_"\"_$$^W4MYDVN
 Q 1
 ;
 ;
MISC(NOM) ;
 S MFUNC(NOM)=$$^%W1DICT("MISC")
 S MFUNC(NOM,"BG")="orange"
 S MFUNC(NOM,"FG")="black"
 S MFUNC(NOM,"TO")="Misc()"
 Q
 ;
HZMH(STAM) ;
 Q $$HZMH^W3PRCOFR(JB)
 ;
KORD(HZ) ;
 D KORD^W4NEWHZ(HZ)
 Q
 ;
PG(UR) ;
 D TMPS
 Q $G(@TMPS@(UR,"PG"))
 ;
LAST(UR) ;
 D TMPS
 Q $G(@TMPS@(UR,"LAST"))
 ;
SETLAST(UR,LAST) ;
 Q:'$L($G(UR))  Q:UR=0  Q:'$D(LAST)
 D TMPS
 S @TMPS@(UR,"LAST")=LAST
 Q
 ;
PGUPDN(UR) ;
 I $$ORDSMALLAIN Q
 N STPAR S STPAR=$$GETP^%W1PRM("STPAR")
 N CD S CD=$$CD^W3HZMST(STPAR)
 I $$^W4PIZZA(CD),UR>2 Q
 ;
 N TMPS D TMPS
 I $G(@TMPS@(UR,"LAST"))'="END",'$$DLVNPR D
 .I UR<3,$$GRITVW^W4PRM Q
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PGDN")
 .I UR["C" D  S LAB="SHOWFNC" Q ; -- COMMENTS
 ..S MFUNC(NF,"BG")="white"
 ..S MFUNC(NF,"FG")="green"
 .S MFUNC(NF,"TO")="PageDown()"
 ;
 I $G(@TMPS@(UR,"PG"))'=1!$$^W4SMALL D
 .I UR<3,$$GRITVW^W4PRM Q
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PGUP")
 .S MFUNC(NF,"TO")="PageUp()"
 Q
 ;
 ;
PGDN(PRM) ;
 N LAST,PG,UR
 D TMPS
 S UR=$$UR Q:UR=0!(UR?.P) "UR"
 S PG=$$PG(UR)
 S:'PG PG=1
 S LAST=$$LAST(UR)
 I LAST="END" Q "END"
 S @TMPS@(UR,"LAST",PG)=LAST
 S @TMPS@(UR,"BEG",PG)=$G(@TMPS@(UR,"BEG"))
 D SETLAST(UR,LAST)
 S PG=PG+1
 S @TMPS@(UR,"PG")=PG
 S @TMPS@(UR,"BEG",PG)=LAST
 Q +LAST
 ;
PGUP(PRM) ;
 N LAST,PG,N
 D TMPS
 S UR=$$UR Q:UR=0!(UR?.P) "UR"
 S PG=$$PG(UR)
 I PG<2 Q "START"
 S @TMPS@(UR,"PG")=PG-1
 S @TMPS@(UR,"LAST")=$G(@TMPS@(UR,"LAST",PG-2))
 S @TMPS@(UR,"BEG")=$G(@TMPS@(UR,"BEG",PG-1))
 S LAST=$$LAST(UR)
 Q +LAST
 ;
TMPS ;
 S TMPS="^[$$^W3MAIN]TMPS(JB)"
 Q
 ;
UR(STAM) ;
 Q $$UR^W4MENU
 ;
URMENU(STAM) ;
 D TMPS
 N A S A=$G(@TMPS@("URMENU"))
 I A="" S A=$$UR
 Q A
 ;
 ;
SETUR(UR) ;
 D SETUR^W4MENU(UR)
 Q
 ;
 ;
TOPLEVEL(UR)
 I UR=1!(UR=2&$$ONEGR^W4MENU)!(UR=2&$$GRITVW^W4PRM) Q 1
 Q 0
 ;
 ;
DELMAIN(STAM)
 N SHID0 S SHID0=$$GETP^%W1PRM("SHID0") I $E(SHID0,1,3)'="LV0" Q 0
 ;
 I $$^W4AIN D
 .K @$$^W4TMPORD
 .D ORDIT2ORD
 ;
 D DELROW^W4HZORD(SHID0)
 D V3K
 I $$^W4SMALL D PUT^%W1PRM("SMALLSHOW","ORD")
 Q 1
 ;
 ;
CANCELAI(STAM)
 D KILL^%W1PRM("SHID0")
 D KILL^%W1PRM("STPAR0")
 D KILL^%W1PRM("STPAR00")
 D KILL^%W1PRM("COMMENT0")
 ;
 K @$$^W4TMPORD@("OLD")
 K ^[$$^W3MAIN]TMPORDB(JB) ; -- 09/03/18
 ;
 D ORDIT2ORD
 ;
 D VOZVR3
 I $$^W4SMALL D PUT^%W1PRM("SMALLSHOW","ORD")
 Q 1
 ;
 ;
EDAIN(STAM) ;
 N SHID0 S SHID0=$$GET^%W1PRM("SHID0")
 I $E(SHID0,1,3)="LV0" Q 1
 Q 0
 ;
 ;
SAVEAI(CNC) ;
 N OK S OK=1
 I $G(CNC) K @$$^W4TMPORD
 ;
 N STPAR40 S STPAR40=$$GETP^%W1PRM("STPAR40")
 I STPAR40?1"A"1N.E,'$G(CNC) D  I OK'=1 Q OK
 .S OK=$$BDIKA ; -- VIBOR IZ VSEH GRUP ?
 ;
 D VOZVR3
 Q 1
 ;
 ;
VOZVR2 ;
 D VOZVR2^W4MENU
 Q
 ;
 ;
VOZVR3 ;
 N TMPORD,TMPS,SHID0,OK
 ;
 I '$$^W4AIN G V3K
 ;
 S SHID0=$$GETP^%W1PRM("SHID0")
 ;
 N STPAR40 S STPAR40=$$GETP^%W1PRM("STPAR40")
 D PUT^%W3DEB("W4MENUBT-VOZVR3","STPAR40=STPAR40&SHID0=SHID0")
 ;
 ;
 D RESTIT
 I $D(@$$^W4MAIN("TMPORDIT"))#2 D
 .S @$$^W4TMPORD=$G(@$$^W4MAIN("TMPORDIT"))
 ;
 I STPAR40?1"A"1N.E,'$$EDAIN D SAVENEW G V3K
 ;
 I $$EDAIN D SAVEAIED G V3K
 ;
 D ORDIT2ORD
 ;
V3K D KILL3
 S @TMPS@("UR")=2
 D PUT^%W1PRM("URMENU",2)
 Q
 ;
 ;
RESTIT ;
 I $P($G(@$$^W4MAIN("TMPORDIT")),"~")?.P D
 .N HD S HD=$$GET^W4TMPHD
 .S ^ERHZM($$^W4DZ,"RESTIT",$P($H,",",2))=JB_"\"_$G(@$$^W4MAIN("TMPORDIT"))_"\"_HD
 .I HD'="" S @$$^W4MAIN("TMPORDIT")=HD
 ;
 I $D(@$$^W4MAIN("TMPORDIT"))<10!($$GETP^%W1PRM("WASTOAI")=1),$D(@$$^W4TMPORD@("OLD"))>9 D
 .K @$$^W4MAIN("TMPORDIT") ; -- 1/12/16
 .M @$$^W4MAIN("TMPORDIT")=@$$^W4TMPORD@("OLD")
 .K @$$^W4TMPORD@("OLD") ; -- 17/11/16
 ;
 I $$GETP^%W1PRM("WASTOAI")=1 D KILL^%W1PRM("TOAI")
 Q
 ;
 ;
BDIKA(STAM) ;
 N OK S OK=1 K M,MN
 N STPAR0 S STPAR0=$$^W4RSTPAR
 ;
 N PAR0 S PAR0=$$CD^W3HZMST(STPAR0)
 I PAR0="" Q 1
 N QN0 S QN0=+$$QN^W3HZMST(STPAR0)
 D SETM(PAR0) I '$D(MN) Q 1
 ;
 N I,A,SET,CD
 F I=1:1 Q:'$D(@$$^W4TMPORD@(I))  D
 .S A=$G(^(I)) Q:$$CDSTC^W3HZMST(JB,I)  Q:$$CDSTA^W3HZMST(JB,I)
 .I $$LVST^W3HZMST(JB,I)'=0 Q
 .I $$QNR^W3HZMST(JB,I)<0 Q
 .S CD=$$CDST^W3HZMST(JB,I)
 .S SET=$$SET(PAR0,CD) Q:SET=""
 .S M(SET)=$G(M(SET))+$$ITRAST^W3HZMST(JB,I)
 ;
 N QNMAX,NOM
 ;
 S NOM="" F  S NOM=$O(MN(NOM)) Q:NOM=""  D
 .S SET=MN(NOM) Q:SET=""
 .N EQ S EQ=$$EQ^W3SET(SET)
 .S QNMAX=$$QNMAXN^W3SET(SET)
 .I '$$^W4MULTY S QNMAX=QNMAX*QN0
 .;
 .I '$$NOCHKAI^W4PRM,+$G(M(SET))=0 S OK=$S(OK=1:"",1:OK)_SET_":0:"_EQ_";" Q
 .I '$$NOCHKAI^W4PRM,QNMAX,$G(M(SET))<QNMAX,QNMAX<5 S OK=$S(OK=1:"",1:OK)_SET_":.5:"_EQ_":"_QNMAX_";" Q
 .I QNMAX,$G(M(SET))>QNMAX,EQ<2 S OK=$S(OK=1:"",1:OK)_SET_":2:"_EQ_":"_QNMAX_";" Q
 .I QNMAX,$G(M(SET))<QNMAX,EQ=1 S OK=$S(OK=1:"",1:OK)_SET_":3:"_EQ_":"_QNMAX_";" Q
 .I QNMAX,$G(M(SET))<QNMAX,EQ=2 S OK=$S(OK=1:"",1:OK)_SET_":3:"_EQ_":"_QNMAX_";" Q
 ;
 Q OK
 ;
 ;
SETM(PRT) ;
 N N2,SET,SETOK,NG,NOM S SETOK="" K MN
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 F NG="P1EZA","P1EZT" D  Q:$D(MN)
 .I $D(@$$^W4GL(NG)@(PRT)) D
 ..S N2="" F  S N2=$O(@$$^W4GL(NG)@(PRT,N2)) Q:N2=""  D
 ...S NOM=$G(^(N2))
 ...S SET=$E(N2,2,20) Q:SET=""  Q:$D(@$$^W4GLSET($G(HZM))@(SET))<10
 ...S MN(NOM)=SET
 Q
 ;
SET(PRT,CD) ;
 N N2,SET,SETOK S SETOK=""
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 I $D(@$$^W4GL("P1EZA")@(PRT)) D
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZA")@(PRT,N2)) Q:N2=""  I N2?1"A"1N.E D  Q:SETOK
 ..S SET=$E(N2,2,20) Q:'SET
 ..I $D(@$$^W4GLSET(HZM)@(SET,CD)) S SETOK=SET
 ;
 I SETOK Q SETOK
 ;
 I $D(@$$^W4GL("P1EZT")@(PRT)) D
 .S N2="" F  S N2=$O(@$$^W4GL("P1EZT")@(PRT,N2)) Q:N2=""  I N2?1"A"1N.E D  Q:SETOK
 ..S SET=$E(N2,2,20) Q:'SET
 ..I $D(@$$^W4GLSET(HZM)@(SET,CD)) S SETOK=SET
 ;
 Q SETOK
 ;
 ;
ORDIT2ORD ;
 D RESTIT
 ;
 I $D(@$$^W4MAIN("TMPORDIT")) D
 .N RES S RES=$$^W4RSTEND($$^W4TMPORD,$$^W4MAIN("TMPORDO"))
 .K @$$^W4TMPORD ; -- 17/11/16
 .M @$$^W4TMPORD=@$$^W4MAIN("TMPORDIT")
 .K @$$^W4MAIN("TMPORDIT")
 .K @$$^W4TMPORD@("OLD")
 Q
 ;
 ;
RESTTMPORD ;
 Q
 ;
ISSTPAR0(STPAR0)
 Q $$ISSTPAR0^W4RSTPAR(STPAR0)
 ;
RESTSTPAR0(STAM) ;
 N FIRSTST,N,A S FIRSTST=""
 S N="" F  S N=$O(@$$^W4MAIN("TMP")@(N)) Q:N=""  S A=$G(^(N)) I $P(A,"~")=0,$P(A,"~",15)["^" S FIRSTST=A Q
 N STPAR0 S STPAR0=$$^W4RSTPAR
 I '$$ISSTPAR0(STPAR0) S STPAR0=$TR($P(FIRSTST,"~",15),"^","~")
 Q STPAR0
 ;
RSTPAR0(STAM) ;
 Q $$^W4RSTPAR
 ;
URA(SHL) ;
 N URA S URA=$P(A,"~")
 N LASTUR S LASTUR=$P($G(@TMPORD@(+SHL)),"~")
 I URA'>LASTUR,URA<2 S $P(A,"~")=URA+1
 S URAO=URA
 Q
 ;
 ;
SAVENEW ;
 ;
 N TMPORD S TMPORD=$$^W4TMPORD
 K @$$^W4MAIN("TMP")
 M @$$^W4MAIN("TMP")=@TMPORD
 K @TMPORD
 ;
 D ORDIT2ORD
 ;
 N LAST S LAST=$O(@TMPORD@(9999),-1)
 N STPAR0 S STPAR0=$$RESTSTPAR0
 D PUT^%W3DEB("W4MENUBT-SAVENEW","STPAR0=STPAR0")
 I '$$ISSTPAR0(STPAR0) G SAVENEWE
 ;
 D PROCQN0
 ;
 N QN0 S QN0=$P(STPAR0,"~",5)
 I 'QN0 G SAVENEWE
 ;
 ;;S ^AA("W4MENUBT-SAVENEW","STPAR0")=STPAR0 ; ***
 S @TMPORD@(LAST+1)=STPAR0
 ;
 I $$MANA^W4PRM=1,'$D(@TMPORD@(LAST+1,"MANA")),$P(STPAR0,"~")=0 D
 .N MANA,CD S CD=$P(STPAR0,"~",2)
 .S MANA=$$DEFMANA^W4P(CD) Q:'MANA
 .S @TMPORD@(LAST+1,"MANA")=MANA
 ;
 D SETHNHSHAA^W3HZMST(LAST+1)
 S LAST=LAST+1
 ;
 N CMNT0 S CMNT0=$$SPA^%L1FRM($$GETP^%W1PRM("COMMENT0"))
 N CD0 S CD0=$$CD^W3HZMST(STPAR0)
 N HRA S HRA=$$SPA^%L1FRM($$HRA^W4P(CD0))
 ;
 I '$L(CMNT0),$L(HRA) D
 .S CMNT0="1~"_CD0_"-C0~"_HRA
 ;
 I CMNT0'="" D
 .S @TMPORD@(LAST+1)=CMNT0
 .S LAST=LAST+1
 ;
 N MANA,SHL
 N QN1 S QN1=""
 ;
 N MULTY S MULTY=$$^W4MULTY
 N I F I=1:1 Q:'$D(@$$^W4MAIN("TMP")@(I))  D
 .N A S A=$G(^(I))
 .S SHL=LAST+I
 .D URA(SHL-1)
 .D QNMULTY
 .S @TMPORD@(SHL)=A
 .
 .I $P(A,"~",2)["-C" D
 ..N LVC S LVC=$P($G(^(SHL-1)),"~")
 ..I 'LVC S LVC=1
 ..S $P(^(SHL),"~")=LVC
 .
 .I $D(@$$^W4MAIN("TMP")@(I,"GLIST"))#2 D
 ..S @TMPORD@(SHL,"GLIST")=@$$^W4MAIN("TMP")@(I,"GLIST")
 .
 .D MANA(I,SHL)
 ;
SAVENEWE K @$$^W4MAIN("TMP")
 Q
 ;
 ;
SAVEAIED ;
 ;
 N SHID0,SH,SH1,I,K
 S SHID0=$$GETP^%W1PRM("SHID0")
 N TMPORDIT S TMPORDIT=$$^W4MAIN("TMPORDIT")
 N TMPORD S TMPORD=$$^W4TMPORD
 ;
 K @$$^W4MAIN("TMP")
 M @$$^W4MAIN("TMP")=@TMPORD
 K @TMPORD
 ;
 S SH=$E(SHID0,4,6)
 I $P($G(@TMPORDIT@(SH)),"~",10)'=SH D
 .N N S N="" F  S N=$O(@TMPORDIT@(N)) Q:N=""  Q:$P($G(^(N)),"~",10)=SH
 .S SH=N
 ;
 S SH1=9999
 ;
 D RESTIT
 ;
 I $D(@TMPORDIT) D  ; -- HELEK KODEM SHEL HAZMANA
 .S @TMPORD=$G(@TMPORDIT) ; -- HEADER
 .F I=1:1:SH-1 M @$$^W4TMPORD@(I)=@TMPORDIT@(I) D
 ..D ^W4SRVTO(TMPORDIT,I,$$^W4TMPORD,I)
 .F I=SH+1:1 Q:'$D(@TMPORDIT@(I))  Q:$P($G(^(I)),"~")=0
 .I $D(@TMPORDIT@(I)) S SH1=I
 ;
 D PUT^%W3DEB("W4MENUBT-SAVEAIED","SH1=SH1")
 ;
 N LAST S LAST=+SH
 N STPAR0 S STPAR0=$$RESTSTPAR0
 I '$$ISSTPAR0(STPAR0) G SAVEAIED1
 ;
 N MULTY S MULTY=$$^W4MULTY
 D PROCQN0
 N CD0 S CD0=$P(STPAR0,"~",2)
 N QN0 S QN0=$P(STPAR0,"~",5)
 ;
 S @TMPORD@(LAST)=STPAR0
 D SETHNHSHAA^W3HZMST(LAST)
 ;
 D ^W4SRVTO(TMPORDIT,LAST,TMPORD,LAST)
 ;
 N CMNT0 S CMNT0=$$GETP^%W1PRM("COMMENT0")
 I CMNT0'="" D
 .S @TMPORD@(LAST+1)=CMNT0
 .S LAST=LAST+1
 ;
 N SHL
 N I F I=1:1 Q:'$D(@$$^W4MAIN("TMP")@(I))  D
 .N SHL S SHL=LAST+I
 .N A S A=$G(^(I))
 .K @TMPORD@(SHL)
 .M @TMPORD@(SHL)=@$$^W4MAIN("TMP")@(I)
 .D URA(SHL-1)
 .D QNMULTY
 .S @TMPORD@(SHL)=A
 .D ^W4SRVTO($$^W4MAIN("TMP"),I,TMPORD,SHL)
 .I MULTY D MRGMULTY(SHL,QN0,I)
 .D MANA(I,SHL)
 ;
SAVEAIED1 ;
 S K=$O(@$$^W4TMPORD@(99999),-1)
 ;
 F I=SH1:1 Q:'$D(@TMPORDIT@(I))  D
 .S K=K+1 M @$$^W4TMPORD@(K)=@TMPORDIT@(I)
 .D ^W4SRVTO(TMPORDIT,I,$$^W4TMPORD,K)
 ;
 I $G(@TMPORDIT@("SCRY"))'="" S @$$^W4TMPORD@("SCRY")=@TMPORDIT@("SCRY") ; --- 10/12/17
 ;
 K @TMPORDIT
 K @TMPORD@("OLD")
 K @$$^W4MAIN("TMP")
 Q
 ;
 ;
MRGMULTY(SH,QN0,I)
 N MRG S MRG=$G(@TMPORD@("MRG",SH)) Q:'MRG
 S @TMPORD@("MRG",SH)=MRG*QN0
 Q
 ;
QNMULTY ;
 N QN S QN=$P(A,"~",5) Q:'QN
 N QNO S QNO=QN
 ;
 N LV S LV=$P(A,"~")
 ;
 I QN["*" S QN=$P(QN,"*",$L(QN,"*"))
 ;
 I QNO'["*",LV=2,QN,$G(QN1),QN\QN1*QN1=+QN D
 .S QN=QN\QN1
 ;
 I MULTY D
 .I LV=1,QN S QN1=QN,QN=QN0_"*"_QN1 Q
 .I LV=2,$G(QN1),QN S QN=QN0_"*"_QN1_"*"_QN Q
 ;
 I 'MULTY D
 .I LV=1,QN S QN1=QN
 .I LV=1,QN,'$$^W4EZAT(CD0) S QN=QN0_"*"_QN Q
 .I LV=2,$G(QN1),QN S QN=QN1_"*"_QN Q
 ;
 D
 .I QNO["|",QN'["|" S QN=QN_"|"_$P(QNO,"|",2) Q
 .I QNO[":",QN'[":" S QN=QN_":"_$P(QNO,":",2) Q
 ;
 S $P(A,"~",5)=QN
 Q
 ;
 ;
MANA(I,SHL)
 N MANA
 S MANA=$G(@$$^W4MAIN("TMP")@(I,"MANA"))
 I 'MANA S MANA=$$^W4DMANA(SHL,TMPORD)
 ;;I MANA,'$$CDSTC^W3HZMST(JB,SHL),'$$CDSTA^W3HZMST(JB,SHL) D
 I MANA,$$LVST^W3HZMST(JB,SHL)=1,'$$CDSTC^W3HZMST(JB,SHL),'$$CDSTA^W3HZMST(JB,SHL) D
 .S @TMPORD@(SHL,"MANA")=MANA
 Q
 ;
VOZVR4 ;
 D KILL4
 S @TMPS@("UR")=3
 Q
 ;
VOZVR5 ;
 N TMPORD,TMPS
 D TMPS K @TMPS@(5)
 D PUT^%W1PRM("SHID4","")
 D KILL^%W1PRM("STPAR4")
 D KILLTMPCI(4)
 D PUT^%W1PRM("SHID","")
 D KILL^%W1PRM("STPAR")
 D KILL^%W1PRM("DELITM")
 D KILL^%W1PRM("CDCMNT")
 D KILL^%W1PRM("CMNT")
 D KILL^%W1PRM("W4ABC")
 D KILL^%W1PRM("TOOLD")
 S @TMPS@("UR")=4
 D PUT^%W1PRM("URMENU",4)
 Q
 ;
VOZVRC ;
 N UR S UR=+$$UR ; -- D RESTUR^W4SCASK ?
 I 'UR D RESTUR^W4SCASK
 D KILLTMPCI(UR)
 D SETUR(UR)
 Q
 ;
KILL3 ;
 D KILL3^W4MENU
 Q
 ;
KILL4 ;
 D KILL4^W4MENU
 Q
 ;
TMPSNEW ;
 D TMPS
 N UR S UR=$G(@TMPS@("UR"),1)
 N PG S PG=$G(@TMPS@(UR,"PG"),1)
 S @TMPS@(UR,"LAST")=$G(@TMPS@(UR,"LAST",PG))
 D KILLTMPCI(UR)
 Q
 ;
KILLTMPCI(UR) ;
 K ^[$$^W3MAIN]TMPS(JB,UR_"C")
 Q
 ;
PCHSB(HZM) ;-- PRINT BILL
 N (JB,%ARG,%REM,HZM)
 S ARGHSBRKZ=""
 I HZM[";" S ARGHSBRKZ=$P(HZM,";",2),HZM=$P(HZM,";")
 S HZM=$G(HZM) I 'HZM Q 0
 ;
 I $D(@$$^W4ORD@(HZM))'=11 Q 0
 ;
 S HSBENG=$$GETP^%W1PRM("HSBENG")
 I 'HSBENG K HSBENG
 D KILL^%W1PRM("HSBENG")
 ;
 N TMP D TMP^W4TMPORD
 ;
 S RES=1
 I $$^W4ISORD(HZM),$$BSL^W4PRM D
 .N GL S GL=$$^W4ORD_"(HZM)"
 .I $D(@TMP)=11 S GL=TMP
 .S RES=$$^WBINVC(HZM)
 ;
 I $$^W4ISORD(HZM) D
 .I $$TSHL^W4HZMST(HZM)>0 D IGUL(HZM,1)
 .I $$RESTORAN^W4PRM D ^W4RSTRN(95,HZM)
 .I $G(@$$^W4PRM@("CONCEPTIC")) D ^W4CONC(95,HZM)
 ;
 S P1HZHB1=1,SHM="HB1",ITS=3,IET="ETHB1"
 ;
 K P1HZTM,P1HZHB,P1HZHB2,P1HZHB3 D P1^W4HZTM K P1HZHB1
 ;
 S @TMP@("HSB")=$H
 S @$$^W4ORD@(HZM,"HSB")=$H
 D PUT^W4HZMST(HZM,"HESH",$$T^%L1TIME($H))
 Q +HZM
 ;
 ;
IGUL(HZM,PRHZ) ;
 I $$^W4CLOSE(HZM) Q
 N TSHL,HNH2,HNH
 S TSHL=0
 I $$D^W3TMPORD(JB)'=11!$G(PRHZ),$G(HZM)>0 S TSHL=$$TSHL^W4HZMST(HZM)
 I '$G(PRHZ),$$D^W3TMPORD(JB)=11!($G(HZM)<1) S TSHL=$$CURTSHL^W4HZMST(HZM)
 I $G(PRHZ) S HNH=$$HNH^W4HZMST(HZM)
 I '$G(PRHZ) S HNH=$$HNH^W4HZORD(HZM)
 ;
 D ^W4IGUL
 D
 .D PUT^W4HZMST(HZM,"HNH",HNH)
 .D PUT^W4HZMST(HZM,"HNH2",HNH2)
 .D PUT^W4HZMST(HZM,"TSHL",TSHL)
 .
 .D PUT^W3HZMST(JB,"TSHL",TSHL)
 .D PUT^W3HZMST(JB,"HNH",HNH)
 .D PUT^W3HZMST(JB,"HNH2",HNH2)
 Q
 ;
 ;
AHUZ(STAM) ;
 N AH,CODL,HZM,NMB
 S HZM=$$HZM
 S NMB=$$NMB
 I $$^W4ISORD(HZM),$$^W4CLOSE(HZM) Q $$HNHAH^W4HZMST(HZM)
 ;
 I $$D^W3TMPORD(JB)=11,$$AHUZ^W3HZMST(JB)?."-"1N.E Q $$AHUZ^W3HZMST(JB)
 ;
 S AH=$$AH^W4L(NMB)
 ;
 S CODL=$$CODE^W3HZMST(JB)
 I CODL["~" S CODL=$P(CODL,"~")
 I CODL["!" S CODL=$P(CODL,"!")
 ;
 I '$G(CODL) G AHUZTAW
 N AH1 S AH1=AH
 S AH=$$AH^W4L(CODL)
 I AH="" D
 .N CODLR S CODLR=$G(@$$^W4GL("P1EZL")@(CODL))
 .I CODLR S AH=$$AH^W4L(CODLR)
 I AH<AH1 S AH=AH1
AHUZTAW ;
 I $$TAWM^W4DLPK(NMB) D
 .N AHTAW S AHTAW=$$TAWMSLH^W4PRM
 .I AHTAW>AH S AH=AHTAW
 ;
 I $$^W4PRMAHP(NMB) S AH="" ; -- 23/08/17
 Q AH
 ;
HZM(STAM) ;
 Q $$GETP^%W1PRM("HZM")
 ;
NMB(STAM) ;
 Q $$GET^%W1PRM("NMB")
 ;
USPRT(STAM) ;
 N NMB S NMB=$$NMB^W3HZMST(JB)
 I $$^W4POSMSK(NMB) Q 0
 I $$WASPAYPART^W4HZMST($$HZM) Q 0
 I $$UR>2 Q 0
 Q 1
 ;
ORDSMALL(STAM) ;
 Q $$ORDSMALL^W4MENU
 ;
ORDSMALLAIN(STAM) ;
 Q $$ORDSMALLAIN^W4MENU
 ;
POPUP(STAM) ;
 I $L($G(%ARG("SOPT"))) Q 1
 Q 0
 ;
NEWLINES(STAM) ;
 N TMPORD S TMPORD=$$^W4TMPORD
 N NEWLN S NEWLN=0
 N HZM S HZM=$$HZM
 I $D(@TMPORD@("NEW")) S NEWLN=.5
 I $D(@TMPORD@("NEW","FIRE")) S NEWLN=2
 N LAST S LAST=$O(@TMPORD@(99999),-1)
 N I S I=LAST+1 F  S I=$O(@TMPORD@(I),-1) Q:I=""  I I D  Q:NEWLN
 .I $$QNST^W3HZMST(JB,I),'$$NOMOD^W3HZMST(JB,I) S NEWLN=2
 Q NEWLN
 ;
DELNEWLINES(STAM) ;
 N TMPORD S TMPORD=$$^W4TMPORD
 N OKDEL S OKDEL=0
 N I F I=1:1 Q:'$D(@TMPORD@(I))  Q:'$$NOMOD^W3HZMST(JB,I)&$$QNST^W3HZMST(JB,I)
 N EX S EX=0
 I '$$NOSVNOMOD(I) Q OKDEL
 N I1 F I1=I:1 Q:'$D(@TMPORD@(I1))  D
 .K @TMPORD@(I1) S OKDEL=1
 .F II="ST","HNHP" K @TMPORD@(II,I1)
 Q OKDEL
 ;
NOSVNOMOD(I)
 N EX S EX=0
 N I1 F I1=I:1 Q:'$D(@TMPORD@(I1))  D
 .N II F II="MVFROM","MVTO" I $D(@TMPORD@(II,I1)) S EX=1 Q
 Q EX
 ;
DLVCSR(STAM) ;
 I $$^W6 Q 0
 Q $$DLV^W4DLVCSR
 ;
TAW(STAM) ;
 ;;I $$SCANER^W4PRM Q 1
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 I 'NMB Q $$MTAW^W4MTAW
 Q $$TAW^W4MSD(NMB)
 ;
FAST(STAM) ;
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 I 'NMB Q $$MTAW^W4MTAW
 Q $$FAST^W4MTAW(NMB)
 ;
KUP(STAM) ;
 I $$POS^W4MTAW&$$^W4MSD($$GETP^%W1PRM("NMB")) Q 1
 Q 0
 ;
BAR(NMB) ;
 Q $$BAR^W4DLPK(NMB)
 ;
SCANER(STAM) ;
 Q $$SCANER^W4HZTFR
 ;
PROCQN0 ;
 N QN0 S QN0=$P(STPAR0,"~",5)
 I QN0["/" D
 .S $P(STPAR0,"~",5)=$P(QN0,"/",2)
 Q
 ;
NOAI(STAM) ;
 I $L($$^W4RSTPAR) Q 1
 I $L($$GETP^%W1PRM("SHID0")) Q 1
 I $L($$GETP^%W1PRM("STPAR40")) Q 1
 I $L($$GETP^%W1PRM("SHID40")) Q 1
 Q 0
 ;
NOFUNC(STAM) ;
 I $G(%ARG("NOFUNC")) Q 1
 I $$GETP^%W1PRM("NOFUNC") Q 1
 Q 0
 ;
MVFROM(STAM) ;
 N OK S OK=0
 I $D(@$$^W4TMPORD("MVFROM")) D
 .N N S N="" F  S N=$O(@$$^W4TMPORD@("MVFROM",N)) Q:N=""  D  Q:OK
 ..I N,'$$WASHZ^W3HZMST(JB,N) S OK=1
 Q OK
 ;
NOPRINT(DIV) ;
 I $G(DIV)="" Q 0
 Q $G(@$$^W4PRM@("NOPRINT",DIV))
 ;
INPCODE ;
 Q:$$^W6
 Q:$$^W4ZAG
 I $$^W4TABLET,$$INPCODE^W4PRM<2 Q
 ;
 N HZM S HZM=$$HZM
 N NMB S NMB=$$NMB^W3HZMST(JB)
 I $$TLMTN^W4L(NMB) Q
 ;
 W "<tr>"
  W "<td>"
   W "<table dir="""_$$^%W1DIR_""">",!
    W "<tr style=""font-weight:bold"
     I $$DOPOPT^W4PRM W ";height:"_$$^W4KF(50)_"px"
     W """ "
    W ">"
     ;;I $$^W4MSD(NMB),$$COLFN>11,'$$^W4AIN W "<td>&nbsp;</td>"
     W "<td width=""30%"">"
      D
      .I '$$INPCODE^W4PRM Q
      .I $$GETP^%W1PRM("SCANER") Q
      .I $$HIDEBTN Q
      .D INPCD 
     W "</td>"
     ;
     N SMTB S SMTB=0
     I $$DOPOPT^W4PRM,HZM>0,'$$HZM^W4MSL(HZM),'$$NEWLINES,$$NMB^W4HZMST(HZM)'=$$TBDEL^W4PRM D
     .W "<td width=""25%"">&nbsp;</td>" S SMTB=1
     .I $$TBDEL^W4PRM D 
     ..D BTN("MVIT2TBDEL","MvIt2TbDel('"_HZM_"')","red;black")
     ..W "<td width=""10%"">&nbsp;</td>"
     .D BTN("MOVEALLTABLETOFREE","Mv2Tbl('"_HZM_"')","pink;black")
     ;
     I $$JUNCORD^W4PRM,HZM>0,'$$HZM^W4MSL(HZM),'$$NEWLINES D
     .W "<td width=""25%"">&nbsp;</td>" S SMTB=1
     .D BTN("JUNCORD","JuncOrd('"_HZM_"')","red;black")
     W "</tr>",!
   W "</table>",!
  W "</td>",!
  ;
  I $$JUMPTBL^W4PRM D
  .W "<td width=""40%"" colspan=""2"" align=""center"">",!
  . W "<table border=""1"" style=""width:95%"">",!
  .  W "<tr style=""height:"_$$^W4KF(40)_"px;text-align:center;font-weight:bold"">"
  .   N I F I=1:1:10 Q:'$$JNMB(I)  D
  . .  W "<td "
  . .   I $$JNMB(I)=$$GETP^%W1PRM("NMB") W "style=""background-color:lightyellow;color:black;cursor:pointer"" "
  . .
  . .   I $$JNMB(I)'=$$GETP^%W1PRM("NMB") D
  . . .    N JNMB S JNMB=$$JNMBPRM(I)
  . . .    N HZRES S HZRES=$$^W4HZFR(JNMB)
  . . .    N NMB S NMB=$$NMB^W3HZMST(JB)
  . . .    N PRMSK S PRMSK="" I $$^W4POSMSK(NMB) S PRMSK=1
  . . .    I HZRES D
  . . . .    W "style=""background-color:lightgreen;color:black;cursor:pointer"" "
  . . .    W " "_$$^W4TOUCH_"=""Jump2Tbl('"_JNMB_"','"_PRMSK_"')"" "
  . .
  . .   W ">"_$$JNMB1(I)
  . .  W "</td>",!
  .
  .  I $$MSL^W4PRM,'$$DLVCSR,'$$^W4POSMSK(NMB),'$G(PRTODLV) D TODLV
  .  W "</tr>",!
  . W "</table>",!
  .W "</td>"
 Q
 ;
INPCD ;
 W $$NBSP^%L1FRM(2)_$$^%W1DICT("CODEORNAME")_"&nbsp;&nbsp;"
 W "<input type=""text"" dir=""LTR"" id=""itemcode"" "
 W " style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" "
 W "maxlength=""18"" size=""11"" onClick=""this.focus()"" "
 W " onFocus=""this.select()"" "
 W "onKeyDown=""OnKeyPress(event,this)"" />"
 Q
 ;
TODLV ;
  W "<td "_$$^W4TOUCH_"=""ToDlv()"" style=""text-align:center;background-color:yellow;color:black;width:30%;border:2px groove orange;cursor:pointer"" >"
    W $$^%W1DICT("TODLV")
  W "</td>"
  S PRTODLV=1
 Q 
 ;
PAYF ;
  W "<td width=""10%"">&nbsp;</td>",!
  W "<td>"
   W "<input type=""button"" value=""F1"" onClick=""TermOrd(1)"" >"
   W "&nbsp;"
   W $$^%W1DICT("CASH")
   W "&nbsp;"
  W "</td>",!
  W "<td>"
   W "<input type=""button"" value=""F4"" onClick=""TermOrd(4)"" >"
   W "&nbsp;"
   W $$^%W1DICT("CREDIT")
   W "&nbsp;"
  W "</td>",!
 Q
 ;
ABC(STAM) ;
 I $$GET^%W1PRM("W4ABC") Q 1
 Q 0
 ;
JNMB(I) ;
 N A S A=$$JNMBPRM(I)
 N TB S TB=$P(A,",")
 Q TB
 ;
JNMB1(I) ;
 N A S A=$$JNMBPRM(I)
 N TB S TB=$P(A,",")
 N OV S OV=$P(A,",",2)
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 I OV,$G(@$$^W4PRM@("JMPVWOV")),NMB,$$^W4POSMSK(NMB) S TB=$$H2U^%L1FRM($$^W4NAME(OV))
 Q TB
 ;
JNMBPRM(I) ;
 N MYDVN S MYDVN=$$^W4MYDVN
 Q $P($G(@$$^W4PRM@("JUMPTBL",MYDVN)),";",I)
 ;
CUSTNAME(STAM) ;
 I $TR($G(@$$^W4TMPORD@("MZMNM"))," ","")'="" Q OK
 N CMHD,OK S OK=1
 ;
 I $L($$LKHN^W3HZMST(JB))>3 D  Q OK
 .N LKHN1 S LKHN1=$$SPA^%L1FRM($$LKH^W4L($$LKHN^W3HZMST(JB)))
 .Q:$L(LKHN1)<2
 .Q:LKHN1?1N.N
 .S @$$^W4TMPORD@("MZMNM")=LKHN1,OK=0
 ;
 S CMHD=$$CMHD^W3HZMST(JB)
 I $L($TR(CMHD," ",""))>1,$TR(CMHD," ","")'?1N.N D
 .S @$$^W4TMPORD@("MZMNM")=CMHD,OK=0
 ;
 Q OK
 ;
 ;
CODETYPED(VL) ;
 ;;S ^AA("W4MENUBT-CODETYPED","VL")=$G(VL)
 N QN,QNMSK S QN=1,QNMSK=""
 I $G(VL)="" Q -2
 I VL[";" S QN=$P(VL,";",2),QNMSK=$P(VL,";",3),VL=$P(VL,";") I QNMSK S QN=QNMSK
 ;
 I QN>1,VL,'QNMSK,$L($$BELONG11^W4TSF(VL)) Q "BELONG11QN1"
 ;
 I VL=0 Q 0
 ;
 I $$SUPER^W3PRM,VL?1N.N S VL=$$^W4CDSUPR(VL)
 ;
 N ERQN,INDST S ERQN="",INDST=""
 ;
 I $$STAGE^W4PRM,QNMSK D  Q:ERQN'="" ERQN  I INDST Q 1
 .N HZM S HZM=$$GETP^%W1PRM("HZM") Q:'HZM
 .I $$STAGE^W4HZMST(HZM)'=1 Q
 .I VL D
 ..N N S N="" F  S N=$O(@$$^W4TMPORD@(N)) Q:N=""  I N D  Q:INDST
 ...N ST S ST=$G(^(N))
 ...I $P(ST,"~",2)=VL D
 ....N QNOLD S QNOLD=$P(ST,"~",19)
 ....;;S ^AA("W4MENUBT-CODETYPED","QNMSK")=QNMSK
 ....;;S ^AA("W4MENUBT-CODETYPED","QNOLD")=QNOLD
 ....;;I QNOLD,QNMSK<(0.75*QNOLD)!(QNMSK>(1.25*QNOLD)) S ERQN="QNTISWRONG" Q
 ....S INDST=N
 ....;;S ^AA("W4MENUBT-CODETYPED","INDST")=INDST
 ..I INDST S $P(@$$^W4TMPORD@(INDST),"~",5)=QNMSK,QN=QNMSK
 ;
 I VL=$$DESERTCD^W4PRM D  Q "DESERT"
 .I $$^W4DESERT
 ;
 N SUG S SUG=$$SUG^W4P(VL)
 I $$ZAHI^W4PRM=2,VL,SUG=2!(SUG=3)!(SUG=4),QN=1 Q "WEIGHTERROR"; -- 30/04/26
 ;
 I VL'?1N.E G CODETYPEDE
 I '$$NONUMIT^W4PRM,$TR(VL,".","")'?1N.N G CODETYPEDE
 ;
 I '$$D^W4P(VL) Q -1
 ;
 I '$$PROTECT^W4HZPRTN(VL),$$^W4TSF(VL)<1,'$$^W4EZAT(VL),'$$D^W4EZH(VL)!($$D^W4EZH(VL)[".5"),'$$PRCVAR^W4P(VL) D  Q 1
 .;;I $L($$BELONG11^W4TSF(VL)) Q  ; --17/06/21
 .N MH S MH=$$MH^W4HZPRTN($$^W4NMB($$GETP^%W1PRM("NMB")),VL)
 .N HNST S HNST=""
 .I MH["%" S HNST=+$P(MH,"-",2,2)
 .S MH=$J(MH,2,2)
 .N TXT S TXT="0~"_VL_"~"_$$SHEM^W4P(VL)_"~"_MH_"~"_QN_"~"_HNST
 .S A=$$STADD^W4STADD(TXT)
 .N LAST S LAST=$$LASTI0^W3HZMST(JB)
 .N SAHQN S SAHQN=+$$ITRA^W4SET11(VL,LAST) 
 .I SAHQN>0,$L($$BELONG11^W4TSF(VL,SAHQN)) S RES=$$SET^W4SET11
 ;
 I $$PRCVAR^W4P(VL) D  Q .5
 .N TXT S TXT="0~"_VL_"~"_$$SHEM^W4P(VL)_"~~"_QN
 .D PUT^%W1PRM("STPAR",TXT)
 ;
CODETYPEDE ;
 D INITUR^W4MENU(2)
 Q 2
 ;
SNDNOPRINT ;
 N MYDVN S MYDVN=$$^W4MYDVN
 ;;I $$NEWLINES!$$MVFROM,'$$KUP!($$ACNTAW^W4PRM=1),'$$^W4SMALL D  ; -- WAS $$NEWLINES
 I '$$KUP!($$ACNTAW^W4PRM=1),'$$^W4SMALL D  ; -- WAS $$NEWLINES
 .I $$NOPRINT(MYDVN),'$$DLVCSR D
 ..S NF=NF+1
 ..N SHOWORD S SHOWORD=$$^%W1DICT("SENDNOPRINT")
 ..S MFUNC(NF)=SHOWORD
 ..S MFUNC(NF,"TO")="SaveAndExitNoPrint()"
 ..S MFUNC(NF,"BG")="darkgreen"
 ..S MFUNC(NF,"FG")="orange"
 Q
 ;
 ;
BTN(VL,PROC,COLOR) ;
 N BG,FG
 S BG=$P(COLOR,";") S:BG="" BG="white" 
 S FG=$P(COLOR,";",2) S:FG="" FG="black"
 ; 
 W "<td>"
 W "<input type=""button"" "_$$^W4TOUCH_"="""_PROC_""" "
  W " value="""_$$^%W1DICT(VL)_""" "
  W " style=""background-color:"_BG_";color:"_FG
  W ";font-size:"_$$^W3FSZ(12)_";font-weight:bold"
  W ";height:100%;border:3px ridge white;cursor:pointer"" "
 W "/>"
 ; 
 W "</td>",!
 Q
 ;
 ;
MVALL(STAM) ;
 N HZM S HZM=$$HZM I 'HZM Q "NOTORDERFROM"
 N A S A=$$NMB^W4HZMST(HZM)_";"_HZM_";"_$$MKBL^W4HZMST(HZM)_";1"
 D PUT^%W1PRM("MOVEFROM",A)
 D SET^W4KLFL(+A)
 Q 1 
 ;
LMAM(STAM) ; 
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 I $$^W4MSD(NMB) Q 0
 Q $$LMAM^W4PRM 
 ;
AHMAM(STAM) ;
 N HZM,AHMAM S HZM=$$HZM
 S AHMAM=$S(HZM>0:$$AHMAM^W4HZMST(HZM),1:$$MAM^W4PRM)
 Q AHMAM
 ;
ZAG(STAM) ; 
 Q $$^W4ZAG
 ;
DELORD ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("DELETEORDER")
 S MFUNC(NF,"TO")="DelOrd()"
 S MFUNC(NF,"BG")="red"
 S MFUNC(NF,"FG")="black"
 Q
 ;
SHORT(STAM) ;
 Q $G(@$$^W4PRM@("SHORT")) 
 ;
COLFN(STAM) ;
 Q $O(MFUNC(99),-1)
 ;
USSAK() ; 
 N NMB S NMB=$$GETP^%W1PRM("NMB")  
 I $$^W4MSD(NMB) Q 0 
 I '$$SDSAK^W4PRM Q 0 
 I $D(@$$^W4TMPORD@("SDSAK")) Q 0
 Q 1 
 ;
PCBON(HZM) ; 
 I $G(HZM)<1 Q
 D ^W4HZM(HZM,JB) 
 Q 
 ;
NOSAVED(HZ) ; 
 I $G(HZ)<1 Q 0 
 N OK S OK=1
 N TMPORD S TMPORD=$$^W4TMPORD 
 N I S I="" F  S I=$O(@TMPORD@(I)) Q:I=""  I I D  Q:'OK
 .I $$NOMOD^W3HZMST(JB,I) S OK=0 
 Q OK
 ;
 ;
SBMSTG() ; 
 N HZ S HZ=$$HZM
 I HZ<1 Q 0 
 I $$STAGE^W4HZMST(HZ)'=1 Q 0
 ; 
 N TS S TS=$$TSHL^W4HZMST(HZ)
 N TS0 S TS0=$$TSHSTAGE^W4HZMST(HZ)
 ;;S ^AA("W4MENUBT-SBMSTG","TS0")=TS0
 ;;S ^AA("W4MENUBT-SBMSTG","TS")=TS
 I $$CODTS^W4HZMST(HZ)=3,TS0,TS>(1.25*TS0) Q "TOTALORDWRONG<>"_TS0
 ;
 N RES S RES="OK"
 ;
 I $$CODTS^W4HZMST(HZ)=3 D
 .D ^W4SNDSTG(HZ)
 ;
 ;;S ^AA("W4MENUBT-SBMSTG",HZ)=RES
 I $P(RES,"~")="NOK" Q "!"_$P(RES,"~",3)_" ["_$P(RES,"~",2)_"]"
 I $P(RES,"~")'="OK",RES'=200 Q RES
 ;
 S RES=1
 ;
 N STCA S STCA=$G(@$$^W4ORD@(HZ,"CREDCARD"))
 I STCA'?.P D
 .S $P(STCA,"~",5)=TS 
 .S @$$^W4ORD@(HZ,"CREDCARD")=STCA
 .D ^W4TSAUTO(HZ)
 ;
 N WHO S WHO=$$MKBL^W4HZMST(HZ)
 S WHO=$$^W4NAME(WHO)
 ;
 S RES=$$^W4HMH2HZ(HZ,WHO)
 ;
 I RES=1 D
 .S STG=2
 .I '$$ITRA^W4HZMST(HZ) S STG=3
 .S @$$^W4TMPORD@("STAGE")=STG 
 .S @$$^W4ORD@(HZ,"STAGE")=STG 
 ;
 ;;S ^AA("W4MENUBT-SBMSTG","RES")=RES
 I 'RES Q RES
 Q 1 
 ;
 ; 
SETNOMOD() 
 S HZM=$$GETP^%W1PRM("HZM") I 'HZM Q 0
 I $$STAGE^W4HZMST(HZM)=1 D 
 .N N S N="" F  S N=$O(@$$^W4TMPORD@(N)) Q:N=""  I N D  
 ..N A S A=$G(^(N)) 
 ..I $P(A,"~",12)'["@@" S $P(A,"~",12)="@@" 
 ..S ^(N)=A 
 Q 1
 ;
PAID ; 
 N HZ S HZ=$$GETP^%W1PRM("HZM")
 I HZ>.9 D
 .D FLDTOT("PAID","paid","idpaid",$J($$SHUL^W4HZMST(HZ)+$$SHULA^W4HZMST(HZ),2,2),$G(SZFLD),"black",$$^W4TOUCH_"=""ShowPayments()""")
 Q 
 ;
ITRA ; 
 N HZ S HZ=$$GETP^%W1PRM("HZM")
 I HZ>.9 D
 .D FLDTOT("ITRA","itra","iditra",$$ITRA^W4HZMST(HZ),$G(SZFLD),"black","")
 Q 
 ;
MLH ; 
 D FLDTOT("MLH","mlh","idmlh",$$TOTQN^W3HZMST(JB,"","",1),$G(SZFLD),"black","")
 Q 
 ;
MLH1 ; 
 N SOAD
 S SOAD=$$SOAD^W3HZMST(JB) S:'SOAD SOAD=1
 N QNMLH1 S QNMLH1=$J($$TOTQN^W3HZMST(JB,"","",1)/SOAD,2,2)
 D FLDTOT("MLH1","mlh1","idmlh1",QNMLH1,$G(SZFLD),"black","")
 Q 
 ;
MTK ; 
 D FLDTOT("MTK","mtk","idmtk",$$TOTQN^W3HZMST(JB,"","",2),$G(SZFLD),"black","")
 Q 
 ;
MTK1 ; 
 N SOAD
 S SOAD=$$SOAD^W3HZMST(JB) S:'SOAD SOAD=1
 N QNMTK1 S QNMTK1=$J($$TOTQN^W3HZMST(JB,"","",2)/SOAD,2,2)
 D FLDTOT("MTK1","mtk1","idmtk1",QNMTK1,$G(SZFLD),"black","")
 Q 
 ;
DOPINF1 ;
 Q:$$DELIS^W4PRM
 D PAID
 D ITRA
 Q
 ;
DOPINF2 ;
 Q:'$$DELIS^W4PRM
 W "<td colspan=""6"">"
  W "<table width=""100%"">",!
    W "<tr>"
     D MLH
     D MLH1
     D MTK
     D MTK1
   W "</tr>",!
   W "</table>",!
  W "</td>",!
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 




