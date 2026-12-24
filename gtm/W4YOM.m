W4YOM ; DOCH LEFI JAMIM                 [ 02.11.25 14:41 ] [ 01.09.24 16:13 ] [ 06.10.21 12:58 ] 
 N (JB,%ARG,%REM,YYMM,MESHAA,ADSHAA)
 D ^%W1ARG
 Q:$G(SHOW)=0
 I '$D(%ARG("MESHAA"))!'$D(%ARG("ADSHAA")) W "A RANGE NOT DEFINED !" Q
 ;
 S MESHAA0=MESHAA,ADSHAA0=ADSHAA
 ;
 I $$RNGSHAA D
 .I ADSHAA<MESHAA S ADSHAA=$$SHAA24(ADSHAA)
 .S MESHAA=$$SH^W4SHAA(MESHAA)
 .S ADSHAA=$$SH^W4SHAA(ADSHAA)
 ;
 S YY=$E(YYMM,1,2),MM=$E(YYMM,3,4) D MS
 ;
 W "<div id=""excel""></div>",!
 ;
 D TBMAM 
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
  ;S ST=" mini itl zexikn g""ec "
  ;D HD(ST,18)
  S ST="[ "_$$^%W1DICT("WITHOUTTIPS")_" ] "_($P(DM(+MM),"\",2)_" "_MM_" yceg "_YY_" dpy ")
  D HD(ST,14)
  S ST=""
  ;
  I $$RNGSHAA D
  .D HD(ADSHAA0_" dry cr "_MESHAA0_" dryn ",12)
  D HD("")
 W "</table>",!
 ;
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellpadding=""5"" cellspacing=""0"" >",!
 ;
 K SUM S SSD=0,SDMSH=0,SHUM=0,SHUMMSD=0
 ;
 F J=1:1:7 D STR(J,MM) D  ; J - YOM SHAVUA
 .N I,K S K=0 ; -- K - MISP SHAVUOT ( AMUDIM )
 .F I=1:1:DM(+MM) D
 ..S DN=$TR($J(I,2)," ",0)
 ..S T=YY_MM_DN,T1=$$^%L1DC(T,4)
 ..S DEN=(5+(T1-54999)#7)#7 S:DEN=0 DEN=7
 ..I DEN=J D
 ...S K=K+1 S DAT=YY_MM_DN
 ...D SUM(DAT) ; !!!!!!!!!!!
 ...S SUM(J,K,"SD")=SSD
 ...S SUM(J,K,"SDMSH")=SSDMSH
 ...S SUM(J,K,"SH")=SHUM
 ...S SUM(J,K,"SMSD")=SHUMMSD
 ...S SUM(J,K,"SMSH")=SHUM-SHUMMSD
 ...S:SSD SUM(J,"AVSD")=$G(SUM(J,"AVSD"))+1
 ...S:SHUM SUM(J,"AVSH")=$G(SUM(J,"AVSH"))+1
 ...S:SHUMMSD SUM(J,"AVSMSD")=$G(SUM(J,"AVSMSD"))+1
 ...S SUM(J,"SD")=$G(SUM(J,"SD"))+SSD
 ...S SUM(J,"SDMSH")=$G(SUM(J,"SDMSH"))+SSDMSH
 ...S SUM(J,"SH")=$G(SUM(J,"SH"))+SHUM
 ...S SUM(J,"SMSD")=$G(SUM(J,"SMSD"))+SHUMMSD
 ...;;S SUM(J,"SLRY")=$G(SUM(J,"SLRY"))+SLRY
 .
 .I $$RKV(J,"AVSD") S SUM(J,"AVSD")=$J($G(SUM(J,"SD"))/SUM(J,"AVSD"),1,1)
 .I $$RKV(J,"AVSH") S SUM(J,"AVSH")=$J($G(SUM(J,"SH"))/SUM(J,"AVSH"),1,1)
 .I $$RKV(J,"AVSMSD") S SUM(J,"AVSMSD")=$J($G(SUM(J,"SMSD"))/SUM(J,"AVSMSD"),1,1)
 .
 .D TR
 .D
 .. S ST=$$TD("micreq","B")
 .. N SSDA,SSA S SSDA=0,SSA=0
 .. F J1=1:1:K D  ; -- MISPAR SHAVUOT
 .. . N SDA S SDA="-"
 .. . S SDA=$G(SUM(J,J1,"SD"))+$G(SUM(J,J1,"SDMSH"))
 .. . I SDA S SSDA=SSDA+SDA,SSA=SSA+1
 .. . I 'SDA S SDA=""
 .. .S ST=ST_$$TDL(SDA)
 .. D DOP(K)
 .. S ST=ST_$$TDL(SSDA,"B")
 .. N AV S AV="-" I SSA S AV=$J(SSDA/SSA,1,1)
 .. S ST=ST_$$TDL($J(AV,1,1),"B")
 .D TRE
 .
 .I $$MISHL D
 ..D TR
 .. S ST=$$TD("dcrqn","B")
 .. F J1=1:1:K D
 ... S ST=ST_$$TDL($S($$RKV(J,J1,"SMSD"):$J($$RKV(J,J1,"SMSD"),1,1),1:"-"))
 .. D DOP(K)
 .. S ST=ST_$$TDL($J($$RKV(J,"SMSD"),8,1),"B")
 .. S ST=ST_$$TDL($J($$RKV(J,"AVSMSD"),9,1),"B")
 ..D TRE
 .
 .D TR
 . S ST=$$TD("migelyn","B")
 . F J1=1:1:K D
 . .S ST=ST_$$TDL($S($$RKV(J,J1,"SH")-$$RKV(J,J1,"SMSD"):$J($$RKV(J,J1,"SH")-$$RKV(J,J1,"SMSD"),10,1),1:"-"))
 . D DOP(K)
 . S ST=ST_$$TDL($J($$RKV(J,"SH")-$$RKV(J,"SMSD"),8,1),"B")
 . S ST=ST_$$TDL($J($$RKV(J,"AVSH")-$$RKV(J,"AVSMSD"),9,1),"B")
 .D TRE
 .
 .D TR
 . S ST=$$TD("zexikn k""dq","B")
 . F J1=1:1:K S ST=ST_$$TDL($S($$RKV(J,J1,"SH"):$J($$RKV(J,J1,"SH"),1,1),1:"-"))
 . D DOP(K)
 . S ST=ST_$$TDL($J($$RKV(J,"SH"),9,1),"B")
 . S ST=ST_$$TDL($J($$RKV(J,"AVSH"),9,1),"B")
 .D TRE
 .
 .D TR
 . N SAV,SA,SSUMA S SSUMA=0,SA=0
 . S ST=$$TD("creql","B")
 . F J1=1:1:K D
 .. N AV,SDA,SUMA
 .. S SDA=$G(SUM(J,J1,"SD"))+$G(SUM(J,J1,"SDMSH")),SA=SA+SDA
 .. S SUMA=$$RKV(J,J1,"SMSD")+$$RKV(J,J1,"SMSH") I SUMA S SSUMA=SSUMA+SUMA
 .. S AV="-" I SDA S AV=$J(SUMA/SDA,1,1)
 .. S ST=ST_$$TDL(AV)
 . D DOP(K)
 .
 .S ST=ST_$$TDL("&nbsp;","")
 . I SA D
 . .S ST=ST_$$TDL($J(SSUMA/SA,8,1),"B")
 . I 'SA D
 . .S ST=ST_$$TDL("&nbsp;","")
 .D TRE
 .
 D SSHAVUA
 ;
 W "</table>",!
 ;
 W "<br>",!
 ;
 ;;D TOT
 Q
 ;
 ;
STR(JOM,MM) ;-- HEADER
 N ST,K,I,T,T1,DEN,DN
 W "<tr>"
  S ST=$$TD($E("`abcdey",JOM),"TH")
  S K=0 F I=1:1:+DM(+MM) D
  .S DN=$TR($J(I,2)," ",0)
  .S T=YY_MM_DN,T1=$$^%L1DC(T,4)
  .S DEN=(5+(T1-54999)#7)#7 S:DEN=0 DEN=7
  .I DEN=JOM D
  ..S ST=ST_$$TD(DN_"/"_MM_"/"_YY,"TH") S K=K+1
  D DOP(K,"TH")
  S ST=ST_$$TD("k""dq","TH")
  S ST=ST_$$TD("rvenn","TH")
 D TRE
 Q
 ;
 ;
SUM(DAT) ;
 N HB,DD S DD=$$^%L1DC(DAT,4) Q:'DD
 S SSD=0,SSDMSH=0,SHUM=0,SHUMMSD=0 K @$$^W4MAIN("MMM")
 ;
 S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DD,HZ)) Q:HZ=""  D
 .D SUMHZ(HZ)
 .
 ; ---------------------------------  ASHRAI ---
 K @$$^W4MAIN("TMPHZ")
 Q
 ;
 ;
SUMHZ(HZM)
 N (JB,%ARG,%REM,YYMM,HZM,MESHAA0,ADSHAA0,MESHAA,ADSHAA,SHUM,SHUMMSD,SSD,SSDMSH)
 S (SHUL,NMB,NAME)=""
 Q:'$D(@$$^W4ORD@(HZM))
 N DD,HB,OK
 S HZSCR=$$HZSCR(HZM)
 D GA^W4SCREF(HZSCR,$$^W4ORD_"(HZM)")
 ;
 S OK=1 I $$RNGSHAA D  Q:'OK
 .N SHAA S SHAA=$$^W4SHAA(HZM)
 .I SHAA<MESHAA!(SHAA>(ADSHAA-1)) S OK=0
 ;
 S SOAD=$$^W4SOAD(HZM)
 ;
 I $$^W4MSL(NMB) D
 .I $G(@$$^W4PRM@("SDMSL")) D
 ..I 'SOAD S SOAD=$S(TSHL>0:1,TSHL<0:-1,1:0)
 ..S SSDMSH=SSDMSH+SOAD
 .S SOAD=0
 ;
 I TSHL+HNH S SSD=SSD+SOAD
 ;
 S SHUM=SHUM+SHUL+SHULA-TIP ; - TL ?
 ;
 ;;W "SHUM="_SHUM_"  HZM="_HZM_"  SHUL="_SHUL,!
 ;
 I $$^W4MSD(NMB) S SHUMMSD=SHUMMSD+SHUL+SHULA-TIP ; - TL ?
 Q
 ;
 ;
MS ;
 S DM(1)="31\x`epi"
 S DM(2)=$S(YY#4:28,1:29)_"\x`exat"
 S DM(3)="31\uxn"
 S DM(4)="30\lixt`"
 S DM(5)="31\i`n"
 S DM(6)="30\ipei"
 S DM(7)="31\ilei"
 S DM(8)="31\hqebe`"
 S DM(9)="30\xanhtq"
 S DM(10)="31\xaehwe`"
 S DM(11)="30\xanaep"
 S DM(12)="31\xanvc"
 Q
 ;
HD(TXT,SZ) ;
 I '$G(SZ) S SZ=14
 W "<tr style=""text-align:center;font-size:"_$$^W3FSZ(SZ)_""">"
  W "<td>"
   W $$H2U^%L1FRM(TXT)
  W "</td>",!
 W "</tr>",!
 Q
 ;
TDL(TXT,PR) ;
 N STYLE S STYLE=""
 I $G(PR)="B" S STYLE="style=""font-weight:bold"" "
 N ALIGN S ALIGN=$$^%W1ALIGN
 I TXT="-" S ALIGN="align=""center"" "
 I $$SPA^%L1FRM(TXT),TXT["." S TXT=$$ZPT^%L1FRM(TXT)
 Q "<td dir=""LTR"" "_ALIGN_" "_STYLE_">"_TXT_"</td>"
 ;
TD(TXT,PR) ;
 N STYLE S STYLE=""
 I $G(PR)="TH" Q "<th>&nbsp;&nbsp;&nbsp;"_$$H2U^%L1FRM(TXT)_"&nbsp;&nbsp;&nbsp;</th>"
 I $G(PR)="B" S STYLE="style=""font-weight:bold"" "
 N ALIGN S ALIGN=$$^%W1ALIGN
 I TXT="-" S ALIGN="align=""center"" "
 Q "<td "_ALIGN_" "_STYLE_">"_$$H2U^%L1FRM(TXT)_"</td>"
 ;
TDSP(STAM) ;
 Q "<td width=""10%"">&nbsp;</td>"
 ;
TR ;
 W "<tr>",!
 Q
 ;
TRS ;
 W "<tr style=""background-color:yellow;font-weight:bold"">",!
 Q
TRE ;
 W ST,"</tr>",!
 Q
 ;
MISHL(STAM) ;
 I $$MSL^W4PRM Q 1
 Q 0
 ;
HZSCR(HZM) ;
 N NMB
 S NMB=$$NMB^W4HZMST(HZM)
 Q $S($$^W4MSD(NMB):"P1HZMS",1:"P1HZ")
 ;
WAS(HZM) ;
 I $D(@$$^W4MAIN("MMM")@(HZM)) Q 1
 Q 0
 ;
SETWAS(HZM) ;
 S @$$^W4MAIN("MMM")@(HZM)=""
 Q
 ;
DOP(K,TH) ;
 I K<5 S ST=ST_$$TD("-",$G(TH))
 Q
 ;
SHAA24(SHAA) ;
 Q $$SH^W4SHAA(24+SHAA)_":"_$P(SHAA,":",2)
 ;
RNGSHAA(STAM) ;
 I MESHAA0'="00:00" Q 1
 I ADSHAA0'="00:00" Q 1
 Q 0
 ;
SELMM ;
 N I
 W "<select id=""DATIDmm"" >",!
 F I=1:1:12 D
 .N MM S MM=$TR($J(I,2)," ",0)
 .W "<option value="""_MM_""" "
 .D
 ..I $G(%ARG("MM")) D  Q
 ...I I=+%ARG("MM") W " selected=""selected"" "
 ..I I=+$$MM^%L1DC($H) W " selected=""selected"" "
 .W ">"_MM_"</option>",!
 W "</select>",!
 Q
 ;
 ;
SSHAVUA ; 
 N (JB,%ARG,YYMM,SUM)
 S MXK=5
 D TRS
  W "<th>"_$$H2U^%L1FRM("reay k""dq")_"</th>"
  F K=1:1:MXK W "<th>"_K_"</th>"
  W "<th>"_$$H2U^%L1FRM("k""dq")_"</th>"
  W "<th>"_$$H2U^%L1FRM("rvenn")_"</th>"
 W "</tr>"
 ;
 D TRS
  S ST=$$TD("micreq","B")
  N SSDA,SSA S SSDA=0,SSA=0
  ;
  F K=1:1:MXK D
  .N SDA S SDA="-"
  .S SDA=$$SS(K,"SD")+$$SS(K,"SDMSH")
  .I SDA S SSDA=SSDA+SDA,SSA=SSA+1
  .I 'SDA S SDA=""
  .S ST=ST_$$TDL(SDA)
  ;
  S ST=ST_$$TDL(SSDA,"B")
  N AV S AV="-" I SSA S AV=$J(SSDA/SSA,1,1)
  S ST=ST_$$TDL(AV,"B")
 D TRE
 ;
 I $$MISHL D
 .D TRS
 . S ST=$$TD("dcrqn","B"),J1=0
 . S J1=0 
 . F K=1:1:MXK D
 .. N SMSD S SMSD=$$RKV1($$SS(K,"SMSD"))
 .. S ST=ST_$$TDL($S(SMSD:$J(SMSD,1,1),1:"-"))
 .. I SMSD S J1=J1+1 
 .
 . N SSMSD S SSMSD=$$RKV1($$SS(0,"SMSD"))
 . S ST=ST_$$TDL($J(SSMSD,8,1),"B")
 . S ST=ST_$$TDL($S(J1:$J(SSMSD/J1,9,1),1:"-"),"B")
 .D TRE
 ;
 D TRS
  S ST=$$TD("migelyn","B")
  S J1=0
  F K=1:1:MXK D
  .N SMSH S SMSH=$$SS(K,"SH")-$$SS(K,"SMSD")
  .S ST=ST_$$TDL($S(SMSH:$J($$RKV1(SMSH),10,1),1:"-"))
  .I SMSH S J1=J1+1
  ;
  N SS S SS=$$RKV1($$SS(0,"SH")-$$SS(0,"SMSD"))
  S ST=ST_$$TDL($J(SS,8,1),"B")
  S ST=ST_$$TDL($S(J1:$J(SS/J1,9,1),1:"-"),"B")
 D TRE
 ;
 D TRS
  S ST=$$TD("zexikn k""dq","B")
  S J1=0
  F K=1:1:MXK D
  .N SSH S SSH=$$RKV1($$SS(K,"SH"))
  .S ST=ST_$$TDL($S(SSH:$J(SSH,1,1),1:"-"))
  .I SSH S J1=J1+1
  ;
  N SS S SS=$$RKV1($$SS(0,"SH"))
  S ST=ST_$$TDL($J(SS,9,1),"B")
  S ST=ST_$$TDL($S(J1:$J(SS/J1,9,1),1:"-"),"B")
 D TRE
 ;
 D TRS
  N SAV,SA,SSUMA S SSUMA=0,SA=0
  S ST=$$TD("creql","B")
  N SUMA,SDA S (SUMA,SDA)=0
  ;
  F K=1:1:MXK D
  . S SDA=$$SS(K,"SD")+$$SS(K,"SDMSH"),SA=SA+SDA
  . S SUMA=$$RKV1($$SS(K,"SMSD")+$$SS(K,"SMSH")) I SUMA S SSUMA=SSUMA+SUMA
  . S AV="-" I SDA S AV=$J(SUMA/SDA,1,1)
  . S ST=ST_$$TDL(AV)
  ;
  S ST=ST_$$TDL("&nbsp;","")
  I SA D
  .S ST=ST_$$TDL($J(SSUMA/SA,8,1),"B")
  I 'SA D
  .S ST=ST_$$TDL("&nbsp;","")
 D TRE
 Q
 ;
 ;
SS(K,IND) ; 
 N RES S RES=0
 I K D  Q RES
 .S RES=0
 .N N S N="" F  S N=$O(SUM(N)) Q:N=""  D
 ..S RES=RES+$G(SUM(N,K,IND))
 ;
 N N,N1 S N="" F  S N=$O(SUM(N)) Q:N=""  D
 .S N1="" F  S N1=$O(SUM(N,N1)) Q:N1=""  D 
 ..S RES=RES+$G(SUM(N,N1,IND))
 Q RES
 ;
 ;
TOT ; 
 ;-------------- TOTALS --------------------------
 W "<table dir="""_$$^%W1DIR_""">",!
  S SUMSD=0 F J1=1:1:7 S SUMSD=SUMSD+$G(SUM(J1,"SD"))
  S SUMSDMSH=0 F J1=1:1:7 S SUMSDMSH=SUMSDMSH+$G(SUM(J1,"SDMSH"))
  S SDA=SUMSD I $G(@$$^W4PRM@("SDMSL")) S SDA=SDA+SUMSDMSH
  S SUMSH=0 F J1=1:1:7 S SUMSH=SUMSH+$$RKV(J1,"SH")
  S SUMMSD=0 F J1=1:1:7 S SUMMSD=SUMMSD+$$RKV(J1,"SMSD")
  ;
  S ST=""
  D TR W $$TDL("&nbsp;") D TRE
  ;
  D TR
   S ST=$$TD("micreq k""dq","B")
   S ST=ST_$$TDL(SDA,"B")
   S ST=ST_$$TDSP
  ;D TRE
  ;
  I $$MISHL D
  .;D TR
  . S ST=ST_$$TD("dcrqn k""dq","B")
  . S ST=ST_$$TDL($J(SUMMSD,9,1),"B")
  . S ST=ST_$$TDSP
  .;D TRE
  .
  .;D TR
  . S ST=ST_$$TD("migelyn k""dq","B")
  . S ST=ST_$$TDL($J(SUMSH-SUMMSD,9,1),"B")
  . S ST=ST_$$TDSP
  .;D TRE
 ;
   S ST=ST_$$TD("zexikn k""dq","B")
   S ST=ST_$$TDL($J(SUMSH,9,1),"B")
   S ST=ST_$$TDSP
  ;
  I SUMSD D
  . S ST=ST_$$TD("creq rvenn","B")
  . I '$G(@$$^W4PRM@("SDMSL")) D
  .. S ST=ST_$$TDL($J(SUMMSD/SUMSD,1,1),"B")
  . I $G(@$$^W4PRM@("SDMSL")) D
  .. S ST=ST_$$TDL($J(SUMSH/SDA,1,1),"B")
  D TRE
 Q
 ;
RKV(I1,I2,I3) ;
 I $G(I3)="" D 
 .S VL=$G(SUM(I1,I2))
 I $G(I3)'="" D 
 .S VL=$G(SUM(I1,I2,I3))
 ;
 Q $$RKV1(VL)
 ;
 ;
RKV1(VL) ;
 N DT S DT=$$^%L1DC("01"_$E(YYMM,3,4)_$E(YYMM,1,2),3)
 S MAM=$$MAMD^W4L(DT)
 I $$LMAM S VL=$J(VL*100/(100+MAM),2,2)
 Q VL
 ;
 ;
LMAM(STAM) ;
 I $G(%ARG("LMAM"))="",$$LMAM^W4PRM S %ARG("LMAM")=1
 Q $G(%ARG("LMAM"))
 ;
TBMAM ;
 I $$^W4DPNMAM Q
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("AFTERTAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""mam"" "_$S('$$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('0')"" >"
   W "</td>"
   W "<td>"
    W $$^%W1DICT("BEFORETAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""mam"" "_$S($$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('1')"" >"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 
 
 
 
 
 
 
 
 
 
