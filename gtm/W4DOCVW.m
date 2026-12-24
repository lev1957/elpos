W4DOCVW ; [ 12.11.24 18:41 ] [ 11.04.23 12:45 ] [ 31.01.19 11:05 ] 
 N (JB,%ARG,%REM)
 S NUMBER=$G(%ARG("NUMBER"))
 D PUT^%W1PRM("DOCVWNUMBER",NUMBER)
 I $G(%ARG("LKH")) D PUT^%W1PRM("LKH",$TR(%ARG("LKH"),"-",""))
 ;
 I $$^W4NOBACK S %ARG("SHOW")=1
 ;
 D TYPDOC(NUMBER) ; --> DOC
 ;
 S NUMBER=+NUMBER
 ;
 S NOM=$$NOM($G(DOC),NUMBER) ; --> IN ^W4DOC
 ;
 S SPK=$$SPK I $$INP,SPK="" D ER("SUPPLIER NOT DEFINED !") Q
 ;
 I DOC="HBW" I 'NOM D ER("INVOICE "_NUMBER_" NOT EXIST !") Q
 I DOC="TZ" I 'NOM D ER("DEBET INVOICE "_NUMBER_" NOT EXIST !") Q
 I DOC="TM" I 'NOM D ER("SHIPPING RECORD "_NUMBER_" NOT EXIST !") Q
 I DOC="TMZ" I 'NOM D ER("BACK SHIPPING RECORD "_NUMBER_" NOT EXIST !") Q
 I DOC="ITZ" I 'NOM D ER("BACK SHIPPING RECORD "_NUMBER_" NOT EXIST !") Q
 I DOC="IHZ"!(DOC="HZ")  I 'NOM D ER("ORDER "_NUMBER_" NOT EXIST !") Q
 I DOC="HZMH" I 'NOM D ER("PRICE OFFER "_NUMBER_" NOT EXIST !") Q
 I 'NOM Q
 ;
 D
 .D GLTMP K @GLTMP
 .M @GLTMP=@$$GL^W4DOC@(NOM)
 ;
 S DAT=$$DAT(NOM)
 S LKH=$$LKH(NOM)
 S PRV=$$PRV(NOM)
 S MTB=$$MTB(NOM)
 S:'MTB MTB=1
 S %ARG("MTB")=MTB
 S SMBMTB=$$^W4SMBMTB
 ;
 D PUT^%W3DEB("W4DOCVW","DAT=DAT&LKH=LKH&PRV=PRV&DOC=DOC")
 ;
 D KOTHSB(NUMBER,LKH,DAT,DOC)
 ;
 D DAF1
 ;
 I $G(%ARG("NEWDOC")) K %ARG("NOM") S NOM=0
 ;
 I $G(DOC)="HZMH",$$ERUA^W3PRM D
 .W $$^%W1DICT("CANCELERUA",24)
 .W "<br><br>",!
 ;
 D DIVBUT(DOC,NUMBER,PRV)
 ;
 S W4DOC=""
 D TBLCOPY^W4HSBYVW
 ;
 D DIVSIGN^W4LHBVW
 ;
 W "</div>",!
 Q
 ;
 ;
KOTHSB(NMB,LKH,DAT,DOC) ;
 D ^W4KOTHSB(NMB,LKH,DAT,DOC)
 ;
 I $G(DOC)="HZ"!($G(DOC)="HZMH") D
 .W "<table dir="""_$$^%W1DIR_""" width=""96%"">",!
 . W "<tr>"
 .  W "<td width=""15%"">&nbsp;</td>"
 .   W "<td "
 .   N NMB1 S NMB1=NMB I DOC="HZMH",NMB'[DOC S NMB1=NMB_"HZMH"
 .   N HB,DOP S HB=$$ORDV^W4BLNORD(LKH,NMB1),DOP=""
 .   I HB D
 .   .W " style=""font-weight:bold;cursor:pointer"" "
 .   .I HB[".n.z" S DOP="T"
 .   .W " onClick=""ShowItemsInvoice('"_+HB_DOP_"','"_LKH_"','ifr','',0,this)"" "
 .  W ">"
 .   W $$H2U^%L1FRM(HB)
 .  W "</td>"
 .  W "<td>&nbsp;</td>"
 . W "</tr>",! 
 .W "</table>",!
 ;
 I $G(DOC)="IHB"!($G(DOC)="ITM")!($G(DOC)="HBW")!($G(DOC)="TM")!($G(DOC)="TMZ") D
 .W "<table dir="""_$$^%W1DIR_""" width=""96%"">",!
 . W "<tr>"
 .  W "<td width=""15%"">"
 .   N ORD,ORDN S ORD=$$ORD(LKH,DOC,NMB),ORDN=+ORD S:'ORDN ORDN=""
 .   N NMORD S NMORD="ORDER"
 .   I ORD["HZMH" S NMORD="PRICEOFFER"
 .   W $$^%W1DICT(NMORD)
 .   W "</td>",!
 .   W "<td style=""font-weight:bold"
 .   I $E(DOC)="I" D
 ..   W ";cursor:pointer"" onClick=""ShowSupplOrd('"_LKH_"','"_ORD_"','IFR')"" "
 ..   W ">"
 ..   W ORDN
 .   E  D
 ..   W ";cursor:pointer"" onClick=""ShowCustOrd('"_LKH_"','"_ORD_"')"" "
 ..   W ">"
 ..    W ORDN
 .  W "</td>"
 .  W "<td>&nbsp;</td>"
 . W "</tr>"
 .W "</table>",!
 ;
 N GL S GL=$$GL^W4DOC
 S NMB=+$G(NMB)
 I $D(@GL@(NMB,"ITM"))>9!($D(@GL@(NMB,"ITZ"))>9) D LISTTM^W4DOC($E(GL,1,$L(GL)-1)_","""_NMB_""")")
 Q
 ;
ORD(ORG,DOC,NMB) ;
 I $E(DOC)="I" Q $G(@$$^W4GL("W4INP")@(ORG,"IHB",+NMB,"ORD"))
 ;
 S ORD=$G(@$$^W4GL("W4DOC")@(+$$NOM(DOC,+NMB),"ORD"))
 Q ORD
 ;
 ;
LTR(STAM) Q $$LTR^W4DOC ; ---- NOM AS PARAMETER HBZ OR NO
 ;
TD W "<td width=""30%"">"
 Q
TDLTR D TDLTR^W4DOC ; ---- NOM AS PARAMETER HBZ OR NO
 Q
TDLTR1 D TDLTR W " class=""tdbd"" >" ; ---- NOM AS PARAMETER HBZ OR NO
 Q
TDLTR2
 S DOC=$G(DOC)
 W "<td dir=""LTR"" align=""right"" style=""color:"_$S(DOC="TZ":"black",1:"red")_""""
 Q
TDN W "<td>&nbsp;</td>",!
 Q
 ;
 ;
DAF1 ;
 N (JB,%ARG,%REM,LKH,DAT,NOM,DOC,SMBMTB)
 ;------ NOM - NOMER V ^W4DOC
  D DAFBODY(NOM)
  ;
  D SPACETR
  ;
  D TOT^W4DOC(NOM)
  ;
  W "<tr>"
  D SPACE
  W "<td colspan=""2"" "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("TOTAL")_$$REVAH_"</td>"
  ;;D TDLTR W " id=""bftot"">&nbsp;<b>"_$J(SHUMLD*100/(100+$$AHMAM(NOM)),2,2)_"</b> "_SMBMTB_" </td>"
  D TDLTR W " id=""bftot"">&nbsp;<b>"_$J(BFMAM,2,2)_"</b> "_SMBMTB_" </td>"
  W "</tr>",!
  ;
  W "<tr>"
   D SPACE
   W " <td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("AFTERTAX")_" </td>"
   D TDLTR W " id=""tot"">&nbsp;<b>"_$J($G(SHUMLD),2,2)_"</b> "_SMBMTB_" </td>"
   W "<td></td>"
  W "</tr>",!
  ;
  I DISCA D
  .W "<tr>"
  . D SPACE
  . W "<td colspan=""2"" "_$$INV^%W1ALIGN_">" W $$^%W1DICT("DISCPERCENT")_"&nbsp;"
  .  W $$DISCPRC(NOM)
  . W "</td>"
  . D TDLTR2 W " id=""disca"">&nbsp;"_$J(DISCA,2,2)_" "_SMBMTB_" </td>"
  .W "</tr>",!
  ;
  I $$DISCNIS(NOM) D
  .W "<tr>"
  .D SPACE
  .W "<td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("DISCNIS")_"&nbsp;</td>",!
  .D TDLTR2 W ">&nbsp;"
  . W $J($$DISCNIS(NOM),2,2)_" "_SMBMTB_" "
  .W "</td>"
  .W "<td></td>"
  .W "</tr>",!
  ;
  I $$DMSH(NOM) D
  .W "<tr>"
  .D SPACE
  .W " <td colspan=""2"" "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("DLVPAY")_"&nbsp;</td>"
  .D TDLTR W ">&nbsp;"
  . W $J($$DMSH(NOM),2,2)_" "_SMBMTB_" "
  .W " </td>"
  .W " <td></td>"
  .W "</tr>",!
  ;
  I $$^W4NOIGUL!'IGUL D
  .D SHOWMAM
  ;
  I DISCA!($$DISCNIS(NOM))!($$DMSH(NOM)) D
  .W "<tr>"
  . D SPACE
  . W " <td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
  . D TDLTR W " id=""total"" "_$S($$^W4NOIGUL!'IGUL:$$BOLET,1:"")_" >"
  .  W "&nbsp;"_$J(SHUM-IGUL,2,2)_" "_SMBMTB_" </td>"
  . W "<td></td>"
  .W "</tr>",!
  ;
  I '$$^W4NOIGUL,IGUL D
  .W "<tr>"
  . D SPACE
  . W "<td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("IGUL")_"&nbsp;</td>"
  . D TDLTR W " id=""igul"">&nbsp;"_$J(IGUL,2,2)_" "_SMBMTB_" </td>"
  . W "<td></td>"
  .W "</tr>",!
  .;
  .D SHOWMAM
  .
  .W "<tr>" D SPACE
  . W "<td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTALROUNDED")_"&nbsp;</td>"
  . D TDLTR W " id=""itot"" "_$$BOLET_" >&nbsp;"_$J($J(SHUM,0,0),2,2)_" "_SMBMTB_" </td>"
  . W "<td></td>"
  .W "</tr>",!
  ;
  ;
ET ;
  W "</table>",!
  ;
  W "<br /><br />"
  W "<div align=""center"">",!
  W " <div width=""96%"" "_$$^%W1ALIGN_" dir="""_$$^%W1DIR_""">",!
  I $L($$CMNT(NOM)) D
   .W $$^%W1DICT("COMMENT")_" : "
   .W "<span style=""font-weight:bold"">"_$$CMNT(NOM)_"</span>"
   .I $$PRV(NOM) W "&nbsp;&nbsp;&nbsp;[ "_$$^%W1DICT("PRIVATEINF")_" ]"
  W " </div>",!
  W "</div>",!
 Q
 ;
BOLET(STAM)
 Q "style=""font-weigt:bold;font-size:"_$$^W3FSZ(16)_""" "
 ;
DAFBODY(NOM) ;
 I '$D(NOM) S NOM=0
 S SMBMTB=$$^W4SMBMTB
 ;
 I $$PRMAM(NOM),'$$INP D
 .W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 .W " <tr>"
 .W "  <td>"
 .W "  "_$$^%W1DICT("PRICEINCLUDEDTAX")_"&nbsp;"
 .W "  </td>"
 .W " </tr>",!
 .W "</table>",!
 ;
 W "<br />",!
 ;
 I $$ERUA^W3PRM D ERUADET
 ;
 I $$INP D
 .W "<table width=""96%"" dir="""_$$^%W1DIR_""">",!
 .W "<tr>"
 . W "<td width=""5%"">" D FND^W4TKDOC1 W "</td>"
 . W "<td width=""90%"" style=""color:red;text-align:center"" >"
 .  W $$^%W1DICT("*CODEWITHOUTMAM")
 . W "</td>",!
 . W "<td width=""5%"">&nbsp;</td>"
 .W "</tr>",!
 .W "</table>",!
 ;
 S COLST=$$COLST(NOM)
 ;
 W "<table id=""TblInvcBd"" dir="""_$$^%W1DIR_""" width=""96%"" border=""0"" cellspacing=""3"" >",!
  ;
  W "<tr id=""trth"">"
  W " <th id=""thcd"">"_$$^%W1DICT("CODE")_"</th>",!
  ;
  W " <th>"_$$^%W1DICT("ITEMNAME")_"</th>",!
  ;
  I $$SERNUM^W3PRM D
  .W " <th>"_$$^%W1DICT("SERIAL")_"</th>",!
  ;
  I $$INP D
  .W " <th>"_$$^%W1DICT("EM")_"</th>",!
  ;
  I $$COLOR D
  .W " <th>"_$$^%W1DICT("COLOR")_"</th>",!
  ;
  I $$SIZE D
  .W " <th>"_$$^%W1DICT("SIZE")_"</th>",!
  ;
  I '$$^W4MLQNMH D
  .W " <th>"_$$^%W1DICT("PRICE")_"</th>",!
  .W " <th>"_$$^%W1DICT("QUANTITY")_"</th>",!
  I $$^W4MLQNMH D
  .W " <th>"_$$^%W1DICT("QUANTITY")_"</th>",!
  .W " <th>"_$$^%W1DICT("PRICE")_"</th>",!
  ;
  I '$$NODISCPRC(NOM) D
  .W " <th>"_$$^%W1DICT("DISCPERCENT")_"</th>",!
  ;
  W " <th>"_$$^%W1DICT("BEFORETAX")_"</th>",!
  ;;W " <th width=""11%"">"_$$^%W1DICT("AFTERTAX")_"</th>",!
  ;
  I $$CMNST^W4LKH,'$$NOCMNST(NOM) D
  .W " <th>"_$$^%W1DICT("COMMENT")_"</th>",!
  W "</tr>",!
  ;
  F I=1:1:COLST D
  .I $$NODATA(NOM,I) Q
  .;
  .W "<tr id=""trid"_I_""" "
  .I $L($G(%ARG("PAR"))),$$CODE(NOM,I)=%ARG("PAR") D
  ..W " style=""background-color:yellow"" "
  .W " >"
  .D
  ..W " <td class=""tdbd"" id=""tdcd"_I_""" "
  ..I $$INP!$$ONEGLPAR^W3PRM D
  ...W "  style=""cursor:pointer"" onClick=""ShowItemCard('"_$$CODE(NOM,I)_"','ifr',self,'&VIEW=1&BACK=1')"" "
  ..W " >"
  .. D
  .. .N PREF S PREF="&nbsp;" 
  .. .N CD S CD=$$CODE(NOM,I)
  .. .I $$INP,'$$MLMAM^W4MLPRT(CD) S PREF="*" 
  .. .W PREF_CD
  ..W "</td>",!
  .
  .S DIRNAME=$$DIRNAME
  .N NAME S NAME=$$SHOWNAME($$NAME(NOM,I))
  .I NAME="" S NAME="&nbsp;"
  .W " <td class=""tdbd"">"_$$REVAH_NAME_"</td>",!
  .I $$SERNUM^W3PRM D
  ..W " <td class=""tdbd"">"_$$REVAH_$$SERIAL(NOM,I)_"</td>",!
  .I $$INP D
  ..W " <td class=""tdbd"">"_$$REVAH_$$EM(NOM,I)_"</td>",!
  .I $$COLOR D
  ..W " <td class=""tdbd"">"_$$REVAH_$$CLR(NOM,I)_"</td>",!
  .I $$SIZE D
  ..W " <td class=""tdbd"">"_$$REVAH_$$SZ(NOM,I)_"</td>",!
  .
  .
  .I '$$^W4MLQNMH D TDPRC,TDQN
  .I $$^W4MLQNMH D TDQN,TDPRC
  .
  .I '$$NODISCPRC(NOM) D
  ..W " <td class=""tdbd"" "_$$LTR_">"_$$REVAH_$$NUM($J($$DISC(NOM,I),2,2))_" </td>",!
  .
  .W " <td class=""tdbd"" "_$$LTR_" id=""bft"_I_""">"_$$REVAH_$$NUM($$BFTAX(NOM,I))_" "_SMBMTB_" </td>",!
  .;;W " <td class=""tdbd"" "_$$LTR_">"_$$REVAH_$$NUM($$AFTAX(NOM,I))_" "_SMBMTB_" </td>",!
  .
  .I $$CMNST^W4LKH,'$$NOCMNST(NOM) D
  ..W " <td class=""tdbd"" align=""center"" >"
  .. W $$REVAH_$$H2U^%L1FRM($$CMNST(NOM,I))
  ..W "</td>",!
  .W "</tr>",!
  Q
  ;
  ;
TDPRC ;
  W " <td class=""tdbd"" id=""prc"_I_""" "_$$LTR_" >"
   W $$REVAH_$$NUM($$PRC(NOM,I))_" "_SMBMTB
  W " </td>",!
  Q
  ;
TDQN ;
  D TDLTR1 W $$REVAH_$$NUM($$QN(NOM,I))_$$REVAH_"</td>",!
  Q
 ;
SHOWMAM ;
  W "<tr>"
   D SPACE
   W " <td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("BEFORETAX")_"&nbsp;</td>"
   D TDLTR W " id=""lmam"">&nbsp;"_$J(SHUM-MAM,2,2)_" "_SMBMTB_" </td>"
   W "<td></td>"
  W "</tr>",!
  ;
  S AHMAM=$$AHMAM(NOM)_"%"
  W "<tr>"
  D SPACE
  W "<td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TAX",AHMAM)_"&nbsp;</td>"
   D TDLTR W " id=""tax"">&nbsp;"_$J($G(MAM),2,2)_" "_SMBMTB_" </td>"
   W "<td></td>"
  W "</tr>",!
 Q
 ;
GETDAT(STAM)
 Q $$GET^%W1PRM("DAT")
 ;
GETDOC(STAM) ;
 Q $$GET^%W1PRM("DOC")
 ;
GETPRMAM(STAM)
 Q $$GET^%W1PRM("PRMAM")
 ;
COLST(NOM) Q $$COLST^W4DOC(NOM)
 ;
GET(NOM,SH,NRZ)
 Q $$GET^W4DOC(NOM,SH,NRZ)
 ;
CODE(NOM,SH) ;
 Q $$CODE^W4DOC(NOM,SH)
 ;
NAME(NOM,SH) ;
 Q $$NAME^W4DOC(NOM,SH)
 ;
SERIAL(NOM,SH) ;
 Q $$SERIAL^W4DOC(NOM,SH)
 ;
EM(NOM,SH) ;
 N EM S EM=$$EM^W4DOC(NOM,SH)
 S EM=$$SPA^%L1FRM(EM)
 I $$ISNUM^%L1FRM(EM) Q $$H2U^%L1FRM($G(@$$^W4GL("MLMIDA")@(EM)))
 ;
 I $E(EM)?1N S EM=$P(EM," ",2,20)
 Q $$H2U^%L1FRM(EM)
 ;
CLR(NOM,SH) ;
 N CLR S CLR=$$CLR^W4DOC(NOM,SH)
 I $P(CLR," ")=0 Q "&nbsp;"
 I $E(CLR)?1N S CLR=$P(CLR," ",2,20)
 Q $$H2U^%L1FRM(CLR)
 ;
SZ(NOM,SH) ;
 N SZ S SZ=$$SZ^W4DOC(NOM,SH)
 I $P(SZ," ")=0 Q "&nbsp;"
 I $E(SZ)?1N S SZ=$P(SZ," ",2,20)
 Q $$H2U^%L1FRM(SZ)
 ;
PRC(NOM,SH) ;
 Q $$PRC^W4DOC(NOM,SH)
 ;
QN(NOM,SH) ;
 Q $$QN^W4DOC(NOM,SH)
 ;
DISC(NOM,SH) ;
 Q $$DISC^W4DOC(NOM,SH)
 ;
BFTAX(NOM,SH) ;
 I '$$QN(NOM,SH)!'$$PRC(NOM,SH) Q "&nbsp;"
 I $$PRMAM(NOM),'$$INP Q $J($$SUMST(NOM,SH)*100/(100+$$AHMAM(NOM)),2,2)
 Q $J($$SUMST(NOM,SH),2,2)
 ;
AFTAX(NOM,SH) ;
 I '$$QN(NOM,SH)!'$$PRC(NOM,SH) Q "&nbsp;"
 I '$$PRMAM(NOM)!$$INP Q $J($$SUMST(NOM,SH)*(100+$$AHMAM(NOM))*.01,2,2)
 Q $J($$SUMST(NOM,SH),2,2)
 ;
SUMST(NOM,SH)
 Q $J($$QN(NOM,SH)*$$PRC(NOM,SH)*(100-$$DISC(NOM,SH))*.01,2,2)
 ;
CMNST(NOM,SH) ;
 Q $$CMNST^W4DOC(NOM,SH)
 ;
LASTNOM(STAM)
 Q $O(@GL@(999999),-1)
 ;
LKH(NOM) ;
 Q $$LKH^W4DOC(NOM)
 ;
LKHNAME(NOM) ;
 Q $$LKHNAME^W4DOC(NOM)
 ;
KTV(NOM) ;
 Q $$KTV^W4DOC(NOM)
 ;
DAT(NOM) ;
 Q $$DAT^W4DOC(NOM)
 ;
AHMAM(NOM) ;
 Q $$AHMAM^W4DOC(NOM)
 ;
SUMTD(NOM) ;
 Q $$SUMTD^W4DOC(NOM)
 ;
MAM(NOM) ;
 Q $$MAM^W4DOC(NOM)
 ;
ISSUE(NOM) ;
 Q $$ISSUE^W4DOC(NOM)
 ;
CMNT(NOM) ;
 Q $$CMNT^W4DOC(NOM)
 ;
PRV(NOM) ;
 Q $$PRV^W4DOC(NOM)
 ;
MTB(NOM) ;
 Q $$MTB^W4DOC(NOM)
 ;
IGUL(NOM) ;
 Q $$IGUL^W4DOC(NOM)
 ;
PRMAM(NOM) ;
 Q $$PRMAM^W4DOC(NOM)
 ;
DISCPRC(NOM) ;
 Q $$DISCPRC^W4DOC(NOM)
 ;
DISCNIS(NOM) ;
 Q $$DISCNIS^W4DOC(NOM)
 ;
DMSH(NOM) ;
 Q $$DMSH^W4DOC(NOM)
 ;
HRA(NOM) ;
 Q $$HRA^W4DOC(NOM)
 ;
TZ(NOM) ;
 Q $$TZ^W4DOC(NOM)
 ;
DIRNAME()
 Q $$DIRNAME^W4DOC
 ;
SHOWNAME(NAME) ;
 Q $$SHOWNAME^W4DOC(NAME)
 ;
NUM(RKV)
 I 'RKV Q "&nbsp"
 Q RKV
 ;
SPACE D TDN,TDN
 I $$SERNUM^W3PRM D TDN
 I $$INP D TDN
 I '$$NODISCPRC(NOM) D TDN
 I $$COLOR D TDN
 I $$SIZE D TDN
 Q
 ;
SPACETR W "<tr>" D TDN,TDN
 I $$SERNUM^W3PRM D TDN
 I $$INP D TDN
 D TDN,TDN,TDN I '$$NODISCPRC(NOM) D TDN
 W "</tr>",!
 Q
 ;
PRMTZMAM(STAM) ;
 Q $$PRMTZMAM^W4HSBYAD
 ;
 ;
NOM(DOC,NUMBER) ;
 N NOM
 ;
 I DOC="ITM"!(DOC="IHB")!(DOC="ITZ")!(DOC="IHBZ")!(DOC="IHZ") Q NUMBER
 ;
 ;;I DOC="HZMH"!$$HZMH^W4LHB S NOM=$G(@$$^W4GL("W4DIR")@("HZMH",+NUMBER)) Q NOM
 I DOC="HZMH"!(NUMBER["HZMH") S NOM=$G(@$$^W4GL("W4DIR")@("HZMH",+NUMBER)) Q NOM
 ;
 I DOC="HZ" D  Q NOM
 .S NOM=0 S LKH=$$GETP^%W1PRM("LKH") Q:LKH=""
 .S NOM=$$^W4ORDD(LKH,+NUMBER)
 ;
 I $$TM^W4LHB S NOM=$P($G(@$$^W4GL("KLIN")@("TM",+NUMBER)),"W",2) Q NOM
 I $$TMZ^W4LHB S NOM=$P($G(@$$^W4GL("KLIN")@("TMZ",+NUMBER)),"W",2) Q NOM
 ;
 I $L($G(DOC)) D  I NOM Q NOM
 .N CODDOC S CODDOC=$$CODDOC^W4KOTHSB(DOC)
 .S NOM=$P($G(@$$^W4GL("KLIN")@(CODDOC,+NUMBER)),"W",2)
 ;
 S NOM=$G(@$$^W4GL("W4DIR")@("H",NUMBER)) ; --- WAS HB 13/12/16
 I NOM="" S NOM=$P($G(@$$^W4GL("KLIN")@("H",NUMBER)),"W",2)
 Q NOM
 ;
 ;
NODISCPRC(NOM) ;
 N COLST S COLST=$$COLST(NOM)
 N OK S OK=0
 N I F I=1:1:COLST I $$DISC(NOM,I) S OK=1 Q
 Q 'OK
 ;
NOCMNST(NOM) ;
 N COLST S COLST=$$COLST(NOM)
 N OK S OK=0
 N I F I=1:1:COLST I $$CMNST(NOM,I)'="" S OK=1 Q
 Q 'OK
 ;
NODATA(NOM,SH) ;
 I $$CODE(NOM,SH)'="" Q 0
 I $$NAME(NOM,SH)'="" Q 0
 I $$PRC(NOM,SH) Q 0
 I $$QN(NOM,SH) Q 0
 I $$DISC(NOM,SH) Q 0
 I $$BFTAX(NOM,SH) Q 0
 I $$AFTAX(NOM,SH) Q 0
 Q 1
 ;
COPY(PRM) ;
 N GL,GLTMP,NOM,DAT,LKH
 S NOM=$P(PRM,";") Q:'NOM
 S DAT=$P(PRM,";",2) Q:'DAT
 D PUT^%W1PRM("DAT",DAT)
 S LKH=$$LKH(NOM)
 D PUT^%W1PRM("LKH",LKH)
 S GL=$$GL^W4DOC
 D GLTMP K @GLTMP
 N I F I=1:1 Q:'$D(@GL@(NOM,I))  D
 .M @GLTMP@(I)=@GL@(NOM,I)
 ;
 S @GLTMP=$$DISCPRC(NOM)_"\"_$$DISCNIS(NOM)_"\"_$$DMSH(NOM)_"\"_$$HRA(NOM)
 Q
 ;
GLTMP ;
 D GLTMP^W4DOC
 Q
 ;
REVAH(STAM) ;
 Q "&nbsp;&nbsp;"
 ;
CSR(STAM) ;
 Q $$CSR^W4LCBCR
 ;
CSRPRINT(NMB) ;
 Q $$^W4PCHMK(NMB)
 ;
DIVBUT(DOC,NUMBER,PRV) ;
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""80%"" border=""0"" cellspacing=""0"" >",!
  W "<tr align=""center"" >"
   I $G(DOC)="HZMH",'$$VIEWONLY D
   .W "<td>"
   .  W $$^%W1DICT("HIDEPRICES")_"&nbsp;&nbsp;"
   .  W "<input type=""checkbox"" id=""hideprice"" "
   .  I $G(%ARG("HDPRC")) W " checked=""checked"" "
   .  W " onClick=""HidePrice()"" />"
   .W "</td>"
   .W "<td>&nbsp;</td>"
   ;
   W "<td>"
     D ^W4BUTTON("Print",$$^%W1DICT("PRINT"),"PrintAndBack('"_PRV_"')","color:green")
   W "</td>"
   W "<td>&nbsp;</td>"
   ;
   I $$CSR,$E($TR(NUMBER,"0123456789",""))'="I",$E($G(DOC))'="I" D
   . W "<td>"
   .   D ^W4BUTTON("CSRPrint",$$^%W1DICT("CSRPRINT"),"CSRPrint('"_NUMBER_"','"_DOC_"','"_$$SPK_"')","color:green")
   . W "</td>"
   . W "<td>&nbsp;</td>",!
   ;
   I $$VIEWONLY G EX
   ;
   I DOC="ITM"!(DOC="IHB")!(DOC="IHBZ")!(DOC="IHZ")!(DOC="HZ")!(DOC="HZMH") D
   .I DOC="ITM",'$$FREE($$SPK,"ITM",NUMBER) Q
   .I DOC="IHZ"&$$DELETED(%ARG("NUMBER")) Q
   .I $E(DOC)="I" N W4HSB D ^W4HSBGET(NUMBER,DOC,SPK)
   .
   .D:'$G(W4HSB("PAID"))
   .. N NOM
   .. I DOC="IHZ"&$$PRINTED(%ARG("NUMBER")) Q
   .. I DOC="HZ"!(DOC="HZMH"),$$ORDV^W4BLNORD(LKH,%ARG("NUMBER")) Q  ; I $$BLNG^W4ORDD(NOM) Q
   .. W "<td>"
   ..  D UPDBUT
   .. W "</td>"
   .. W "<td>&nbsp;</td>",!
   .
   . W "<td>"
   . D
   . .I DOC="IHZ",SPK'="",$$CLOSEBYHB^W4SPDOC(SPK,DOC,NUMBER) W "&nbsp;" Q
   . .I DOC="IHZ" D CANCELBUT Q
   . .I DOC="HZ"!(DOC="HZMH"),$$ORDV^W4BLNORD(LKH,%ARG("NUMBER")) Q  ; I $$BLNG^W4ORDD(NOM) Q
   . .I $G(W4HSB("PAID")) W "&nbsp;" Q 
   . .D DELBUT
   . W "</td>"
   . W "<td>&nbsp;</td>",!
   .
   . I DOC="IHB",$D(@$$^W4GL("W4INP")@(SPK,"IHB",+NUMBER,"ITM")) D
   .. W "<td>"
   ..  D TMLIST
   .. W "</td>"
   .
   I DOC="TM"!(DOC="TMZ")!(DOC="HBW") D
   .N DOC1 S DOC1=DOC I DOC1="HBW" S DOC1="H"
   .I $$DEL(DOC1,$$NOM(DOC,NUMBER)) Q
   .W "<td>"
   .D
   ..D DELBUT
   .W "</td>",!
   ;
   I '$$VIEWONLY,$$FROMHB!($$GETP^%W1PRM("VD")="TM") D
   .W "<td>"
   .  N TXTCOPY
   .  S TXTCOPY="COPY2NEWDOC"
   .  D ^W4BUTTON("Copy",$$^%W1DICT(TXTCOPY),"Copy2NewInvoice()","color:darkblue")
   .W "</td>"
   .I '$$^W4NOBACK D
   ..W "<td>&nbsp;</td>"
EX ;
  I '$$^W4NOBACK D
   .W "<td>"
   .  D ^W4BUTTON("Back",$$^%W1DICT("BACK"),"Back()","color:red")
   .W "</td>"
  ;
  W "<td>&nbsp;</td>"
  W "<td id=""mail"" >"
  W "</td>"
  ;
  W "</tr>",!
 W "</table>",!
 Q
 ;
UPDBUT ;
 N ORG S ORG=$$SPK
 I DOC="HZ",$G(%ARG("LKH")) S ORG=$G(%ARG("LKH"))
 D ^W4BUTTON("Update",$$^%W1DICT("UPDATE"),"Update('"_DOC_"','"_ORG_"','"_NUMBER_"')","color:darkgreen")
 Q
 ;
TMLIST ;
 N ORG S ORG=$$SPK
 D ^W4BUTTON("tmlist",$$^%W1DICT("DLVDOCLIST"),"DlvDocList('"_ORG_"','"_NUMBER_"')","color:darkgreen")
 Q
 ;
DELBUT ;
 N ORG,NMB,DEL S ORG=$G(%ARG("LKH")),NMB=$G(%ARG("NUMBER"))
 I ORG="",$$SPK'="" S ORG=$$SPK
 S DEL=$$^%W1DICT("CANCEL")
 I $E(DOC)="I" S ORG=$$SPK,NMB=NUMBER,DEL=$$^%W1DICT("DELETE")
 D ^W4BUTTON("Delete",DEL,"Delete('"_DOC_"','"_ORG_"','"_NUMBER_"','0')","color:red")
 Q
 ;
CANCELBUT ;
 D ^W4BUTTON("Delete",$$^%W1DICT("CANCEL"),"Delete('"_DOC_"','"_$$SPK_"','"_NUMBER_"','1')","color:red")
 Q
 ;
PRINTED(NUMBER) ;
 N GL S GL=$$GL^W4DOC(NUMBER)
 I $D(@GL@(+NUMBER,"PRINTED")) Q 1
 Q 0
 ;
DELETED(NUMBER) ;
 Q $$DELETED^W4DOCDEL(NUMBER)
 ;
FROMHB(STAM) ;
 I $$GETP^%W1PRM("VD")="H" Q 1
 I $$GETP^%W1PRM("VD")="" Q 1
 Q 0
 ;
INP(STAM)
 Q $E($G(%ARG("DOC"))="I")!($E($TR($G(%ARG("NUMBER")),"0123456789",""))="I")
 ;
DELDOC(PRM) ;
 N VD,SPK,NOM,VDTM,VDTM1,ND,DELALL,CNC
 S VD=$P(PRM,";")
 S SPK=$P(PRM,";",2) I SPK["_" S SPK=$P(SPK,"_")
 I SPK="" Q "WRONGORG"
 S NOM=+$P(PRM,";",3)
 S DELALL=$P(PRM,";",4)
 S CNC=$P(PRM,";",5)
 D PUT^%W3DEB("W4DOCVW-DELDOC","PRM=PRM&VD=VD&SPK=SPK&NOM=NOM")
 ;
 I $E(VD)'="I" Q $$DELOUTDOC(VD,SPK,$P(PRM,";",3))
 ;
 N GLINP S GLINP=$$^W4GL("W4INP")_"("""_SPK_""","""_VD_""","""_NOM_""")"
 N A S A=$G(@GLINP) I A="" Q "NODOC"
 N DT S DT=$$^%L1DC($P(A,"\",4),3) I 'DT Q "WRONGDATE"
 ;
 I VD="IHZ" D  Q "OK"
 .N J F J=6,7,10,13,14 S $P(@GLINP,"\",J)=0
 .N LAST S LAST=$O(@GLINP@(99999),-1)
 .N I F I=1:1:LAST S A=$G(@GLINP@(I)) D
 ..N J F J=4,5 D
 ...S $P(A,"\",J)=-$P(A,"\",J)
 ..S @GLINP@(LAST+I)=A
 .S @GLINP@("DELETED")=$H
 ;
 I VD="IHB"!(VD="IHBZ") D
 .F VDTM="ITM","ITZ" D
 ..N N S N="" F  S N=$O(@GLINP@(VDTM,N)) Q:N=""  D
 ...S VDTM1=VDTM,ND=N I N<0 S ND=-N,VDTM1="ITZ"
 ...I VD="IHBZ" S VDTM1="ITZ"
 ...S ND=+ND
 ...I 'DELALL S @$$^W4GL("W4FREEDOC")@(SPK,VDTM1,ND)=DT_"\"_$ZD($H,"DD.MM.YY  24:60")
 ...K @$$^W4GL("W4INP")@(SPK,VDTM1,ND,VD)
 ...D ^W4GIB("K",$$^W4GL("W4INP"),SPK_";"_VDTM1_";"_ND_";"_VD)
 ...Q:'DELALL
 ...D DELDOC^W4SETMLY(VDTM1,SPK,ND)
 ...M @$$^W4GL("W4INPDEL")@(SPK,VDTM1,ND)=@$$^W4GL("W4INP")@(SPK,VDTM1,ND)
 ...D ^W4GIB("S",$$^W4GL("W4INPDEL"),SPK_";"_VDTM1_";"_ND_";"_VD)
 ...K @$$^W4GL("W4INP")@(SPK,VDTM1,ND)
 ...D ^W4GIB("K",$$^W4GL("W4INP"),SPK_";"_VDTM1_";"_ND_";"_VD)
 ;
 K @$$^W4INPDIR@(DT,SPK,VD,+NOM)
 D ^W4GIB("K",$$^W4INPDIR,DT_";"_SPK_";"_VD_";"_+NOM)
 D DELDOC^W4SETMLY(VD,SPK,+NOM)
 M @$$^W4GL("W4INPDEL")@(SPK,VD,+NOM)=@$$^W4GL("W4INP")@(SPK,VD,+NOM)
 D ^W4GIB("S",$$^W4GL("W4INPDEL"),SPK_";"_VD_";"_+NOM)
 K @$$^W4GL("W4INP")@(SPK,VD,+NOM)
 D ^W4GIB("K",$$^W4GL("W4INP"),SPK_";"_VD_";"_+NOM)
 Q "OK"
 ;
 ;
DELOUTDOC(VD,LKH,NUMBER)
 N NOM S NOM=$$NOM(VD,+NUMBER) I 'NOM Q 0
 ;
 N TM S TM=(VD="TM")
 N TMZ S TMZ=(VD="TMZ")
 ;
 N GL S GL=$$GL^W4DOC
 ;
 I 'TM,'TMZ D
 .D GLTMP K @GLTMP
 .M @GLTMP=@GL@(NOM)
 ;
 I TM!TMZ D
 .D DELHB^W4LCBCR(GL_"("""_NOM_""")")
 ;
 I VD="HZMH"!(VD="HZ")!(VD="HI") D  Q "OK"
 .N J F J=6,7,10,12,13,14 S $P(@GL@(NOM),"\",J)=0
 .N LAST S LAST=$O(@GL@(NOM,99999),-1)
 .N I F I=1:1:LAST S A=$G(@GL@(NOM,I)) D
 ..N J F J=4,5 D
 ...S $P(A,"\",J)=-$P(A,"\",J)
 ..S @GL@(NOM,LAST+I)=A
 .S @GL@(NOM,"DELETED")=$H
 ;
 N HRA S HRA=$$INVH^%L1FRM($$TV^%W1DICT($$^%W1LNG,$S(TM:"DELDLVDOC",TMZ:"DELDLVBACKDOC",1:"DELINVOICE"),+NUMBER))
 N PRM
 ;
 S PRM="0;"_$$ORD^W4DOC(LKH,NOM)_";"_$$PRMAM^W4DOC(NOM)_";"_$$TZ^W4DOC(NOM)
 S PRM=PRM_";"_$$INVH^%L1FRM($$TV^%W1DICT($$^%W1LNG,"DELDOCUMENT",+NUMBER))
 S PRM=PRM_";"_$$DISCPRC^W4DOC(NOM)_";"_$$DISCNIS^W4DOC(NOM)
 S PRM=PRM_";"_$$DMSH^W4DOC(NOM)
 S PRM=PRM_";"_$$MTB^W4DOC(NOM)_";"_-$$SUMTD^W4DOC(NOM)
 ;
 N VDNEW S VDNEW=VD
 I 'TM,'TMZ S VDNEW="TZ"
 N VDOLD S VDOLD=$S(TM:"TM",TMZ:"TMZ",1:"H")
 ;
 D PUT^%W1PRM("DOC",VDNEW)
 D PUT^%W1PRM("LKH",LKH)
 D PUT^%W1PRM("DAT",$ZD($H,"DD.MM.YY"))
 ;
 N NDOC S NDOC=$$SUBMIT^W4DOC(PRM)
 ;
 N NEWNOM S NEWNOM=$$NOM(VDNEW,+NDOC)
 S $P(@$$^W4GL("W4DOC")@(NOM),"\",9)=$$TV^%W1DICT($$^%W1LNG,$S(TM:"DELETEDDOCUMENT",1:"DELETEDINVOICE"),+NDOC)
 S @$$^W4GL("W4DOC")@(NOM,VDOLD,"DELETED")=$H_"\"_+NDOC_"\"_NOM
 S @$$^W4GL("W4DOC")@(NEWNOM,VDNEW,"DEL")=$H_"\"_+NUMBER_"\"_NEWNOM
 Q +NDOC
 ;
 ;
VIEWONLY(STAM) ;
 I $$VIEWONLY^W3PRM Q 1
 I $G(%ARG("VIEWONLY")) Q 1
 I $G(%ARG("SHOW")) Q 1
 Q 0
 ;
IHBTM(DOC,NOM) ;
 I $G(DOC)="IHB",$D(@$$GL^W4DOC@(NOM,"ITM"))>9 Q 1
 I $G(DOC)="IHB",$D(@$$GL^W4DOC@(NOM,"ITZ"))>9 Q 1
 I $G(DOC)="IHBZ",$D(@$$GL^W4DOC@(NOM,"ITM"))>9 Q 1
 I $G(DOC)="IHBZ",$D(@$$GL^W4DOC@(NOM,"ITZ"))>9 Q 1
 Q 0
 ;
FREE(SPK,VD,NDOC) ;
 I $G(SPK)=""!($G(VD)="")!($G(NDOC)="") Q 0
 I $D(@$$^W4GL("W4FREEDOC")@(SPK,VD,NDOC)) Q 1
 Q 0
 ;
PRINT(NUMBER) ;
 N NOM,DOC
 D KILL^%W1PRM("MKRYD")
 I $D(@$$GL^W4DOC(NUMBER)) D
 .S DOC=$$DEFDOC(NUMBER) Q:DOC=""
 .S NOM=$$NOM(DOC,NUMBER)
 .S @$$GL^W4DOC(NUMBER)@(+NOM,"PRINTED")=$H
 Q 1
 ;
DEFDOC(NUMBER)
 I NUMBER,NUMBER?1N.N Q "HBW"
 N DOP S DOP=$TR(NUMBER,"1234567890","")
 I DOP="Z" Q "TZ"
 I DOP="T" Q "TM"
 I DOP="TMZ" Q "TMZ"
 Q DOP
 ;
DEL(VD,NOM) ;
 Q $$^W4DOCDEL(VD,NOM)
 ;
COLOR(STAM) Q $$COLOR^W4LKH
SIZE(STAM) Q $$SIZE^W4LKH
 ;
SMBMTB(STAM) ;
 Q $$^W4SMBMTB
 ;
SPK(STAM) ;
 N SPK S SPK=$G(%ARG("SPK"))
 I SPK["_" S SPK=$P(SPK,"_")
 Q SPK
 ;
TYPDOC(NUMBER) ;
 S DOC=$$GETDOC^W4DOC
 ;
 I NUMBER,NUMBER?1N.N,DOC="" S DOC="HBW"
 ;
 I $TR(NUMBER,"0123456789","")="Z" S DOC="TZ",%ARG("VD")="HBZ"
 I $TR(NUMBER,"0123456789","")="T" S DOC="TM",%ARG("VD")="TM"
 I $TR(NUMBER,"0123456789","")="TMZ" S DOC="TMZ",%ARG("VD")="TMZ"
 I $TR(NUMBER,"0123456789","")="HZ" S DOC="HZ",%ARG("DOC")="HZ"
 I $TR(NUMBER,"0123456789","")="HMK" S DOC="HMK",%ARG("VD")="HMK"
 I $TR(NUMBER,"0123456789","")="IHB" S DOC="IHB",%ARG("DOC")="IHB"
 I $TR(NUMBER,"0123456789","")="IHBZ" S DOC="IHBZ",%ARG("DOC")="IHBZ"
 I $TR(NUMBER,"0123456789 ","")="[-]" S DOC="IHBZ",%ARG("DOC")="IHBZ"
 I $TR(NUMBER,"0123456789","")="ITM" S DOC="ITM",%ARG("DOC")="ITM"
 I $TR(NUMBER,"0123456789","")="ITZ" S DOC="ITZ",%ARG("DOC")="ITZ"
 I $TR(NUMBER,"0123456789","")="IHZ" S DOC="IHZ",%ARG("DOC")="IHZ"
 I $TR(NUMBER,"0123456789","")="HZMH" S DOC="HZMH",%ARG("DOC")="HZMH"
 Q
 ;
 ;
ER(TXT) ;
 W TXT,! H 2
 W "<script>",!
 W " Back()",!
 W "</script>",!
 Q
 ;
MAILNMDOC(NUMBER) ;
 I $TR(NUMBER,"0123456789","")="Z" Q "debet%20invoice"
 I $TR(NUMBER,"0123456789","")="T" Q "delivery%20document"
 I $TR(NUMBER,"0123456789","")="TMZ" Q "delivery%20back%20document"
 I $TR(NUMBER,"0123456789","")="HZ" Q "order"
 I $TR(NUMBER,"0123456789","")="HZMH" Q "Bid"
 I $TR(NUMBER,"0123456789","")="HMK" Q "tax%20invoice/receipt"
 I $TR(NUMBER,"0123456789","")="IHB" Q "purchaseier%20invoice"
 I $TR(NUMBER,"0123456789","")="IHBZ" Q "credit%20invoice"
 I $TR(NUMBER,"0123456789","")="[-]" Q "purchase%20credit%20invoice"
 I $TR(NUMBER,"0123456789","")="ITM" Q "purchase%20delivery%20document"
 I $TR(NUMBER,"0123456789","")="ITZ" Q "purchase%20delivery%20refund%20document"
 I $TR(NUMBER,"0123456789","")="IHZ" Q "purchase%20order"
 I NUMBER="INVL" Q "Invoices%20list"
 Q "invoice"
 ;
NOPCHBCD(STAM) ;
 I $G(%ARG("PRINT"))&$$NOPCHBCD^W4PRM Q 1
 Q 0
 ;
ERUADET ;
 N VW S VW=""
 D ERUADET^W4DOC
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
