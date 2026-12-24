W4BONWND ; [ 15.07.25 18:18 ] [ 07.02.23 17:02 ] [ 22.11.22 16:08 ] 
 N (JB,%ARG,%REM)
 ;
 D INIT^W4BONVW ; --> DT,READY 
 D DEVLIST^W4BONVW($$^W4MYDVN) ; --> MPRN()
 ;
 S OK=0
 ;
 I '$$BIG D JBDEV
 ;
 I '$D(MPRN) D  Q
 .W "<script>",!
 . W "MsgA(""PRINTERNOTDEFINED"")",!
 .W "</script>",!
 ;
 S PRORD=0
 I $G(%ARG("IND")) S PRORD=$$ORD(%ARG("IND"))
 I $G(%ARG("IND"))&$G(%ARG("BIG")) D SHOWBIG(%ARG("IND")) Q  ; -- !!
 ;
 S WNDCOLS=$$WNDCOLS
 S WNDROWS=$$WNDROWS
 ;
 S HGW=$$HGW
 D ORDS(DT,$G(CURPRN)) ; -->ORDS(),ORDSI(), QNORDS
 ;
 S QNROW=(QNORDS-.1\WNDCOLS)+1
 ;
 S K=0
 S CSP=20
 I WNDCOLS>4 S CSP=10
 I WNDCOLS>3,$$1024^W4WDSCR S CSP=5
 ;
 D TMPRKZ K @TMPRKZ
 ;
 W "<table id=""TblBon"" dir="""_$$^%W1DIR_""" border=""0"" cellspacing="""_CSP_""" style=""width:100%"">",!
  F I=1:1:QNROW D TRWND(I)
 W "</table>",!
 ;
 Q
 ;
 ;
TRWND(I) ;
 W "<tr height="""_HGW_"px"" >",!
  F J=1:1:WNDCOLS D TDWND(I,J)
 W "</tr>",! 
 Q
 ;
TDWND(I,J) ;
 S K=K+1
 S IND=$G(ORDSI(K))
 D PRS
 W "<td width="""_(100\WNDCOLS-1)_"%"">"
  N HGKOT S HGKOT=30
  D OPTBL
   W "<tr height="""_HGKOT_"px"">"
    W "<td >"
     D KOT(IND)
    W "</td>"
   W "</tr>",!
   ;
   W "<tr>",!
    W "<td>",!
      W "<div class=""ordbody"" id=""wnd-"_K_""" dir="""_$$^%W1DIR_""" name=""divwnd"" "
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
 I $G(PRN) D
 .D CRORDS(PRN)
 ;
 I $G(PRN)="" D
 .N PRN
 .S PRN="" F  S PRN=$O(@$$^W4BON(READY)@(DT,PRN)) Q:PRN=""  I $D(MPRN(PRN)) D CRORDS(PRN)
 ;
 S HZ="",K=0
 ;
 N DRC S DRC=1 I READY S DRC=-1
 S TIME="" F  S TIME=$O(ORDS(TIME),DRC) Q:TIME=""  D
 .F  S HZ=$O(ORDS(TIME,HZ)) Q:HZ=""  S K=K+1 D
 ..S ORDSI(K)=ORDS(TIME,HZ)
 ;
 N TMPBON,TMPBON0 S TMPBON0=$$^W4MAIN("TMPBONPRN")
 S TMPBON=$E(TMPBON0,1,$L(TMPBON0)-1)_",""ALL"")"
 I PRN S TMPBON=$E(TMPBON0,1,$L(TMPBON0)-1)_","""_PRN_""")"
 ;
 N OKNEW S OKNEW=0
 S K="" F  S K=$O(ORDSI(K)) Q:K=""  D  Q:OKNEW
 .I '$D(@TMPBON@(K)) S OKNEW=1
 ;
 K @TMPBON M @TMPBON=ORDSI
 ;
 S QNORDS=K
 ;
 I OKNEW D
 .W "<script>",!
 . W "Beep(1000)",!
 .W "</script>",!
 Q
 ;
 ;
CRORDS(PRN) ;
 N TIME,HZ,IND
 S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
 .N SHOWTIME S SHOWTIME=$G(@$$^W4PRM@("BONSCR","SHOWTIME"))
 .I SHOWTIME<120 S SHOWTIME=120
 .I READY,$$DIF^%L1TIME($H,TIME)>SHOWTIME Q
 .
 .S HZ="" F  S HZ=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ)) Q:HZ=""  D
 ..I $E($G(%ARG("ORD")))="T",$$NMB^W4HZMST(HZ)'=$E(%ARG("ORD"),2,20) Q  ; -- TABLE
 ..I $G(%ARG("WAITER")),$$MKBL^W4HZMST(HZ)'=$G(%ARG("WAITER")) Q  ; -- WAITER
 ..S IND=DT_"~"_PRN_"~"_TIME_"~"_HZ
 ..I $G(%ARG("FIRE")),'$$FIRE(IND) Q
 ..S ORDS(TIME,HZ)=IND 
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
 N MZMNM S MZMNM=$G(@$$^W4ORD@(HZ,"MZMNM"))
 I $L(MZMNM) D PCBC($$H2U^%L1FRM(MZMNM),1,"red")
 ;
 S NORDYITMAIN=0
 S SHB="" F II=1:1 S SHB=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,SHB)) Q:SHB=""  D
 .S REF=$G(^(SHB))
 .S UR=$L(REF,",")
 .N INDSH S INDSH=IND_"~"_SHB
 .I $E(REF)="!" D  Q
 .. W "<tr><td>"  
 ..  W "<table width=""100%"">",! 
 ..   W "<tr>"
 ..    N MSG S MSG=$E(REF,2,255)
 ..    W "<td width="""_$$WD1_""">&nbsp;</td>"
 ..    W "<td style=""color:brown;font-weight:bold"">"
 ..      W $$H2U^%L1FRM(MSG)
 ..    W "</td>"
 ..   W "</tr>",!  
 ..  W "</table>",!
 .. W "</td></tr>",!
 .
 .N CD S CD=$P($G(@REF),"\") Q:CD=""
 .
 .I UR=2 D  Q  ; -- PARIT ROSHI
 ..S NORDYITMAIN=0
 ..I $G(%ARG("NORDYIT")),$$ITREADY^W4BONVW(INDSH) S NORDYITMAIN=1 Q
 .. W "<tr><td>"  
 ..  D MAINITEM(REF,INDSH)
 .. W "</td></tr>",!
 .
 .I UR>2,'$G(NORDYITMAIN) D  Q
 .. W "<tr><td>"  
 ..  D ADDS(REF,INDSH) Q
 .. W "</td></tr>",!
 ;
 W "</table>",!
 Q
 ;
 ;
TMPRKZ ;
 S TMPRKZ=$$^W4MAIN("TMPRKZ")
 Q
 ;
TMPRKZORD ;
 S TMPRKZORD=$$^W4MAIN("TMPRKZORD")
 Q
 ;
MAINITEM(REF,IND) ;
 N ST,NM,QN,HR,CD
 S ST=$G(@REF)
 Q:ST=""
 S CD=$P(ST,"\")
 S NM=$P(ST,"\",3)
 S QN=$P(ST,"\",5)
 S HR=$P(ST,"\",8)
 N SZ S SZ=$$FSZ
 ;
 D TMPRKZ
 I CD D RKZ(CD,QN)
 ;
 D OPTBL
  I $G(II)>1 D
  .W "<tr>"
  .W "<td colspan=""3"">"
  . W "<hr style=""border:1px lightgrey dotted"">",!
  .W "</td></tr>",! 
  ;
  W "<tr "
   D
   .I $G(%ARG("GROUP")),$$GR(CD)'=%ARG("GROUP") W "style=""color:"_$$WEAKCLR_""" " Q
   .I QN<0 W "style=""color:red"" " Q
   .I $$ITREADY^W4BONVW(IND),'$G(READY)  W "style=""background-color:#ffff8c"" " Q
  W ">"
  D
  .I $$ISFIRE^W4FIRE(CD)!(QN<0) W "<td>&nbsp;</td>" Q
  .D TDITREADY^W4BONVW(IND)
  ;
  W "<td width="""_$$WD1_""" dir=""LTR"" >"
   D
   .I $$ISFIRE^W4FIRE(CD) W "&nbsp;</td>" Q
   .
   .W "<span style=""font-weight:bold;border:1px grey dotted"">"
   . W $$NBSP^%L1FRM(1)_QN_$$NBSP^%L1FRM(1)
   .W "</span>"
  W "</td>"
  ;
  W " <td style=""font-size:"_$$^W3FSZ(SZ)_";font-weight:bold;width:70%"
   I $$ISFIRE^W4FIRE(CD) W ";color:red"
   W """ "
  W ">"
   S NM=$$RPL^%L1FRM(NM,"%20"," ")
   W $$H2U^%L1FRM(NM)
  W "</td>",!
 W "</tr>",! 
 ; 
 I $L(HR) D
 .W "<tr>"
 . W "<td width="""_$$WD1_""">&nbsp;</td>" 
 . W "<td colspan=""2"" style=""font-size:"_$$^W3FSZ(SZ)_";color:brown;font-weight:bold"">"
 .  S HR=$$^W4CLRCMN(HR)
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
 N ST S ST=$G(@REF)
 N CDT S CDT=$P(REF,",",3)
 ;
 I UR=3,$D(@REF)=1 D  Q  ; --- ADDS NORMAL
 .S NMT=$P(ST,"\") 
 .S QNT=$P(ST,"\",3)
 .I CDT D RKZ(CDT,QNT)
 .S HRT=$P(ST,"\",4)
 .N COLOR S COLOR="darkblue"
 .I $G(%ARG("GROUP")),$$GR(CDT)'=%ARG("GROUP") S COLOR=$$WEAKCLR
 .D PCADD(NMT,QNT,HRT,COLOR)
 ; 
 I UR=4 D
 .S CDT=$P(ST,"\") I CDT D  Q
 ..S QNT=$P(ST,"\",3)
 ..I CDT D RKZ(CDT,QNT)
 ..S NMT=$P(ST,"\",2)
 ..S HRT=$P(ST,"\",6)
 ..N COLOR S COLOR="darkblue"
 ..I $G(%ARG("GROUP")),$$GR(CDT)'=%ARG("GROUP") S COLOR=$$WEAKCLR
 ..D PCADD(NMT,QNT,HRT,COLOR)
 .
 .S CDT=$P(ST,"\",4) I CDT D  Q
 ..S QNT=$P(ST,"\",3)
 ..I CDT D RKZ(CDT,QNT)
 ..S NMT=$P(ST,"\",5)
 ..S HRT=$P(ST,"\",6)
 ..N COLOR S COLOR="darkgreen"
 ..I $G(%ARG("GROUP")),$$GR(CDT)'=%ARG("GROUP") S COLOR=$$WEAKCLR
 ..D PCADD2(NMT,QNT,HRT,COLOR)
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
RKVKOT(TX) ;
 N ST S ST="<span style=""color:yellow"">"_TX_"</span>"
 Q ST
 ;
RKZ(CD,QN) ;
 I '$D(TMPRKZORD) D TMPRKZORD
 I '$D(TMPRKZ) D TMPRKZ
 I $G(PRORD) S @TMPRKZORD@(CD)=$G(@TMPRKZORD@(CD))+QN Q
 I $$BIG Q
 S @TMPRKZ@(CD)=$G(@TMPRKZ@(CD))+QN
 Q
 ;
KOT(IND,BIG) ; -- KOTERET HAZMANA
 N DT,PRN,TIME,HZ,BGKOT
 D PRS
 Q:HZ<1
 ;
 D
 .N TBLBORD ;;S TBLBORD=""
 .D OPTBL
  W "<tr style="""_$$BGKOT(IND)_";color:white;font-weight:bold"">",!
   W "<td width=""10%"">&nbsp;</td>"
   ;
   W "<td width=""25%"">"
    N HZ1 S HZ1=HZ
    I $$MSPYOM^W4PRM S HZ1=$$^W4MSPYOM(HZ)
    W $$RKVKOT(HZ1)
   W "</td>",!
   ;
   W "<td width=""55%"" >"
   D
   .N NMB S NMB=$$NMB^W4HZMST(HZ)
   .I $$^W4MSD(NMB) W $$^%W1DICT("TABLE")_" "_$$RKVKOT(NMB) Q
   .I $$^W4MSL(NMB) D
   ..;;W NMB_" "_$$RKVKOT($$H2U^%L1FRM($$MAZMIN^W4HZMST(HZ)))
   ..W $$RKVKOT($$H2U^%L1FRM($$MAZMIN^W4HZMST(HZ)))
   W "</td>",!
   ;
   D TDREADY^W4BONVW(IND)
   ;
   I $$WNDROWS=2!$G(BIG) D
   .W "<td>"
   .  S (HGI,WDI)=35 I $$1024^W4WDSCR S (WDI,HGI)=30
   .  I '$G(BIG) W "<img src=""w4bigscr.png"" width="""_WDI_"px"" height="""_HGI_"px"" onClick=""BigScr('"_IND_"')"" />"
   .  I $G(BIG) W "<img src=""w4smlscr.png"" onClick=""CloseBigScr('"_IND_"')"" />"
   .W "</td>"
   ;
   I $$WNDROWS=1,'$G(BIG) W "<td>&nbsp;</td>"
  ;
  W "</tr>",!
  ;
  I $G(TIME)'="" D TMPRN(TIME,IND)
  ;
 W "</table>",! 
 Q
 ;
 ;
BGKOT(IND) ;
 I $$FIRE(IND) Q "background-color:red"
 I $L($$BGHDORD^W4PRM) Q "background-color:"_$$BGHDORD^W4PRM
 Q "background-color:darkred"
 
 ;
TMPRN(TIME,IND) ;
 N DT,PRN,TIME,HZ
 S BGCOLOR=$$BGKOT(IND)
 D PRS
 ;
 I TIME?6N.N S TIME=$E(TIME,1,5)_","_$E(TIME,6,10)
  W "<tr style="""_$$BGKOT(IND)_";color:white;font-weight:bold"">",!
   W "<td width=""10%"">&nbsp;</td>"
   ;
   W "<td width=""20%"">"
    D RCVTIME(TIME)
   W "</td>"
   ;
   I $$HZM^W4MSL(HZ) D
   .W "<td colspan=""3"" style=""color:yellow"">"
   .W $$NBSP^%L1FRM($S($$1024^W4WDSCR:12,1:26))
   .W $$^%W1DICT("TO-")_" "_$$SHAA^W4HZMST(HZ) ;;_" "_$$TRH^W4HZMST(HZ)
   .W "</td>"
   ; 
   I $$HZM^W4MSD(HZ) D
   .N COLS S COLS=2 I $G(%ARG("BIGSHOW")) S COLS=1
   .W "<td colspan="""_COLS_""">"
   . W $$H2U^%L1FRM($$^W4NAME($$MKBL^W4HZMST(HZ)))
   .W "</td>"
   .W "<td>"_$$^%W1DICT("SD")_" "_$$SOAD^W4HZMST(HZ)_"</td>"
   .I $G(%ARG("BIGSHOW")) W "<td>&nbsp;</td>"
  W "</tr>",!
 Q
 ;
 ;
RCVTIME(TIME) ;
 N DIF,COLOR
 I TIME?6N.N S TIME=$E(TIME,1,5)_","_$E(TIME,6,10)
 N DIFS
 S DIF=$$DIF^%L1TIME($H,TIME)
 S DIFS=$$DIF^%L1TIME($H,TIME,1)
 S COLOR=$$TIMECOLOR(TIME)
 ;
 I $G(@$$^W4PRM@("BONSCR","DAKOT"))!$$READY D  Q
 .W "<span style=""background-color:"_COLOR_";color:white"
 .  I $$1024^W4WDSCR W ";padding:4px" ;
 .  I '$$BONNEW^W4PRM W ";border:1px yellow solid" ;
 .W """>"
 . I DIF>59 S DIF=(DIF\60)_":"_$TR($J(DIF#60,2)," ","0")
 . I $$PAPJ^W4PRM!$G(@$$^W4PRM@("BONSCR","SEC")) S DIF=DIF_":"_$TR($J(DIFS#60,2)," ",0)
 . W "&nbsp;"_DIF_"&nbsp;"
 .W "</span>",! 
 ;
 I $L(COLOR) D  Q
 .W "<span style=""background-color:"_COLOR_";color:white"
 .  I $$1024^W4WDSCR W ";padding:4px"
 .W """>"
 . W "&nbsp;"_$$T^%L1TIME(TIME)_"&nbsp;"
 .W "</span>"
 ;
 W $$T^%L1TIME(TIME)
 Q
 ;
 ;
TIMECOLOR(TIME,PR) ;
 N DIF,COLOR
 I TIME?6N.N S TIME=$E(TIME,1,5)_","_$E(TIME,6,10)
 S DIF=$$DIF^%L1TIME($H,TIME)
 ;
 I $G(PR) S DIF=TIME
 N RAMZOR S RAMZOR=$G(@$$^W4PRM@("BONSCR","RAMZOR"))
 I RAMZOR="" S RAMZOR="20,30,40"
 S COLOR=$G(BGCOLOR)
 D
 .N R1,R2 S R1=$P(RAMZOR,",")
 .S R2=$P(RAMZOR,",",2)
 .I R1,R2 D
 ..S COLOR="darkgreen"
 ..I R2,DIF>R2 S COLOR="red" Q
 ..I R1,DIF>R1 S COLOR="orange" Q
 Q COLOR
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
 N SZ S SZ=$$FSZ-1
 I $G(COLOR)="",$G(QNT)<0 S COLOR="red"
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
 Q $G(%ARG("BIG"))
 ;
ORD(IND) ; 
 I $G(IND),'$P(IND,"~",3) Q 1
 Q 0
 ;
SHOWBIG(IND) ;
 N DT,PRN,TIME,HZ,SHB,REF,UR
 D TMPRKZORD
 K @TMPRKZORD
 ;
 S READY=$$READY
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
       .N HGW S HGW=$$HGWBIG
       .I $G(PRORD) S HGW=HGW+$S($$1024^W4WDSCR:10,1:20)
       .W "style=""height:"_HGW_"px;width:100%;border:ridge 3px grey"
       .N BGCOLOR S BGCOLOR="white" 
       .I $G(READY) S BGCOLOR="yellow"
       .W ";background-color:"_BGCOLOR_";overflow-y:auto"
       .W """"
      W ">"
       D SHOWBIGORD(IND)
       I $G(PRORD) D SHOWRKZORD
      W "</div>",! 
    W "</td>",!
   W "</tr>",!
  W "</table>",!
 Q
 ;
 ;
SHOWBIGORD(IND) ;
 N READY,TIME,SHB,UR,II,REF
 ;;S READY=$$GETP^%W1PRM("READY")
 D DEVLIST^W4BONVW($$^W4MYDVN) ; --> MPRN()
 D PRS
 I DT=""!(HZ="") Q
 ;
 D OPTBL 
 ;
 I $$HZM^W4MSL(HZ) D KOTMSL(HZ)
 ;
 I $G(PRORD) D  Q
 .N TIME
 .I $D(MPRN(PRN)) D
 ..N READY S READY=1
 ..S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
 ...N IND1 S IND1=DT_"~"_PRN_"~"_TIME_"~"_HZ
 ...D VWORD(READY,IND1,1)
 ..S READY=0
 ..S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
 ...N IND1 S IND1=DT_"~"_PRN_"~"_TIME_"~"_HZ
 ...D VWORD(READY,IND1,1)
 .W "</table>",! 
 ;
 S READY=$$READY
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
 ..W "<tr "
 ..I $G(READY) W " style=""background-color:yellow"" "
 ..W "><td>"
 .. D MAINITEM(REF,IND_"~"_SHB)
 ..W "</td></tr>",! 
 .
 .I UR>2 D  Q  ; -- PARIT ROSHI
 ..W "<tr "
 ..I $G(READY) W " style=""background-color:yellow"" "
 ..W "><td>"
 .. D ADDS(REF,IND_"~"_SHB)
 ..W "</td></tr>",!
 Q
 ;
OPTBL ;
 W !,"<table dir="""_$$^%W1DIR_""" width=""100%"" "
 W "border=""0"" cellspacing=""0"" "
 I $D(TBLBORD) W " style=""border:1px solid grey"">",!
 W ">"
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
 .I $$FIRE^W4BONVW(IND) S FIRE=1
 Q FIRE
 ;
 ;
PRS ;
 D PRS^%L1FRM(IND,"DT~PRN~TIME~HZ","~")
 Q
 ;
 ;
KOTMSL(HZM) ;
 D PCHDMSL,KAV
 ;
 I $$WOLT(HZM) D
 .D KAV
 .N TXT S TXT=$$HZLAKNOM^W4HZMST(HZM)_" : WOLT"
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
F ;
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
   I PR W ";font-size:"_($$FSZ+2)
   I $G(COLOR)'="" W ";color:"_COLOR
   W """ >"
    W $$H2U^%L1FRM(TX)
 W "</td></tr>"
 Q
 ;
PCBR(TX,PR,COLOR)
 W "<tr><td style=""font-weight:bold"
   I PR W ";font-size:"_$$^W3FSZ($$FSZ+2)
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
 ;
WNDCOLS(STAM)
 N WNDCOLS
 S WNDCOLS=$$WNDCOLS^W4PRM
 I 'WNDCOLS S WNDCOLS=4
 Q WNDCOLS
 ;
WNDROWS(STAM) ;
 N WNDROWS
 S WNDROWS=$$WNDROWS^W4PRM
 I 'WNDROWS S WNDROWS=2
 I $G(%ARG("BIGSHOW")) S WNDROWS=1
 I $G(%ARG("BIGSHOW"))=0 S WNDROWS=2
 Q WNDROWS
 ;
HGW(STAM) ;
 N ROWS S ROWS=$$WNDROWS
 N HG
 I ROWS=2 S HG=290
 E  S HG=560
 I '$$1024^W4WDSCR S HG=HG*1.2
 Q HG
 ;
HGWBIG(STAM) ;
 ;;I $$WNDROWS=2,$$1024^W4WDSCR Q $$HGW*2 
 ;;I $$WNDROWS=2,'$$1024^W4WDSCR Q $$HGW*2.4
 N HG S HG=$S($$1024^W4WDSCR:540,1:665)
 Q HG
 Q $$HGW
 ;
FSZ(STAM) ;
 S FSZ=12
 I $$WNDCOLS>4 S FSZ=11
 I '$$1024^W4WDSCR S FSZ=FSZ+1
 I $$BIG S FSZ=FSZ+1
 Q FSZ
 ;
ORDYOM(ORDYOM) ; 
 I $G(ORDYOM),$$MSPYOM^W4PRM D
 .N DZ S DZ=$$^W4DZ
 .N N S N="" F  S N=$O(@$$^W4REF@(DZ,N)) Q:N=""  D
 ..I ORDYOM=$G(^(N)) S ORDYOM=N,OK=1
 Q ORDYOM
 ;
GR(CD) ; 
 I $G(CD)="" Q ""
 Q $$SUG^W4P(CD) 
 ;
WEAKCLR(STAM) ; 
 Q "lightgrey" 
 ;
JBDEV ;
 N DEV S DEV=$$^W4MYDVN
 W "<div style=""position:absolute;color:grey;font-size:"_$$^W3FSZ(8)_""" >",!
  W $$NBSP^%L1FRM(3)_"JB="_$G(JB)_"&nbsp;&nbsp;DEV="_DEV_$$NBSP^%L1FRM(5)_"IP="_$G(^dev(DEV))
 W "</div>",!
 Q 
 ;
 ;
SHOWRKZORD ;
 N (JB,%ARG,%REM)
 D TMPRKZORD
 W "<table id=""TblCnc"" dir="""_$$^%W1DIR_""" "
  W "width=""100%"" style=""font-size:"_$$^W3FSZ(12)_""" "
 W ">",!
  D KOTRKZORD
  S N="" F  S N=$O(@TMPRKZORD@(N)) Q:N=""  D TRRKZORD(N)
 W "</table>",!
 K @TMPRKZORD
 Q
 ;
 ;
KOTRKZORD ;
 W "<tr >",!
  W "<td width=""20%""><hr></td>"
  W "<td style=""text-align:center;font-size:"_$$^W3FSZ(16)_";color:brown"">"
   W $$^%W1DICT("ITCONC")
  W "</td>",!
  W "<td width=""20%""><hr></td>"
 W "</tr>",!
 W "<tr><td>&nbsp;</td></tr>"
 Q
 ;
TRRKZORD(N) ;
 W "<tr style=""color:brown"" >"
  ;;W "<td>"_N_"</td>",!
  N QN S QN=$G(@TMPRKZORD@(N)) 
  W "<td colspan=""2"">"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</td>"
  W "<td>"_QN_"</td>"
 W "</tr>",!
 ;
 W "<tr><td colspan=""3"">"
  W "<hr style=""color:lightgrey;border-style:dotted"">",!
 W "</td></tr>",!
 Q
 ;
READY(STAM) ; 
 Q +$$GETP^%W1PRM("READY") 
 ;
WD1(STAM) ; 
 Q "15%" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
