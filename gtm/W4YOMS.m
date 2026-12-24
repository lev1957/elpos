W4YOMS ; DOCH LEFI JAMIM                 [ 07.06.22 08:54 ] [ 07.10.21 08:45 ] [ 06.10.21 13:00 ] 
 N (JB,%ARG,%REM,MESHAA,ADSHAA)
 D ^%W1ARG
 Q:$G(SHOW)=0
 ;
 S MESHAA0=MESHAA,ADSHAA0=ADSHAA
 ;
 I $$RNGSHAA D
 .I ADSHAA<MESHAA S ADSHAA=$$SHAA24(ADSHAA)
 .S MESHAA=$$SH^W4SHAA(MESHAA)
 .S ADSHAA=$$SH^W4SHAA(ADSHAA)
 ;
 S YY1=$E(YYMM1,3,4),MM1=$E(YYMM1,5,6) D MS(YY1)
 S YY2=$E(YYMM2,3,4),MM2=$E(YYMM2,5,6) D MS(YY2)
 ;
 S STYLE2="color:grey"
 ;
 W "<div id=""excel""></div>",!
 ;
 D TBMAM
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
  S ST="[ "_$$^%W1DICT("WITHOUTTIPS")_" ] "_MM2_" yceg "_YY2_" dpy len "_MM1_" yceg "_YY1_" dpy ly zexikn z`eeyd"
  D HD(ST,14)
  S ST=""
  ;
  I $$RNGSHAA D
  .D HD(ADSHAA0_" dry cr "_MESHAA0_" dryn ",12)
  D HD("")
 W "</table>",!
 ;
 K SUM S SSD=0,SSDMSH=0,SHUM=0,SHUMMSD=0
 ;
 D PREP(YY1,MM1,1)
 D PREP(YY2,MM2,2)
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"" cellpadding=""5"" cellspacing=""0"" >",!
  F J=1:1:7 D SHOW(J) ; --- !!!!!!!!!!!!!!
 W "</table>",!
 ;
 ;-------------- TOTALS --------------------------
 W "<table dir="""_$$^%W1DIR_""">",!
  S SUMSD1=0 F J1=1:1:7 S SUMSD1=SUMSD1+$G(SUM(J1,1,"SD"))
  S SUMSDMSH1=0 F J1=1:1:7 S SUMSDMSH1=SUMSDMSH1+$G(SUM(J1,1,"SDMSH"))
  S SDA1=SUMSD1 I $G(@$$^W4PRM@("SDMSL")) S SDA1=SDA1+SUMSDMSH1
  S SUMSH1=0 F J1=1:1:7 S SUMSH1=SUMSH1+$G(SUM(J1,1,"SH"))
  S SUMMSD1=0 F J1=1:1:7 S SUMMSD1=SUMMSD1+$G(SUM(J1,1,"SMSD"))
  ;
  S SUMSD2=0 F J1=1:1:7 S SUMSD2=SUMSD2+$G(SUM(J1,2,"SD"))
  S SUMSDMSH2=0 F J1=1:1:7 S SUMSDMSH2=SUMSDMSH2+$G(SUM(J1,2,"SDMSH"))
  S SDA2=SUMSD2 I $G(@$$^W4PRM@("SDMSL")) S SDA2=SDA2+SUMSDMSH2
  S SUMSH2=0 F J1=1:1:7 S SUMSH2=SUMSH2+$G(SUM(J1,2,"SH"))
  S SUMMSD2=0 F J1=1:1:7 S SUMMSD2=SUMMSD2+$G(SUM(J1,2,"SMSD"))
  ;
  S ST=""
  D TR W $$TDSP D TRE
  ;
  D TR
   S ST=$$TDSP
   S ST=ST_$$TD("micreq k""dq","B")
   S ST=ST_$$TDL(SDA1,"B")
   S ST=ST_$$TDSP
  ;
  I $$MISHL D
  . S ST=ST_$$TD("dcrqn k""dq","B")
  . S ST=ST_$$TDL($J($$RKV(SUMMSD1),9,1),"B")
  . S ST=ST_$$TDSP
  .
  . S ST=ST_$$TD("migelyn k""dq","B")
  . S ST=ST_$$TDL($J($$RKV(SUMSH1-SUMMSD1),9,1),"B")
  . S ST=ST_$$TDSP
 ;
   S ST=ST_$$TD("zexikn k""dq","B")
   S ST=ST_$$TDL($J($$RKV(SUMSH1),9,1),"B")
   S ST=ST_$$TDSP
  ;
  I SDA1 D
  . S ST=ST_$$TD("creq rvenn","B")
  . S ST=ST_$$TDL($J($$RKV(SUMSH1)/SDA1,9,1),"B")
  D TRE
  ;
  ;
  D TR
   S ST=$$TDSP_$$TDSP
   S ST=ST_$$TDL(SDA2,"B",STYLE2)
   S ST=ST_$$TDSP
  ;
  I $$MISHL D
  . S ST=ST_$$TDSP
  . S ST=ST_$$TDL($J($$RKV(SUMMSD2),9,1),"B",STYLE2)
  . S ST=ST_$$TDSP
  .
  . S ST=ST_$$TDSP
  . S ST=ST_$$TDL($J($$RKV(SUMSH2-SUMMSD2),9,1),"B",STYLE2)
  . S ST=ST_$$TDSP
 ;
   S ST=ST_$$TDSP
   S ST=ST_$$TDL($J($$RKV(SUMSH2),9,1),"B",STYLE2)
   S ST=ST_$$TDSP
  ;
  I SDA2 D
  . S ST=ST_$$TDSP
  . S ST=ST_$$TDL($J($$RKV(SUMSH2)/SDA2,9,1),"B",STYLE2)
  D TRE
  ;
  D TR
   S ST=$$TDSP_$$TDSP
   S AHUZ=$$AHUZ(SDA2,SDA1)
   S ST=ST_$$TDL(AHUZ,"B")
   S ST=ST_$$TDSP
  ;
  I $$MISHL D
  . S ST=ST_$$TDSP
  . S AHUZ=$$AHUZ($$RKV(SUMMSD2),SUMMSD1)
  . S ST=ST_$$TDL(AHUZ,"B")
  . S ST=ST_$$TDSP
  .
  . S ST=ST_$$TDSP
  . S AHUZ=$$AHUZ($$RKV(SUMSH2-SUMMSD2),$$RKV(SUMSH1-SUMMSD1))
  . S ST=ST_$$TDL(AHUZ,"B")
  . S ST=ST_$$TDSP
 ;
   S ST=ST_$$TDSP
   S AHUZ=$$AHUZ($$RKV(SUMSH2),$$RKV(SUMSH1))
   S ST=ST_$$TDL(AHUZ,"B")
   S ST=ST_$$TDSP
  ;
  I SDA2,SDA1 D
  . S ST=ST_$$TDSP
  . S AHUZ=$$AHUZ($$RKV(SUMSH2)/SDA2,$$RKV(SUMSH1)/SDA1)
  . S ST=ST_$$TDL(AHUZ,"B")
  D TRE
  ;
  K @$$^W4MAIN("VRM")
  M @$$^W4MAIN("VRM")=SUM
 Q
 ;
 ;
STR(JOM) ;-- HEADER
 N ST,I,T,T1,DEN,DN
 W "<tr>"
  S ST="<th>"_$$^%W1DICT("GRAPH")_"</th>"
  I $$^W4TABLET=1 S ST=""
  ;
  S ST=ST_$$TD($E("`abcdey",JOM),"TH")
  ; 
  S K=0 F I=1:1:+DM(+MM1) D
  .S DN=$TR($J(I,2)," ",0)
  .S T=YY1_MM1_DN,T1=$$^%L1DC(T,4)
  .S DEN=(5+(T1-54999)#7)#7 S:DEN=0 DEN=7
  .I DEN=JOM D
  ..S ST=ST_$$TH(DN_"/"_MM1_"/"_YY1) S K=K+1
  ;
  D DOP(K,"TH")
  S ST=ST_$$TD("k""dq","TH")
  S ST=ST_$$TD("rvenn","TH")
 D TRE
 ;
 W "<tr >"
  S ST=$$TH_$$TH
  ;
  S K=0 F I=1:1:+DM(+MM2) D
  .S DN=$TR($J(I,2)," ",0)
  .S T=YY2_MM2_DN,T1=$$^%L1DC(T,4)
  .S DEN=(5+(T1-54999)#7)#7 S:DEN=0 DEN=7
  .I DEN=JOM D
  ..S ST=ST_$$TH(DN_"/"_MM2_"/"_YY2,"color:lightgrey") S K=K+1
  D DOP(K,"TH")
  S ST=ST_$$TH
  S ST=ST_$$TH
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
 ;
 ; ---------------------------------  ASHRAI ---
 K @$$^W4MAIN("TMPHZ")
 Q
 ;
 ;
SUMHZ(HZM)
 N (JB,%ARG,%REM,HZM,YYMM1,YYMM2,MESHAA0,ADSHAA0,MESHAA,ADSHAA,SHUM,SHUMMSD,SSD,SSDMSH)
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
MS(YY) ;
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
STYLE ;
 S STYLE=$G(STYLE)
 I $G(PR)="B" S STYLE=STYLE_";font-weight:bold"
 I STYLE'["style" S STYLE=" style="""_STYLE_""" "
 Q
 ;
TDL(TXT,PR,STYLE) ;
 D STYLE
 N ALIGN S ALIGN=$$^%W1ALIGN
 I TXT="-" S ALIGN="align=""center"" "
 I $$SPA^%L1FRM(TXT),TXT["." S TXT=$$ZPT^%L1FRM(TXT)
 Q "<td dir=""LTR"" "_ALIGN_" "_STYLE_">"_TXT_"</td>"
 ;
TD(TXT,PR,STYLE) ;
 D STYLE
 I $G(PR)="TH" Q "<th "_STYLE_">&nbsp;&nbsp;&nbsp;"_$$H2U^%L1FRM(TXT)_"&nbsp;&nbsp;&nbsp;</th>"
 N ALIGN S ALIGN=$$^%W1ALIGN
 I TXT="-" S ALIGN="align=""center"" "
 Q "<td "_ALIGN_" "_STYLE_">"_$$H2U^%L1FRM(TXT)_"</td>"
 ;
TDSP(STAM) ;
 Q "<td >&nbsp;</td>"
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
SELMM(IND,MMC) ;
 N I I '$G(MMC) S MMC=$ZD($H,"MM")
 I IND=2 S MMC=$S(MMC=1:12,1:MMC-1)
 W "<select id=""DATID"_IND_"mm"" >",!
 F I=1:1:12 D
 .N MM S MM=$TR($J(I,2)," ",0)
 .W "<option value="""_MM_""" "
 .I +I=+MMC W " selected=""selected"" "
 .W ">"_MM_"</option>",!
 W "</select>",!
 Q
 ;
 ;
PREP(YY,MM,IND)  
 N J,DN,T,DEN,DAT
 F J=1:1:7 D  ; J - YOM SHAVUA
 .N I,K S K=0 ; -- K - MISP SHAVUOT ( AMUDOT )
 .
 .F I=1:1:DM(+MM) D
 ..S DN=$TR($J(I,2)," ",0)
 ..S T=YY_MM_DN,T1=$$^%L1DC(T,4)
 ..S DEN=(5+(T1-54999)#7)#7 S:DEN=0 DEN=7
 ..
 ..I DEN=J D
 ...S K=K+1 S DAT=YY_MM_DN
 ...D SUM(DAT) ; !!!!!!!!!!!
 ...S SUM(J,IND,K,"SD")=SSD
 ...S SUM(J,IND,K,"SDMSH")=SSDMSH
 ...S SUM(J,IND,K,"SH")=SHUM
 ...S SUM(J,IND,K,"SMSD")=SHUMMSD
 ...S SUM(J,IND,K,"SMSH")=SHUM-SHUMMSD
 ...S:SSD SUM(J,IND,"AVSD")=$G(SUM(J,IND,"AVSD"))+1
 ...S:SHUM SUM(J,IND,"AVSH")=$G(SUM(J,IND,"AVSH"))+1
 ...S:SHUMMSD SUM(J,IND,"AVSMSD")=$G(SUM(J,IND,"AVSMSD"))+1
 ...S SUM(J,IND,"SD")=$G(SUM(J,IND,"SD"))+SSD
 ...S SUM(J,IND,"SDMSH")=$G(SUM(J,IND,"SDMSH"))+SSDMSH
 ...S SUM(J,IND,"SH")=$G(SUM(J,IND,"SH"))+SHUM
 ...S SUM(J,IND,"SMSD")=$G(SUM(J,IND,"SMSD"))+SHUMMSD
 ...S SUM(J,IND,"SMSH")=$G(SUM(J,IND,"SH"))-$G(SUM(J,IND,"SMSD"))
 .
 .I $G(SUM(J,IND,"AVSD")) S SUM(J,IND,"AVSD")=$J($G(SUM(J,IND,"SD"))/SUM(J,IND,"AVSD"),1,1)
 .I $G(SUM(J,IND,"AVSH")) S SUM(J,IND,"AVSH")=$J($G(SUM(J,IND,"SH"))/SUM(J,IND,"AVSH"),1,1)
 .I $G(SUM(J,IND,"SD")) S SUM(J,IND,"AVMSD")=$J($G(SUM(J,IND,"SMSD"))/SUM(J,IND,"SD"),1,1)
 .I $G(SUM(J,IND,"AVSMSD")) S SUM(J,IND,"AVSMSD")=$J($G(SUM(J,IND,"SMSD"))/SUM(J,IND,"AVSMSD"),1,1)
 .S SUM(J,IND,"AVMSH")=$G(SUM(J,IND,"AVSH"))-$G(SUM(J,IND,"AVSMSD"))
 Q
 ;
 ;
SHOW(J) ;
 D STR(J)
 ;
 D TR
  D GRAPH(J,"SD")
  N SDA1,SDA2,SSA1,SSA2
  D
  . S ST=$$TD("micreq","B")
  . N SSDA,SSA S SSDA=0,SSA=0
  . F J1=1:1:K D  ; -- MISPAR SHAVUOT
  . . N SDA S SDA="-"
  . . S SDA=$G(SUM(J,1,J1,"SD"))+$G(SUM(J,1,J1,"SDMSH"))
  . . I SDA S SSDA=SSDA+SDA,SSA=SSA+1
  . . I 'SDA S SDA=""
  . .S ST=ST_$$TDL(SDA)
  . D DOP(K)
  . S ST=ST_$$TDL(SSDA,"B"),SDA1=SSDA
  . N AV S AV="-" I SSA S AV=$J(SSDA/SSA,1,1)
  . S SSA1=SSA
  . S ST=ST_$$TDL($J(AV,1,1),"B")
 D TRE
 
 D TR ; --- SECOND LINE
 D
 . S ST=$$TDSP_$$TDSP
 . N SSDA,SSA S SSDA=0,SSA=0
 . F J1=1:1:K D  ; -- MISPAR SHAVUOT
 . . N SDA S SDA="-"
 . . S SDA=$G(SUM(J,2,J1,"SD"))+$G(SUM(J,2,J1,"SDMSH"))
 . . I SDA S SSDA=SSDA+SDA,SSA=SSA+1
 . . I 'SDA S SDA=""
 . . S ST=ST_$$TDL(SDA,"",STYLE2)
 . D DOP(K)
 . S ST=ST_$$TDL(SSDA,"B",STYLE2)
 . N AV S AV="-" I SSA S AV=$J(SSDA/SSA,1,1)
 . S SDA2=SSDA,SSA2=SSA
 . S ST=ST_$$TDL($J(AV,1,1),"B",STYLE2)
 D TRE
 ;
 D TR ; ----3 LINE (%)
  S ST=$$TDSP_$$TDSP
  F J1=1:1:K D  ; -- MISPAR SHAVUOT
  .S AHUZ=$$AHUZ($G(SUM(J,2,J1,"SD"))+$G(SUM(J,2,J1,"SDMSH")),$G(SUM(J,1,J1,"SD"))+$G(SUM(J,1,J1,"SDMSH")))
  .S ST=ST_$$TDL(AHUZ,"",STYLE2)
  D DOP(K)
  S AHUZ=$$AHUZ($G(SUM(J,2,"SD"))+$G(SUM(J,2,"SDMSH")),$G(SUM(J,1,"SD"))+$G(SUM(J,1,"SDMSH")))
  S ST=ST_$$TDL(AHUZ,"B",STYLE2)
  S AHUZ=$$AHUZ($G(SUM(J,2,"AVSD")),$G(SUM(J,1,"AVSD")))
  S ST=ST_$$TDL(AHUZ,"B",STYLE2)
 D TRE
 D KAV
 ;
 ;
 I $$MISHL D
 .D TR
 . D GRAPH(J,"SMSD")
 . S ST=$$TD("dcrqn","B")
 . F J1=1:1:K D
 .. S ST=ST_$$TDL($S($G(SUM(J,1,J1,"SMSD")):$J($$SRKV(J,1,J1,"SMSD"),1,1),1:"-"))
 . D DOP(K)
 . S ST=ST_$$TDL($J($$SRKV(J,1,"SMSD"),8,1),"B")
 . S ST=ST_$$TDL($J($$SRKV(J,1,"AVSMSD"),9,1),"B")
 .D TRE
 .
 .D TR
 . S ST=$$TDSP_$$TDSP
 . F J1=1:1:K D
 .. S ST=ST_$$TDL($S($G(SUM(J,2,J1,"SMSD")):$J($$SRKV(J,2,J1,"SMSD"),1,1),1:"-"),"",STYLE2)
 . D DOP(K)
 . S ST=ST_$$TDL($J($$SRKV(J,2,"SMSD"),8,1),"B",STYLE2)
 . S ST=ST_$$TDL($J($$SRKV(J,2,"AVSMSD"),9,1),"B",STYLE2)
 .D TRE
 .
 .D TR
 . S ST=$$TDSP_$$TDSP
 . F J1=1:1:K D
 .. S AHUZ=$$AHUZ($$SRKV(J,2,J1,"SMSD"),$$SRKV(J,1,J1,"SMSD"))
 .. S ST=ST_$$TDL(AHUZ,"",STYLE2)
 . D DOP(K)
 . S AHUZ=$$AHUZ($$SRKV(J,2,"SMSD"),$$SRKV(J,1,"SMSD"))
 . S ST=ST_$$TDL(AHUZ,"B",STYLE2)
 . S AHUZ=$$AHUZ($$SRKV(J,2,"AVSMSD"),$$SRKV(J,1,"AVSMSD"))
 . S ST=ST_$$TDL(AHUZ,"B",STYLE2)
 .D TRE
 .D KAV
 .;
 .;
 .D TR
 . D GRAPH(J,"SMSH")
 . S ST=$$TD("migelyn","B")
 . F J1=1:1:K D
 . .S ST=ST_$$TDL($S($$SRKV(J,1,J1,"SMSH"):$J($$SRKV(J,1,J1,"SMSH"),1,1),1:"-"))
 . D DOP(K)
 . S ST=ST_$$TDL($J($$SRKV(J,1,"SMSH"),1,1),"B")
 . S ST=ST_$$TDL($J($$SRKV(J,1,"AVMSH"),1,1),"B")
 .D TRE
 .
 .D TR
 . S ST=$$TDSP_$$TDSP
 . F J1=1:1:K D
 . .S ST=ST_$$TDL($S($G(SUM(J,2,J1,"SMSH")):$J($$SRKV(J,2,J1,"SMSH"),1,1),1:"-"),"",STYLE2)
 . D DOP(K)
 . S ST=ST_$$TDL($J($$SRKV(J,2,"SMSH"),1,1),"B",STYLE2)
 . S ST=ST_$$TDL($J($$SRKV(J,2,"AVMSH"),1,1),"B",STYLE2)
 .D TRE
 .;
 .D TR
 . S ST=$$TDSP_$$TDSP
 . F J1=1:1:K D
 . .S AHUZ=$$AHUZ($$SRKV(J,2,J1,"SMSH"),$$SRKV(J,1,J1,"SMSH"))
 . .S ST=ST_$$TDL(AHUZ,"",STYLE2)
 . D DOP(K)
 . S AHUZ=$$AHUZ($$SRKV(J,2,"SMSH"),$$SRKV(J,1,"SMSH"))
 . S ST=ST_$$TDL(AHUZ,"B",STYLE2)
 . S AHUZ=$$AHUZ($$SRKV(J,2,"AVMSH"),$$SRKV(J,1,"AVMSH"))
 . S ST=ST_$$TDL(AHUZ,"B",STYLE2)
 .D TRE
 .D KAV
 ;
 ;
 D TR
  D GRAPH(J,"SH")
  S ST=$$TD("mekq","B")
  F J1=1:1:K S ST=ST_$$TDL($S($G(SUM(J,1,J1,"SH")):$J($$SRKV(J,1,J1,"SH"),1,1),1:"-"))
  D DOP(K)
  S ST=ST_$$TDL($J($$SRKV(J,1,"SH"),9,1),"B")
  S ST=ST_$$TDL($J($$SRKV(J,1,"AVSH"),9,1),"B")
 D TRE
 ;
 D TR
  S ST=$$TDSP_$$TDSP
  F J1=1:1:K S ST=ST_$$TDL($S($G(SUM(J,2,J1,"SH")):$J($$SRKV(J,2,J1,"SH"),1,1),1:"-"),"",STYLE2)
  D DOP(K)
  S ST=ST_$$TDL($J($$SRKV(J,2,"SH"),9,1),"B",STYLE2)
  S ST=ST_$$TDL($J($$SRKV(J,2,"AVSH"),9,1),"B",STYLE2)
 D TRE
 ;
 D TR
  S ST=$$TDSP_$$TDSP
  F J1=1:1:K D
  .S AHUZ=$$AHUZ($$SRKV(J,2,J1,"SH"),$$SRKV(J,1,J1,"SH"))
  .S ST=ST_$$TDL(AHUZ,"",STYLE2)
  D DOP(K)
  S AHUZ=$$AHUZ($$SRKV(J,2,"SH"),$$SRKV(J,1,"SH"))
  S ST=ST_$$TDL(AHUZ,"B",STYLE2)
  S AHUZ=$$AHUZ($$SRKV(J,2,"AVSH"),$$SRKV(J,1,"AVSH"))
  S ST=ST_$$TDL(AHUZ,"B",STYLE2)
 D TRE
 D KAV
 ;
 ;
 D TR
  D GRAPH(J,"AVMSD")
  D
  . N SAV,SA,SUMA,SSUMA S SSUMA=0,SA=0
  . S ST=$$TD("creql","B")
  . F J1=1:1:K D
  .. N AV,SDA,SUMA
  .. S SDA=$G(SUM(J,1,J1,"SD"))+$G(SUM(J,1,J1,"SDMSH")),SA=SA+SDA
  .. S SUMA=$$RKV($G(SUM(J,1,J1,"SMSD"))+$G(SUM(J,1,J1,"SMSH"))) I SUMA S SSUMA=SSUMA+SUMA
  .. S AV="-" I SDA S AV=$J(SUMA/SDA,1,1)
  .. S SUM(J,1,J1,"AVMSD")=AV
  .. S ST=ST_$$TDL(AV)
  . D DOP(K)
  .
  . S ST=ST_$$TDSP
  . S AV1=0
  . I SA D
  . .S AV1=$J(SSUMA/SA,1,1)
  . .S ST=ST_$$TDL(AV1,"B")
  . I 'SA D
  . .S ST=ST_$$TDSP
  .D TRE
  ;
  D
  .D TR
  . N SAV,SA,SUMA,SSUMA S SSUMA=0,SA=0
  . S ST=$$TDSP_$$TDSP
  . F J1=1:1:K D
  .. N AV,SDA,SUMA
  .. S SDA=$G(SUM(J,2,J1,"SD"))+$G(SUM(J,2,J1,"SDMSH")),SA=SA+SDA
  .. S SUMA=$$RKV($G(SUM(J,2,J1,"SMSD"))+$G(SUM(J,2,J1,"SMSH"))) I SUMA S SSUMA=SSUMA+SUMA
  .. S AV="-" I SDA S AV=$J(SUMA/SDA,1,1)
  .. S SUM(J,2,J1,"AVMSD")=AV
  .. S ST=ST_$$TDL(AV,"",STYLE2)
  . D DOP(K)
  .
  . S ST=ST_$$TDSP
  . S AV2=0
  . I SA D
  . .S AV2=$J(SSUMA/SA,1,1)
  . .S ST=ST_$$TDL(AV2,"B",STYLE2)
  . I 'SA D
  . .S ST=ST_$$TDSP
  .D TRE
 ;
 D TR
 D 
 . S ST=$$TDSP_$$TDSP
 . F J1=1:1:K D
 . .S AHUZ=$$AHUZ($G(SUM(J,2,J1,"SD"))+$G(SUM(J,2,J1,"SDMSH")),$G(SUM(J,1,J1,"SD"))+$G(SUM(J,1,J1,"SDMSH")))
 . .S ST=ST_$$TDL(AHUZ,"",STYLE2)
 . D DOP(K)
 . S ST=ST_$$TDSP
 . S AHUZ=$$AHUZ(AV2,AV1)
 . S ST=ST_$$TDL(AHUZ)
 D TRE
 Q
 ;
 ;
KAV ; 
 W "<tr><td colspan=""9""><hr></td></tr>",!
 Q
 ;
TH(TX,STYLE) ;
 Q $$TD($G(TX),"TH",$G(STYLE))
 ;
AHUZ(TOT2,TOT1) ;
 N AH S AH=""
 I TOT2 S AH=$J(TOT1/TOT2*100-100,2,2)
 I 'AH Q "-"
 S AH=AH_"%"
 I AH>0 S AH="+"_AH Q "<span style=""text-align:center;color:green"">"_AH_"</span>"
 Q "<span style=""text-align:center;color:red"">"_AH_"</span>"
 ;
GRAPH(J,IND) ;
 I $$^W4TABLET=1 Q
 W "<td>"
  D ^W4BTN("GRAPH","Graph(this,'"_J_"','"_IND_"','"_YY1_"','"_MM1_"','"_YY2_"','"_MM2_"','"_MESHAA_"','"_ADSHAA_"')","blue","",14,5)
 W "</td>"
 Q
 ;
TBMAM ; 
 N DT1,DT2,MAM1,MAM2
 S DT1=$$^%L1DC("01"_$E(YYMM1,3,4)_$E(YYMM1,1,2),3)
 S MAM1=$$MAMD^W4L(DT1)
 S DT2=$$^%L1DC("01"_$E(YYMM2,3,4)_$E(YYMM2,1,2),3)
 S MAM2=$$MAMD^W4L(DT2)
 I +MAM1'=+MAM2 Q
 D TBMAM^W4YOM 
 Q 
 ;
SRKV(I1,I2,I3,I4) ;
 I $G(I4)="" D 
 .S VL=$G(SUM(I1,I2,I3))
 I $G(I4)'="" D 
 .S VL=$G(SUM(I1,I2,I3,I4))
 ;
 Q $$RKV(VL)
 ;
 ;
RKV(VL) ;
 N DT S DT=$$^%L1DC("01"_$E(YYMM1,3,4)_$E(YYMM1,1,2),3)
 S MAM=$$MAMD^W4L(DT)
 I $$LMAM S VL=$J(VL*100/(100+MAM),2,2)
 Q VL
 ;
LMAM(STAM) ;
 Q $G(%ARG("LMAM"))
 
 
 
 
 
 
 
 
 
 
