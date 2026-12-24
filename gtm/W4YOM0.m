W4YOM ; DOCH LEFI JAMIM                 [ 27.05.18 09:32 ] [ 26.05.18 18:02 ] [ 09.02.18 11:21 ] 
 N (JB,%ARG,%REM,YYMM,MESHAA,ADSHAA)
 D ^%W1ARG
 Q:$G(SHOW)=0
 ;
 S MESHAA0=MESHAA,ADSHAA0=ADSHAA
 I $$RNGSHAA D
 .I ADSHAA<MESHAA S ADSHAA=$$SHAA24(ADSHAA)
 .S MESHAA=$$SH^W4SHAA(MESHAA)
 .S ADSHAA=$$SH^W4SHAA(ADSHAA)
 ;
 S YY=$E(YYMM,1,2),MM=$E(YYMM,3,4) D MS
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
 K SUM S SSD=0,SHUM=0,SHUMMSD=0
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
 ...S SUM(J,K,"SD")=SSD,SUM(J,K,"SH")=SHUM,SUM(J,K,"SMSD")=SHUMMSD
 ...S:SSD SUM(J,"AVSD")=$G(SUM(J,"AVSD"))+1
 ...S:SHUM SUM(J,"AVSH")=$G(SUM(J,"AVSH"))+1
 ...S:SHUMMSD SUM(J,"AVSMSD")=$G(SUM(J,"AVSMSD"))+1
 ...S SUM(J,"SD")=$G(SUM(J,"SD"))+SSD
 ...S SUM(J,"SH")=$G(SUM(J,"SH"))+SHUM
 ...S SUM(J,"SMSD")=$G(SUM(J,"SMSD"))+SHUMMSD
 .
 .I $G(SUM(J,"AVSD")) S SUM(J,"AVSD")=$J($G(SUM(J,"SD"))/SUM(J,"AVSD"),1,1)
 .I $G(SUM(J,"AVSH")) S SUM(J,"AVSH")=$J($G(SUM(J,"SH"))/SUM(J,"AVSH"),1,1)
 .I $G(SUM(J,"AVSMSD")) S SUM(J,"AVSMSD")=$J($G(SUM(J,"SMSD"))/SUM(J,"AVSMSD"),1,1)
 .
 .D TR
 . S ST=$$TD("micreq","B")
 . F J1=1:1:K D  ; -- MISPAR SHAVUOT
 . .S ST=ST_$$TDL($S($G(SUM(J,J1,"SD")):$J($G(SUM(J,J1,"SD")),7),1:"-"))
 . D DOP(K)
 . S ST=ST_$$TDL($J($G(SUM(J,"SD")),8,1),"B")
 . S ST=ST_$$TDL($J($G(SUM(J,"AVSD")),9,1),"B")
 .D TRE
 .
 .I $$MISHL D
 ..D TR
 .. S ST=$$TD("dcrqn","B")
 .. F J1=1:1:K D
 ... S ST=ST_$$TDL($S($G(SUM(J,J1,"SMSD")):$J($G(SUM(J,J1,"SMSD")),1,1),1:"-"))
 .. D DOP(K)
 .. S ST=ST_$$TDL($J($G(SUM(J,"SMSD")),8,1),"B")
 .. S ST=ST_$$TDL($J($G(SUM(J,"AVSMSD")),9,1),"B")
 ..D TRE
 ..
 ..D TR
 .. S ST=$$TD("migelyn","B")
 .. F J1=1:1:K D
 .. .S ST=ST_$$TDL($S($G(SUM(J,J1,"SH"))-$G(SUM(J,J1,"SMSD")):$J($G(SUM(J,J1,"SH"))-$G(SUM(J,J1,"SMSD")),10,1),1:"-"))
 .. D DOP(K)
 .. S ST=ST_$$TDL($J($G(SUM(J,"SH"))-$G(SUM(J,"SMSD")),8,1),"B")
 .. S ST=ST_$$TDL($J($G(SUM(J,"AVSH"))-$G(SUM(J,"AVSMSD")),9,1),"B")
 ..D TRE
 .
 .D TR
 . S ST=$$TD("mekq","B")
 . F J1=1:1:K S ST=ST_$$TDL($S($G(SUM(J,J1,"SH")):$J($G(SUM(J,J1,"SH")),1,1),1:"-"))
 . D DOP(K)
 . S ST=ST_$$TDL($J($G(SUM(J,"SH")),9,1),"B")
 . S ST=ST_$$TDL($J($G(SUM(J,"AVSH")),9,1),"B")
 .D TRE
 .
 .D TR
 . S ST=$$TD("creql","B")
 . F J1=1:1:K S ST=ST_$$TDL($S($G(SUM(J,J1,"SD")):$J($G(SUM(J,J1,"SMSD"))/$G(SUM(J,J1,"SD")),1,1),1:"-"))
 . D DOP(K)
 . I $G(SUM(J,"AVSD")),$G(SUM(J,"SD")) D
 . .S ST=ST_$$TDL($J($G(SUM(J,"SMSD"))/SUM(J,"SD"),8,1),"B")
 . .S ST=ST_$$TDL($J($G(SUM(J,"AVSMSD"))/SUM(J,"AVSD"),9,1),"B")
 . I '$G(SUM(J,"AVSD"))!'$G(SUM(J,"SD")) D
 . .S ST=ST_$$TDL("&nbsp;","")
 . .S ST=ST_$$TDL("&nbsp;","")
 .D TRE
 ;
 W "</table>",!
 ;
 W "<br>",!
 ;
 ;-------------- TOTALS --------------------------
 W "<table dir="""_$$^%W1DIR_""">",!
  S SUMSD=0 F J1=1:1:7 S SUMSD=SUMSD+$G(SUM(J1,"SD"))
  S SUMSH=0 F J1=1:1:7 S SUMSH=SUMSH+$G(SUM(J1,"SH"))
  S SUMMSD=0 F J1=1:1:7 S SUMMSD=SUMMSD+$G(SUM(J1,"SMSD"))
  ;
  S ST=""
  D TR W $$TDL("&nbsp;") D TRE
  ;
  D TR
   S ST=$$TD("micreq k""dq","B")
   S ST=ST_$$TDL($J(SUMSD,6),"B")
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
  . S ST=ST_$$TDL($J(SUMMSD/SUMSD,9,1),"B")
  D TRE
 ;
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
 S SSD=0,SHUM=0,SHUMMSD=0 K @$$^W4MAIN("MMM")
 ;
 S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DD,HZ)) Q:HZ=""  D
 .D SUMHZ(HZ)
 ;
 ; ---------------------------------  ASHRAI ---
 K @$$^W4MAIN("TMPHZ")
 Q
 ;
 ;
SUMHZ(HZM)
 N (JB,%ARG,%REM,HZM,MESHAA0,ADSHAA0,MESHAA,ADSHAA,SHUM,SHUMMSD,SSD)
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
 I 'SOAD,$$^W4DLPK(NMB),$G(@$$^W4PRM@("MSPSD"))=1 S SOAD=1
 I $$^W4MSL(NMB) S SOAD=0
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
 .I I=+$$MM^%L1DC($H) W " selected=""selected"" "
 .W ">"_MM_"</option>",!
 W "</select>",!
 Q
 
 
 
 
