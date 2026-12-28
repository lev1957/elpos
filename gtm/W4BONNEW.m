W4BONNEW ; [ 28.12.26 09:04 ] [ 01.12.26 08:52 ] [ 30.11.26 17:04 ] 
 N (JB,%ARG,%REM)
 ;
 I $G(%ARG("FIRST")) D  Q  
 .W "<div align=""center"">",!
 .W "<br><br><br><br><br>",!
 .W "<button id=""btnstart"" onClick=""BtnReload()""><h1>&nbsp;&nbsp;Start&nbsp;&nbsp;</h1></button>",!
 .W "</div>",!
 ;
 ;
 D INIT^W4BONVW ; --> DT,READY 
 D DEVLIST^W4BONVW($$^W4MYDVN) ; --> MPRN()
 ;
 D TMP^W4CMBBOX
 I '$G(%ARG("WAITER")) K @TMP@("waiter")
 I '$G(%ARG("GROUP")) K @TMP@("group")
 S OK=0
 ;
 D JBDEV
 ;
 ;;I '$D(MPRN) D  Q; *** 28.12.26
 .W "<script>",!
 . W "MsgA(""PRINTERNOTDEFINED"")",!
 .W "</script>",!
 ;
 S PRORD=0
 I $G(%ARG("IND")) S PRORD=$$ORD(%ARG("IND"))
 I $G(%ARG("IND"))&$$BIG D SHOWBIG(%ARG("IND")) Q  ; -- !! ????
 ;
 S WNDCOLS=$$WNDCOLS
 S WNDROWS=$$WNDROWS
 ;
 D TMPRKZ K @TMPRKZ
 ;
 S HGW=$$HGW
 ;
 D ORDS(DT,$G(CURPRN)) ; -->ORDS(),ORDSI(), QNORDS
 ;
 D RKZALL
 ;
 S QNROW=1  ;;(QNORDS-.1\WNDCOLS)+1
 ;
 S K=+$$GETP^%W1PRM("STARTORD")
 S CSP=20
 I WNDCOLS>4 S CSP=10
 I WNDCOLS>3,$$1024^W4WDSCR S CSP=5
 ;
 ;
 W "<div style=""height:98%;overflow-y:auto"" >",!
 ;
 I $G(%ARG("WAITER"))!$G(%ARG("GROUP")) D 
 .W "<div class=""allbonshd"" dir="""_$$^%W1DIR_""" align=""center"">"
 . I $G(%ARG("WAITER")) D 
 . .W $$^%W1DICT("WORKER")_" : "
 . .W $$H2U^%L1FRM($$^W4NAME(%ARG("WAITER")))
 .
 . I $G(%ARG("GROUP")) D
 . .I $G(%ARG("WAITER")) W $$NBSP^%L1FRM(10) 
 . .W $$^%W1DICT("GROUP")_" : "
 . .W $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(%ARG("GROUP"))))
 .W "</div>",!
 ;
 S QNORDS=$O(ORDSI(99999),-1)
 ;
 I $$KVZRKZ^W4BONNEW D
 .D PUT^%W1PRM("ARRBCK",0)
 .D PUT^%W1PRM("ARRFRW",0)
 .;
 .I $$GETP^%W1PRM("STARTORD")>0 D PUT^%W1PRM("ARRBCK",$$GETP^%W1PRM("STARTORD"))
 .I K+WNDCOLS<QNORDS D PUT^%W1PRM("ARRFRW",QNORDS-K-WNDCOLS)
 ;
 I '$$KVZRKZ^W4BONNEW D
 .I K>0 D ARROWBACK
 .I K+WNDCOLS<QNORDS D ARROWFRWD
 ;
 W !,"<table id=""TblBon"" dir="""_$$^%W1DIR_""" border=""0"" "
  W "cellspacing="""_CSP_""" "
  W "style=""width:99%;height:"_(90-($$1024^W4WDSCR*2))_"%"">",!
  D TRWND
 W "</table>",!
 ;
 I $$PAPJ^W4PRM D NETPLACE 
 W "</div>",! 
 Q
 ;
 ;
TRWND ;
 ;;S ^AA("W4BONNEW","QNORDS")=QNORDS
 ;;S ^AA("W4BONNEW","K")=K
 ;;S ^AA("W4BONNEW","WNDCOLS")=WNDCOLS
 ;;M ^AA("W4BONNEW","WNDCOLS","ORDS")=ORDS
 ;;M ^AA("W4BONNEW","WNDCOLS","ORDSI")=ORDSI
 ;
 ;;I K>0 D ARROWBACK
 ;;I K+WNDCOLS<QNORDS D ARROWFRWD
 ;
 ;;W "<tr height="""_HGW_"px"" >",!
 ;
 W "<tr >",!
  F J=1:1:WNDCOLS D TDWND(J)
 W "</tr>",! 
 Q
 ;
 ;
TDWND(J) ;
 S K=K+1 ;
 S IND=$G(ORDSI(K))
 D PRS
 ;
 I $G(%ARG("READY"))=2,DT,PRN,TIME,HZ N READY D
 .S READY=$G(@$$^W4BON(2)@(DT,PRN,TIME,HZ))
 ;
 W "<td width="""_(100\WNDCOLS-1)_"%"" style=""position:relative""> <!-- OPEN TDWND "_K_" -->",!
 I HZ<1 W "&nbsp;</td>",! Q
 ;
  N HGKOT S HGKOT=30
  W !,"<table border=""0"" style=""border:1px black solid;position:absolute;top:0;left:0;width:100%;height:100%;background-color:rgba(255,255,255,1)""> <!-- OPNTBL "_K_" -->",!
   ;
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
       D 
       .W "style=""" 
       .N BGCOLOR S BGCOLOR="white" 
       .I $$READY^W4BONVW(IND) S BGCOLOR=$$COLORREADY
       .I $$IFORD(K) W ";background-color:"_BGCOLOR_";overflow-y:auto"
       W """"
       W " onScroll=""OnScroll('"_K_"')"" "
      W ">",!
       ; 
       D SHOWORD(K)
      W "</div>",! 
    W "</td>",!
   W "</tr>",!
   ;
   W "<tr HEIGHT=""100%"" ><td>&nbsp;</td></tr>",! ; *** 
  W "</table> <!-- END TBL "_K_" -->",!
 W "</td> <!-- END TDWND -->",!
 ;
 I '$G(%ARG("READY")),$G(HZ),$$DEL(HZ) D
 .W "<script>",!
 . W "var el=GetId('chkready"_IND_"')",!
 . W "if ( el !== null && el !== undefined ) setTimeout(function() {el.click()},300)",!
 .W "</script>",!
 Q
 ;
 ;
ORDS(DT,PRN) ;
 K ORDS
 N TIME,HZ,IND,I,J,K
 ;
 I $G(DT)="" S DT=$$^W4DZ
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
 ;
 S TIME="" F  S TIME=$O(ORDS(TIME),DRC) Q:TIME=""  D
 .F  S HZ=$O(ORDS(TIME,HZ)) Q:HZ=""  S K=K+1 D
 ..S ORDSI(K)=ORDS(TIME,HZ)
 ;
 N TMPBON,TMPBON0 S TMPBON0=$$^W4MAIN("TMPBONPRN")
 S TMPBON=$E(TMPBON0,1,$L(TMPBON0)-1)_",""ALL"")"
 I $G(PRN) S TMPBON=$E(TMPBON0,1,$L(TMPBON0)-1)_","""_PRN_""")"
 ;
 N OKNEW S OKNEW=0
 S K="" F  S K=$O(ORDSI(K)) Q:K=""  D  Q:OKNEW
 .I '$D(@TMPBON@(K)) S OKNEW=1
 ;
 K @TMPBON M @TMPBON=ORDSI
 ;
 S QNORDS=K
 ;
 Q
 ;
 ;
CRORDS(PRN) ;
 N TIME,HZ,IND
 S PRN=$G(PRN)
 ;
 I $G(DT)="" S DT=$$^W4DZ
 S TIME="" F  S TIME=$O(@$$^W4BON(READY)@(DT,PRN,TIME)) Q:TIME=""  D
 .N SHOWTIME S SHOWTIME=$G(@$$^W4PRM@("BONSCR","SHOWTM"))
 .;
 .I SHOWTIME<120 S SHOWTIME=120
 .;
 .I READY,$$DIF^%L1TIME($H,TIME)>SHOWTIME,$G(%ARG("ORD"))'?1N.N Q
 .;
 .S HZ="" F  S HZ=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ)) Q:HZ=""  D
 ..I $E($G(%ARG("ORD")))="T",$$NMB^W4HZMST(HZ)'=$E(%ARG("ORD"),2,20) Q  ; -- TABLE
 ..I $G(%ARG("ORD"))?1N.N,HZ'=%ARG("ORD") Q  ; -- ORDER
 ..I $G(%ARG("WAITER")),$$MKBL^W4HZMST(HZ)'=$G(%ARG("WAITER")) Q  ; -- WAITER
 ..;;I $G(%ARG("FIRE")),'$$FIRE(IND) Q
 ..S IND=DT_"~"_PRN_"~"_TIME_"~"_HZ
 ..S ORDS(TIME,HZ)=IND 
 Q
 ;
 ;
SHOWORD(K) ;
 N DT,PRN,TIME,HZ,SHB,REF,UR
 ;
 S IND=$G(ORDSI(K))
 D SHOWORD1(IND)
 Q
 ;
 ;
SHOWORD1(IND) ;
 N (JB,%ARG,IND,READY,MPRN)
 D PRS
 ;
 I DT="" S DT=$$^W4DZ
 I (PRN="")!(TIME="")!(HZ="") Q
 ;
 W !,"<table class=""tbl"" border=""0"">",!
 I $$HZM^W4MSL(HZ) D KOTMSL(HZ)
 ;
 N MZMNM S MZMNM=$G(@$$^W4ORD@(HZ,"MZMNM"))
 I $L(MZMNM),'$$TAW^W4PRM D PCBC($$H2U^%L1FRM(MZMNM),1,"red")
 ;
 S NORDYITMAIN=0
 ;
 I 'READY,'$D(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,"PC")) D
 .S @$$^W4BON(0)@(DT,PRN,TIME,HZ,"PC")=$H
 .S @$$^W4ORD@(HZ,"FIRSTPC")=$H
 ;
 N TMPC S TMPC=$G(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,"PC"))
 I TMPC'="" D
 .W "<tr>"
 . W "<td style=""text-align:center"">"
 . W $$^%W1DICT("SHOWTIME")_" "_$ZD(TMPC,"DD.MM  24:60")
 . I $$HZM^W4MSL(HZ),'$$WOLT^W4HZMST(HZ),$$NMB(HZ)'=$$NMBKSK^W4KIOSKO W "<span style=""color:red""> ["_$$COLHZ(HZ)_"]</span>"
 .W "</td></tr>",!
 ;
 S SHB="" F II=1:1 S SHB=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,SHB)) Q:SHB=""  I SHB D
 .S REF=$G(^(SHB))
 .S UR=$L(REF,",")
 .I UR>1 S UR=UR-$$PCQN1(HZ) ; --- !!!!!
 .
 .N INDSH S INDSH=IND_"~"_SHB
 .
 .I $E(REF)="!" D  Q
 .. W "<tr><td>"  
 ..  W !,"<table class=""tbl"" cellspacing=""0"" cellpadding=""0"" >",! 
 ..   W "<tr>"
 ..    N MSG S MSG=$E(REF,2,255)
 ..    S MSG=$$SPA^%L1FRM(MSG) 
 ..    W "<td class=""tdmsgbon"" style=""position:relative"" >"_$$NBSP^%L1FRM(3)
 ..     W "<span class=""msgtxt"" style=""position:absolute;top:0px;"" >&nbsp;"_$$H2U^%L1FRM(MSG)_"&nbsp;</span>",!
 ..    W "</td>"
 ..   W "</tr>",!  
 ..  W "</table>",!
 .. W "</td></tr>",!
 .
 .N CD S CD=$P($G(@REF),"\")
 .S CD=$$CLRCD(CD)
 .;
 .;;S ^AA("W4BONNEW-SHOWORD1",REF,"UR0")=UR
 .S PRAI4=0,PRAI3=0
 .I UR=4,$$AI(REF),$P($G(@REF),"\") S UR=2,PRAI4=1
 .I UR=3,$$AI(REF),$P($G(@REF),"\"),'$D(@REF@(1)) D
 ..S UR=2,PRAI3=1
 .;;S ^AA("W4BONNEW-SHOWORD1",REF,"UR")=UR
 .;;S ^AA("W4BONNEW-SHOWORD1",REF,"AI")=$$AI(REF)
 .;;S ^AA("W4BONNEW-SHOWORD1",REF,"$D")=$D(@REF)
 . 
 .I UR=2,$$AI(REF),$D(@REF)=11 Q  ; -- !!!
 .I UR=2 S MAININD=""
 . 
 .I UR=2 D  Q  ; -- PARIT ROSHI
 ..S NORDYITMAIN=0
 ..;
 .. I $G(%ARG("NORDYIT")),$$ITREADY(INDSH) S NORDYITMAIN=1 Q
 ..
 .. W "<tr><td>"  
 ..  D MAINITEM(REF,INDSH)
 .. W "</td></tr>",!
 .
 .I UR>2,'$G(NORDYITMAIN) D  Q
 .. W "<tr><td>"  
 ..  D ADDS(REF,INDSH)
 .. W "</td></tr>",!
 ;
 D SOFORD(HZ)
 W "</table> <!-- END SHOWORD  -->",!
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
 ;
CLRCD(CD) ;
 I CD[")" S CD=$P(CD,")")
 I $E(CD)="""" S CD=$P(CD,"""",2)
 S CD=$$CHKZERO(CD)
 Q CD
 ;
 ;
MAINITEM(REF,IND) ;
 N ST,NM,HR,CD,PRC,SUM,STYLE
 S ST=$G(@REF)
 ;
 I $G(PRAI4) D
 .S $P(ST,"\",5)=$P(ST,"\",3)
 .S $P(ST,"\",3)=$P(ST,"\",2)
 .S $P(ST,"\",8)=$P(ST,"\",6)
 .S $P(ST,"\",4)=$P(ST,"\",7)
 ;
 I $G(PRAI3) D
 .S CD=$P(REF,",",$L(REF,","))
 .S CD=$P(CD,")")
 .S ST=CD_"\\"_$P(ST,"\",1,3)
 ;
 S CD=$P(ST,"\")
 S CD=$$CHKZERO(CD)
 S NM=$P(ST,"\",3)
 ;
 N DAKA S DAKA=0
 I $$PAPJ^W4PRM S DAKA=$$DAKA(REF)
 ;
 ;;M ^AA("W4BONNEW-MAINITEM","REF")=REF
 ;;M ^AA("W4BONNEW-MAINITEM","DAKA")=DAKA
 S NM=$$IFCDNM(CD,NM,DAKA)
 S PRC=$P(ST,"\",4)
 S QN=$P(ST,"\",5)
 S SUM=$P(ST,"\",7)
 S HR=$P(ST,"\",8)
 I QN>0,PRC>0,SUM<0 S QN=-QN
 N SZ S SZ=$$FSZ
 ;
 S MAININD=IND,MAINREF=REF,MAINCD=CD
 S IND4="",CDT4=""
 Q:ST=""
 ;
 S STYLE=$$COLORST(HZ,CD,QN,2,IND)
 ;
 W !,"<table class=""mainitem"" border=""0"" ",!
   W " style="""_STYLE_""" "
 W ">",!
  W "<tr "
  W ">"
  D
  .I $$ISFIRE^W4FIRE(CD)!(QN<0) W "<td>&nbsp;</td>" Q
  .S ^AA("W4BONNEW","IND",IND)=""
  .D TDITREADY^W4BONVW(IND)
  ;
  N CEVA S CEVA=$$CEVA(CD)
  W " <td style=""width:75%;font-weight:bold;"_$$MAINSIZE
   ;;W ";border:solid 2px "_CEVA ; -- 30/04/23
   W """ "
  W ">"
   S NM=$$RPL^%L1FRM(NM,"%20"," ")
   S NM=$$RPL^%L1FRM(NM,"()","")
   W $$H2U^%L1FRM(NM)
  W "</td>",!
  ;
  D TDQNMAIN
 W "</tr>",! 
 ;
 S PRAI4=0
 ; 
 I STYLE'=$$CLRRDY S STYLE="" 
 I $L(HR) D CMNTIT(HR,STYLE)
 ;
 W "</table>",!
 Q
 ;
 ;
CEVA(CD) ;
 N SUG S SUG=$$SUG^W4P(CD) I SUG="" Q ""
 N CEVA
 S CEVA=$G(@$$^W4GL("W4BONCVP")@(CD))
 I CEVA?.P S CEVA=$G(@$$^W4GL("W4BONCVG")@(SUG))
 I CEVA?.P Q ""
 I $E(CEVA)'="#" S CEVA="#"_CEVA
 Q CEVA
 ;
 ;
TDQNMAIN ;
  I $G(CEVA)'?.P!$$EX^W4RCPIMG(CD) D
  .I '$$EX^W4RCPIMG(CD) D  Q
  ..W "<td width=""6%"" "
  .. W ">"
  ..  I $G(CEVA)'?.P W $$CIRCLE(20,CEVA)
  .. W "</td>",!
  .
  .W "<td width=""10%"" onClick=""ShowRcpt('"_CD_"')"" "
  . W ">"
  . W "<table><tr>"
  .  I $G(CEVA)'?.P W "<td>"_$$CIRCLE(20,CEVA)_"</td>"
  .  W "<td><img src=""w4rcpt.png"" style=""width:20px;height:20px"" /></td>"
  . W "</tr></table>",!
  .W "</td>"
  ;
  I $$PCQN1^W4PRM,QN>0,'$G(PRAI4)!(+QN=1) Q
  ;
  W "<td width="""_$$WD1_""" dir=""LTR"" "
  W ">",!
  I $$ISFIRE^W4FIRE(CD) W "</td>" Q
  ;
  I QN=1 W "</td>" Q
 ;
  W "<span style=""font-weight:bold;border:1px grey dotted;border-radius:2px"
     W ";font-size:"_$$MAINSIZE1_"px"
  W """ >"
   W $$NBSP^%L1FRM(1)_QN_$$NBSP^%L1FRM(1)
  W "</span>"
  ;
  W "</td>"
 Q
 ;
 ;
CLRRDY(STAM) ;
 N ST
 S ST="background-color:#e6e6e6;color:#b3b3b3"
 I $G(@$$^W4PRM@("BONSCR","RDTHROUGH"))!$$PAPJ^W4PRM D
 .S ST=ST_";text-decoration:line-through"
 Q ST
 ;
STYLERDY ;
 S STYLE=$$CLRRDY
 S CLRRDY=1
 Q
 ;
COLORST(HZ,CD,QN,UR,IND) ;
 S CLRRDY=0
 N STYLE S STYLE=""
 D
 .I $$DEL(HZ) S STYLE="background-color:black;color:red" Q
 .;
 .I $G(%ARG("GROUP")),$$GR(CD)'=%ARG("GROUP") D  Q
 ..S STYLE="color:"_$$WEAKCLR
 .;
 .I QN<0 S STYLE="background-color:black;color:red" Q
 .;
 .I $G(READY) D  Q
 ..S STYLE="background-color:"_$$COLORREADY
 .;
 .
 .I $$ITREADY(IND) D STYLERDY Q
 .I UR=3,$G(MAININD),$$ITREADY(MAININD) D STYLERDY Q
 .
 .I UR=4,$G(MAININD),$$ITREADY(MAININD),'$G(AI) D STYLERDY Q
 .
 .I UR=5,$L($G(IND4)),$$ITREADY(IND4) D STYLERDY Q
 .
 .I UR=5,$G(MAININD),$$ITREADY(MAININD),'$G(AI) D STYLERDY Q
 .
 .I $$ISFIRE^W4FIRE(CD),QN>0 D  Q
 ..I '$$ITREADY(IND) S STYLE="color:red"
 .
 .I $G(UR)=5 D
 ..;;S ^AA("W4BONNEW","MAINREF",+$G(HZ),+$G(CD))=$G(MAINREF)
 ..;;S ^AA("W4BONNEW","AI",+$G(HZ),+$G(CD))=AI
 ..;;I $G(MAINREF)'="",$$AI(MAINREF) S STYLE="color:black" Q
 ..I $G(AI) S STYLE="color:black" Q
 ..S STYLE="color:black" ; -- WAS GREEN
 ;
 I $$PAPJ^W4PRM,$$GR(CD)=44 S STYLE=STYLE_";border:4px green solid"
 Q STYLE
 ;
 ;
ADDS(REF,IND) ;
 N UR,NMT,QNT,HRT
 S UR=$L(REF,",") Q:UR<3
 N PCQN1 S PCQN1=$$PCQN1($G(HZ))
 I PCQN1 S UR=UR-1 ; --- !!!!!
 N ST S ST=$G(@REF)
 N CDT S CDT=$P(REF,",",3+PCQN1)
 S CDT=$$CLRCD(CDT)
 S MAININD=$G(MAININD)
 ;
 ;S ^AA("W4BONNEW","REF")=REF
 ;S ^AA("W4BONNEW","DREF")=$D(@REF)
 ;S ^AA("W4BONNEW","UR")=UR
 ;S ^AA("W4BONNEW","MAINCD")=$G(MAINCD)
 ;S ^AA("W4BONNEW","MAINNAME")=$$SHEM^W4P($G(MAINCD))
 ;
 I UR=3,$D(@REF)=1 D  Q  ; --- ADDS NORMAL
 .I $G(%ARG("NORDYIT")),$G(MAININD),$$ITREADY(MAININD) Q
 .S NMT=$P(ST,"\") 
 .S NMT=$$IFCDNM(CDT,NMT)
 .S QNT=$P(ST,"\",3)
 .;;S ^AA("W4BONNEW","QNT0")=QNT
 .S QNT=$$QNT2PZ(QNT,NMT)
 .;;S ^AA("W4BONNEW","QNT")=QNT
 .S HRT=$P(ST,"\",4)
 .N COLOR S COLOR="darkblue"
 .I $G(%ARG("GROUP")),$$GR(CDT)'=%ARG("GROUP") S COLOR=$$WEAKCLR
 .D PCADD(CDT,NMT,QNT,HRT,COLOR,UR,IND)
 ; 
 I UR<4 D  Q
 .S IND4="",CDT4=""
 ;
 I UR=4 D
 .S CDT=$P(ST,"\") I CDT'="" D  Q
 ..S CDT=$$CHKZERO(CDT)
 ..I $G(%ARG("NORDYIT")),$G(MAININD),$$ITREADY(MAININD) Q
 ..S QNT=$P(ST,"\",3)
 ..S NMT=$P(ST,"\",2)
 ..S NMT=$$IFCDNM(CDT,NMT)
 ..S QNT=$$QNT2PZ(QNT,NMT)
 ..S HRT=$P(ST,"\",6)
 ..N COLOR S COLOR="#534e93"
 ..I $G(%ARG("GROUP")),$$GR(CDT)'=%ARG("GROUP") S COLOR=$$WEAKCLR
 ..N AI S AI=0 
 ..I $$AI(REF) S AI=1
 ..S IND4=IND,CDT4=CDT
 ..D PCADD(CDT,NMT,QNT,HRT,COLOR,UR,IND)
 .
 .S AI=0
 .S CDT=$P(ST,"\",4) I CDT'="" D  Q
 ..S CDT=$$CHKZERO(CDT)
 ..I $G(%ARG("NORDYIT")),$G(IND4),$$ITREADY(IND4) Q
 ..S QNT=$P(ST,"\",3)
 ..S NMT=$P(ST,"\",5)
 ..S NMT=$$IFCDNM(CDT,NMT)
 ..S HRT=$P(ST,"\",6)
 ..N COLOR S COLOR="darkgreen"
 ..I $G(%ARG("GROUP")),$$GR(CDT)'=%ARG("GROUP") S COLOR=$$WEAKCLR
 ..D PCADD2(CDT,NMT,QNT,HRT,COLOR,UR,IND)
 Q
 ;
 ;
QNT2PZ(QNT,NMT) ;
 I $$CDNM^W4PRM,$G(MAINCD),$$SHEM^W4P(MAINCD)["()",QNT'["|",QNT'["+" D
 .I NMT["l`ny ivg" S QNT=QNT_"|+-" Q
 .I NMT["oini ivg" S QNT=QNT_"|-+ " Q
 .S QNT=QNT_"|++"
 Q QNT
 ;
 ;
AI(REF) ;
 N HZ S HZ=$$^%L1IND(REF,1)
 N NP S NP=$$^%L1IND(REF,2+$$PCQN1(HZ))
 N PAR
 ;
 I $$PCQN1(HZ) D
 .N A S A=$G(@REF)
 .N REFPC
 .S REFPC=$$^W4ORD_"("""_HZ_""",""PC1"","""_NP_""")"
 .N A1 S A1=$G(@REFPC)
 .S NP=$P(A1,"\",15)
 ;
 I 'NP Q 0
 S PAR=$P($G(@$$^W4ORD@(HZ,NP)),"\")
 ; 
 I 'PAR Q 0
 I $$DD^W4EZA(PAR) Q 1
 Q 0
 ;
ITREADY(IND) ;
 Q $$ITREADY^W4BONVW(IND)
 ;
IFORD(K)
 N DT,PRN,TIME,HZ,SHB,REF,UR
 S IND=$G(ORDSI(K))
 D PRS
 I DT=""!(PRN="")!(TIME="")!(HZ="") Q 0
 Q $D(@$$^W4BON(READY)@(DT,PRN,TIME,HZ))
 ;
 ;
RKZALL ;
 N (JB,%ARG,PRN)
 D INIT^W4BONVW ; --> DT,READY 
 D DEVLIST^W4BONVW($$^W4MYDVN) ; --> MPRN()
 S READY=0
 I $G(DT)="" S DT=$$^W4DZ
 ;
 K ORDS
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
 S TIME="" F  S TIME=$O(ORDS(TIME)) Q:TIME=""  D
 .F  S HZ=$O(ORDS(TIME,HZ)) Q:HZ=""  S K=K+1 D
 ..S ORDSI(K)=ORDS(TIME,HZ)
 ;
 N K,IND S K="" F  S K=$O(ORDSI(K)) Q:K=""  D
 .S IND=$G(ORDSI(K))
 .
 .S MAININD=""
 .D PRS
 .S PCQN1=$$PCQN1($G(HZ))
 .;
 .I DT="" S DT=$$^W4DZ
 .I (PRN="")!(TIME="")!(HZ="") Q
 .;
 .S NORDYITMAIN=0
 .;
 .S SHB="" F II=1:1 S SHB=$O(@$$^W4BON(READY)@(DT,PRN,TIME,HZ,SHB)) Q:SHB=""  D
 ..S REF=$G(^(SHB)) Q:$E(REF)'="^"
 ..S UR=$L(REF,",")
 ..I UR>1 S UR=UR-$$PCQN1(HZ) ; --- !!!!!
 ..
 ..N INDSH S INDSH=IND_"~"_SHB
 ..
 ..N CD S CD=$P($G(@REF),"\")
 ..;
 ..I UR=2,$$AI(REF),$D(@REF)=11 Q  ; -- !!!
 .. 
 ..I UR=2 D  Q  ; -- PARIT ROSHI
 ...S NORDYITMAIN=0
 ... I $G(%ARG("NORDYIT")),$$ITREADY(INDSH) S NORDYITMAIN=1 Q
 ...
 ...S MAININD=IND,MAINREF=REF,MAINCD=CD
 ...N ST,NM,QN,HR,CD,STYLE
 ...S ST=$G(@REF)
 ...S CD=$P(ST,"\")
 ...S QN=$P(ST,"\",5)
 ...Q:ST=""
 ...;
 ...D TMPRKZ
 ...I CD D
 ....I $$KVZRKZ,$$ITREADY(IND) Q
 ....D RKZ(CD,QN)
 ..
 ..I UR=3 D  Q
 ...N ST S ST=$G(@REF)
 ...N CDT S CDT=$P(REF,",",3+PCQN1)
 ...S CDT=$$CLRCD(CDT)
 ...;
 ...I UR=3,$D(@REF)=1 D  Q  ; --- ADDS NORMAL
 ....I $G(%ARG("NORDYIT")),$G(MAININD),$$ITREADY(MAININD) Q
 ....S QNT=$P(ST,"\",3)
 ....I CDT D
 .....I $$KVZRKZ,$G(MAININD),$$ITREADY(MAININD) Q
 .....D RKZ(CDT,QNT)
 ..; 
 ..I UR<4 D  Q
 ...S IND4="",CDT4=""
 ..;
 ..S ST=$G(@REF)
 ..I UR=4 D
 ...S CDT=$P(ST,"\") I CDT D  Q
 ....I $G(%ARG("NORDYIT")),$G(MAININD),$$ITREADY(MAININD) Q
 ....S QNT=$P(ST,"\",3)
 ....I CDT D
 .....S IND4=IND,CDT4=CDT
 .....I $$KVZRKZ,$G(MAININD),$$ITREADY(MAININD) Q
 .....D RKZ(CDT,QNT)
 ...
 ...S AI=0
 ...S CDT=$P(ST,"\",4) I CDT D  Q
 ....I $G(%ARG("NORDYIT")),$G(IND4),$$ITREADY(IND4) Q
 ....S QNT=$P(ST,"\",3)
 ....I CDT D
 .....I $G(IND4),$$KVZRKZ,$$ITREADY(IND4) Q
 .....D RKZ(CDT,QNT)
 Q
 ;
 ;
RKZ(CDIN,QN) ;
 I '$G(CDIN) Q
 N CD S CD=CDIN
 I $$KVZRKZ S CD=$G(@$$^W4GL("W4KVZRKZ")@(CDIN))
 S CD=$$CLRCD(CD)
 I 'CD Q
 I '$D(TMPRKZORD) D TMPRKZORD
 I '$D(TMPRKZ) D TMPRKZ
 I $G(PRORD) S @TMPRKZORD@(CD)=$G(@TMPRKZORD@(CD))+QN Q
 I $$BIG Q
 S @TMPRKZ@(CD)=$G(@TMPRKZ@(CD))+QN
 Q
 ;
 ;
KOT(IND) ; -- KOTERET HAZMANA
 D ^W4BONKOT(IND)
 Q
 ;
 ;
TIMEPRN(TIME) ;
 N BGCOLOR S BGCOLOR="grey"
 I TIME?6N.N S TIME=$E(TIME,1,5)_","_$E(TIME,6,10)
 D OPTBL
 W ">",!
  W "<tr class=""timeprn"" >",!
   W "<td align=""center"" class=""timeprn"" >"
   W $$^%W1DICT("PRINTTIME")_" "_$$T^%L1TIME(TIME)
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
PCADD(CDT,NMT,QNT,HRT,COLOR,UR,IND) ;
 N SZ S SZ=$$FSZ-1
 I $G(COLOR)="",$G(QNT)<0 S COLOR="red"
 ;
 S CDT=$$CHKZERO(CDT)
 ;
 I $G(%ARG("NORDYIT")),$G(IND),$$ITREADY(IND) Q
 ;
 D OPTBL
 W "border=""0"" style=""height:"_$S($$1024^W4WDSCR:23,1:27)_"px;"_$$COLORST(HZ,CDT,QNT,UR,IND)_""" "
 W ">",!
  W "<tr "
   D
   .N DT,PRN,IME,HZ
   .D PRS Q:'HZ
  W " >"
  ;
 D 
  .I $G(AI),$G(IND) D TDITREADY^W4BONVW(IND) Q
  . 
  .W "<td width="""_$$WDADDS(UR)_""">"
  .W "</td>"
 ; 
  N COLORST S COLORST=$$COLORST(HZ,CDT,QNT,UR,IND)
  ;
  W " <td class=""tdadds"" style=""width:80%;"_COLORST
   D
   .I $G(AI)&(UR=4) W ";font-weight:bold;"_$$MAINSIZE Q
   .W ";"_$$ADDSIZE
   W """ "
  W ">"
   I '$$QNPIZZA(QNT),'$G(AI) W $S(UR=5:" ++ ",1:" + ")
   I $G(AI) W "&nbsp;&nbsp;"
   S NMT=$$RPL^%L1FRM(NMT,"()","")
   W $$H2U^%L1FRM(NMT)
  W "</td>",!
 ;
  I $$QNPIZZA(QNT) D
  .N SZ S SZ=$$ADDSIZE1
  .I $$QNPIZZA(QNT) W "<td>"_$$BON^W4SHOWPZ(QNT,SZ)_"</td>" Q
  ;
  ;;S ^AA("W4BONNEW-PCADD",CDT,"QNT")=QNT
  I '$$QNPIZZA(QNT),(+QNT'=1) D TDQNT
 W "</tr>",!
 ;
 ;
 S HRT=$$SPA^%L1FRM($$^W4CLRMN(HRT))
 I COLORST'=$$CLRRDY S COLORST=""  
 I HRT'?.P D CMNTIT(HRT,$$TBLFONTSIZE^W4BONCSS_";"_COLORST)
 ;
 W "</table>",!
 Q
 ;
 ;
PCADD2(CDT,NMT,QNT,HRT,COLOR,UR,IND) ;
 D OPTBL
 W ">",!
  W "<tr>"
   W "<td width=""10%"">&nbsp;</td>"
   W "<td>"
    D PCADD(CDT,NMT,QNT,HRT,COLOR,5,IND) ;
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
TDQNT ;
 I $G(QN)<0 Q
 W "<td width="""_$$WD1_""" dir=""LTR"" >"
 D
  .W "&nbsp;" 
  .W "<span class=""tdqnt"" >"
  . W $$NBSP^%L1FRM(1)_QNT_$$NBSP^%L1FRM(1)
  .W "</span>"
 W "</td>"
 Q
 ;
 ;
CMNTIT(HR,STYLE) ;
 S HR=$$^W4CLRCMN(HR)
 I $$^W4CLRMN(HR)="" Q
 ;
 D KAVCMNT
 ; 
 W "<tr >"
  W "<td colspan=""3"">"
   D OPTBL
   W ">",!
   W "<tr>" 
    W "<td width=""22%"">"
     W "<span class=""cmtit"">"_$$^%W1DICT("COMMENT")_"</span>"
    W "</td>"
    W "<td class=""tdcmtit""  "
     I $L($G(STYLE)) W "style="""_STYLE_""" "
    W ">"
     W $$H2U^%L1FRM(HR)
    W "</td>"
   W "</tr>",!
  W "</table></td></tr>",!
  ;
  D KAVCMNT
 ;
 Q
 ;
 ;
KAVCMNT ;
 W "<tr><td colspan=""3""><hr style=""border:1px dotted lightgrey""></td></tr>",!
 Q
 ;
BIG(STAM) ;
 Q $G(%ARG("BIG"))
 ;
ORD(IND) ; 
 I $G(IND),'$P(IND,"~",3) Q 1
 Q 0
 ;
 ;
SHOWBIG(IND) ;
  N READY S READY=+$G(%ARG("READY"))
  N HGKOT S HGKOT=40
  ;
  W !,"<table border=""0"" style=""position:absolute;top:0;left:0;width:100%;background-color:rgba(255,255,255,1)"">",!
   W "<tr height="""_HGKOT_"px"">"
    W "<td >"
     D KOT(IND)
    W "</td>"
   W "</tr>",!
   ;
   W "<tr>",!
    W "<td>",!
      W "<div class=""ordbody"" dir="""_$$^%W1DIR_""" name=""divwnd"" "
       N HG S HG=($$HGW-HGKOT)_"px"
       D 
       .W "style=""" 
       .N BGCOLOR S BGCOLOR="white" 
       .I READY S BGCOLOR=$$COLORREADY
       W """"
      W ">",!
       ; 
       D SHOWORD1(IND)
      W "</div>",! 
    W "</td>",!
   W "</tr>",!
   ;
  W "</table>",!
 Q
 ;
 ;
OPTBL ;
 W !,"<table dir="""_$$^%W1DIR_""" class=""tbl"" "
 W "cellspacing=""0"" cellpadding=""0"" " ;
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
 D PCHDMSL
 ;
 I $$WOLT(HZM) D
 .N TXT S TXT=$$HZLAKNOM^W4HZMST(HZM)_" : WOLT"
 .D PCBR(TXT,1,"","text-align:center")
 ;
 I $$HAAT(HZM) D
 .N TXT S TXT=$$HZLAKNOM^W4HZMST(HZM)_" : HAAT"
 .D PCBR(TXT,1,"","text-align:center")
 ;
 D PCHRAED
 I '$G(@$$^W4PRM@("BONADDR")) Q
 ;
 I $$TAKEAWAY^W4HZMST(HZM) Q
 ;
 ;;D KAV
 N IR S IR=$$IR^W4HZMST(HZM)
 I IR'?.P D PCBR($$IR^W4HZMST(HZM),1)
 D KTV
 D KAV
 ;
KOTMSLCMNT ;
 N CMNT S CMNT=$$CMNT^W4HZMST(HZM)
 I $L(CMNT) D TRSP D PCCMNT(CMNT)
 D TRSP
 Q
 ;
PCHRAED ;
 N CMNT S CMNT=$$HRAED^W4HZMST(HZM)
 S CMNT=$$SPA^%L1FRM(CMNT)
 I $TR(CMNT," ","")?.P1"WOLT:"1N.N Q
 I CMNT'?.P D TRSP D PCCMNT(CMNT,1) D TRSP
 Q
 ;
 ;
TRSP W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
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
 I $L(HRAED) D PCCMNT(HRAED,1)
 Q
 ;
 ;
PCCMNT(CMNT,BOLD) ;
 W "<tr><td "
   W " >"
    I $G(BOLD) W "<b>"
    W $$H2U^%L1FRM(CMNT)
    I $G(BOLD) W "</b>"
 W "</td></tr>",!
 Q
 ;
 ;
PCBC(TX,PR,COLOR)
 W "<tr "
  I $$BIG W "style=""height:30px"" "
 W ">"
 W "<td style=""font-weight:bold;text-align:center"
   I PR W ";font-size:"_($$FSZ+2)
   I $G(COLOR)'="" W ";color:"_COLOR
   W """ >"
    W $$H2U^%L1FRM(TX)
 W "</td></tr>",!
 Q
 ;
PCBR(TX,PR,COLOR,DOP)
 W "<tr><td style=""font-weight:bold"
   I PR W ";font-size:"_$$^W3FSZ($$FSZ+2)
   I $G(COLOR)'="" W ";color:"_COLOR
   I $L($G(DOP)) W ";"_DOP 
   W """ >"
    W $$H2U^%L1FRM(TX)
 W "</td></tr>",!
 Q
 ;
KAV ;
 W "<tr><td><hr style=""border:1px dotted lightgrey""></td></tr>",!
 Q
 ;
WOLT(HZM) ;
 Q $$WOLT^W4HZPCHD(HZM)
 ;
HAAT(HZM) ;
 Q $$HAAT^W4HZMST(HZM)
 ;
PAIDIT(HZM) ;
 Q $$PAIDIT^W4HZPCHD(HZM)
 ;
PCHDMSL ;
 Q
 ;
WNDCOLS(STAM)
 N WNDCOLS
 S WNDCOLS=$$WNDCOLS^W4PRM
 I 'WNDCOLS S WNDCOLS=4
 I $$1024^W4WDSCR,WNDCOLS>5 S WNDCOLS=5
 Q WNDCOLS
 ;
WNDROWS(STAM) ;
 Q 1
 ;
HGW(STAM) ;
 Q 560
 ;
HGWBIG(STAM) ;
 N HG S HG=$S($$1024^W4WDSCR:540,1:665)
 Q HG
 ;
FSZ(STAM) ;
 S FSZ=12
 ;;I $$WNDCOLS>4 S FSZ=11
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
 D OPTBL
 W " id=""TblCnc"" "
 ;; W "width=""100%"" style=""font-size:"_$$^W3FSZ(12)_""" "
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
  W "<td colspan=""3"" class=""timeprn"" style=""font-weight:bold"" >" 
   W $$^%W1DICT("ITCONC")
  W "</td>"
 W "</tr>",!
 W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
TRRKZORD(N) ;
 W "<tr style=""color:brown"" >"
  ;;W "<td>"_N_"</td>",!
  N QN S QN=$G(@TMPRKZORD@(N)) 
  W "<td colspan=""2"" style=""font-weight:bold"" >"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</td>"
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
 ;
TOPARROW()
 N TOP
 S TOP=800
 I $$1024^W4WDSCR S TOP=670
 Q TOP
 ;
ARROWBACK ; 
 N LEFT,TOP
 S LEFT=1530
 I $$1024^W4WDSCR S LEFT=950
 W "<img src=""w4bonarrright.png"" "
  W "style=""position:absolute;top:"_$$TOPARROW_";left:"_LEFT_";z-index:100"" "
  W $$^W4TOUCH_"='MoveOrds(-1)'"
 W ">"
 W "<span style=""position:absolute;top:"_($$TOPARROW+20)_";left:"_(LEFT-30)_"px;zIndex:100;font-size:"_$$^W4KF(30)_""" >",!
  W K
 W "</span>",! 
 Q 
 ;
ARROWFRWD ; 
 W "<img src=""w4bonarrleft.png"" "
  W "style=""position:absolute;top:"_$$TOPARROW_";left:0;zIndex:100"" "
  W $$^W4TOUCH_"='MoveOrds(1)'"
 W ">"
 W "<span style=""position:absolute;top:"_($$TOPARROW+20)_";left:80px;zIndex:100;font-size:"_$$^W4KF(30)_""" >",!
  W (QNORDS-K-WNDCOLS)
 W "</span>",! 
 Q 
 ;
MVORDS(PRM) ; 
 N SH S SH=$$GETP^%W1PRM("STARTORD")
 S SH=SH+(PRM*$$WNDCOLS) I SH<0 S SH=0
 D PUT^%W1PRM("STARTORD",SH)
 Q 1
 ;
WDADDS(UR) ; 
 I $$1024^W4WDSCR Q "14%" 
 Q "9%" 
 ;
DEL(HZ) Q $$DEL^W4DEL(HZ) 
 ;
QNPIZZA(QNT) ; 
 I QNT["|"!(QNT["+")!(QNT[":") Q 1
 Q 0 
 ;
COLORREADY() 
 Q "#FFFF8C" 
 ;
PCQN1(HZ) ; 
 I $G(HZ) Q $S($D(@$$^W4ORD@(HZ,"PC1")):1,1:0)
 Q $$PCQN1^W4PRM 
 ;
KVZRKZ() ; 
 I $$KVZRKZ^W4PRM!$$PAPJ^W4PRM Q 1
 Q 0 
 ;
SOFORD(HZ) ;
 W "<tr>"
  W "<td colspan=""4"" style=""text-align:center;background-color:"_$$BGCLRSOFORD(HZ)_""">" 
   ;;W $$^%W1DICT("ENDORDER")
  W "</td>"
 W "</tr>",! 
 Q 
 ;
 ;
BGCLRSOFORD(HZ) ; 
 N BGC
 D
 .I $$TAW^W4BONKOT(HZ) S BGC="orange" Q
 .I $$MSD^W4BONKOT(HZ) S BGC="green" Q
 .S BGC="#019bf5"
 ;
 Q BGC 
 ;
 ; 
CDNM() ; 
 Q $G(@$$^W4PRM@("MDBCDNM")) 
 ;
IFCDNM(CD,NM,DAKA) ; 
 Q $$IFCDNM^W4MDBPC(CD,NM,$G(DAKA)) 
 ;
MAINSIZE() ; 
 N SZ S SZ=$G(@$$^W4PRM@("BONSCR","MAINSIZE"))
 I SZ<18 S SZ=18  
 Q "font-size:"_SZ_"px"
 ; 
MAINSIZE1()
 N SZ
 S SZ=$G(@$$^W4PRM@("BONSCR","MAINSIZE"))
 I SZ<$$MINSIZE S SZ=$$MINSIZE
 Q SZ
 ;
ADDSIZE() ; 
 N SZ S SZ=$$ADDSIZE1
 Q "font-size:"_SZ_"px"
 ; 
ADDSIZE1() ;
 N SZ S SZ=$G(@$$^W4PRM@("BONSCR","ADDSIZE"))  
 I SZ<$$MINSIZE S SZ=$$MINSIZE
 Q SZ 
 ; 
MINSIZE() 
 Q 21 
 ;
CIRCLE(DIAM,CEVA,CEVABRD) ;
 N ST
 S ST="<div style=""width:"_DIAM_"px;height:"_DIAM_"px;border-radius:50%;"
 I $L($G(CEVABRD)) S ST=ST_"border:2px solid "_CEVABRD
 I $L($G(CEVA)) S ST=ST_";background-color:"_CEVA
 S ST=ST_"""></div>"
 Q ST 
 ;
CHKZERO(CD) ;
 I $E(CD,1,2)="0-" D
 .N CDN S CDN=$P(CD,"-",2)
 .I CDN'="",$$SHEM^W4P(CDN)'="" S CD=CDN
 Q CD
 ;
 ;
NETPLACE ; 
 I $D(@$$^W4GL("W4MSDSTA")@(+$H)) D
 .N A,OK S OK=0
 .N LAST S LAST="" F  S LAST=$O(@$$^W4GL("W4MSDSTA")@(+$H,LAST),-1) Q:LAST=""  D  Q:OK
 ..S A=$G(@$$^W4GL("W4MSDSTA")@(+$H,LAST)) I $P(A,"~",3) S OK=1
 .Q:'OK  Q:LAST=""
 .S A=$G(@$$^W4GL("W4MSDSTA")@(+$H,LAST))
 .N PRM S PRM=""
 .N MYPLACE S MYPLACE=$P(A,"~",2)
 .N TIM S TIM=$$MINSEC($P(A,"~",3))
 .N TIMNET S TIMNET=$$MINSEC($P(A,"~",7))
 .S NETPLACE=$P(A,"~",6)
 .S PRM=$P(TIM,":")_"<>"_$P(TIM,":",2)_"<>"_MYPLACE_"<>"_NETPLACE_"<>"_$P(TIMNET,":")_"<>"_$P(TIMNET,":",2)
 .
 .W "<table width=""100%"" id=""TblSta"" align=""center"">",!
 . W "<tr>"
 .  ;;W "<td style=""text-align:center;background-color:rgba(255,255,255,0.8);color:red;font-size:"_$$^W3FSZ(22)_""">"
 .  W "<td style=""text-align:center;color:red;font-size:"_$$^W3FSZ(22)_""">"
 .    W $$^%W1DICT("YOURNETPLACE",PRM)
 .  W "</td>"
 . W "</tr>"
 .W "</table>",!
 ;
 I $D(@$$^W4GL("W4MSLSTA")@(+$H)) D
 .N A,OK S OK=0
 .N LAST S LAST="" F  S LAST=$O(@$$^W4GL("W4MSLSTA")@(+$H,LAST),-1) Q:LAST=""  D  Q:OK
 ..S A=$G(@$$^W4GL("W4MSLSTA")@(+$H,LAST)) I $P(A,"~",3) S OK=1
 .;;Q:'OK  Q:LAST=""
 .I LAST="" S LAST=$O(@$$^W4GL("W4MSLSTA")@(+$H,LAST),-1)
 .S A=$G(@$$^W4GL("W4MSLSTA")@(+$H,LAST))
 .N PRM S PRM=""
 .N MYPLACE S MYPLACE=$P(A,"~",2)
 .N KF S KF=$P(A,"~",3)
 .N KFNET S KFNET=$P(A,"~",7)
 .S NETPLACE=$P(A,"~",4)
 .S NETMSD=$P(A,"~",5)
 .S NETMSD1=$P(A,"~",6)
 .S PRM=$$AH(KF)_"<>"_MYPLACE_"<>"_NETPLACE_"<>"_NETMSD1_"<>"_$$AH(KFNET)
 .
 .W "<table width=""100%"" id=""TblStaM"" align=""center"">",!
 . W "<tr>"
 .  ;;W "<td style=""text-align:center;background-color:rgba(255,255,255,0.8);color:green;font-size:"_$$^W3FSZ(20)_""">"
 .  W "<td style=""text-align:center;color:green;font-size:"_$$^W3FSZ(20)_""">"
 .    W $$^%W1DICT("DLVNETPLACE",PRM)
 .  W "</td>"
 . W "</tr>"
 .W "</table>",!
 Q
 ;
MINSEC(TIM) ; 
 S TIM=$J(TIM,2,2)
 N TIM1,TIM2
 S TIM1=$P(TIM,".")
 S TIM2=$P(TIM,".",2)
 I $L(TIM2)=1 S TIM2=TIM2_"0"
 S TIM2=TIM2*6\10
 Q TIM1_":"_TIM2
 ;
AH(KF) ; 
 Q KF*100_"%" 
 ;
COLHZ(HZM) ; 
 N NMB S NMB=$$NMB^W4HZMST(HZM) I $L(NMB)<4 Q ""
 N COLHZ S COLHZ=""
 I $$NMB^W4KIOSKO(HZM) S NMB=$G(@$$^W4ORD@(HZM,"TELB")) Q:NMB=""
 ;
 I $G(@$$^W4GL("LKH")@(NMB,"COLHZ")) D
 .S COLHZ=$G(@$$^W4GL("LKH")@(NMB,"COLHZ"))
 .I $D(@$$^W4GL("W4BONVW")@(HZM)) Q
 .S COLHZ=$G(@$$^W4GL("LKH")@(NMB,"COLHZ"))+1
 ;
 I '$G(@$$^W4GL("LKH")@(NMB,"COLHZ")) D
 .D
 ..N GL S GL=$$^W4GL("P1HL")
 ..N N,I S N="",I=0 F  S N=$O(@GL@(NMB,N)) Q:N=""  I '$$DEL^W4DEL(N) S I=I+1
 ..
 ..N N0 S N0=$$NMBKSK^W4KIOSKO
 ..S N="" F  S N=$O(@GL@(N0,N)) Q:N=""  I $G(@$$^W4ORD@(N,"TELB"))=NMB,'$$DEL^W4DEL(N) S I=I+1 ;;S ^AA("W4BONNEW-COLHZ",N)=NMB
 ..S COLHZ=I
 ;
 S @$$^W4GL("W4BONVW")@(HZM)=$H
 S @$$^W4GL("LKH")@(NMB,"COLHZ")=COLHZ
 Q COLHZ
 ;
 ;
NMB(HZM) ;  
 N NMB S NMB=$$NMB^W4HZMST(HZM) 
 I $$^W4KIOSKO(HZM) Q $G(@$$^W4ORD@(HZM,"TELB"))
 Q NMB
 ;
 ;
DAKA(REF) ; 
 N DAKA S DAKA=0
 I $G(REF)'="" D
 .S REF=$$GL^%L1IND(REF,$L(REF,","))
 .N REF1,REF2,REFI S REF1=REF,REFI=$P(REF,")")
 .F  S REF1=$Q(@REF1),REF2=$$GL^%L1IND(REF1,$L(REF1,",")) Q:REF2'[REFI  D  Q:DAKA
 ..N A I REF1[",175)"!(REF1[",""175"")") S DAKA=1
 Q DAKA
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


