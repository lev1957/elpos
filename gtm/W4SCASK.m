W4SCASK ; [ 07.10.26 12:18 ] [ 28.09.26 10:17 ] [ 27.01.26 03:58 ] 
 N (JB,%ARG,%REM)
 Q:$G(%ARG("SHOW"))=0
 K @$$^W4MAIN("TMPCLK")
 ;
 ;;D NOSELECT^%W1JS
 ;
 S VP=$$VP Q:VP=""
 I VP="YESNO"!(VP="FIRE")!(VP="COPY") S VZ="ASK"
 E  S VZ=$G(%ARG("VZ")) I VZ="" Q
 D PUT^%W1PRM("VZ",VZ)
 ;
 I $$FIRST!(VP="YESNO") D
 .D CREATE^W4ASK(VP,VZ)
 .D INITUR^W4MENU(VP)
 ;
 I $G(%ARG("NP")) D PUT^%W1PRM("NP",%ARG("NP"))
 ;
 N HZM S HZM=+$$GETP^%W1PRM("HZM")
 I $G(%ARG("VP"))="LL",$$QUESMS^W4PRM,HZM'<1,$L($$MZMNM^W4HZMST(HZM)) D PUT^%W1PRM("NP",3)
 ;
 S NP=$$NP(VP,VZ)
 Q:NP=""
 ;
 I $E(VP,1,5)="XMENU",VZ="MLZ"!(VZ="MSH") D
 .D CREATE^W4ASK(VP,VZ)
 .D CRTMPMLZ(VZ)
 ;
 I VZ="TBL" D
 .D CREATE^W4ASK(VP,VZ)
 ;
 I VZ="POS" D
 .D CREATE^W4ASK(VP,VZ)
 .D CRTMPPOS
 ;
 I VZ="ATAR" D
 .D CREATE^W4ASK(VP,VZ)
 .D CRTMPATAR
 ;
 I $G(%ARG("HEAD"))="" S %ARG("HEAD")=$$NM^W4ASK(VP,VZ,NP)
 ;
 N CD S CD=$$NM^W4ASK(VP,VZ,NP)
 ;
 ;;S ^AA("W4SCASK")=1
 I $$DELORDISC(VP),$$NOZAPR,$$SETDELDISCPRM(VP,VZ,CD)'<0 Q
 ;;S ^AA("W4SCASK")=2
 ;
 I CD="WHOSUBMIT",'$$GETP^%W1PRM("MLZR") G MET
 ;;S ^AA("W4SCASK")=3
 ;
 N VL
 I $L(CD),$D(@$$^W4GL("W4ANS")@(VP,CD))#2 D  Q:VL'="<->"
 .S VL=$G(^(CD))
 .I $E(VL,1,2)="$$" X ("S VL="_VL)
 .Q:VL="<->"
 .I VP="DEL",VZ="ASK",$G(CD)="CAUSEDEL" S NP=1
 .D SBMVL(VP,VZ,CD,VL) ; --> NP=NP+1
 ;
MET I $L(CD),$D(@$$^W4MAIN("TMPSCANS")@(VP,CD))#2 D  Q
 .S VL=$G(^(CD))
 .I $E(VL,1,2)="$$" X ("S VL="_VL)
 .K @$$^W4MAIN("TMPSCANS")@(VP,CD)
 .;;S ^AA("W4SCASK")=3.5
 .D SBMVL(VP,VZ,CD,VL) ; --> NP=NP+1
 ;;S ^AA("W4SCASK")=4
 ;
 N OKD S OKD=0
 ;
 I VP="DEL",VZ="ASK",$G(CD)="DELETE?" D  Q:OKD
 .N STPAR S STPAR=$$GETP^%W1PRM("STPAR")
 .N CD S CD=$P(STPAR,"~",2) Q:CD=""
 .;;S ^AA("W4SCASK")=4.5
 .I $$^W4TSF(CD),'$$DELREST^W4PRM Q
 .;;S ^AA("W4SCASK")=4.6
 .D SBMVL(VP,VZ,CD,1)
 .S OKD=1
 ;
 I $$DELORDISC(VP),VZ="ASK",$$CAUSE(VP,VZ,NP) D
 .N WHO,WHO1,ZAPR
 .S WHO=$$WHO
 .S WHO1="" I WHO S WHO1=$$^W4NAME(WHO)
 .S ZAPR="SUBMITDISCOUNT"
 .I $$DEL(VP) S ZAPR="SUBMITDEL"
 .;;S ^AA("W4SCASK")=4.7
 .S %ARG("HEAD")="<!>"_$$TV^%W1DICT($$^%W1LNG,ZAPR,WHO1)
 ;
 I VP="DELPAYM",VZ="ASK",$$CAUSE(VP,VZ,NP) D
 .N WHO,WHO1,ZAPR
 .S WHO=$$WHO
 .S WHO1="" I WHO S WHO1=$$^W4NAME(WHO)
 .S ZAPR="SUBMITDELPAYM"
 .S %ARG("HEAD")="<!>"_$$TV^%W1DICT($$^%W1LNG,ZAPR,WHO1)
 ;
 Q:%ARG("HEAD")=""
 ;
 ;;S ^AA("W4SCASK")=5
 S OU=$$OU^W4ASK(VP,VZ,NP) I OU,'$G(%ARG("IN")) Q
 ;
 ;;S ^AA("W4SCASK")=6
 I $$MENU^W4ASK(VP,VZ,NP) D MENU(VP,VZ,NP) Q
 ;
 ;;S ^AA("W4SCASK")=7
 Q:CD=""
 D PUT^%W3DEB("W4SCASK","VP=VP & VZ=VZ & NP=NP & CD=CD")
 ;;S ^AA("W4SCASK")=8
 I $G(%ARG("VL"))'="" S VL=%ARG("VL") D  G KB
 .I $$TIPMZMNOW S VL=""
 ;
 S VL=$$GET^W4TMPANS(VP,CD)
 I VL="" S VL=$$DFLT^W4ASK(VP,VZ,NP)
 ;
KB ;
 ;;S ^AA("W4SCASK")=9
 D
 .N DL S DL=$$DL^W4ASK(VP,VZ,NP)
 .I DL["!" S %ARG("PSW")=1
 .I DL["H" D  Q
 ..S %ARG("MAXL")=+DL
 ..S TXT="~~"_$$TV^%W1DICT($$^%W1LNG,$G(%ARG("HEAD")))
 ..S %ARG("VL")=VL
 ..D ^W4ABC(TXT)
 .
 .I VP="DEL"!(VP="DISCOTH") S %ARG("WIDTH")="70%"
 .I VP="DISCNIS"!$$TIPMZMNOW S %ARG("MINUS")=1
 .D KB^W4KB(+$$DL^W4ASK(VP,VZ,NP),VL)
 ;
 I VP="FNDORD"&(VZ="ORDNMB")&$G(%ARG("TABLE")) D  ; -- TABLE HISTORY
 .W "<div align=""center"">",!
 .W " <table>",!
 .W "  <tr>"
 .  W "<td align=""center"">"
 .  W "<input type=""button"" style=""height:"_$$^W4KF(50)_"px;width:"_$$^W4KF(232)_"px;text-align:center;color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_""" value="""_$$^W4DICTHS($G(%ARG("TABLE")))_""" "_$$^W4TOUCH_"=""TableHistory()"" >"
 .  W "</td>"
 .W "  </tr>",!
 .W " </table>",!
 .W "</div>",!
 ;
 Q
 ;
 ;
SBMVL(VP,VZ,CD,VL) ;
 N A S A=$$SBM(VL) ; --> NP=NP+1
 ;
 ;;S ^AA("W4SCASK-SBMVL","A")=A
 ;;S ^AA("W4SCASK-SBMVL","MENU")=$$MENU^W4ASK(VP,VZ,NP)
 ;
 W "<script>",!
 I +A!(A="END") D
 .I $$MENU^W4ASK(VP,VZ,NP) D  Q
 ..W "ClickMenu('"_VL_"','"_CD_"')"
 .W " ShowPage()",!
 ;
 I 'A,A'="END" D
 .D PUT^%W1PRM("NP",1)
 .W " Cnc()",!
 ;
 W "</script>",!
 Q
 ;
 ;
SBM(PRM) ;
 N %SC
 N NP,VP,VZ,VL,DL,CMD,PRMDEL
 S VP=$$VP
 S VZ=$$GET^%W1PRM("VZ")
 S:VZ["UNDEF" VZ=""
 ;
 I '$L(VP) D RESTUR Q "0;NOVP"
 I '$L(VZ) D RESTUR Q "0;NOVZ"
 ;
 S NP=$$NP(VP,VZ) I NP="" Q "0;NONP"
 ;;W "VP="_VP_"  VZ="_VZ_" NP="_NP,!
 ;
 S VL=$P(PRM,"::",1,2)
 ;
 I VP="DEL" D
 .S PRMDEL=$P(PRM,"::",3)
 ;
 S DL=$$DL^W4ASK(VP,VZ,NP)
 N CMD S CMD=$$CMD^W4ASK(VP,VZ,NP)
 S CD=$$NM^W4ASK(VP,VZ,NP)
 I CD="" D RESTUR Q "0;NOCD"
 N OK
 ;
 I $L(CMD) D @CMD I $D(%SC("ER")) S OK="0;"_$G(%SC("ER","MSG")) Q OK
 ;
 ;
 I VP="FNDORD"&(VZ="ORDNMB")&$L(VL) D  Q OK
 .I $E(VL)="W"!($E(VL)="w") S VL=+$P($G(@$$^W4GL("HZLINKI")@(+$E(VL,2,20))),"\")
 .I $D(@$$^W4ORD@(VL))<11 D  Q
 ..S OK="0;ORDERNOTEXIST"
 .S OK="ORD:"_VL
 ;
 I VP="ITRA",VL="" S OK="0;MUSTBEFILLED"
 ;
 I VP="ITRA" N ST S ST="" D  Q ST
 .S ST="OK;"_$$CLWEB^%L1FRM($$LKH^W4L(VL))
 .I $$HBNOW^W4L(VL) S ST=ST_";"_$$CBH^W4KLOST(VL,+$H,1) Q
 .S ST=ST_";"_$J($$ITRA^W4L(VL),2,2)
 ;
 I VP="FIRE" D  Q 1
 .N HZM S HZM=$$GET^%W1PRM("HZM")
 .N NOFIRE S NOFIRE=+$$GET^%W1PRM("NOFIRE")
 .D KILL^%W1PRM("NOFIRE")
 .D ^W4FIRE(HZM,$P(VL,"::"),NOFIRE)
 ;
 I DL["H" S VL=$$INVH^%L1FRM($$CNWEB^%L1FRM(VL))
 ;
 D PUT^W4TMPANS(VP,CD,VL) ; -- OTVET !
 ;
 K @$$^W4TMPANS@(VP,CD,"DFLT")
 D KILLUR^W4MENU(VP)
 ;
 S NP=$$NEXT^W4ASK(VP,VZ,NP)
 I NP="" Q "END"
 ;
 I VP="DEL"&(NP>3)&($G(PRMDEL)<4!($G(PRMDEL)=5)) Q "END"
 I VP="DEL"&(NP>2)&($G(PRMDEL)=1) Q "END"
 ;
 ;;S ^AA("W4SCASK-SBM","NP")=$G(NP)
 ;
 D PUT^%W1PRM("NP",NP)
 ;
 I $E(VP,1,5)="XMENU",NP=2 Q "1;"_+VL
 ;
 Q 1
 ;
 ;
SBM1 ;
 I $$SBM(VL)
 Q
 ;
TIPMZ ;
 ;;D NOZERO Q:$G(%SC("ER"))
 S VL=$J(VL,2,2)
 N IND,WAITER
 S IND=$$GET^%W1PRM("TIPMZIND")
 S WAITER=$$GET^%W1PRM("TIPMZWAITER")
 I IND=""!(IND["UNDEF") Q
 I WAITER=""!(WAITER["UNDEF") Q
 ;
 I '$$TIPMZM^W4PRM!$$MGR^W4KOTMLZ D
 .S @$$^W4GL("TIPMZ")@(IND,WAITER)=VL
 ;
 I $$TIPMZM^W4PRM,'$$MGR^W4KOTMLZ D
 .N NP
 .S NP=$O(@$$^W4GL("TIPMZ")@(IND,WAITER,999),-1)+1
 .S @$$^W4GL("TIPMZ")@(IND,WAITER)=$G(@$$^W4GL("TIPMZ")@(IND,WAITER))+VL
 .S @$$^W4GL("TIPMZ")@(IND,WAITER,NP)=VL_"\"_$ZD($H,"24:60")
 .
 .I $$GETP^%W1PRM("TIPMZCSR") D
 ..Q:$$MZSM^W4PRM
 ..I $$MZMK^W4KIOSKO(+$$GETP^%W1PRM("HZM")) Q
 ..N %MDP D ^W4MDPPC Q:$D(%MDP)<10
 ..;;S ^AA("W4SCASK-TIPMZ",+$$GETP^%W1PRM("HZM"),"PRINT")=PRINT
 ..D ^W4SETPC(PRINT,$G(%MDP("P"))) D ^W4PTHDLY
 ;
 D ^%S2GLSV($$^W4GL("TIPMZ")_"("""_IND_""","""_WAITER_""")",$$^W4FGIB)
 D KILL^%W1PRM("TIPMZIND")
 D KILL^%W1PRM("TIPMZWAITER")
 Q
 ;
CNC(PRM) ;
 N NP,VP,VZ,VL,DL
 S VP=$$VP
 S VZ=$$GETP^%W1PRM("VZ")
 I '$L(VP) Q "0;NOVP"
 I '$L(VZ) Q "0;NOVZ"
 S VL=$G(PRM)
 ;
 S NP=$$NP(VP,VZ)
 S NP=$$PREV^W4ASK(VP,VZ,NP) I NP="" Q "BEG"
 I $D(@$$^W4GL("W4ANS")@(VP)) Q "BEG"
 I $D(@$$^W4MAIN("TMPSCANS")@(VP)) Q "BEG"
 ;
 D PUT^%W1PRM("NP",NP)
 D KILLUR^W4MENU(VP)
 Q 1
 ;
 ;
HIPUS(STAM) ;
  N GLORD D GLORD^W4HZMST
  N VP,ER S ER="OK"
  S VP=$$VP
  S VZ=$$GET^%W1PRM("VZ")
  I '$L(VP) Q "0;NOVP"
  I '$L(VZ) Q "0;NOVZ"
  D CLEAR
  Q ER
  ;
CLEAR ;
  D KILL^W4TMPANS("")
  D KILL^W4ASK
  K @$$^W4MAIN("TMPSHOW")
  K @$$^W4MAIN("TMPSTAGE")
  D KILL^%W1PRM("ER")
  D PUT^%W1PRM("VP","")
  D PUT^%W1PRM("VZ","")
  D PUT^%W1PRM("NP","")
  Q
  ;
VOZVR
 D CLEAR
 Q
  ;
MLZR ;
 S VL=$$^W4NAME(VL)
 Q
 ;
LASTSTAGE(STAM) ;
 N IND
 S IND=$O(@$$^W4MAIN("TMPSTAGE")@(999),-1)
 I IND="" Q " "
 Q $G(@$$^W4MAIN("TMPSTAGE")@(IND))
 ;
ADDSTAGE(STAGE)
 Q:$G(STAGE)=""
 N IND
 S IND=$O(@$$^W4MAIN("TMPSTAGE")@(999),-1)
 S @$$^W4MAIN("TMPSTAGE")@(IND+1)=STAGE
 D PUT^%W1PRM("NP",1)
 Q
 ;
KILLSTAGE ;
 N IND
 S IND=$O(@$$^W4MAIN("TMPSTAGE")@(999),-1)
 I IND="" Q
 S STAGE=$G(^(IND)) Q:STAGE=""
 N N
 ;
 K @$$^W4MAIN("TMPSTAGE")@(IND)
 Q
 ;
KILLVAR(VP,STAGE)
 N N
 S N="" F  S N=$O(@$$^W4ASK@(VP,STAGE,N)) Q:N=""  D
 .N CD S CD=$P(^(N),";") Q:CD=""
 .K @$$^W4TMPANS@(VP,CD)
 Q
 ;
GLASK ;
 I '$D(GLASK) S GLASK="^[$$^W3MAIN]W4ASK"
 Q
 ;
MENU(VP,VZ,NP) ;
 D GLASK
 W "<div align=""center"">",!
 ;
 W "<table dir="""_$$^%W1DIR_""" "
  W "style=""width:"_$S($$^W4TABLET=2:300,1:250)_"px"" "
  I $$^W4TABLET=2 W " cellspacing=""20"" "
 W ">",!
 N N
  I $G(%ARG("BACK"))=2 D BACK
  W "<tr>"
   W "<td align=""center"" class=""rkvhd"" >"
    N ZASK S ZASK=$P($G(@GLASK@(VP,VZ,NP)),";")
    I $L($G(%ARG("ASK"))) S ZASK=%ARG("ASK")
    N ZASKPRM S ZASKPRM=""
    I ZASK["," D
    .S ZASKPRM=$P(ZASK,",",2)
    .S ZASK=$P(ZASK,",")
    D
    .I $L(ZASK) W $$^%W1DICT(ZASK,ZASKPRM) Q
    .I $G(%ARG("HEAD"))'="" W $$^%W1DICT(%ARG("HEAD"))
   ;
   W "</td></tr>",!
  ;
  S RL=$$MENURL^W4ASK(VP,VZ,NP)
  I $$^W4SMALL S RL=1000
  S N=$$LAST^W4MENUBT($$VP)
  ;
  W "<tr>"
   W "<td align=""center"">"
    W "<table class=""tblbut"" cellpadding="""_$S(VP="YESNO":20,1:15)_""" "
     W " cellspacing="""_$S($$^W4TABLET=2:40,1:10)_""" width=""100%"" "
    W ">",!
    ;
    S PREND=0,PRGLB=0
    N SH S SH=0
    ;
    I $$GLOB^W4ASK(VP,VZ,NP)?.P D
     .N I F I=1:1:RL S N=$O(@GLASK@(VP,VZ,NP,N)) Q:N=""  D
     ..N A S A=$G(^(N)) I $P(A,";",3)=0 Q
     ..N US,US1 S US=$P(A,";",8) I US'?.P X "S US1="_US Q:'US1
     ..S CD=$P(A,";"),VL=$P(A,";",2)
     ..S SIZE=14,COLOR="black"
     ..I VP="YESNO" S SIZE=20,COLOR=$S(N=1:"green",1:"red")
     ..D LINE(CD,VL,0,SIZE,COLOR)
    ;
    I $$GLOB^W4ASK(VP,VZ,NP)'?.P D
     .S PRGLB=1
     .N GL S GL=$$GLOB^W4ASK(VP,VZ,NP)
     .N GLB S @("GLB="_GL)
     .N I F I=1:1:RL S N=$O(@GLB@(N)) Q:N=""  D
     ..N A S A=$G(^(N))
     ..I '$$US^W4ASK(VP,VZ,NP,N) Q
     ..I GLB["P1SUGM" D 
     ...S A=" ( "_$P(A,"\")_" ) "_$P(A,"\",2)
     ..D LINE(A,N,1)
     .I $O(@GLB@(N))="" S PREND=1
    ;
    W "</table>",!
   W "</td>",!
  W "</tr>",!
  ;
  I N'="",'PRGLB,$O(@GLASK@(VP,VZ,NP,N))="" S N="END"
  I PRGLB,PREND S N="END"
  S:N="" N="END"
  D SETLAST^W4MENUBT($$VP,N)
  ;
  I N="END"&($$PG^W4MENUBT($$VP)<2)&(VP'="YESNO") D  G EMENU
  .I 'SH D
  ..W "<tr><td style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(16)_""">"_$$^%W1DICT("NODATA!")_"</td></tr>",!
  .I '$G(%ARG("NOBACK")) D
  ..W "<tr><td>&nbsp;</td></tr>",!
  ..I $$^W4SMALL W "<tr><td>&nbsp;</td></tr>",!
  ..D BACK
  .
  .I $$DELORDISC(VP),$$CAUSE(VP,VZ,NP) D FREETEXT
  ;
  I N'="END"!($$PG^W4MENUBT($$VP)>1) D
  .W "<tr>"
  . W "<td><table width=""100%"" height=""100%"" dir="""_$$^%W1DIR_""" border=""1"" cellpadding=""10"">"
  .  W "<tr>"
  .   W "<td class=""btntb"" style=""color:green"" "_$$^W4TOUCH_"=""PageDown()"" />"_$$^%W1DICT("DOWN")_"</td>",!
  .   I '$G(%ARG("NOBACK")) D
  .   .W "<td class=""btntb"" style=""color:red"" "_$$^W4TOUCH_"=""Cnc()"">"
  .   . W $$^%W1DICT("BACK")
  .   .W "</td>",!
  .   W "<td class=""btntb"" style=""color:green"" "_$$^W4TOUCH_"=""PageUp()"" />"_$$^%W1DICT("UP")_"</td>",!
  . W "</td>"
  .W "</tr></table></td></tr>",!
  .
  .I $$DELORDISC(VP),$$CAUSE(VP,VZ,NP) D FREETEXT
 ;
EMENU W "</table>",!
 W "</div>",!
 ;
 W "<div id=""cmnt"" align=""center"" dir="""_$$^%W1DIR_""">",!
 W "</div>",!
 Q
 ;
VP(STAM) ;
 D GLASK I GLASK["W4PAY" Q $$GETP^%W1PRM("VT")
 I $L($G(%ARG("VP"))) D
 .N VP S VP=$G(%ARG("VP"))
 .I VP="XMENU",$$SUPER^W3PRM S VP="XMENU1"
 .I $E(VP,1,5)="GCOUP" S VP=$$VP^W4GCOUP
 .I VP="DEL",$G(%ARG("PRMDEL"))=5 S VP="ZIC"
 .D PUT^%W1PRM("VP",VP)
 ;
 Q $$GETP^%W1PRM("VP")
 ;
 ;
FIRST(STAM) ;
 Q $G(%ARG("FIRST"))
 ;
LINE(CD,VL,PR,SIZE,COLOR) ;
  I '$G(SIZE) S SIZE=14
  S SH=SH+1
  W "<tr >"
   W "<td class=""digit"" style=""font-size:"_$$^W3FSZ(SIZE)
   I $L($G(COLOR)) W ";color:"_COLOR
   W """"
   W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
   W " onMouseDown=""this.style.backgroundColor='gray'"""
   N PROC S PROC="ClickMenu('"_VL_"','"_$$CLWEB^%L1FRM(CD)_"')"
   S @$$^W4MAIN("TMPCLK")@(SH)=PROC
   W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea'; "_PROC_""""
   W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
   W ">"
   I '$G(PR) W $$^%W1DICT(CD)
   I $G(PR) W $$H2U^%L1FRM(CD)
   W "</td>",!
  W "</tr>",!
 Q
 ;
DIGIT ;
 W " align=""center"" class=""digit"" style=""font-size:"_$$^W3FSZ(14)_""""
 Q
 ;
PUTDSCFREE(PRM) ;
 N VP S VP=$$VP
 D KILL^%W1PRM("W4ABC")
 D PUT^W4TMPANS(VP,"CAUSEDISC","0::"_$$INVH^%L1FRM($$CNWEB^%L1FRM(PRM)))
 Q $$PUTDSC
 ;
PUTDSC(STAM) ;
 N (JB,%ARG,%REM)
 S VP=$$VP Q:VP=""
 N HZM S HZM=$$GET^%W1PRM("HZM")
 S VL=$$GET^W4TMPANS(VP,"DISCPERCENT")
 I VL["::" S VL=+$P(VL,"::",2)
 S RES=1
 ;;S ^AA("W4SCASK-PUTDISC","VP")=VP
 ;
 I VP="DISCNIS" D  Q RES  ; ---- HANAHA LE HESH
 .S VL=$$GET^W4TMPANS(VP,"DISCNIS")
 .N NOM S NOM=$O(@$$^W4TMPORD@("CB","HNH1",999),-1)+1
 .N HNHO S HNHO=$$HNH^W3HZMST(JB)
 .N TSHL S TSHL=$$TSHL^W3HZMST(JB)
 .D PUT^W3HZMST(JB,"HNH",HNHO+VL)
 .D PUT^W3HZMST(JB,"TSHL",TSHL-VL)
 .D GETCAUSE(VP,"CAUSEDISC")
 .S @$$^W4TMPORD@("CB","HNH1",NOM)=VL_"*"_$H_"*"_WHO_"*"_$$^W4MYDVN_"*"_$G(SIBA)
 .;
 ;
 I VP="DISCIT" D  Q RES  ; ---- HANAHA LE PARIT
 .N LAST,MLZ,SIBA,SIBA1
 .I '$$GET^%W1PRM("SHIDH") S RES="NOTITEM" Q
 .S LAST=+$$GET^%W1PRM("SHIDH")
 .I 'LAST S RES="NOTITEM" Q
 .N ST,CD S ST=$G(@$$^W3TMPORD@(JB,LAST)),CD=$P(ST,"~",2)
 .;;S ^AA("W4SCASK-DISCIT","ST")=ST
 .;;S ^AA("W4SCASK-DISCIT","CD")=CD
 .S $P(@$$^W3TMPORD@(JB,LAST),"~",6)=VL
 .N MYDVN S MYDVN=$$^W4MYDVN
 .N PORTDISP S PORTDISP=$$DISP^W4PLUK(MYDVN)
 .I PORTDISP D PCPAR^W4TX2DSP(PORTDISP,$G(@$$^W3TMPORD@(JB,LAST)))
 .D KILL^%W1PRM("SHIDH")
 .D GETCAUSE(VP,"CAUSEDISC")
 .S @$$^W3TMPORD@(JB,"HNH",LAST)=VL_"*"_WHO_"*"_SIBA_"*"_SIBA1_"*"_$H_"**"_$$^W4MYDVN
 ;
 S SHNH=0 I $G(HZM) S SHNH=$$HNH^W4HZMST(HZM)
 ;
 I $$D^W3TMPORD(JB)=11 D  ; -- ANAHA LE HESHBON
 .D PUT^W3HZMST(JB,"AHUZ",VL)
 .S SHNH=$$HNH^W4HZORD
 .D PUT^W3HZMST(JB,"TSHL",$$CALC^W3HZMST(JB))
 .D PUT^W3HZMST(JB,"HNH",SHNH)
 .D GETCAUSE(VP,"CAUSEDISC")
 .S @$$^W3TMPORD@(JB,"HNH")=VL_"*"_WHO_"*"_SIBA_"*"_SIBA1_"*"_$H_"**"_$$^W4MYDVN
 .D PUT^W3HZMST(JB,"AHUZ",VL)
 ;
 I RES'=1 Q RES
 ;
 I $G(HZM),$D(@$$^W4ORD@(HZM)),'$$^W4CLOSE(HZM) D
 .D PUT^W4HZMST(HZM,"HNHAH",VL)
 .D PUT^W4HZMST(HZM,"HNH",SHNH)
 .D PUT^W4HZMST(HZM,"TSHL",$$TOTORD^W4HZMST(HZM))
 .D PUT^W3HZMST(JB,"HNH",SHNH)
 .D GETCAUSE(VP,"CAUSEDISC")
 .S @$$^W4ORD@(HZM,"HNH")=VL_"*"_WHO_"*"_SIBA_"*"_SIBA1_"*"_$H_"**"_$$^W4MYDVN
 .
 .I $$MYCHECK^W4PRM J SYNCORD^WMCHFUNC(HZM,JB)
 Q RES
 ;
 ;
GETCAUSE(VP,VC) ;--> MLZ,WHO,SIBA,SIBA1
 S MLZ=$$GETP^%W1PRM("MLZR")
 S WHO=$$WHO
 ;;S ^AA("W4SCASK-GETCAUSE","WHO")=WHO
 S SIBA=$$GET^W4TMPANS(VP,VC)
 S SIBA1=""
 I SIBA["::" S SIBA1=$$CNWEB^%L1FRM($P(SIBA,"::",2)),SIBA=$P(SIBA,"::")
 Q
 ;
PUTDELFREE(PRM) ;
 N VP S VP=$$VP
 D KILL^%W1PRM("W4ABC")
 D PUT^W4TMPANS(VP,"CAUSEDEL","0::"_$$INVH^%L1FRM($$CNWEB^%L1FRM(PRM)))
 N TMPS D TMPS^W4MENU K @TMPS@(VP,"LAST")
 ;;D PUTDEL
 Q
 ;
CRTMPMDP ;
 N N S N=""
 K @$$^W4MAIN("TMPMDP")
 F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .N A S A=$G(^(N))
 .N PORT S PORT=$P(A,"\",3) Q:PORT=""
 .S NMDP=$P(A,"\",4) Q:NMDP'["gahn"
 .S @$$^W4MAIN("TMPMDP")@(N)=NMDP
 Q
 ;
CRTMPPOS ;
 N N S N=""
 K @$$^W4MAIN("TMPPOS")
 F  S N=$O(@$$^W4GL("PLUK")@(N)) Q:N=""  D
 .N A S A=$G(^(N)) I A=""!(A="al")!(A="cind") Q
 .S @$$^W4MAIN("TMPPOS")@(N)=N
 Q
 ;
CRTMPATAR ;
 N N S N=0
 K @$$^W4MAIN("TMPATAR")
 F  S N=$O(@$$^W4GL("W4ATAR")@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S @$$^W4MAIN("TMPATAR")@(N)=N_" "_$$H2U^%L1FRM(A)
 Q
 ;
CRTMPMLZ(VZ) ;
 N N,MLZ,PSL S N="" I '$D(P1DZ) D ^W4IN
 S MLZ=""
 K @$$^W4MAIN("TMPMLZ")
 ;
 S N="" F  S N=$O(@$$^W4GL("P1H")@(P1DZ,N)) Q:N=""  D
 .I VZ="MLZ"&$$MSD^W4HZMST(N) D
 ..S MLZ=$G(@$$^W4GL("P1MLZ")@(N)) I 'MLZ S MLZ=$$MKBL^W4HZMST(N)
 .
 .I VZ="MSH"&$$MSL^W4HZMST(N) D
 ..S PSL=$$PSL^W4HZMST(N) I 'PSL S PSL=9999
 ..S MLZ=PSL
 .Q:'MLZ
 .
 .S @$$^W4MAIN("TMPMLZ")@(MLZ)=$S(VZ="MLZ":$$^W4NAME(MLZ),1:$G(@$$^W4GL("P1SL")@(MLZ)))
 Q
 ;
 ;
VW(VP,VZ) ;
 W "<div align=""center"" >",!
 ;
 I $$LASTSTAGE^W4SCASK()'?.P D  ; -- SHOW PREVIOUS ANSWERS
   .D CRTMPSHOW(VP,VZ)
   .Q:'$D(@$$^W4MAIN("TMPSHOW"))
   .N NP,K S NP="" F K=1:1 S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""
   .N WD S WD=12*K S:WD>90 WD=90
   .S WD=WD_"%"
   .W "<br />",!
   .W "<table dir="""_$$^%W1DIR()_""" width="""_WD_""" border=""1"" cellspacing=""0"">",!
   .W "<tr>",!
   .N NP S NP="" F  S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""  D
   ..S A=$G(^(NP))
   ..S NM=$P(A,";")
   ..D TH W $$^%W1DICT(NM)_"</th>",!
   .W "</tr>",!
   .W "<tr>",!
   .N NP S NP="" F  S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""  D
   ..S A=$G(^(NP))
   ..S VL=$P(A,";",2)
   ..
   ..W "<td "_$$STYLEBOLD_" >"_$$RKV(VL)_"</td>",!
   .W "</tr>",!
   .W "</table>",!
   .W "<br />",!
  ;
  D  ;
  .I '$L($G(VZ)) Q
  .D VWTBL(VP,VZ,"W4ASK","W4TMPANS")
  .
  W "</div>",!
  Q
  ;
CRTMPSHOW(VP,VZ) ;
 N N,VZT,A,VL,NM,CD
 S VZT="SHOWTMP"
 K @$$^W4MAIN("TMPSHOW")
 S N="" F  S N=$O(^[$$^W3MAIN]W4ASK(VP,VZT,N)) Q:N=""  D
 .S A=$G(^(N))
 .S CD=$P(A,";") Q:CD=""
 .I '$D(@$$^W4TMPANS@(VP,CD)) Q
 .N OK S OK=1
 .I $L($G(%ARG("VZ"))) D
 ..N N1 S N1="" F  S N1=$O(@$$^W4ASK@(VP,VZ,N1)) Q:N1=""  D  Q:'OK
 ...I $P($G(^(N1)),";")=CD S OK=0
 .Q:'OK
 .S VL=$$GET^W4TMPANS(VP,CD)
 .I VL["::" S VL=$$^%W1DICT($P(VL,"::",2))
 .S @$$^W4MAIN("TMPSHOW")@(N)=$P(A,";")_";"_VL
 Q
 ;
VWTBL(VP,VZ,GLZ,GLTMP)
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""10""><tr>",!
 ;
 N J S J=0
 N GL D @("GL^"_GLZ) ; GL=TMPZ
 N NP S NP="" F  S NP=$O(@GL@(VP,VZ,NP)) Q:NP=""  D
 .S J=J+1
 .N CD X "S CD=$$NM^"_GLZ_"(VP,VZ,NP)"
 .I CD="" D TH W "&nbsp;" W "</th>",! Q
 .D TH W $$^%W1DICT(CD)_"</th>",!
 N MAXJ S MAXJ=J
 W "</tr>",!
 ;
 W "<tr>" S NS=1
 S NP="" F  S NP=$O(@GL@(VP,VZ,NP)) Q:NP=""  D
 .N NM,VL
 .X "S CD=$$NM^"_GLZ_"(VP,VZ,NP)"
 .X "S VL=$$GET^"_GLTMP_"(VP,CD)"
 .I VL["::" S VL=$$^%W1DICT($P(VL,"::",2))
 .W "<td id="""_CD_NS_""" style=""font-size:"_$$^W3FSZ(12)_";text-align:center;font-weight:bold;"_$$FONTFM^W3CSS_""">"
 .W $$RKV(VL)_"</td>"
 W "</tr>",!
 W "</table>",!
 Q
 ;
TH W "<th class=""sheetgroups"" style=""font-size:"_$$^W3FSZ(12)_""""
   W ">"
 Q
 ;
STYLEBOLD(STAM) ;
 Q "style=""text-align:center;font-weight:bold;"_$$FONTFM^W3CSS_""""
 ;
RKV(VL) ;
 I VL="" Q "&nbsp;"
 Q $$H2U^%L1FRM(VL)
 ;
NOZERO ;
 D VLDNMB Q:$D(%SC("ER"))
 I 'VL D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="NOZERO"
 Q
 ;
VLDNMB ;
 I VL'?."-"1N.N.".".N D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="NUMBERONLY"
 Q
 ;
USDISCIT(STAM) ;
 Q 1
 ;
VLDDISCNIS ;
 N A S A=$G(@$$^W4TMPORD)
 N ITRA S ITRA=$$TOTORD^W3HZMST(JB)-$$HNH^W3HZMST(JB)-$P(A,"~",12)-$P(A,"~",17)
 I VL>ITRA&(ITRA>0)!(VL<ITRA&(ITRA<0)) D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="SUMTOOBIG"
 Q
 ;
USDISC(STAM) ;
 N HZM S HZM=$$GETP^%W1PRM("HZM") I 'HZM!(HZM=-1) Q 1
 I '$$SHUL^W4HZMST(HZM),'$$SHULA^W4HZMST(HZM),'$$HNH^W4HZMST(HZM) Q 1
 N ITRA S ITRA=$$ITRA^W4HZMST(HZM) ;;I 'ITRA Q 0
 N NEWHNA S NEWHNA=$J(VL*$$TOTORD^W3HZMST(JB,"D")*.01,1,1)
 I ITRA'<0,NEWHNA-($J(ITRA,1,1)+$$HNHA^W4HZMST(HZM))>1 Q 0
 I ITRA<0,NEWHNA-($J(ITRA,1,1)+$$HNHA^W4HZMST(HZM))<-1 Q 0
 Q 1
 ;
VLDWHO ;
 ;
 I 'VL D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="CODEMUSTBEFILLED"
 ;
 I +VL=+$G(@$$^W4PRM@("PSW")) Q
 ;
 I $$^W4NAME(VL)="" D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="CODENOTEXIST"
 ;
 I $$GET1^W4LEVPR($$DOP^W4NAME(VL),"PAIL")=0 D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="WORKEREXPIRED"
 .I $$DOP^W4NAME(VL)=$$GETWHO^W4PRMGN D
 ..I $L($G(VP)) K @$$^W4GL("W4ANS")@(VP,"WHOSUBMIT")
 ;
 I $G(@$$^W4PRM@("MGRSBM")),$$KVZ1^W4LEVPR($$DOP^W4NAME(VL))'["ldpn" D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="ITSNOTMANAGER"
 Q
 ;
RESTUR ;
 N UR S UR=+$$UR^W4MENU
 I 'UR D
 .N UROLD D TMPS^W4MENU
 .I UR["DISC" D KILL^%W1PRM("SHIDH")
 .S UROLD=$G(@TMPS@("UROLD")) Q:'UROLD
 .S UR=+UROLD
 ;
 D SETUR^W4MENU(UR)
 Q
 ;
WHO(STAM) ;
 N WHO S WHO=$$DOP^W4NAME($$GET^W4TMPANS($$VP,"WHOSUBMIT"))
 I WHO="00000",$$PSWDRG^W4PRM S WHO=$$DOP^W4NAME($$GETP^%W1PRM("MNL"))
 Q WHO 
 ;
NP(VP,VZ) ;
 N NP
 S NP=$$GETP^%W1PRM("NP")
 I NP<1 S NP=$$FIRST^W4ASK(VP,VZ)
 Q NP
 ;
DELORDISC(VP) ;
 I $$DISC(VP) Q 1
 I $$DEL(VP) Q 1
 Q 0
 ;
DEL(VP) ;
 I $E(VP,1,3)="DEL" Q 1
 Q 0
 ;
DISC(VP) ;
 I VP="DISCOUNT"!(VP="DISCIT")!(VP="DISCOTH") Q 1
 I VP="HNH"!(VP="HNH1") Q 1
 Q 0
 ;
CAUSE(VP,VZ,NP) ;
 I $$NM^W4ASK(VP,VZ,NP)["CAUSE" Q 1
 Q 0
 ;
NOZAPR(STAM) ;
 I $$MSDBAR^W4PRM Q 1
 N NMB S NMB=$$GETP^%W1PRM("NMB") I 'NMB Q 0
 I $$TLMTN^W4L(NMB) Q 1
 I '$$^W4DLPK(NMB) Q 0
 I '$$DELDISCNOASKDLPK^W4PRM Q 0
 Q 1
 ;
SETDELDISCPRM(VP,VZ,CD) ;
 N VL S VL=-1
 I CD["WHOSUBMIT" S VL=$$GETP^%W1PRM("MLZR")
 I CD["CAUSE" S VL=0
 I CD["DELETE" S VL=1
 I CD["EXIT2KITCHEN" S VL=0
 I VL<0 Q VL
 ; 
 D SBMVL(VP,VZ,CD,VL) ; --> NP=NP+1
 Q VL
 ;
 ; 
FREETEXT ;
 I $$NOFREECAUSE^W4PRM Q
 W "<tr>"
  W "<td align=""center"">"
   W "<input type=""button"" class=""rkvsbm"" style=""color:red;width:96%;HEIGHT:96%"" "
   W " value="""_$$^%W1DICT("FREETEXT")_""" "_$$^W4TOUCH_"=""FreeText()"" />",!
  W "</td>"
 W "</tr>",!
 Q
 ;
PCX(STAM) ; 
 I $$^W4SMALL Q 1 
 Q "<->" 
 ;
TIPMZMNOW(STAM) ;
 I VP="TIPMZ"&$$TIPMZM^W4PRM&'$$MGR^W4KOTMLZ Q 1
 Q 0 
 ;
BACK
 W "<tr "
  D TRDGSTYLE^W4KB
 W ">",! 
  W "<td align=""center"">"
   W "<input type=""button"" class=""rkvsbm"" style=""color:red;width:96%;height:96%"" "
   W " value="""_$$^%W1DICT("BACK")_""" "_$$^W4TOUCH_"=""Cnc()"" "
   W "/>",!
  W "</td>"
 W "</tr>",!
 Q
 ;
TSF(STAM) ; 
 Q 0 
 ;
BLIHNH(CD) ; 
 I $G(CD)="" Q 0
 Q $$^W4PRTBH(CD)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
