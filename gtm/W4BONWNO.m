W4BONWND ; [ 28.04.21 07:22 ] [ 27.04.21 17:18 ] [ 26.04.21 21:29 ] 
 N (JB,%ARG,%REM)
 ;
 D INIT^W4BONVW ; --> DT,READY 
 D DEVLIST^W4BONVW($$^W4MYDVN) ; --> MPRN()
 ;
 I '$D(MPRN) D  Q
 .W "<script>",!
 . W "MsgA(""PRINTERNOTDEFINED"")",!
 .W "</script>",!
 ;
 I $G(%ARG("IND"))&$G(%ARG("BIG")) D SHOWBIG(%ARG("IND")) Q
 ;
 S WNDROW=4
 I $$1024^W4WDSCR S WNDROW=3
 ;
 S HGW=$$HGW
 D ORDS(DT) ; -->ORDS(),ORDSI(), QNORDS
 ;
 S QNROW=QNORDS-.1\WNDROW+1
 ;
 S K=0
 W "<table id=""TblBon"" dir="""_$$^%W1DIR_""" border=""0"" cellspacing=""20"" style=""width:100%"">",!
  F I=1:1:QNROW D TRWND(I)
 W "</table>",!
 ;
 Q
 ;
TRWND(I) ;
 W "<tr height="""_HGW_"px"" >",!
  F J=1:1:WNDROW D TDWND(I,J)
 W "</tr>",! 
 Q
 ;
TDWND(I,J) ;
 S K=K+1
 S IND=$G(ORDSI(K))
 D PRS
 W "<td width=""25%"">"
  N HGKOT S HGKOT=30
  D OPTBL
   W "<tr height="""_HGKOT_"px"">"
    W "<td>"
     D KOT(IND)
    W "</td>"
   W "</tr>",!
   ;
   W "<tr>",!
    W "<td>",!
      W "<div id=""wnd-"_K_""" dir="""_$$^%W1DIR_""" name=""divwnd"" "
       N WD S WD=98
       N HG S HG=(HGW-HGKOT)_"px"
       W "style=""height:"_HG_";width:"_WD_"%;border:ridge 3px grey"
       D 
       .N BGCOLOR S BGCOLOR="white" 
       .I $G(READY) S BGCOLOR="yellow"
       .I $$IFORD(K) W ";background-color:"_BGCOLOR_";overflow-y:auto"
       W """"
       W " onScroll=""OnScroll('"_K_"')"" "
      W ">"
       D SHOWORD(K)
      W "</div>",! 
    W "</td>",!
   W "</tr>",!
  W "</table>",!
 Q
 ;
 ;
ORDS(DT,PRN) ;
 K ORDS
 N TIME,HZ,IND,I,J,K
 ;
 S PRN="" F  S PRN=$O(@$$^W4BON(READY)@(DT,PRN)) Q:PRN=""  I $D(MPRN(PRN)) D
 .S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
 ..S HZ="" F  S HZ=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ)) Q:HZ=""  D
 ...I $E($G(%ARG("ORD")))="T",$$NMB^W4HZMST(HZ)'=$E(%ARG("ORD"),2,20) Q  ; -- TABLE
 ...S IND=DT_"~"_PRN_"~"_TIME_"~"_HZ
 ...I $G(%ARG("FIRE")),'$$FIRE(IND) Q
 ...S ORDS(TIME,HZ)=IND 
 ;
 S HZ="",K=0
 ;
 S TIME="" F  S TIME=$O(ORDS(TIME)) Q:TIME=""  D
 .F  S HZ=$O(ORDS(TIME,HZ)) Q:HZ=""  S K=K+1 D
 ..S ORDSI(K)=ORDS(TIME,HZ)
 ;
 S QNORDS=K
 Q
 ;
 ;
SHOWORD(K) ;
 N DT,PRN,TIME,HZ,SHB,REF,UR
 ;
 S IND=$G(ORDSI(K))
 D PRS
 ;
 I DT="" S DT=$$^W4DZ
 I (PRN="")!(TIME="")!(HZ="") Q
 ;
 D OPTBL
 I $$HZM^W4MSL(HZ) D KOTMSL(HZ)
 ;
 S SHB="" F II=1:1 S SHB=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,SHB)) Q:SHB=""  D
 .S REF=$G(^(SHB))
 .S UR=$L(REF,",")
 .I UR=2 D  Q  ; -- PARIT ROSHI
 .. W "<tr><td>"  
 ..  D MAINITEM(REF,IND_"~"_SHB)
 .. W "</td></tr>",!
 .I UR>2 D  Q  ; -- PARIT ROSHI
 .. W "<tr><td>"  
 ..  D ADDS(REF,IND_"~"_SHB) Q  ; -- PARIT ROSHI
 .. W "</td></tr>",!
 W "</table>",!
 Q
 ;
 ;
MAINITEM(REF,IND) ;
 N ST,NM,QN,HR,CD
 S ST=$G(@REF)
 Q:ST=""
 S CD=$P(ST,"\")
 S NM=$P(ST,"\",3)
 S QN=$P(ST,"\",5)
 S HR=$P(ST,"\",8)
 N SZ S SZ=12 I $$BIG S SZ=14
 ;
 D OPTBL
  I $G(II)>1 D
  .W "<tr><td colspan=""3"">"
  . W "<hr style=""border:1px lightgrey dotted"">",!
  .W "</td></tr>",! 
  ;
  W "<tr>"
  W " <td style=""font-size:"_$$^W3FSZ(SZ)_";font-weight:bold;width:70%"
   I $$ISFIRE^W4FIRE(CD) W ";color:red"
   W """ "
  W ">"
   W $$H2U^%L1FRM(NM)
  W "</td>",!
  ;
  W "<td >"
   D
   .I $$ISFIRE^W4FIRE(CD) W "&nbsp;" Q
   .W "<span style=""font-weight:bold;border:1px grey dotted"">"
   . W $$NBSP^%L1FRM(2)_QN_$$NBSP^%L1FRM(2)
   .W "</span>"
  W "</td>"
  ;
  D
  .I $$ISFIRE^W4FIRE(CD) W "&nbsp;" Q
  .D TDITREADY^W4BONVW(IND)
 ;
 W "</tr>",! 
 .; 
 I $L(HR) D
 .W "<tr>"
 . W "<td colspan=""2"" style=""font-size:"_$$^W3FSZ(SZ)_";color:brown;font-weight:bold"">"
 .  W $$H2U^%L1FRM(HR)
 . W "</td>"
 ;
 W "</tr>",! 
 W "</table>",!
 Q
 ;
 ;
ADDS(REF,IND) ;
 N UR,NMT,QNT,HRT
 S UR=$L(REF,",") Q:UR<3
 N ST S ST=@REF
 N CDT S CDT=$P(REF,",",3)
 ;
 I UR=3,$D(@REF)=1 D  Q  ; --- ADDS NORMAL
 .S NMT=$P(ST,"\") 
 .S QNT=$P(ST,"\",3)
 .S HRT=$P(ST,"\",4)
 .D PCADD(NMT,QNT,HRT,"darkblue")
 ; 
 I UR=4 D
 .S CDT=$P(ST,"\") I CDT D  Q
 ..S QNT=$P(ST,"\",3)
 ..S NMT=$P(ST,"\",2)
 ..S HRT=$P(ST,"\",6)
 ..D PCADD(NMT,QNT,HRT,"darkblue")
 .
 .S CDT=$P(ST,"\",4) I CDT D  Q
 ..S QNT=$P(ST,"\",3)
 ..S NMT=$P(ST,"\",5)
 ..S HRT=$P(ST,"\",6)
 ..D PCADD2(NMT,QNT,HRT,"darkgreen")
 Q
 ;
 ;
IFORD(K)
 N DT,PRN,TIME,HZ,SHB,REF,UR
 S IND=$G(ORDSI(K))
 D PRS
 I DT=""!(PRN="")!(TIME="")!(HZ="") Q 0
 Q $D(@$$^W4BON(READY)@(DT,PRN,TIME,HZ))
 ;
 ;
KOT(IND,BIG) ;
 N DT,PRN,TIME,HZ,BGKOT
 D PRS
 Q:HZ<1
 S BGKOT=$$BGKOT(IND)
 D OPTBL
  W "<tr style=""background-color:"_BGKOT_";color:white;font-weight:bold"">",!
   W "<td width=""10%"">&nbsp;</td>"
   ;
   W "<td width=""40%"">"
    W $$^%W1DICT("ORDER")_" "_HZ
   W "</td>",!
   ;
   W "<td align=""center"" width=""40%"" >"
   D
   .N NMB S NMB=$$NMB^W4HZMST(HZ)
   .I $$^W4MSD(NMB) W $$^%W1DICT("TABLE")_" "_NMB Q
   .I $$^W4MSL(NMB) D
   ..W NMB_" "_$$H2U^%L1FRM($$MAZMIN^W4HZMST(HZ))
   W "</td>",!
   ;
   D TDREADY^W4BONVW(IND)
   ;
   W "<td>"
     I '$G(BIG) W "<img src=""w4bigscr.png"" onClick=""BigScr('"_IND_"')"" />"
     I $G(BIG) W "<img src=""w4smlscr.png"" onClick=""CloseBigScr('"_IND_"')"" />"
   W "</td>"
  W "</tr>",!
  ;
  I $G(TIME)'="" D TMPRN(TIME,IND)
  ;
 W "</table>",! 
 Q
 ;
 ;
BGKOT(IND) ;
 I $$FIRE(IND) Q "red"
 Q "darkred"
 ;
TMPRN(TIME,IND) ;
 N DT,PRN,TIME,HZ
 S BGCOLOR=$$BGKOT(IND)
 D PRS
 ;
 I TIME?6N.N S TIME=$E(TIME,1,5)_","_$E(TIME,6,10)
  W "<tr style=""background-color:"_BGCOLOR_";color:white;font-weight:bold"">",!
   W "<td width=""10%"">&nbsp;</td>"
   W "<td >"
   N SM S SM=""
   W SM_$$^%W1DICT("PRINTTIME")_" "_$$T^%L1TIME(TIME)
   W "</td>"
   ;
   I $$HZM^W4MSL(HZ) D
   .W "<td colspan=""3"" style=""color:yellow"">"
   .W $$NBSP^%L1FRM(5)
   .W $$^%W1DICT("TO-")_" "_$$SHAA^W4HZMST(HZ)_" "_$$TRH^W4HZMST(HZ)
   .W "</td>"
   ; 
   I $$HZM^W4MSD(HZ) D
   .W "<td colspan=""3"">"
   . W "&nbsp;"
   .W "</td>"
  W "</tr>",!
 Q
 ;
TIMEPRN(TIME) ;
 N BGCOLOR S BGCOLOR="grey"
 I TIME?6N.N S TIME=$E(TIME,1,5)_","_$E(TIME,6,10)
 D OPTBL
  W "<tr style=""background-color:"_BGCOLOR_";color:white;font-weight:bold"">",!
   W "<td align=""center"">"
   W $$^%W1DICT("PRINTTIME")_" "_$$T^%L1TIME(TIME)
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
PCADD(NMT,QNT,HRT,COLOR) ;
 N SZ S SZ=11 I $$BIG S SZ=12
 D OPTBL
  W "<tr style=""color:"_COLOR_""">"
  W " <td style=""font-size:"_$$^W3FSZ(SZ)_";font-weight:bold;width:70%"">"
   W " + "_$$H2U^%L1FRM(NMT)
  W "</td>",!
  ;
  W "<td>"
   W $$^W4SHOWPZ(QNT)
  W "</td>"
 W "</tr>",! 
 ; 
 I $L(HRT) D
 .W "<tr>"
 . W "<td colspan=""2"" "
 .  W "style=""font-size:"_$$^W3FSZ(SZ)_";color:brown;font-weight:bold"" "
 . W ">"
 .  W $$H2U^%L1FRM(HRT)
 . W "</td>"
 .W "</tr>",! 
 ;
 W "</table>",!
 Q
 ;
 ;
PCADD2(NMT,QNT,HRT,COLOR) ;
 D OPTBL
  W "<tr>"
   W "<td width=""10%"">&nbsp;</td>"
   W "<td>"
    D PCADD(NMT,QNT,HRT,COLOR) ;
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
BIG(STAM) ;
 Q $G(%ARG("BIG"))!$G(%ARG("ORD"))
 ;
 ;
SHOWBIG(IND) ;
 N DT,PRN,TIME,HZ,SHB,REF,UR
 ;
 S READY=+$$GETP^%W1PRM("READY")
 D PRS
 S %ARG("BIG")=1
 ;
 I 'PRN S PRN=$O(MPRN("")) S $P(IND,"~",2)=PRN
 I DT=""!(PRN="")!(HZ="") Q
 ;
 N HGKOT S HGKOT=30
  D OPTBL
   W "<tr height="""_HGKOT_"px"">"
    W "<td>"
     D KOT(IND,1)
    W "</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td>",!
      W "<div dir="""_$$^%W1DIR_""" name=""divwnd"" "
      D
       .N HGW S HGW=$$HGW*2.45
       .I $$1024^W4WDSCR S HGW=$$HGW*2
       .W "style=""height:"_HGW_";width:100%;border:ridge 3px grey"
       .N BGCOLOR S BGCOLOR="white" 
       .I $G(READY) S BGCOLOR="yellow"
       .W ";background-color:"_BGCOLOR_";overflow-y:auto"
       .W """"
      W ">"
       D SHOWBIGORD(IND)
      W "</div>",! 
    W "</td>",!
   W "</tr>",!
  W "</table>",!
 Q
 ;
 ;
SHOWBIGORD(IND) ;
 N READY,TIME,SHB,UR,II,REF
 S READY=$$GETP^%W1PRM("READY")
 D DEVLIST^W4BONVW($$^W4MYDVN) ; --> MPRN()
 D PRS
 I DT=""!(HZ="") Q
 ;
 D OPTBL 
 ;
 I $$HZM^W4MSL(HZ) D KOTMSL(HZ)
 ;
 I $G(TIME)="" D  Q
 .S PRN="" F  S PRN=$O(@$$^W4BON(READY)@(DT,PRN)) Q:PRN=""  I $D(MPRN(PRN)) D
 ..S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
 ...N IND1 S IND1=DT_"~"_PRN_"~"_TIME_"~"_HZ
 ...D VWORD(READY,IND1,1)
 .W "</table>",! 
 ;
 D VWORD(READY,IND)
 W "</table>",! 
 Q
 ;
 ;
VWORD(READY,IND,PCTIME)
 N II,REF,DT,PRN,TIME,HZ,SHB
 D PRS
 ;
 S SHB="" F II=1:1 S SHB=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,SHB)) Q:SHB=""  D
 .S REF=$G(^(SHB))
 .I II=1,$G(PCTIME) W "<tr><td>" D TIMEPRN(TIME) W "</td></tr>",!
 .S UR=$L(REF,",")
 .
 .I UR=2 D  Q  ; -- PARIT ROSHI
 ..W "<tr><td>"
 .. D MAINITEM(REF,IND_"~"_SHB)
 ..W "</td></tr>",! 
 .
 .I UR>2 D  Q  ; -- PARIT ROSHI
 ..W "<tr><td>"
 .. D ADDS(REF,IND_"~"_SHB)
 ..W "</td></tr>",!
 Q
 ;
OPTBL ;
 W !,"<table dir="""_$$^%W1DIR_""" width=""100%"" cellspacing=""0"">",!
 Q
 ;
FIRE(IND) ;
 N DT,PRN,TIME,HZ
 D PRS
 I $G(READY)="" S READY=$$STATRD^W4BONVW
 I $L(TIME) Q $$FIRE^W4BONVW(IND)
 ;
 N FIRE S FIRE=0
 S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
 .S IND=DT_"~"_PRN_"~"_TIME_"~"_HZ
 .I $$FIRE(IND) S FIRE=1
 Q FIRE
 ;
 ;
PRS ;
 D PRS^%L1FRM(IND,"DT~PRN~TIME~HZ","~")
 Q
 ;
HGW(STAM) ;
 Q 290
 ;
 ;
KOTMSL(HZM) ;
 D PCHDMSL,KAV
 ;
 I $$WOLT(HZM) D
 .D KAV
 .N TXT S TXT=$P($$HZMLAKNOM^W4HZMST(HZM),"^")_" : WOLT"
 .D PCBR(TXT,1)
 ;
 I '$G(@$$^W4PRM@("BONADDR")) Q
 ;
 N IR S IR=$$IR^W4HZMST(HZM)
 I IR'?.P D PCBR($$IR^W4HZMST(HZM),1)
 D KTV
 D KAV
 
 N CMNT S CMNT=$$CMNT^W4HZMST(HZM)
 I $L(CMNT) D TRSP D PCCMNT(CMNT)
 D TRSP
 Q
 ;
 ;
TRSP W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
KTV ; 
 N IR S IR=$$IR^W4HZMST(HZM)
 I IR="TAKEAWAY"!($TR(IR,".","")="TAW") Q
 ;
 N HRAED S HRAED=$$HRAED^W4HZMST(HZM)
 N BAIT S BAIT=$P(@$$^W4ORD@(HZM),"\",15)
 N DIRA S DIRA=$P(@$$^W4ORD@(HZM),"\",14)
 N KTV S KTV=$P(@$$^W4ORD@(HZM),"\",3)
 N CNISA S CNISA=$P(@$$^W4ORD@(HZM),"\",16)
 N KOMA S KOMA=$P(@$$^W4ORD@(HZM),"\",13)
 ;
 S KTV=$$SPA^%L1FRM(KTV)
 ;
 I HRAED["SODEXO" D PCCMNT(KTV) G PCIR
 ;
 I '$$BAITDIRA^W4PRM!$$SF^W4PRM D
 .N ADR S ADR=BAIT_$S(DIRA:"/"_DIRA,1:"")_" "_KTV
 .Q:ADR?.P
 .D PCCMNT(ADR)
 ;
 I $$BAITDIRA^W4PRM,'$$SF^W4PRM D
 .I KTV'?.P D PCCMNT(KTV)
 .I $L(BAIT)!$L(DIRA) D PCCMNT(DIRA_" : dxic  "_BAIT_" : zia")
 ;
PCIR I KTV'["TAKEAWAY",IR'="TAKEAWAY",$TR(IR,".","")'="TAW" D
 .I CNISA'=""!(KOMA'="") D
 ..D PCCMNT(CNISA_":dqipk "_KOMA_" :dnew")
 ;
 Q
 ;
 ;
PCCMNT(CMNT) ;
 W "<tr><td "
   W " >"
    W $$H2U^%L1FRM(CMNT)
 W "</td></tr>"
 Q
 ;
 ;
PCBC(TX,PR,COLOR)
 W "<tr><td style=""font-weight:bold;text-align:center"
   I PR W ";font-size:"_$$^W3FSZ(14)
   I $G(COLOR)'="" W ";color:"_COLOR
   W """ >"
    W $$H2U^%L1FRM(TX)
 W "</td></tr>"
 Q
 ;
PCBR(TX,PR,COLOR)
 W "<tr><td style=""font-weight:bold"
   I PR W ";font-size:"_$$^W3FSZ(14)
   I $G(COLOR)'="" W ";color:"_COLOR
   W """ >"
    W $$H2U^%L1FRM(TX)
 W "</td></tr>"
 Q
 ;
KAV ;
 W "<tr><td><hr style=""border 1px dotted grey""></td></tr>",!
 Q
 ;
WOLT(HZM) ;
 Q $$WOLT^W4HZPCHD(HZM)
 ;
PAIDIT(HZM) ;
 Q $$PAIDIT^W4HZPCHD(HZM)
 ;
PCHDMSL ;
 N HD S HD="DELIVERY !"
 I $$TAKEAWAY^W4HZMST(HZM)!$$TAWDLV^W4PRM S HD="TAKE AWAY !"
 I $$SF^W4PRM,$$PAIDIT(HZM) S HD="PAIDIT !"
 D PCBC(HD,1,"green")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
