W4HZORHD(HZM) ; [ 10.08.25 10:46 ] [ 06.04.25 01:07 ] [ 24.03.25 11:38 ] 
 N (JB,%ARG,HZM,W4HZORHDSM,COLSPAN)
 S W4HZORHDSM=0
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 N TSHL S TSHL=$$TSHL^W3HZMST(JB)
 ;
 W "<div dir="""_$$^%W1DIR_""" >",!
 ;
 S TOP=0
 N MKRPZM S MKRPZM=0
 S MKRPZM=$$MAGIAPIZUIM
 ;
 I $$TMP^W4PNOHN(JB) D
 .W "<span dir="""_$$^%W1DIR_""" style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_""">"
 . W $$^%W1DICT("MSGDISC*")
 .W "</span>",!
 .;;S W4HZORHDSM=W4HZORHDSM+1
 ;
INITHD ;
 G:$$^W4SMALL INITHDE
 ;
 I $$SHOWBSL D BSL S W4HZORHDSM=W4HZORHDSM+1
 I $$SHOWLKM D LKM S W4HZORHDSM=W4HZORHDSM+1
 I MKRPZM D
 .S WDPZM="96"
 .D SHOWPIZUIM(MKRPZM)
 .S W4HZORHDSM=W4HZORHDSM+1
INITHDE ;
 ;;D OPTBL("inithd")
 D TRTH(0)
 ;;W "</table>",!
END W "</div>",! Q
 ;
 ;
TRTH(VSBL) ;
 N HG S HG=40
 I '$G(VSBL) S COLSPAN=0
 I '$D(NMB) S NMB=$$GETP^%W1PRM("NMB")
 ;
 I '$G(VSBL) G TRTH1
 ;
 W:$G(VSBL) "<thead class=""hdfix"">",! 
 I $$CHNORD^W4PRM,'$$^W4AIN,'$$OTH,'$$ZAG,$$LASTNOTPRINTED D CHNORD
 W "<tr"
 ;;W " style=""background-color:"_$$FNFG^W4CSS_";" ; ***
 ;;W " color:white" ; ***
 ;;I $G(VSBL)=0 W ";visibility:hidden;height:1px" ; ***
 ;;W """" ; ***
 W ">",!
 ;
TRTH1 ;
 ;;I $G(VSBL) W "<style>th {border-right:1px lightgrey solid}</style>",! ; ***
 I '$$ZAG D:$G(VSBL)  D ADDCOL
 .W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>",!
 W:$G(VSBL) " <th width=""30%"">"_$$^%W1DICT("ITEMNAME")_"</th>",! D ADDCOL
 W:$G(VSBL) " <th width=""10%"">"_$$^%W1DICT("QUANT")_"</th>",! D ADDCOL
 W:$G(VSBL) " <th>"_$$^%W1DICT("PRICE")_"</th>",! D ADDCOL
 ;
 I '$$^W4SMALL,'$$^W4POSMSK(NMB),'$$^W4AIN,'$$NODISCST D
 .W:$G(VSBL) " <th width=""10%"">"_$$^%W1DICT("DISCOUNT")_"</th>",! D ADDCOL
 ;
 I '$$CONDORD(NMB) D
 .W:$G(VSBL) " <th>"_$$^%W1DICT("GST")_"</th>",! D ADDCOL
 ;
 ;;I '$$CONDORD(NMB)!$$^W4SMALL!$$^W4AIN,$$PRMANA1 D
 I '$$SUPER^W3PRM,'$$CONDORD(NMB)!$$^W4AIN,$$PRMANA1 D
 .W:$G(VSBL) " <th>"_$$^%W1DICT("DISH")_"</th>",! D ADDCOL
 ;
 I $$CONDORD(NMB),'$$^W4AIN D
 .W:$G(VSBL) " <th>"_$$^%W1DICT("SUM")_"</th>",! D ADDCOL
 ;
 I '$$ZAG W:$G(VSBL) " <th width=""12%"">"_$$^%W1DICT("UPDATE")_"</th>",! D ADDCOL
 W:$G(VSBL) "</tr>",!
 W:$G(VSBL) "</thead>",!
 I $G(VSBL) S TOP=$G(TOP)+HG
 ;
 Q
 ;
 ;
WDTBL(STAM) ;
 N WDTBL S WDTBL=97
 I $$1024^W4WDSCR,$$^W4TABLET'=2 S WDTBL=98
 Q WDTBL_"%"
 ;
BSLPAR(PAR) ;
 Q $$BSLPAR^W4CDSRV(PAR)
 ;
OTH(STAM) ;
 I $$GETP^%W1PRM("MOTH") Q 1
 Q 0
 ;
ZAG(STAM) Q $$^W4ZAG
 ;
CONDORD(NMB)
 I $$ZAG Q 1
 I $$^W4POSMSK(NMB) Q 1
 N MYDVN S MYDVN=$$^W4MYDVN
 ;;I $$^W4MSL(NMB)!$$SCANER^W4HZTFR!$$KUPA^W4PLUK(MYDVN)!$$MSK^W4PRM!$$^W4SMALL Q 1
 I $$^W4MSL(NMB) Q 1
 I $$SCANER^W4HZTFR Q 2 
 I $$KUPA^W4PLUK(MYDVN) Q 3
 I $$MSK^W4PRM Q 4
 I $$^W4SMALL Q 5
 Q 0
 ;
PRMANA1(STAM) ;
 I $$NOVWMANA^W4PRM Q 0
 I $$MANA^W4PRM Q 1
 Q 0
 ;
MYCHVC ;
 I $$^W4ISORD(HZM),$$^W4CLOSE(HZM)!(TSHL<0) Q
 
 W "<input type=""button"" "
 W " style=""height:50px;width:100%;text-align:center;"
  W " color:darkred;background-color:#eaeaea;"_$$FONTFM^W3CSS
  W ";font-size:"_$$^W3FSZ(14)_";cursor:pointer;"
  W $$RAD^W3CSM_";"
  W $$BOXSHADOW^W3CSM("5px","15px",".4")
 W """ "
 
 I $$MYCHECK^W4PRM W " value=""My Check"" "_$$^W4TOUCH_"=""ClickMyCheck()"" "
 
 I $$VCARD^W4POSPRM D
 . W " value=""Value Card"
 . I $G(@$$^W4TMPORD@("VC",1,"CARD")) W " : "_^("CARD") 
 . W """ "
 . W " "_$$^W4TOUCH_"=""ClickValueCard()"" "
 
 W ">"
 W "<br><br>",!
 Q 
 ;
SHOWBSL(STAM) ;
 I $$BSL^W4PRM,'$$OTH,'$$ZAG Q 1
 Q 0 
 ;
 ;
SHOWLKM(STAM) ;
 I $$LKM^W4PRM,'$$OTH,'$$ZAG Q 1
 Q 0 
 ;
OPTBCARD ;
 W "<table width="""_$$WDTBL_""" border=1 class=""bgtblord"""
 W " style=""left:"_$$LEFT_"px;table-layout:fixed;text-align:center;zIndex:100"
  W ";position:absolute;top:"_TOP_"px"
  W ";"_$$GRAD1^W3CSM("lightgrey","#FFFFFF")
  W ";"_$$RAD^W3CSM(6)
  W ";border:1px solid grey"
 W """ "
 W " cellspacing=""0"""
 W " dir="""_$$^%W1DIR_""" id=""initbl"" ",!
 W ">",!
 Q
 ;
 ;
BSL ; 
 D OPTBCARD
 N HG S HG=40
 ;
 W "<tr height="""_HG_"px"">"
  N BSCARD S BSCARD=$$BSCARD^W3HZMST(JB)
  ;
  I 'BSCARD D  G BSLE
  .W "<td align=""center"" "_$$^W4TOUCH_"=""BLCard('"_BSCARD_"')"" "
  .W ">"
  .W $$^%W1DICT("PRESS4BSLCARD")
  .W "</td>",!
 ;
  S WD="90%"
  I $$^WBISBON($$GETP^%W1PRM("HZM"),$$^W4TMPORD) S WD="50%"
  W "<td width="""_WD_""" "_$$^W4TOUCH_"=""BLCard('"_BSCARD_"')"" "
  W ">"_$$H2U^%L1FRM($$BSCLUB1^W3HZMST(JB))_"<br>"
  W BSCARD_" "_$$H2U^%L1FRM($$BSNAME^W3HZMST(JB))
  W "</td>"
  ;
  I $$^WBISBON($$GETP^%W1PRM("HZM"),$$^W4TMPORD) D
  . W "<td "_$$^W4TOUCH_"=""BLShowBonus()"" >"_$$^%W1DICT("SHOWBONUS")_"</td>"
  W "<td width=""9%"" "_$$^W4TOUCH_"=""DelBslCard()""><img src=""w4del.jpg""></td>",!
  ;
BSLE ;
 W "</tr>",!
 W "</table>",!
 S TOP=TOP+HG
 Q
 ;
 ;
LKM ; 
 N HG S HG=40
 D OPTBCARD
 
 W "<tr height="""_HG_"px"">"
  N LKMCARD S LKMCARD=$$LKMCARD^W3HZMST(JB)
 ;
  I 'LKMCARD D  Q
  .W "<td align=""center"" "_$$^W4TOUCH_"=""LKMCard('"_LKMCARD_"')"" "
  .W ">"
  . W $$^%W1DICT("PRESS4LKMCARD")
  .W "</td>",!
 
  S WD="90%"
  W "<td width="""_WD_""" "_$$^W4TOUCH_"=""LKMCard('"_LKMCARD_"')"" "
  W ">"
   W LKMCARD_" "_$$H2U^%L1FRM($$LKMNAME^W3HZMST(JB))
  W "</td>"
  ;
  W "<td width=""9%"" "_$$^W4TOUCH_"=""DelLkmCard()""><img src=""w4del.jpg""></td>",!
  ;
 W "</tr>",!
 ;
 W "</table>",!
 S TOP=TOP+HG
 Q
 ;
 ;
MAGIAPIZUIM(STAM) ; 
 N (JB,%ARG,HZM)  
 S GLPZM="W4PIZUIM"
 I $$DLVWEB S GLPZM="W3PIZUIM"
 ;
 S OK=0
 S DZ=$$^W4DZ
 S IND=$$INDPZM I IND="" Q "NOTFOUND"
 I '$D(@$$^W4GL(GLPZM)@(IND)),$D(@$$^W4GL(GLPZM)@($E(IND,1,20))) S IND=$E(IND,1,20)
 ;
 S ORD=$$GETP^%W1PRM("HZM")
 I ORD>0,'$$DLVWEB,$$^W4CLOSE(ORD) Q "CLOSEDORD"
 I ORD>0,$$DLVWEB,$$CLOSE^W3HZMST(ORD) Q "CLOSEDORD"
 ;
 I '$D(@$$^W4GL(GLPZM)@(IND)) D
 .N INDN S INDN=$O(@$$^W4GL(GLPZM)@(IND))
 .I +INDN=+IND,$E(INDN,1,2)="05" S IND=INDN
 ;
 S N="" F  S N=$O(@$$^W4GL(GLPZM)@(IND,N),-1) Q:N=""  D  Q:OK
 .S A=$G(@$$^W4GL(GLPZM)@(IND,N))
 .S DT=$P(A,"\",2) I DT'?5N S DT=$$^%L1DC(DT,3)
 .I DZ>DT Q  ; DT
 .I $P(A,"\",3) Q  ; MEMUMASH
 .I '$$DLVWEB S PIZUIM=$G(@$$^W4ORD@(N,"PIZUIM")) I PIZUIM?.P Q
 .I $$DLVWEB S PIZUIM=$G(@$$^W3ORD@(N,"PIZUIM")) I PIZUIM?.P Q
 .S OK=N
 ;
 Q OK
 ;
 ;
SHOWPIZUIM(MKRPZM) ; 
 N WD S WD="100%"
 I $G(WDPZM) S WD=+WDPZM_"%"
 W "<table width="""_WD_""" border=1 cellpadding=""1"" class=""bgtblord"" ",!
  I $G(TOP) W " style=""position:absolute;top:"_TOP_"px;left:"_$$LEFT_"px"" "
 W ">",!
  W "<tr>"
   W "<td colspan=""8"">"
    W "<input type=""button"" value="""_$$^%W1DICT("MAGIAPIZUIM")_""" " 
     W " style=""cursor:pointer;height:40px;width:100%;background-color:red;color:yellow;font-size:"_$$^W3FSZ(14)_""" " 
     W " onClick=""ShowPizuim('"_MKRPZM_"')"" "
    W "/>"
   W "</td>"
  W "</tr>",!
 W "</table>",! 
 Q 
 ;
INDPZM(STAM) ; 
 N NMB,PELE,MAZMIN
 S NMB=$$NMB^W3HZMST(JB)
 S PELE=$$PELE^W3HZMST(JB)
 I PELE?.P S PELE=NMB
 S NMB=$TR(NMB,"- ","")
 S PELE=$TR(PELE,"- ","")
 S MAZMIN=$$SPA^%L1FRM($$NAME^W3HZMST(JB))
 Q $$ENG^%L1FRM(NMB,10)_$$ENG^%L1FRM(PELE,10)_MAZMIN
 ;
LEFT(STAM) ; 
 I $$1024^W4WDSCR Q 2
 Q 7 
 ;
DLVWEB(STAM) ; 
 Q $$DLVWEB^W4DLVCSR
 ;
CHNORD ; 
 N HG S HG=40
 W "<tr height="""_HG_"px"" "
  W "style=""text-align:center;color:white;font-size:"_$$^W3FSZ(14)_""" "
 W ">"
  W "<td colspan="""_COLSPAN_""" align=""center"" id=""chnord"" "_$$^W4TOUCH_"=""ChnOrd('"_(1-$$CHNORDOPT)_"')"" "
   W "style=""background-color:grey"" " 
  W ">"
  N OPT S OPT=$S($$CHNORDOPT:"SIGNITEMORBACK2NORMAL",1:"PRESS2CHANGEORDER")
  W $$^%W1DICT(OPT)
  W "</td>",!
 W "</tr>",!
 S TOP=$G(TOP)+HG
 S W4HZORHDSM=$G(W4HZORHDSM)+2
 Q
 ;
CHNORDOPT(STAM) ;
 I $G(%ARG("CHNORD"))?1N Q +%ARG("CHNORD")
 Q +$$GETP^%W1PRM("CHNORD")
 ;
LASTNOTPRINTED() ;
 N LAST S LAST=$O(@$$^W4TMPORD@(99999),-1)
 I 'LAST Q 0 
 I LAST=1,$$NOMOD^W3HZMST(JB,LAST) Q 0
 I $$NOMOD^W3HZMST(JB,LAST),$$NOMOD^W3HZMST(JB,LAST-1) Q 0
 Q 1 
 ;
ADDCOL ; 
 I '$G(VSBL) S COLSPAN=$G(COLSPAN)+1 
 Q 
 ; 
 ;
OPTBL(ID) ; 
 ;;W "<br><br>",!
 W "<table id="""_ID_""" width="""_$$WDTBL_""" border=""1"" "
 W " class=""bgtblord"" "
 S LEFT=$$LEFT I $$ZAG S LEFT=23
 I $$^%W1LNG="H" D
 .W "style=""position:absolute;top:"_$G(TOP)_"px;left:"_LEFT_"px;"" "
 W " cellspacing=""0"""
 W " dir="""_$$^%W1DIR_""" ",!
 W ">",!
 Q 
 ;
NODISCST()
 Q +$G(@$$^W4PRM@("NODISCST"))
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
