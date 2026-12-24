W4PAYVW ; [ 19.10.26 14:48 ] [ 08.09.26 18:10 ] [ 13.08.26 14:57 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D KILL^W4ABC
 S HZM=$$GET^%W1PRM("HZM")
 ;
 S NMB=$$NMB^W4HZMST(+HZM)
 I NMB="" S NMB=0
 S DV=$G(@$$^W4GL("FLAG")@(NMB))
 ;
 I NMB,DV,+DV'=+$$^W4MYDVN D  Q
 .W "<script>",!
 . W "BusyExit('"_DV_"')",!
 .W "</script>",! 
 ;
 S @$$^W4GL("FLAG")@(NMB)=$$^W4MYDVN
 ;
 I $G(%ARG("PYTOT")) D PUT^%W1PRM("PYTOT",%ARG("PYTOT"))
 ;
 ;;I $$OLDTOKEN(HZM),$G(%ARG("VT"))'=4,'$$TKNOMUST^W4PRM Q  ; -- 17.11.24 -> COMMENT
 ;
 I $$^W4HSPART(HZM),'$$PYTOT,'$G(%ARG("ORDVW")) D ^W4PARTPY(HZM) Q
 ;
 ;----------------   SHOW PAYMENTS DETAILS (PREV OR CUURENT )
 ;
 I $G(%ARG("VW"))="ORD" W "<div align=""center"">" D ^W4BCK W "</div>" 
 ;
 I $G(%ARG("VT"))=1 D VW(1,"MZ","60%") Q
 ;
 I $G(%ARG("VT"))=2 D VW(2,"CH","80%") Q
 ;
 I $G(%ARG("VT"))=3 D VW(3,"V","60%") Q
 ;
 I $G(%ARG("VT"))=4 D VW(4,"ASR","98%") Q
 ;
 I $G(%ARG("VT"))=6&($G(%ARG("VZ"))="CMNT") Q
 ;
 I $G(%ARG("VT"))=6 D VW(6,"HNH1","70%") Q
 ;
 I $G(%ARG("VT"))=7 D  D VW(7,"ASR","80%") Q
 .I $G(%ARG("VZ"))="CIBCARD",$G(%ARG("FAST")),$$CIBCMP^W4PRM D
 ..S %ARG("VZ")="CMPCARD"
 ;
 I $G(%ARG("VT"))=8 D VW(8,"ASR","80%") Q
 ;
 I $G(%ARG("VT"))=14 D ^WBSHOWNK(HZM) Q
 ;
 I $G(%ARG("VT"))=15 D VW(15,"ASR","80%") Q
 ;
 ;-------------------------------------------------------------
 ;
 W "<br>",!
 ;
 D PERUT
 Q
 ;
 ;
PYTOT(STAM) ;
 I $G(%ARG("PYTOT")) Q 1
 I $$GETP^%W1PRM("PYTOT") Q 1
 Q 0
 ;
TDNM ;
 W "<td style=""color:"_$$^W4GETCLR("PAYFG","black")_";font-size:"_$$^W3FSZ(18)_""">"
 Q
TDRKV(VT) ;
 W "<td style=""color:"_$$COLORKV(VT)_";font-size:"_$$^W3FSZ(18)_""" dir=""LTR"">"
 Q
 ;
KF(NUM) Q $$^W4KF(NUM)
 ;
COLORKV(VT) ;
 I VT="MZ",$$MZM^W4HZMST(HZM)'>0,$D(@$$^W4ORD@(HZM,"CB",VT))>9 Q "red"
 I VT="CH",$$CHK^W4HZMST(HZM)'>0,$D(@$$^W4ORD@(HZM,"CB",VT))>9 Q "red"
 I VT="V",$$CA^W4HZMST(HZM)'>0,$D(@$$^W4ORD@(HZM,"CB",VT))>9 Q "red"
 I VT="ASR",$$ASR^W4HZMST(HZM)'>0,$D(@$$^W4ORD@(HZM,"CB",VT))>9 Q "red"
 Q "green"
 ;
PRESSTODEL ;
 I $$CLOSE^W4HZMST(HZM),$$^W4DEL(HZM) D SPACE Q
 I $$NOPRESSTODEL(HZM) Q
 W "<tr><td colspan=""4"" style=""color:red;"_$$FONTFM^W3CSS_";font-weight:bold"">"
  W $$^%W1DICT("TODELETEPRESSDETAILS")
 W "</td></tr>",!
 Q
 ;
SPACE W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
RZD ;;D TDNM W " : </td>"
 D TDNM W "&nbsp;</td>"
 Q
 ;
 ;
VW(VT,IND,WD) ;
 W "<div align=""center"" >",!
  ;
  N VZ S VZ=$G(%ARG("VZ"),"SUM")
  ;---------- SHOW PREVIOUS PAYMENT'S DETAILS --
  I VZ="SHOW" D SHOW(VT,VZ) D KILL^W4PAY G END ;
  ;
  I VZ="SHOWONLY" D SHOW(VT,"SHOW","ONLY") G END
  ;
  ;----------- CURRENT PAYMENT -----------------
  I '$D(HZM) S HZM=$$GET^%W1PRM("HZM")
  ;
  I $D(@$$^W4ORD@(HZM,"CB",IND))>9 D
  .W "<input type=""button"" style=""height:"_$$KF(50)_"px;width:"_$$KF(160)_"px"""
  .W " value="""_$$^%W1DICT("PREVPAYMDETAILS")_""" "
  .W "onClick=""PaymDetails('"_VT_"')"" />"
  .W "<br><br>",!
  ;
  ;;
  I $G(%ARG("VT"))=3,$G(%ARG("VZ"))="SUM" D
  .D KILLVAR^W4PAYKB("PAYM")
  .D KILLVAR^W4PAYKB("CRCARD")
  .D KILLVAR^W4PAYKB("DOP")
  .N SUM S SUM=$$GET^W4TMPPAY(3,"SUM")
  .S SI=1 I SUM<0 S SI=51
  .D PUT^W4TMPPAY(3,"SI",SI)
  .D PUT^W4TMPPAY(3,"SA",1)
  .D PUT^W4TMPPAY(3,"MB",1)
  .S WD="20%"
  ;
  I $G(%ARG("VT"))=4,$G(%ARG("VZ"))="CUST" D
  .D KILLVAR^W4PAYKB("SUM")
  ;
  I $G(%ARG("VT"))>1&($$LASTSTAGE^W4PAYKB()'?.P) D
   .D CURRENTPAYMDETAILS ; -- FIRST GROUP FROM ^TMPSHOW
  ;
  D CURRENTPAYMDET2 ; -- SECOND GROUP FROM ^TMPZ
  ;
  S OKMVC=0
  I $$GETP^%W1PRM("FASTPAY") D  Q:OKMVC
  .D KILL^%W1PRM("FASTPAY")
  .I $$SHOWMVC1(HZM) D SCRIPTMVC(HZM)  
  .I OKMVC D
  ..W "<script>",!
  ..W " tt=setTimeout('ReloadWithoutFast()',4000)",!
  ..W "</script>",!
  ;
  ;;M ^AA("PAYVW-VW","ARG")=%ARG ; ***
  ;
  I $G(%ARG("END"))&(($G(%ARG("VZ"))["CRCARD")!($G(%ARG("VZ"))="DOP")) D
  .W "<script>",!
  .W " PayCA()",!
  .W "</script>",!
  ;
  Q
 ;
  ;
END W "</div>",!
  Q
  ;
SOF ;
 Q
  ;
CRTMPSHOW ;
 N N,VZ,A,VL,NM,CD
 S VZ="SHOWTMP"
 K @$$^W4MAIN("TMPSHOW")
 S N="" F  S N=$O(^[$$^W3MAIN]W4PAY($$COUNTRY^W3PRM,VT,VZ,N)) Q:N=""  D
 .S A=$G(^(N))
 .S CD=$P(A,";") Q:CD=""
 .I '$D(@$$^W4TMPPAY@(VT,CD)) Q
 .N OK S OK=1
 .I $L($G(%ARG("VZ"))) D
 ..N N1 S N1="" F  S N1=$O(@$$^W4PAY@(VT,%ARG("VZ"),N1)) Q:N1=""  D  Q:'OK
 ...I $P($G(^(N1)),";")=CD S OK=0
 .Q:'OK
 .S @$$^W4MAIN("TMPSHOW")@(N)=$P(A,";")_";"_$$GET^W4TMPPAY(VT,CD)_";"_$P(A,";",3)
 Q
 ;
 ;
CURRENTPAYMDETAILS ;  -- FROM ^TMPSHOW
 D CRTMPSHOW ; --> ^TMPSHOW(NP)=NM;VL
 ;;M ^AA("W4PAYVW-CPD","TMPSHOW")=^TMPSHOW ; ***
 Q:'$D(@$$^W4MAIN("TMPSHOW"))
 ;
 N NP,K S NP="" F K=1:1 S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""
 N WD S WD=12*(K+2) S:WD>98 WD=98
 S WD=WD_"%"
 ;
 W "<table dir="""_$$^%W1DIR()_""" width="""_WD_""" border=""1"" cellspacing=""0"">",!
 ;
 W "<tr>",! ; -- KOTERET
 N NP S NP="" F  S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""  D
 .S A=$G(^(NP))
 .S NM=$P(A,";")
 .D TH W $$^%W1DICT(NM)_"</th>",!
 W "</tr>",!
 ;
 W "<tr>",! ; -- TOHEN
 N NP S NP="" F  S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""  D
 .S A=$G(^(NP))
 .S VL=$P(A,";",2)
 .N COLOR S COLOR=$P(A,";",3)
 .N NOHB S NOHB=0
 .W "<td "_$$STYLEBOLD(COLOR)_" "_$S(VL?."-"1N.N.".".N:" dir=""LTR""",1:"")_" >"
 . W $$RKV(VL)
 .W "</td>",!
 W "</tr>",!
 ;
 W "</table>",!
 W "<br />",!
 Q
 ;
 ;
CURRENTPAYMDET2 ;
 I '$G(%ARG("VT"))!'$L($G(%ARG("VZ"))) Q
 ;
 D VWTBL(%ARG("VT"),%ARG("VZ"),"W4PAY","W4TMPPAY") ; SHOW CURR PAYM DETAILS
 ;                                                 ; FROM ^TMPZ
 Q:'$G(%ARG("END"))  Q:$G(%ARG("VZ"))'="SUM"  Q:$G(%ARG("VT"))'=3
 Q:$$GET^W4TMPPAY(3,"SUM")<0
 ;
 W "<br /><br />",!
 ;
 D BTNCA
 Q
 ;
 ;
VWTBL(VT,VZ,GLZ,GLTMP) ; -- GLZ = ^W4PAY
 W "<br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""10"">",!
 ;
 I VT=4,VZ="TL" D
 .W "<caption "_$$STYLEBOLD_" >"
 . W $$^%W1DICT("TOPAYM",$$GET^W4TMPPAY(4,"ASRL")-$$GET^W4TMPPAY(4,"LKHNH"))
 .W "</caption>"
 ;
 W " <tr>"
 ;
 N J S J=0
 N GL D @("GL^"_GLZ) ; -- GL=TMPZ
 ;
 N NP S NP="" F  S NP=$O(@GL@(VT,VZ,NP)) Q:NP=""  D
 .S J=J+1
 .N CD X "S CD=$$NM^"_GLZ_"(VT,VZ,NP)"
 .I CD="" D TH W "&nbsp;" W "</th>",! Q
 .D TH W $$^%W1DICT(CD)_"</th>",!
 ;
 N MAXJ S MAXJ=J
 W "</tr>",!
 ;
 ;
 W "<tr>" S NS=1
 ;;M ^AA("W4PAYVW-VWTBL","GL")=@GL ; ***
 S NP="" F  S NP=$O(@GL@(VT,VZ,NP)) Q:NP=""  D
 .N NM,VL
 .X "S CD=$$NM^"_GLZ_"(VT,VZ,NP)"
 .X "S VL=$$GET^"_GLTMP_"(VT,CD)"
 .W "<td dir=""LTR"" id="""_CD_NS_""" style=""font-size:"_$$^W3FSZ(12)_";text-align:center;font-weight:bold;"_$$FONTFM^W3CSS_""">"
 . I VT=3,VZ="CRCARD",$$^W6 D
 . .N NOMASKLN S NOMASKLN=99
 . .I NP=1 S NOMASKLN=8 
 . .I NP=4 S NOMASKLN=1 
 . .I NP=5 S NOMASKLN=6 
 . .S VL=$$MASK(VL,NOMASKLN)
 . W $$RKV(VL)
 .W "</td>"
 ;
 W "</tr>",!
 ;
 W "</table>",!
 Q
 ;
 ;
MASK(VL,NOMASKLN)
 N LNO S LNO=$L(VL)-NOMASKLN
 I LNO<1!(NOMASKLN<1)!(NOMASKLN>98) Q VL
 Q $E(VL,1,NOMASKLN)_$TR($J("",LNO)," ","*")
 ;
BTNCA ;
 W "<table dir="""_$$^%W1DIR_""">",!
 W " <tr>",!
 W "  <td>",!
 W "   <input type=""button"" class=""btn"" "
   W "value="""_$$^%W1DICT("CRCARD1C")_""" "_$$^W4TOUCH_"=""CrCardInput()"">"
 W "  </td>",!
 ;
 W "  <td>",!
 W "   <input type=""button"" class=""btn"" "
   W "value="""_$$^%W1DICT("CRCARDPC")_""" "_$$^W4TOUCH_"=""SugAshrai()"">"
 W "  </td>",!
 ;
 W "  <td>",!
 W "   <input type=""button"" class=""btn"" style=""color:red"" "
   W "value="""_$$^%W1DICT("BACK")_""" "_$$^W4TOUCH_"=""Back()"">"
 W "  </td>",!
 W " </tr>",!
 W "</table>",!
 ;
 Q
 ;
 ;
SHOW(VT,VZ,PRM) ;---------------- SHOW PAYMENT'S DETAILS
  I $G(%ARG("ORDVW")) D
  .W "<input type=""button"" class=""btn"" style=""background-color:white;color:red;font-size:"_$$^W3FSZ(16)_""" "
  . W "value="""_$$^%W1DICT("CLOSE")_""" "
  . W " onClick=""parent.ifrHide('MUST')"" />"
  .W "<br><br>"
  ;
  I $G(PRM)'="ONLY" D
  .W "<span style="""_$$FONTFM^W3CSS_";color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"" >"
  .D
  .. I $$^W4DEL(HZM) W $$^%W1DICT("DELETEDBYORDER",$$^W4DEL(HZM)) Q
  .. I $$NOPRESSTODEL(HZM) Q
  .. W $$^%W1DICT("TODELETEPAYPRESSONTABLE")
  .W "</span><br>",!
  ;
  I VT=6 D SHOWHNH ; ANAHA
  ;
  I VT=6,'$$SHNH1(HZM) Q
  ;
  N PRCIB S PRCIB=0
  N PRVC S PRVC=0
  N PRCPN S PRCPN=0
  ;
  I VT=7 S VT=4,PRCIB=1
  I VT=8 S VT=4,PRVC=1
  ;
  D CREATE^W4PAY(VT,VZ)
  ;
  N WD,NP,J,NM S J=0
  D GL^W4PAY ; --> GL=TMPZ
  S NP="" F  S NP=$O(@GL@(VT,VZ,NP)) Q:NP=""  S J=J+1
  S WD=12*(J+2) I WD>98 S WD=98
  S WD=WD_"%"
  ;
  ;;M ^AA("W4PAYVW-SHOW","GL")=@GL; ***
  ;;S ^AA("W4PAYVW-SHOW","VZ")=VZ ; ***
  ;
  W "<table id=""tbpaym"" dir="""_$$^%W1DIR()_""" width="""_WD_""" border=""1"" cellspacing=""0"">",!
  W " <tr>",!
   S J=0
   ;
   S NP="" F  S NP=$O(@GL@(VT,VZ,NP)) Q:NP=""  D
   .S J=J+1
   .S NM=$$NM^W4PAY(VT,VZ,NP) I NM="" D TH W "&nbsp;" W "</th>",! Q
   .D TH W $$^%W1DICT(NM)_"</th>",!
   ;
   I '$$NOCUSNAME(VT) D
   .D TH W $$^%W1DICT("TOCUSNAME")_"</th>",!
   .;;W "<th>&nbsp;</th>",!
   ;
   I $$NOCUSNAME(VT) D
   .D TH W $$^%W1DICT("COMMENT")_"</th>",!
   ;
   N MAXJ S MAXJ=J
  W "</tr>",!
  ;
  S NS=0
  D GLORD^W4HZMST
  ;
  N NODEL
  S N="" F  S N=$O(@GLORD@("CB",IND,N)) Q:N=""  S A=$G(^(N)) D
  .S NS=NS+1 K MVL
  . 
  .I $$BSL(IND,N) D
  ..N HRA S HRA=$P(A,"*",5)
  ..N A1 S A1=A
  ..N LK S LK=$P(A,"*")
  ..S $P(A1,"*")=$P(HRA,";",2)
  ..S $P(A1,"*",13)=$P(A,"*",12)
  ..S $P(A1,"*",12)=$P(HRA,";",3)
  ..S $P(A1,"*",6)=LK
  ..S A=A1
  .
  .S BC="" N NOMASR S NOMASR=N S NODEL=0
  .
  .N NP S NP="" F  S NP=$O(@GL@(VT,VZ,NP)) Q:NP=""  D
  ..I VT=6,$$GET(VT,VZ,NP,A)["VALUECARD" S NODEL=1 ; -- ATAVA VC ?
  ..I $$DL^W4PAY(VT,VZ,NP)[","&($$GET(VT,VZ,NP,A)<0) D SIGNDEL Q
  ..I $D(@GLORD@("CB",IND,N,"DEL")) D SIGNDEL Q
  ..I $$^W4DEL(HZM) D SIGNDEL Q
  .
  .I $$GET^W4GTVCH(HZM,N,IND,"LKHN")=$$COUPPH^W4PRM S PRCPN=1
  .I PRCIB,$$GET^W4GTVCH(HZM,N,IND,"LKHN")'=$$^W4CIBLKH Q
  .I $G(PRVC),'$$D^WV(HZM,N) Q
  .
  .W "<tr style=""height:"_$$KF(50)_"px"_BC
  .I $G(PRM)'="ONLY",'NODEL D
  ..I $$HZM^W4MSL(HZM),$$CLOSE^W4HZMST(HZM) Q
  ..I $$NODELVT(HZM,VT) Q
  ..I $$NOPRESSTODEL(HZM) Q
  ..W ";cursor:pointer"
  .W """ id=""trpaym"_N_""""
  .W " >"
  .
  .N NP S NP="" F  S NP=$O(@GL@(VT,VZ,NP)) Q:NP=""  D
  ..N DIR S DIR=$$^%W1DIR
  ..I $$DL^W4PAY(VT,VZ,NP)["," S DIR="LTR"
  ..N NOHB S NOHB=0
  ..
  ..N NM S NM=$$NM^W4PAY(VT,VZ,NP) I NM="HZMLK"!(NM="LKHN1") S NOHB=1
  ..
  ..W "<td dir="""_DIR_""" id="""_NM_NS_""" "
  .. D DELPYM
  .. W " style="""_$$FONTFM^W3CSS_";text-align:center"">"
  .. N RKV S RKV=$$GET(VT,VZ,NP,A)
  .. 
  .. I $$BSL(IND,N),NM="LKHN1" S RKV=$P(A,"*",12),NOHB=0 ; -- NOHB = NO HEBREW
  ..
  .. I NM="HZMLK" D
  ... I RKV?1N.N.E!(RKV?.E1"W"1N.E) S NOHB=1 Q
  ... Q  ; -- 17/09/23
  ... I $$HZM^W4MSD(HZM) S RKV=$$INVH^%L1FRM(RKV)
  ... S RKV=$$H2U^%L1FRM(RKV)
  ..
  .. I NM["DISCAST",$G(@$$^W4PRM@("SHOWCRTZ")) D
  ... N STRIN S STRIN=$G(@$$^W4ORD@(HZM,"CB","V",N,"STRIN"))
  ... N ASHTZ S ASHTZ=+$P(STRIN,"Y",2) Q:'ASHTZ
  ... S ASHTZ=$TR($J(ASHTZ,9)," ",0)
  ... S RKV=RKV_" <BR> <span style=""color:grey"">ID "_ASHTZ_"</span>",NOHB=1
  ..
  .. I NM["CARDNUMBER",$L(RKV)>3 D
  ... S RKV=$S(RKV?4N.N:$$SHOWCARD^%L1FRM(RKV),1:$$H2U^%L1FRM(RKV)),NOHB=1
  ... I NM="CREDITCARDNUMBER" D
  .... ;;S RKV=RKV_" <BR><span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(10)_";color:grey""> "_$$H2U^%L1FRM($$INVH^%L1FRM($$GET^W4GTVCH(HZM,N,IND,"SHEMCA")))_"</span>"
  .... S RKV=RKV_" <BR><span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(10)_";color:grey""> "_$$SHEMCA(HZM,N)_"</span>"
  ..
  .. I NM="AUTHNO",IND="V",$L(RKV)>3 D
  ... N TIM S TIM=$P($G(@$$^W4ORD@(HZM,"CB","V",N)),"*",29)
  ... S TIM=$ZD(TIM,"DD.MM.YY 24:60")
  ... S RKV=RKV_" <BR><span style=""color:grey;font-size:"_$$^W3FSZ(10)_"""> "_TIM_"</span>",NOHB=1
  ..
  .. I NM="ASR",IND="ASR" D
  ... N TIM S TIM=$P($G(@$$^W4ORD@(HZM,"CB","ASR",N)),"*",29)
  ... S TIM=$ZD(TIM,"DD.MM.YY 24:60")
  ... S RKV=RKV_" <BR><span style=""color:grey;font-size:"_$$^W3FSZ(10)_"""> "_TIM_"</span>",NOHB=1
  ..
  .. I NM="TIME",IND="CH" S NOHB=1
  .. I NM="TZ",IND="CH",RKV="KC" S NOHB=1,RKV=$$^%W1DICT("KASHCASH")
  ..
  .. W $$RKV(RKV,NOHB)
  ..
  .. I PRCPN,NM="LKHN1" D
  ... W "<br><span style=""font-size:"_$$^W3FSZ(10)_";color:darkblue"" >",!
  ...   W $$CPCARD^W4HZMST(+$$GETP^%W1PRM("HZM"),"NA"_NOMASR)
  ... W "</span>",!
  ..W "</td>"
  .
  .N VL S VL=$$TOCUSNAME^W4HZMST(HZM,IND,N)
  .W "<td>"
  .W "&nbsp;"
  .I '$$NOCUSNAME(VT) D
  .. I VL'?." " W $$H2U^%L1FRM(VL) Q
  .. W "&nbsp;"
  .I $G(@$$^W4ORD@(HZM,"CB",IND,N,"DEL")) D
  .. I VL'?." " W "<br>"
  .. D PAYMBITINF(HZM,IND,N)
  .W "</td>"
  .
  .I '$$NOCUSNAME(VT) D
  ..W "<td align=""center"" >"
  .. D TOCUSNAMEBTN
  ..W "</td>",!
  .
  .W "</tr>",!
  Q
  ;
  ;
PAYMBITINF(HZM,IND,N) ;
 N HZMDEL1,HZMDEL2
 S HZMDEL1=$P(^("DEL"),"\",4)
 S HZMDEL2=$P(^("DEL"),"\",5)
 I HZMDEL1>0 D
 .W "<span style=""color:red;font-size:"_$$^W3FSZ(9)_";cursor:pointer"" "
 . W " "_$$^W4TOUCH_"=""ShowDelPaymOrders('"_$$NMB^W4HZMST(HZM)_"','"_HZMDEL1_"','"_HZMDEL2_"')"" "
 .W ">"
 . W $$^%W1DICT("PAYMENTDELETEDBYORDER",HZMDEL1_"<>"_HZMDEL2)
 .W "</span>",!
 Q
 ;
 ;
SHOWHNH ;
 N TSHL
 S TSHL=$$TSHL^W4HZMST(HZM)
 N HNH S HNH=$$HNH(HZM) ; --> HNHAH
 W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(16)_";"_$$FONTFM^W3CSS_""" >"_$$^%W1DICT("SHNH",$J(HNH,2,2))_"</span>",!
 ;
 I $$HNH2^W4HZMST(HZM) D
 .N HNH2 S HNH2=$$HNH2^W4HZMST(HZM)
 .W "<br><br>"
 .W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS_""" >"_$$^%W1DICT("HNH2",$J(HNH2,2,2))_"</span>",!
 ;
 I HNHAH D
 .W "<br /><br /><table dir="""_$$^%W1DIR_""" width="""_WD_""" border=""1"" cellspacing=""0"" style=""text-align:center"" >",!
 .W "<caption style=""font-size:"_$$^W3FSZ_""">"_$$^%W1DICT("INCLUDEPERCENTDISC")_"</caption>"
 .W "<tr >" ;; class=""sheetgroups"">",!
 . W "<td>"_$$^%W1DICT("BEFOREDISC")_"</td>"
 . W "<td>"_$$^%W1DICT("DISCPERCENT")_"</td>"
 . W "<td>"_$$^%W1DICT("HOWMUCHDISC")_"</td>"
 . I $G(@$$^W4ORD@(HZM,"HNH"))'?.P D
 .. W "<td>"_$$^%W1DICT("WHOSUBMNM")_"</td>"
 .. W "<td>"_$$^%W1DICT("CAUSEDISC")_"</td>"
 .W "</tr>",!
 .
 .W "<tr>",!
 . N TOTHN S TOTHN=$$TOTHN(HZM)
 . W "<td>"_$J(TOTHN,2,2)_"</td>",!
 . W "<td>"_HNHAH_"</td>",!
 . W "<td>"_$J(TOTHN*HNHAH*.01,2,2)_"</td>",!
 .
 .I $G(@$$^W4ORD@(HZM,"HNH"))'?.P D
 ..N A,WHO,SIBA1 S A=$G(^("HNH"))
 ..S WHO=$P(A,"*",2)
 ..S SIBA1=$P(A,"*",4)
 ..W "<td>"_$$H2U^%L1FRM($$^W4NAME(WHO))_"</td>"
 ..W "<td>"_$$H2U^%L1FRM(SIBA1)_"</td>"
 .
 .W "</tr>",!
 .W "</table>",!
 ;
 S SLKHNH=$J($$SLKHNH(HZM),2,2)
 I SLKHNH D
 .W "<br /><span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS_""" >"_$$^%W1DICT("SLKHNH",$J(SLKHNH,2,2))_"</span>",!
 .W "<br /><span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(11)_";"_$$FONTFM^W3CSS_""" >"_$$^%W1DICT("SLKHNHDETAILS")_"</span>",!
 ;
 W "<br /><br />",!
 S SHNH1=$J($$SHNH1(HZM),2,2)
 W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS_""" >"_$$^%W1DICT("SHNH1",SHNH1)_"<span>",!
 Q
 ;
 ;
TOCUSNAMEBTN ;
  I $G(NODEL) W "&nbsp;" Q  ; -- PAYMENT DELETED
  ;
  W "<input type=""button"" class=""btn"" id=""tocusname"_IND_""" "
  W " style=""z-Index:100"" "
  W " value="""_$$^%W1DICT("TOCUSNAME")_""" "
  N PRM S PRM=HZM_";"_IND_";"_N_";"_$$CLWEB^%L1FRM(VL)
  I '$$^W4CLOSE(HZM) W " onClick=""ToCusName('"_PRM_"')"" />"
  I $$^W4CLOSE(HZM) W " onClick=""PswCusName('"_PRM_"')"" />"
  Q
  ;
TH W "<th style=""font-size:"_$$^W3FSZ(12)_""""
   W ">"
 Q
 ;
STYLEBOLD(COLOR) ;
 N ST
 S ST="style=""text-align:center;font-weight:bold;"_$$FONTFM^W3CSS
 I $G(COLOR)'="" S ST=ST_";color:"_COLOR
 S ST=ST_""""
 Q ST
 ;
RKV(VL,NOHB) ;
 I VL="" Q "&nbsp;"
 I VL?1N.N1"="1N.N,$L(VL)>15 S VL=$TR($J("",$L(VL))," ","*") Q VL
 I VL?1"-"1N.N.".".N Q "<span style=""color:red"">"_VL_"</span>"
 I $G(NOHB) Q "<span dir=""LTR"">"_VL_"</span>"
 Q $$H2U^%L1FRM(VL)
 ;
 ;
GET(VT,VZ,NP,FROM) ;
 N IND,VL,DL
 N %FLD S %FLD=$G(FROM)
 ;
 S IND=$$WHERE^W4PAY(VT,VZ,NP)
 S DL=$$DL^W4PAY(VT,VZ,NP)
 S VL=$P(%FLD,"*",+IND)
 I IND["," S VL=$P(VL,$P(IND,",",2),$P(IND,",",3))
 ;
 I IND["+" D
 .N VL1 S VL1=0
 .N J F J=1:1:$L(IND,"+") D
 ..N IND1 S IND1=$P(IND,"+",J)
 ..S VL1=VL1+$P(%FLD,"*",IND1)
 .S VL=VL1
 ;
 I IND["-" D
 .N VL1 S VL1=0
 .N J F J=1:1:$L(IND,"-") D
 ..N IND1 S IND1=$P(IND,"-",J)
 ..S VL1=VL1+($P(%FLD,"*",IND1)*$S(J=1:1,1:-1))
 .S VL=VL1
 ;
 I DL["." S VL=$TR($J(VL,+DL)," ","0")
 I DL["," S VL=$J(VL,$P(DL,",",2),$P(DL,",",2))
 N PREPROG S PREPROG=$$PREPROG^W4PAY(VT,VZ,NP)
 ;
 I PREPROG'?.P X PREPROG
 Q VL
 ;
 ;
MM ;
 S VL=$E(VL,1,2)
 Q
YY ;
 S VL=$E(VL,3,4)
 Q
 ;
SHOWSUM ;
 N SUM S SUM=+$$GET^W4TMPPAY(3,"SUM") Q:'SUM
 W "<caption style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";text-align:center"">"
 W $$^%W1DICT("TOPAYM",$J(SUM,2,2))
 W "</caption>",!
 Q
 ;
SLKHNH(HZM) ;
 N SHNH,LKHNH S SHNH=0
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","ASR",N)) Q:N=""  D
 .S LKHNH=$$GET^W4GTVCH(HZM,N,"ASR","LKHNH")
 .S SHNH=SHNH+LKHNH
 Q SHNH
 ;
SHNH1(HZM) ;
 N SHNH1,HNH1 S SHNH1=0
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","HNH1",N)) Q:N=""  D
 .S HNH1=+$G(^(N))
 .S SHNH1=SHNH1+HNH1
 Q SHNH1
 ;
HNH(HZM) ;
 N TSHL
 S TSHL=$$TSHL^W4HZMST(HZM)
 S HNHAH=$$HNHAH^W4HZMST(HZM)
 N HNH,HNH0,HNH2 S HNH2=$$HNH2^W4HZMST(HZM)
 S HNH=$$HNHALL^W4HZMST(HZM)
 ;
 G EHNH
 ;;
 I $$^W4CLOSE(HZM) G EHNH
 ;
 S HNH0=HNH
 I HNH["%" S HNHAH=+HNH,HNH0=$P(HNH,"=",2)
 ;
 N TOTHN S TOTHN=$$TOTHN(HZM)
 S HNH=$J(TOTHN*HNHAH*.01,2,2)+$$SLKHNH(HZM)+$$SHNH1(HZM)
 I $G(HZM)>0 D IGUL^W4MENUBT(HZM,1)
 ;
 ;;S TSHL=$J($$TOT(HZM)-HNH,2,2)
 ;
 D PUT^W4HZMST(HZM,"HNH",HNH)
 D PUT^W4HZMST(HZM,"HNHAH",HNHAH)
 N TSHL S TSHL=$$TOTORD^W4HZMST(HZM) ; TSHL AHAREI IGUL ,HNH2 -> ^W4ORD
 ;
 ;;D PUT^W4HZMST(HZM,"TSHL",TSHL)
 ;;I $G(HZM)>0 D IGUL^W4MENUBT(HZM,1)
 ;;S HNH=$$HNH^W4HZMST(HZM)
 ;;S TSHL=$$TOTORD^W4HZMST(HZM)
 ;
 I $$D^W3TMPORD(JB)=11 D
 .D PUT^W3HZMST(JB,"HNH",HNH) ; +HNH2 ?
 .D PUT^W3HZMST(JB,"HNH2",HNH2) ; +HNH2 ?
 .D PUT^W3HZMST(JB,"AHUZ",HNHAH)
 .D PUT^W3HZMST(JB,"TSHL",TSHL)
 ;
 S HNH=HNH+HNH2
 ;
EHNH Q $J(HNH,2,2)
 ;
 ;
TOTHN(HZM) ;
 Q $$TOTHN^W4HZMST(HZM)
 ;
TOT(HZM) ;
 Q $$TOT^W4HZMST(HZM)
 ;
NOCUSNAME(VT) ;
 I $G(VT)=4 Q 1
 I $G(VT)=6 Q 1
 I $G(NODEL) Q 1
 Q 0
 ;
PUTCUSNAME(PRM) ;
 N HZM,IND,NOM,VL
 S HZM=$P(PRM,";")
 S IND=$P(PRM,";",2)
 S NOM=$P(PRM,";",3)
 S VL=$$CNWEB^%L1FRM($P(PRM,";",4))
 S VL=$$INVH^%L1FRM(VL)
 D SETTOCUSNAME^W4HZMST(HZM,IND,NOM,VL)
 Q
 ;
SHVA1(STAM) ;
 I $G(@$$^W4PRM@("SHVA1")) Q 1
 I $$GET^W4TMPPAY(3,"SUM")<0 Q 1
 N HZM S HZM=$$GETP^%W1PRM("HZM") Q:'HZM 0
 I $$MSL^W4MSL(HZM)&$G(@$$^W4PRM@("MSLSHVA1")) Q 1
 ;
 I $$TAW^W4DLPK($$GETP^%W1PRM("NMB"))&$G(@$$^W4PRM@("TAWSHVA1")) Q 1
 I HZM>0,$$ITRA^W4HZMST(HZM)'>$G(@$$^W4PRM@("CATSHL")) Q 1
 Q 0
 ;
SHOWMVC ;
 N N,A,WHO,MVC,GETHNH,TXT,HNH,MVC1,QNORD,SETMVC,SETMVC1,QNMVC,HNHMVC
 I $G(HZM)<0 Q
 I $G(HZM)="" Q
 I '$$^W4HZFULL(HZM) Q
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","HNH1",N)) Q:N=""  I N?1N.N D
 .S A=$G(^(N))
 .S WHO=$P(A,"*",3)
 .I $D(@$$^W4ORD@(HZM,"MVCWHO:"_WHO)) Q
 .
 .I WHO["MVC1-" D
 ..W "<span style=""font-size:"_$$^W3FSZ_";color:red;"_$$FONTFM^W3CSS_""" >"
 ..S TXT=$$MVCTXT(WHO)
 ..W $$H2U^%L1FRM(TXT)
 ..W "</span><br><br>",!
 ..S @$$^W4ORD@(HZM,"MVCWHO:"_WHO)=$ZD($H,"DD.MM.YY  24:60")
 ;
 Q
 ;
 ;
MVC1(HZM) ;
 N N,A,WHO,OK S OK=0
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","HNH1",N)) Q:N=""  I N?1N.N D  Q:OK
 .S A=$G(^(N))
 .S WHO=$P(A,"*",3)
 .I WHO["MVC1-" S OK=1
 Q OK
 ;
 ;
PERUT ;----------------------- PERUT TASHLUMIM -----------------------
 W "<div align=""center"" >"
 ;
 D SHOWMVC ;
 ;
 N WD S WD=60
 I $$^W6,$$1024^W4WDSCR S WD=80
 W "<table width="""_WD_"%"" dir="""_$$^%W1DIR_""" border=""0"">",!
 ;
 D PRESSTODEL
 ;
 I '$$^W6 D
 .W "<tr>",!
 . D TDNM W $$^%W1DICT("PAIDCASH") W "</td>" D RZD
 . D TDRKV("MZ") W $J($$SMZ^W4T(HZM),2,2)
 . W "</td>",!
 . D DETAILS(1)
 .W "</tr>",!
 .;
 .D SPACE
 .;
 .W "<tr>",!
 . D TDNM W $$^%W1DICT("PAIDCHECK") W "</td>" D RZD
 . D TDRKV("CH") W $J($$CHK^W4HZMST(HZM),2,2)
 . W "</td>",!
 . D DETAILS(2)
 .W "</tr>",!
 .;
 .D SPACE
 ;
 W "<tr>",!
  D TDNM W $$^%W1DICT("PAIDCRCARD") W "</td>" D RZD
  D TDRKV("V") W $J($$CA^W4HZMST(HZM),2,2)
  W "</td>",!
  D DETAILS(3)
 W "</tr>",!
 ;
 D SPACE
 ;
 D
 .W "<tr>",!
 . D TDNM W $$^%W1DICT("PAIDCREDIT") W "</td>" D RZD
 . D TDRKV("ASR") W $J($$ASR^W4HZMST(HZM),2,2)
 . W "</td>",!
 . D DETAILS(4)
 .W "</tr>",!
 .;
 .D SPACE
 ;
 I '$$^W6 D
 .W "<tr>",!
 . D TDNM W $$^%W1DICT("SHNHA") W "</td>"  D RZD
 . W "<td style=""color:red;font-size:"_$$^W3FSZ(18)_""" dir=""LTR"">"
 .  W $$HNH(HZM)
 . W "</td>",!
 . D DETAILS(6)
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 I $G(%ARG("FIRST")),$$SHOWMVC1(HZM) D SCRIPTMVC(HZM)
 Q
 ;
 ;
DETAILS(VT) ;
 I $G(%ARG("VW"))="ORD" Q
 W "<td>&nbsp;</td>",!
 W "<td align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">"
  W "<table class=""btnfn"""
  W " onClick="""
  I VT="1" W "CashDetails()"
  I VT="2" W "CheckDetails()"
  I VT="3" W "CrCardDetails()"
  I VT="4" W "CreditDetails()"
  I VT="6" W "DiscDetails()"
  W """>",!
   W "<tr>"
    W "<td align=""center"" valign=""center"" "
    W ">"
    W $$^%W1DICT("DETAILS")
   W "</td></tr>",!
  W "</table>",!
 W "</td>",!
 Q
 ;
SIGNDEL ;
 S BC=";background-color:pink" S NODEL=1
 Q
 ;
DELPYM ;-----------------
 I $G(PRM)'="ONLY",'NODEL D
 .I $$HZM^W4MSL(HZM),$$CLOSE^W4HZMST(HZM) Q
 .I $$NOPRESSTODEL(HZM) Q
 .I $$NODELVT(HZM,VT) Q
 .W " onClick=""ConfirmDel('"_VT_"','"_IND_"',"_N_")"""
 Q
 ;
BSL(IND,N) ;
 N GLORD D GLORD^W4HZMST
 N A S A=$G(@GLORD@("CB",IND,N))
 I IND="ASR",$E($P(A,"*",5),1,4)="BSL;" Q 1
 Q 0
 ;
NOTFULLMPPAY(STAM) ;
 N HZM S HZM=$$GETP^%W1PRM("HZM") I '$$^W4ISORD(HZM) Q ""
 N L S L=$O(@$$^W4HZMP(HZM)@(999),-1) I 'L Q ""
 N TS S TS=$$^W4HZMP(HZM,L,"TSHMP")
 N SHUL S SHUL=$$^W4HZMP(HZM,L,"SHUL")
 I SHUL<TS Q SHUL_"<>"_TS
 Q ""
 ;
NOPRESSTODEL(HZM) ;
 I '$$^W4ISORD(HZM) Q 1
 I $$^W4DEL(HZM) Q 1
 I $$PYTOT Q 1
 I '$$^W4CLOSE(HZM) Q 0
 I $$^W4CLOSE(HZM),HZM<0 Q 1
 ;
 N OK S OK=1
 I $$^W4CLOSE(HZM) D
 .N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB",N)) Q:N=""  D
 ..I N="ASR"!(N="V") S OK=0
 Q OK
 ;
NODELVT(HZM,VT) ;
 I '$$^W4ISORD(HZM) Q 1
 I $$^W4DEL(HZM) Q 1
 I $$^W4CLOSE(HZM),VT<2!(VT>4) Q 1
 Q 0
 ;
VCSUPER(STAM)
 I '$$SUPER^W3PRM Q 0
 N HZM S HZM=+$$GETP^%W1PRM("HZM")
 ;;I '$G(%ARG("FIRST")) Q 0
 ;
 I $O(@$$^W4ORD@(HZM,99999),-1)'>$G(@$$^W4ORD@(HZM,"VC","LASTSTR")) Q 0
 I $G(@$$^W4ORD@(HZM,"VC",1,"CARD")) Q 1
 Q 0
 ;
DELPART(STAM) ; 
 N HZM S HZM=$$GETP^%W1PRM("HZM") 
 I 'HZM Q "NOTORDERNUMBER" 
 K @$$^W4ORD@(HZM,"PART") 
 K @$$^W4ORD@(HZM,"TS") 
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 .S $P(^(N),"\",13)=""
 .S N1="" F  S N1=$O(@$$^W4ORD@(HZM,N,N1)) Q:N1=""  I N1 D
 ..S $P(^(N1),"\",13)=""
 ..S N2="" F  S N2=$O(@$$^W4ORD@(HZM,N,N1,N2)) Q:N2=""  I N2 D
 ...S $P(^(N2),"\",13)=""
 Q 1
 ;
MVCTXT(WHO,PRMSG) ; 
 N (JB,WHO,PRMSG)
 S MVC=$P(WHO,"-",2)
 S GETHNH=$P(WHO,"-",3)
 D PRS^%L1FRM(GETHNH,"HNH;MVC1;QNORD;SETMVC;SETMVC1;QNMVC;HNHMVC",";")
 S BR="" I $G(PRMSG) S BR=" <BR> "
 S TXT=" : "_MVC1_" rvan"
 N WORD S WORD="zecigi" 
 I QNORD#1 S WORD="b""w",QNORD=$J(QNORD,3,3)
 S TXT=" rvana "_WORD_" "_QNORD_" zipw "_BR_TXT
 S TXT=SETMVC1_BR_TXT
 S TXT="dgpd g""y "_HNH_" law - "_BR_TXT
 Q TXT
 ;
MSG4MVC(HZM) 
 N (HZM,JB)
 S REK="<PUSTO>"
 I $G(HZM)<0 Q REK
 I $G(HZM)="" Q REK
 I '$$^W4HZFULL(HZM) Q REK
 S TXT=""
 S N="",I=0 F  S N=$O(@$$^W4ORD@(HZM,"CB","HNH1",N)) Q:N=""  I N?1N.N D
 .S A=$G(^(N))
 .S WHO=$P(A,"*",3)
 .
 .I WHO["MVC1-" D
 ..S TXT=$$MVCTXT(WHO,1)_$S($L(TXT):" <HR> "_TXT,1:TXT)
 ;
 I $L(TXT) Q TXT
 Q REK 
 ;
SCRIPTMVC(HZM) ; 
 S OKMVC=0
 N TX S TX=$$MSG4MVC(HZM) S:TX="" TX="<PUSTO>"
 I TX'="<PUSTO>" D
  . S OKMVC=1
  . W "<script>",!
  .  W "MsgI('!"_TX_"',"""",""font-size:32pt;background-color:"_$TR($$FNFG^W4CSS,"#","")_";color:"_$TR($$FNBG^W4CSS,"#","")_";line-height:50px"",550,640,"""",30,1)",!
  . W "</script>",!
 Q
 ;
SHOWMVC1(HZM) ;
 N LAST S LAST=$O(@$$^W4ORD@(HZM,9999),-1)
 I LAST=$G(@$$^W4ORD@(HZM,"LASTMVC1")) Q 0
 Q 1
 ;
ERHBMAS() ; 
 N HZ S HZ=$$GETP^%W1PRM("HZM") I HZ<1 Q 0
 N HB S HB=$$NCAB^W4HZMST(HZ) I HB<1 Q 0
 N HBMAS S HBMAS=$$GETNOM^W4HBMAS(HB,"HMK") I HBMAS Q 0 
 N ER S ER=$$ERROR^W4HBMAS(HB,"HMK") I ER=""!(ER=0)!(ER=200) Q 0
 Q ER 
 ;
OLDTOKEN(HZM)
 N OK S OK=0
 N SUM S SUM=$$TSHL^W4HZMST(HZM)
 I $$OLD^W4HBMSTK(SUM) D
 .W "<script>",!
 . W "MsgA(""UPDATETOKENPLEASE"")",!
 .W "</script>",!
 .S OK=1
 Q OK
 ;
 ; 
SHEMCA(HZM,N) ; 
 I '$G(HZM)!'$G(N) Q ""
 N ST S ST=$G(@$$^W4ORD@(HZM,"CB","V",N)) I ST="" Q "" 
 N V S V=$P($P(ST,"*"),"$V",2) I 'V Q ""
 N KK S KK="CARDCOM"
 I $$PAPJ^W4PRM S KK="GIFT"
 Q $S(V=1:"ISRACARD",V=2:"VIZA",V=3:"DINERS",V=4:"AM.EXP",V=5:"JB",V=6:"MAX(LEUMI)",V=7:KK,V=8:"MAESTRO",V=9:"FINITY",1:" ")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 



