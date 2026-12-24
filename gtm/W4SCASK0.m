W4SCASK ; [ 20.09.12 15:46 ] [ 21.06.12 20:34 ] [ 20.06.12 10:56 ]
 N (JB,%ARG,%REM)
 Q:$G(%ARG("SHOW"))=0
 ;
 D NOSELECT^%W1JS
 ;
 S VP=$$VP Q:VP=""
 I VP="YESNO"!(VP="DISCOUNT")!(VP="DISCIT")!(VP="FIRE") S VZ="ASK"
 E  S VZ=$G(%ARG("VZ")) I VZ="" Q
 D PUT^%W1PRM("VZ",VZ)
 ;
 I $$FIRST!(VP="YESNO") D
 .D CREATE^W4ASK(VP,VZ)
 .;;D KILL^W4TMPANS(VP)
 .D INITUR^W4MENUBT(VP)
 ;
 I $G(%ARG("NP")) D PUT^%W1PRM("NP",%ARG("NP"))
 S NP=$$GET^%W1PRM("NP") I NP<1 S NP=$$FIRST^W4ASK(VP,VZ)
 ;
 Q:NP=""
 ;
 I VZ="MLZ"!(VZ="MSH") D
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
 I $G(%ARG("HEAD"))="" S %ARG("HEAD")=$$NM^W4ASK(VP,VZ,NP)
 ;
 Q:%ARG("HEAD")=""
 ;
 S OU=$$OU^W4ASK(VP,VZ,NP) I OU,'$G(%ARG("IN")) Q
 ;
 I $$MENU^W4ASK(VP,VZ,NP) D MENU(VP,VZ,NP) Q
 ;
 S CD=$$NM^W4ASK(VP,VZ,NP) Q:CD=""
 D PUT^%W3DEB("W4SCASK","VP=VP & VZ=VZ & NP=NP & CD=CD")
 I $G(%ARG("VL"))'="" S VL=%ARG("VL") G KB
 S VL=$$GET^W4TMPANS(VP,CD)
 I VL="" S VL=$$DFLT^W4ASK(VP,VZ,NP)
 ;
KB ;
 D
 .N DL S DL=$$DL^W4ASK(VP,VZ,NP)
 .
 .I DL["H" D  Q
 ..S %ARG("MAXL")=+DL
 ..S TXT="~~"_$$TV^%W1DICT($$^%W1LNG,$G(%ARG("HEAD")))
 ..S %ARG("VL")=VL
 ..D ^W4ABC(TXT)
 .
 .D KB^W4KB(+$$DL^W4ASK(VP,VZ,NP),VL)
 ;
 I VP="FNDORD"&(VZ="ORDNMB")&$G(%ARG("TABLE")) D  ; -- TABLE HISTORY
 .W "<div align=""center"">",!
 .W " <table>",!
 .W "  <tr>"
 .  W "<td align=""center"">"
 .  W "<input type=""button"" style=""height:50px;width:100%;text-align:center;color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_""" value="""_$$^W4DICTHS(%ARG("TABLE"))_""" onMouseUp=""TableHistory()"" >"
 .  W "</td>"
 .W "  </tr>",!
 .W " </table>",!
 .W "</div>",!
 ;
 Q
 ;
 ;
SBM(PRM) ;
 N %SC
 N NP,VP,VZ,VL,DL,CMD,PRMDEL
 S NP=+$$GET^%W1PRM("NP")
 S VP=$$VP
 S VZ=$$GET^%W1PRM("VZ")
 S:VZ["UNDEF" VZ=""
 ;
 I '$L(VP) Q "0;NOVP"
 I '$L(VZ) Q "0;NOVZ"
 S:NP<1 NP=$$FIRST^W4ASK(VP,VZ)
 ;;W "NP="_NP,!
 ;
 S VL=$P(PRM,"::",1,2)
 ;
 I VP="DEL" D
 .S PRMDEL=$P(PRM,"::",3)
 ;
 S DL=$$DL^W4ASK(VP,VZ,NP)
 N CMD S CMD=$$CMD^W4ASK(VP,VZ,NP)
 S CD=$$NM^W4ASK(VP,VZ,NP)
 I CD="" Q "0;NOCD"
 N OK
 ;
 I $L(CMD) D @CMD I $D(%SC("ER")) S OK="0;"_$G(%SC("ER","MSG")) Q OK
 ;
 I VP="FNDORD"&(VZ="ORDNMB")&VL D  Q OK
 .I $D(@$$^W4ORD@(VL))<11 D  Q
 ..S OK="0;ORDERNOTEXIST"
 .S OK="ORD:"_VL
 ;
 I VP="DISCOUNT"!(VP="DISCIT") S OK=1 D PUTDSC(+$P(VL,"::",2)) Q OK
 ;
 I VP="FIRE" D  Q 1
 .N HZM S HZM=$$GET^%W1PRM("HZM") Q:'HZM
 .N NOFIRE S NOFIRE=+$$GET^%W1PRM("NOFIRE")
 .D KILL^%W1PRM("NOFIRE")
 .D ^W4FIRE(HZM,$P(VL,"::"),NOFIRE)
 ;
 I DL["H" S VL=$$INVH^%L1FRM($$CNWEB^%L1FRM(VL))
 ;
 D PUT^W4TMPANS(VP,CD,VL) ; -- OTVET !
 ;
 K @$$^W4TMPANS@(VP,CD,"DFLT")
 ;;D KILLUR^W4MENUBT(VP)
 ;
 S NP=$$NEXT^W4ASK(VP,VZ,NP)
 I NP="" D  Q "END"
 .D KILLUR^W4MENUBT(VP)
 ;
 I VP="DEL"&(NP>2)&($G(PRMDEL)<4) D  Q "END"
 .;;D KILLUR^W4MENUBT(VP)
 ;
 D PUT^%W1PRM("NP",NP)
 ;
 I VP="XMENU",NP=2 Q "1;"_+VL
 ;
 Q 1
 ;
 ;
TIPMZ ;
 D NOZERO Q:$G(%SC("ER"))
 S VL=$J(VL,2,2)
 N IND,WAITER
 S IND=$$GET^%W1PRM("TIPMZIND")
 S WAITER=$$GET^%W1PRM("TIPMZWAITER")
 I IND=""!(IND["UNDEF") Q
 I WAITER=""!(WAITER["UNDEF") Q
 S @$$^W4GL("TIPMZ")@(IND,WAITER)=VL
 D ^%S2GLSV($$^W4GL("TIPMZ")_"("""_IND_""","""_WAITER_""")",$$^W4FGIB)
 D KILL^%W1PRM("TIPMZIND")
 D KILL^%W1PRM("TIPMZWAITER")
 Q
 ;
CNC(PRM) ;
 N NP,VP,VZ,VL,DL
 S NP=+$$GET^%W1PRM("NP")
 S VP=$$VP
 S VZ=$$GET^%W1PRM("VZ")
 I '$L(VP) Q "0;NOVP"
 I '$L(VZ) Q "0;NOVZ"
 S:NP<1 NP=$$FIRST^W4ASK(VP,VZ)
 S VL=PRM
 S NP=$$PREV^W4ASK(VP,VZ,NP) I NP="" Q "BEG"
 D PUT^%W1PRM("NP",NP)
 D KILLUR^W4MENUBT(VP)
 Q 1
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
 W "<table dir="""_$$^%W1DIR_""" style=""width:200px"">",!
 N N
  W "<tr>"
   W "<td align=""center"" class=""rkvhd"" >"
    N ZASK S ZASK=$P($G(@GLASK@(VP,VZ,NP)),";")
    I $L($G(%ARG("ASK"))) S ZASK=%ARG("ASK")
    W $$^%W1DICT(ZASK)
   W "</td></tr>",!
  ;
  S RL=$$MENURL^W4ASK(VP,VZ,NP)
  S N=$$LAST^W4MENUBT($$VP)
  ;
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""1"" cellpadding="""_$S(VP="YESNO":20,1:15)_""" width=""100%"">",!
    ;
    S PREND=0,PRGLB=0
    N SH S SH=0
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
  ..W "<tr><td>&nbsp;</td></tr>",!
  .Q:$G(%ARG("NOBACK"))
  .W "<tr>"
  . W "<td align=""center"">"
  .  W "<input type=""button"" class=""rkvsbm"" style=""color:red"" value="""_$$^%W1DICT("BACK")_""" onMouseUp=""Cnc()"" />",!
  . W "</td>"
  .W "</tr>",!
  ;
  I N'="END"!($$PG^W4MENUBT($$VP)>1) D
  .W "<tr>"
  . W "<td><table width=""100%"" height=""100%"" dir="""_$$^%W1DIR_""" border=""1"" cellpadding=""10"">"
  .  W "<tr>"
  .   W "<td class=""btntb"" style=""color:green"" onMouseUp=""PageDown()"" />"_$$^%W1DICT("DOWN")_"</td>",!
  .   I '$G(%ARG("NOBACK")) W "<td class=""btntb"" style=""color:red"" onMouseUp=""Cnc()"">"_$$^%W1DICT("BACK")_"</td>",!
  .   W "<td class=""btntb"" style=""color:green"" onMouseUp=""PageUp()"" />"_$$^%W1DICT("UP")_"</td>",!
  . W "</td>"
  .W "</tr></table></td></tr>",!
 ;
EMENU W "</table>",!
 W "</div>",!
 Q
 ;
VP(STAM) ;
 D GLASK I GLASK["W4PAY" Q $$GET^%W1PRM("VT")
 I $L($G(%ARG("VP"))) D PUT^%W1PRM("VP",%ARG("VP"))
 Q $$GET^%W1PRM("VP")
 ;
FIRST(STAM) ;
 Q $G(%ARG("FIRST"))
 ;
LINE(CD,VL,PR,SIZE,COLOR) ;
  I '$G(SIZE) S SIZE=14
  W "<tr >"
   W "<td class=""digit"" style=""font-size:"_$$^W3FSZ(SIZE)
   I $L($G(COLOR)) W ";color:"_COLOR
   W """"
   W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
   W " onMouseDown=""this.style.backgroundColor='gray'"""
   W " onMouseUp=""this.style.backgroundColor='#eaeaea'; ClickMenu('"_VL_"','"_CD_"')"""
   W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
   W ">"
   I '$G(PR) W $$^%W1DICT(CD)
   I $G(PR) W $$H2U^%L1FRM(CD)
   W "</td>",!
  W "</tr>",!
  S SH=SH+1
 Q
 ;
DIGIT ;
 W " align=""center"" class=""digit"" style=""font-size:"_$$^W3FSZ(14)_""""
 Q
 ;
PUTDSC(VL) ;
 N HZM S HZM=$$GET^%W1PRM("HZM") ;;Q:'HZM
 I VP="DISCIT" D  Q
 .N LAST
 .I '$$GET^%W1PRM("SHIDH") Q
 .S LAST=+$$GET^%W1PRM("SHIDH")
 .;;I '$$GET^%W1PRM("SHIDH") S LAST=$O(@$$^W3TMPORD@(JB,99999),-1)
 .Q:'LAST
 .S $P(@$$^W3TMPORD@(JB,LAST),"~",6)=VL
 .D KILL^%W1PRM("SHIDH")
 ;
 I $$D^W3TMPORD(JB)=11 D
 .D PUT^W3HZMST(JB,"AHUZ",VL)
 .D PUT^W3HZMST(JB,"TSHL",$$CALC^W3HZMST(JB))
 .D PUT^W3HZMST(JB,"HNH",$$SHNH^W4HZMST(HZM))
 ;
 I $G(HZM),$D(@$$^W4ORD@(HZM)) D
 .D PUT^W4HZMST(HZM,"HNHAH",VL)
 .D PUT^W4HZMST(HZM,"HNH",$$SHNH^W4HZMST(HZM))
 .D PUT^W4HZMST(HZM,"TSHL",$$TOTORD^W4HZMST(HZM))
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
 .S @$$^W4MAIN("TMPPOS")@(N)=N
 Q
 ;
CRTMPMLZ(VZ) ;
 N N,MLZ,PSL S N="" I '$D(P1DZ) D ^W4IN
 S MLZ=""
 K @$$^W4MAIN("TMPMLZ")
 S N="" F  S N=$O(@$$^W4GL("P1H")@(P1DZ,N)) Q:N=""  D
 .I VZ="MLZ"&$$MSD^W4HZMST(N) D  Q:'MLZ
 ..S MLZ=$G(@$$^W4GL("P1MLZ")@(N)) I 'MLZ S MLZ=$$MKBL^W4HZMST(N)
 .
 .I VZ="MSH"&$$MSL^W4HZMST(N) D
 ..S PSL=$$PSL^W4HZMST(N) I 'PSL S PSL=9999
 ..S MLZ=PSL
 .I MLZ S @$$^W4MAIN("TMPMLZ")@(MLZ)=$$^W4NAME(MLZ)
 Q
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
VLDNMB ;
 I VL'?."-"1N.N.".".N D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="NUMBERONLY"
 Q
USDISCIT(STAM) ;
 Q 1
 I VL<30 Q 1
 Q 0
