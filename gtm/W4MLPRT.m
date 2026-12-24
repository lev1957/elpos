W4MLPRT(CODE,PRM) ; [ 25.06.26 08:08 ] [ 05.02.26 11:09 ] [ 21.03.25 12:42 ] 
 ;GROUP\EMHZM\EMSFR\MIN\NKHZM\MAZAV\MHER
 ;  1    2      3    4    5     6    7
 N (JB,%ARG,CODE,PRM)
 I CODE?1"*"1N.E S CODE=$E(CODE,2,20)
 I '$D(@$$GLSPKMHSI^W4SPKMH) D CRGLSPKMHSI^W4SPKMH
 I $G(PRM)="" S PRM="IN"
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W4MLPRT")
 D PUT^%W3DEB("W4MLPRT","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 K @$$^W4MAIN("TMPPRT")
 D PUT^%W1PRM("MLPRT",1)
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W3DEB("W4MLPRT","MSD=MSD")
 ;
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0 I $G(CODE)["NEW" S CODE="",PRNEW=1
 D PUT^%W1PRM("CODE",CODE)
 ;
 W "<div align=""center"">",!
 D ^%W1HD("ITEMCARD")
 W "<span style='color:red'>"_$$^%W1DICT("FLDMUSTASTR")_"</span>",!
 W "<br>",!
 ;
 W "<table width=""90%"" dir="""_$$^%W1DIR_""" border=""0"">",!
 W "<tr>"
  D CODE,NAME,MAZAV
 W "</tr>",!
 W "</table>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" cellpadding=""10"" width=94% border=""0"" dir="""_$$^%W1DIR_""" >",!
 ;
 W "<tr>" D GROUP D EM("EMHZM","EMHZM") W "</tr>",!
 ;
 W "<tr>",!
  D DEP
  D EM("EMSFR","EMSFR")
 W "</tr>",!
 ;
 W "<tr>",!
  D MAM,MLYMIN,MLYRAMA
 W "</tr>",!
 ;
 W "<tr>",!
  D ITRA
  ;;D NKHZM
 W "</tr>",!
 ;
 S (MHL,SPK)=""
 I $G(CODE) D
 .S MHL=$$MHAL(CODE),SPK=$$SPK(CODE)
 ;
 W "<tr>"
  D LASTMHL(MHL)
 W "</tr>",!
 ;
 W "<tr>",!
  D LASTSPK(SPK)
  D SHOWMHEREH($G(CODE))
 W "</tr>",!
 ;
 I $$ONEGLPAR D
 .W "<tr>"
 . D SHOWAHREVAH($G(CODE))
 . D SHOWMHMUMLAZ($G(CODE))
 .W "</tr>",!
 .
 .W "<tr>"
 . D SHOWMHMHIRA($G(CODE))
 . D MISHKAL
 .W "</tr>",!
 ;
 W "<tr>"
  D TD
   W $$^%W1DICT("COMMENT")
 W "</td>"
 W "<td colspan=""3"">"
   W "<input type=""text"" id=""CMNT"" value="""_$$H2U^%L1FRM($$MLCMNT($G(CODE)))_""" size=""80"" />"
  W "</td>"
 W "</tr>",!
 ;
 W "</table>",!
 W "<br>",!
 D DIVBUT(1)
 ;
 I $$GETP^%W1PRM("W4MENU") Q
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" cellpadding=""10"" width=94% border=""0"" dir="""_$$^%W1DIR_""" >",!
 I '$G(CODE) D
 .W "<tr><td>&nbsp;</td></tr>",!
 ;
 I $G(CODE) D
 .W "<tr>"
 . D TDB W " style=""font-size:"_$$^W3FSZ(14)_";text-align:center"" >"
 . W CODE_" "_$$H2U^%L1FRM($$MLNAME(CODE))_"</td>"
 .W "</tr>",!
 ;
 D HISTMH
 ;
 D HIST("INVOICES","IHB")
 ;
 D HIST("DLVDOCS","ITM")
 ;
 D HIST("DLVBACKDOCS","ITZ")
 ;
 D HIST("DEBETINVOICES","IHBZ")
 ;
 D HIST("SUPPLORDERS","IHZ")
 ;
 D HIST("TKDOCS","ITK")
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 W "</table>",!
 W "</div>",!
 D DIVBUT(2)
 W "<br>",!
 ;
 Q
 ;
 ;
DIVBUT(OPT) ;
 W "<div align=""center"">",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"" width=""45%"" >",!
 W "<tr>",!
 I $G(%ARG("CODE"))'?.P D
 . W "<td>"
 .  D ROUNDBUT^%W1JS("rbtcontact",$$^%W1DICT("ITEMMOVEMENTS"),"Movements('"_$G(CODE)_"')","color:blue","wh,22")
 . W "</td>"
 .
 .I $D(@$$GLEZM^W4EZM@(%ARG("CODE")))>9 D
 .. W "<td>"
 ..  D ROUNDBUT^%W1JS("rbtree",$$^%W1DICT("PRODUCTTREE"),"ProductTree('"_$G(CODE)_"')","color:brown","wh,22")
 .. W "</td>"
 .
 .I '$$VIEW D
 .. W "<td>"
 ..      D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"Submit('"_PRNEW_"','"_MSD_"')","color:green","wh,22")
 .. W "</td>",!
 ;
 I $G(%ARG("CODE"))?.P W "<td>&nbsp;</td><td>&nbsp;</td>",!
 ;
 W "<td align=""center"">"
  W "<img src=""w3calc.jpg"" alt=""Calculator"" "
  W " onClick=""BOCalc('25','60')"" "
  W " style=""cursor:pointer"" />"
 W "</td>",!
 ;
 W "<td>",!
      D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W "</td>"
 W "</tr>",!
 ;
 I $G(%ARG("CODE")),$D(@$$GLEZMI^W4EZM@(%ARG("CODE")))>9 D
 .W "<tr>"
 . W "<td>"
 .  D ITEM2TREE(%ARG("CODE"),1)
 . W "</td>"
 . W "<td>"
 .  D ROUNDBUT^%W1JS("showtrmly",$$^%W1DICT("SHOW"),"Show2Tree('treemly')","color:brown","wh,22")
 . W "<td>"
 .  D ITEM2TREE(%ARG("CODE"),0)
 . W "</td>"
 . W "<td>"
 .  D ROUNDBUT^%W1JS("showtrkup",$$^%W1DICT("SHOW"),"Show2Tree('treekup')","color:brown","wh,22")
 . W "</td>"
 .W "</tr>",!
 ;
 W "<tr><td colspan=""4"">"
  W "<div id=""meaddat"" style=""display:none"" >"
  W "<table width=""100%"" >",!
   W "<tr>"
     S MEDAT=$G(%ARG("MEDAT"))
     I MEDAT="" S MEDAT=$G(@$$^%W1GLPRM@("VAL","MEDAT"))
     S ADDAT=$G(%ARG("ADDAT"))
     I ADDAT="" S ADDAT=$G(@$$^%W1GLPRM@("VAL","ADDAT"))
     ;
     W $$MEADDAT^W4LHB(MEDAT,ADDAT)
     W "<td width=""10%"">"
      D ROUNDBUT^%W1JS("rbtshowmv",$$^%W1DICT("SHOW"),"ShowMv()","color:darkgreen","wh,22")
     W "</td>",!
   W "</tr>",!
  W "</table>",!
  W "</div>",!
 W "</td></tr>",!
   W "</table>",!
 Q
 ;
 ;
CODE D TD W $$ZW_$$^%W1DICT("ITEMCODE")_"<br>"
 W "</td>",!
 I $$VIEW D TDBOLD W CODE,"</td>" Q
 ;
 W "<td style=""display:inline-flex"" >"
 D INPC("CODE",120,14)
 W "&nbsp;&nbsp;<img id=""filter"" width="_$$^W4KF(22)_" height="_$$^W4KF(22)_" src=""w3filter.jpg"""
 W " "_$$^W4TOUCH_"=""Find('CODE','CODE','MLPAR')"" >",!
 W "</td>"
 W "<td "_$$^%W1ALIGN_" >"
  D ROUNDBUT^%W1JS("rbtfree",$$^%W1DICT("FREE"),"Free()","color:green","wh,22")
 W "</td>",!
 Q
 ;
NAME D TD W $$ZW_$$^%W1DICT("NAME")_"</td>"
 I $$VIEW D  Q
 .D TDBOLD W $$H2U^%L1FRM($$MLNAME(CODE)),"</td>"
 ;
 W "<td>"
 D INP($G(CODE),"NAME",400,50,$$^%W1DIR)
 Q
 ;
 ;
GROUP D TD W $$^%W1DICT("ITEMSGROUP")_"</td>"
  I $$VIEW D TDBOLD D  W "</td>" Q
  .N SUGP S SUGP=$$MLSUGP(CODE)
  .N SUGP1 S SUGP1=""
  .I SUGP S SUGP1=$G(@$$GLSUGP@(SUGP))
  .W SUGP_" "_$$H2U^%L1FRM(SUGP1)
  ;
  D GROUPTD($G(CODE))
  Q
  ;
GROUPTD(CODE) ;
  W "<td>"
  W "<select id=""GROUP"" onChange=""ChangeGroup()"">",!
   W "<option value="""">"_$$^%W1DICT("CHOICEDATA")_"</option>",!
   W $$GROUPSEL($G(CODE)),!
  W "</select>",!
  W $$EDITBUT1("GroupEdit()")
 W "</td>",!
 Q
 ;
MISHKAL ;
 I '$$ONEGLPAR W "<td>&nbsp;</td><td>&nbsp;</td>" Q
 D TD
   W $$^%W1DICT("WEIGHT")
 W "</td>"
 ;
 W "<td>"
  W "<input type=""checkbox"" id=""WEIGHT"" "
  I $G(CODE) W $S($$MSK^W4P(CODE):"checked=""checked"" ",1:"")
  W " />"
 W "</td>"
 Q
 ;
GROUPSEL(CODE) ;
 I $G(CODE)="" S CODE=$$GETP^%W1PRM("CODE")
 N SELECTED,SEL
 S SEL=""
 N N S N="" F  S N=$O(@$$GLSUGP@(N)) Q:N=""  D
 .S SELECTED=""
 .I $G(CODE),$$MLSUGP(CODE)=N S SELECTED=" selected=""selected"""
 .S SEL=SEL_"<option value="""_N_""" "_SELECTED_" >"
 .S SEL=SEL_N_" "_$$H2U^%L1FRM($G(@$$GLSUGP@(N)))
 .S SEL=SEL_"</option>"
 Q SEL
 ;
EDITBUT(PRM) ;
 W $$EDITBUT1($G(PRM))
 Q
EDITBUT1(PRM) ;
 N ST
 S ST="<input type=""button"" value="""_$$^%W1DICT("EDIT")_""" "
 S ST=ST_" style=""color:blue"" "
 S ST=ST_" onClick="""_PRM_""" "
 S ST=ST_">"
 Q ST
 ;
DEP ;
 D TD
  W $$^%W1DICT("DEPARTMENT")
 W "</td>"
 D TDB W " id=""mldep"" >"
  W $$H2U^%L1FRM($$MLDEP1($$MLDEP(CODE)))
 W "</td>",!
 Q
 ;
EM(PRM,ID) ;
 N TDSPAN S TDSPAN=1 D TD
  W $$^%W1DICT(PRM)
 W "</td>"
 I $$VIEW D TDBOLD D VWEM(CODE,PRM) W "</td>" Q
  ;
 D EMTD($G(CODE),PRM,ID)
 Q
 ;
EMTD(CODE,PRM,ID) ;
 W $$EMTD1(CODE,$G(PRM),$G(ID))
 Q
 ;
EMTD1(CODE,PRM,ID) ;
 N ST
 S ST="<td>"
  S ST=ST_$$SELMIDA1(PRM,ID)
  I '$D(MLPRTB) D
  .S ST=ST_"&nbsp;"
  .S ST=ST_$$EDITBUT1("EmEdit()")
  .I ID="EMSFR" D
  .. S ST=ST_"&nbsp;"
  .. S ST=ST_"<input type=""button"" value="""_$$^%W1DICT("COEFFICIENTSTABLE")_""" "
  .. S ST=ST_" style=""color:green"" "
  .. S ST=ST_" onClick=""ShowKfTbl()"" "
  .. S ST=ST_">"
  ;
 S ST=ST_"</td>"
 Q ST
 ;
 ;
KF(CODE) ;
 N EMHZM S EMHZM=$$P("EMHZM")
 N EMSFR S EMSFR=$$P("EMSFR")
 Q $$MKDM(EMHZM_";"_EMSFR)
 ;
MKDM(PRM) ;
 N EMHZM,EMSFR
 S EMHZM=$P(PRM,";")
 S EMSFR=$P(PRM,";",2)
 S:'EMSFR EMSFR=1
 I 'EMHZM Q 1
 N KF S KF=$G(@$$^W4GL("MLMKDM")@(EMHZM,EMSFR))
 I 'KF D
 .S KF=$G(@$$^W4GL("MLMKDM")@(EMHZM,1))
 .N KF1 S KF1=$G(@$$^W4GL("MLMKDM")@(EMSFR,1))
 .I KF1 S KF=$J(KF/KF1,6,6)
 I 'KF S KF=1
 Q KF
 ;
HISTMH ;
 N CODDOC S CODDOC="MHR"
 I $L($G(CODE)),$D(@$$GLEZM^W4EZM@(CODE)) D  Q
 .I $$GETP^%W1PRM("PRKUP")="" D
 ..W "<tr>"
 .. W "<td align=""center"">"
 ..  D ROUNDBUT^%W1JS("edititemtree",$$^%W1DICT("EDITITEMTREE"),"EditItemTree('"_CODE_"')","color:blue","wh,22")
 .. W "</td>",!
 ..W "</tr>",!
 .
 .W "<tr>"
 . W "<td colspan=""3"">",!
 .  S TO="w4ezmidk.jsp?JB="_JB_"&MAIN="_$G(CODE)_"&VIEW=2&MLPRT=1"
 .  W "<iframe id=""ezm"" "
 .   W "style=""left:50px;height:280px;width:90%;font-size:"_$$^W3FSZ(11)_""" "
 .   W "src="""_TO_""">",!
 .  W "</iframe>",!
 . W "</td>",!
 .W "</tr>",!
 ;
 W "<tr>"
  W "<td style=""width:20%;font-weight:bold"" >"
   W $$^%W1DICT("SUPPLIERPRICES")
  W "</td>",!
  ;
  W "<td width=""40%"">"
   W $$^%W1DICT("LASTPRICE")
   W "&nbsp;"
   W " <input name=""radio"_CODDOC_""" type=""radio"" "
   W " id=""radio"_CODDOC_"0"" checked=""checked"" "
   W ">"
   ;
   W "&nbsp;&nbsp;"
   ;
   W $$^%W1DICT("SHOWHISTORY")
   W "&nbsp;"
   W " <input name=""radio"_CODDOC_""" type=""radio"" "
   W " id=""radio"_CODDOC_"1"" "
   W " onClick=""FullShow('"_CODDOC_"','"_$G(CODE)_"')"" >"
  W "</td>"
  ;
  I '$$VIEW D
  .W "<td align=""center"">"
  . D ROUNDBUT^%W1JS("newpricelist",$$^%W1DICT("NEWPRICELIST"),"NewPriceList()","color:blue","wh,22")
  .W "</td>",!
  ;
 W "</tr>",!
 ;
 W "<tr>"
 W "<td colspan=""3"">",!
  S TO="w4mhspk.jsp?JB="_JB_"&PRT="_$G(CODE)
  I '$$VIEW S TO=TO_"&UPDATE=1"
  W "<iframe id=""mhspk"" "
   W "style=""left:50px;height:120px;width:90%;font-size:"_$$^W3FSZ(11)_""" "
   W "src="""_TO_""">",!
  W "</iframe>",!
 W "</td>",!
 W "</tr>",!
 ;
 Q
 ;
 ;
ITEM2TREE(CODE,PRMLY) ;
 N ID S ID="treekup"
 I $G(PRMLY) S ID="treemly"
 N GLEZMI,QN,CD S GLEZMI=$$GLEZMI^W4EZM
 W "<select id="""_ID_""" style=""font-family:Courier"">",!
  W "<option value="""">"_$$^%W1DICT($S($G(PRMLY):"ITEM2TREEMLY",1:"ITEM2TREEKUP"))_"</option>",!
  N PROD S PROD="" F  S PROD=$O(@GLEZMI@(CODE,PROD)) Q:PROD=""  D
  .I $G(PRMLY),$E(PROD)="K" Q
  .I '$G(PRMLY),$E(PROD)'="K" Q
  .S CD=PROD I $E(PROD)="K" S CD=$E(PROD,2,20)
  .I CD="" Q
  .W "<option value="""_PROD_""">"
  . S QN=$P($G(@$$GLEZM^W4EZM@(PROD,CODE)),"\",4) Q:'QN
  . N MLNAME I $G(PRMLY) S MLNAME=$$MLNAME(CD)
  . I '$G(PRMLY) S MLNAME=$$SHEM^W4P(CD)
  . S MLNAME=$$SPA^%L1FRM(MLNAME)
  . I MLNAME="" S MLNAME="[ my oi` ]"
  . S MLNAME=CD_" "_$$H2U^%L1FRM(MLNAME)_" "_$TR($J("",25-$L(MLNAME)-$L(CD))," ","-")
  . W MLNAME_" : "_$J(QN,5)
  .W "</option>",!
 W "</select>",!
 Q
 ;
HIST(NMD,VD)
 D KOTDOC(NMD,VD)
 ;
 W "<tr>"
 W "<td colspan=""3"" >"
  D SELDOC(VD)
 W "</td>",!
 W "</tr>",!
 Q
 ;
 ;
KOTDOC(NMDOC,CODDOC) ;
 W "<tr>"
  W "<td style=""font-weight:bold"" >"
   W $$^%W1DICT(NMDOC)
  W "</td>",!
  N COLDOC S COLDOC=5
  W "<td>"
   W $$^%W1DICT("SHOWLASTDOCUMENTS",COLDOC)
   W "&nbsp;"
   W " <input name=""radio"_CODDOC_""" id=""radio"_CODDOC_"0"" "
    W " type=""radio"" checked=""checked"" "
    W " >"
    ;
   W $$^%W1DICT("SHOWALLDOCS")
   W "&nbsp;"
   W " <input name=""radio"_CODDOC_""" type=""radio"" id=""radio"_CODDOC_"1"" "
   W " onClick=""FullShow('"_CODDOC_"','"_$G(CODE)_"')"">"
  W "</td>"
 W "</tr>",!
 Q
 ;
FULLSHOW(VD,CODE) ;
 N SHOW S SHOW=""
 D ROUNDBUT^%W1JS("fullshow",$$^%W1DICT("SHOWFULLLIST"),"FullShow('"_VD_"','"_$G(CODE)_"')","color:green","wh,22")
 Q
 ;
MLYMIN ;
 D TD
  W $$^%W1DICT("MLYMINIMUM")
 W "</td>"
 I $$VIEW D  Q
 .D TDBOLD
 . W $$MLMIN(CODE)
 .;;W "</td>",!
 ;
 N NOTD S NOTD=""
 D MLYMINTD($G(CODE),"MIN",$$^%W1ALIGN)
 Q
 ;
MLYMINTD(CODE,ID,ALGN) ;
 W $$MLYMINTD1(CODE,$G(ID),$G(ALGN))
 Q
MLYMINTD1(CODE,ID,ALGN) ;
 N ST
 S ST="<td "_$G(ALGN)_" >"
  S ST=ST_$$INP1($G(CODE),"MIN",50,7,"LTR",$G(ID))
 Q ST
 ;
NBSP(SP)
 Q $$NBSP^%L1FRM(SP)
 ;
 ;
MLYRAMA ;
 ;;W "<td>"
 W $$NBSP(5)
  W $$^%W1DICT("MLYRAMA")
 W $$NBSP(3)
 ;
 I $$VIEW D  Q
 . W "<span style=""font-weight:bold"">"
 .  W $$MLRAMA(CODE)
 . W "</span>",!
 .W "</td>"
 ;
 D MLYRAMATD($G(CODE),"RAMA")
 W "</td>"
 Q
 ;
MLYRAMATD(CODE,ID) ;
 W $$MLYRAMATD1(CODE,$G(ID))
 Q
MLYRAMATD1(CODE,ID) ;
 Q $$INP1($G(CODE),"RAMA",50,7,"LTR",$G(ID))
 ;
NKHZM ;
 D TD
  W $$^%W1DICT("NKHZM")
 W "</td>"
 I $$VIEW D  Q
 .D TDBOLD
 . W $$MLNKHZM(CODE)
 .W "</td>",!
 ;
 D NKHZMTD($G(CODE),"NKHZM",$$^%W1ALIGN)
 Q
 ;
 ;
NKHZMTD(CODE,ID,ALGN) ;
 W $$NKHZMTD1(CODE,$G(ID),$G(ALGN))
 Q
NKHZMTD1(CODE,ID,ALGN) ;
 N ST
 S ST="<td "_$G(ALGN)_" >"
  S ST=ST_$$INP1($G(CODE),"NKHZM",50,7,"LTR",$G(ID))
 S ST=ST_"</td>"
 Q ST
 ;
 ;
MAM ;
 D TD
  W $$^%W1DICT("MAM")
 W "</td>"
 D TDB
  W " id=""mamyn"" "
  W ">"
  D
  .N MAM S MAM=$$MLMAM(CODE)
  .W $$H2U^%L1FRM($$MAM1(MAM))
 W "</td>",!
 Q
 ;
MAM1(MAM)
 I MAM=0 Q "`l"
 Q "ok"
 ;
COMMENT D TD W $$^%W1DICT("COMMENT")_"</td>"
 W "<td dir="""_$$^%W1DIR_""">"
  W "<textarea cols=""40"" rows=""2"" id=""COMMENT"" >"
   N RKV S RKV=$$RKV($C(CODE),"COMMENT")
   I $TR(RKV," ","")="&nbsp;" S RKV=""
   W $$H2U^%L1FRM(RKV)
  W "</textarea>",!
 W "</td>"
 Q
 ;
MAZAV ;
 D TD
 W $$^%W1DICT("ITEMCLOSED")_"</td><td>"
 W "<input type=""checkbox"" id=""MAZAV"" "
 W $S($$P("MAZAV"):" checked=""checked""",1:"")_" />"
 W "</td>",!
 Q
 ;
ITRA ;
 N ITRA S ITRA="&nbsp;"
 D TD
 W $$^%W1DICT("ITRA")_"</td>"
 D ITRATD($G(CODE))
 Q
 ;
ITRATD(CODE) ;
 W "<td dir=""LTR"" "_$$^%W1ALIGN_" >"
 I $G(CODE) D
 .I $$CHNITRA^W3PRM D
 ..W "<button onClick=""ChangeItra('"_CODE_"')"">"_$$^%W1DICT("CHANGEITRA")_"</button>",! 
 ..W $$NBSP^%L1FRM(3)
 .W "<span style=""color:"_$S(ITRA<0:"red",1:"green")
 .W ";font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
 .W $J($$MLITRA(CODE),2,2)_"</span>"
 W "</td>",!
 Q
 ;
LASTSPK(SPK) ;
 D TD N LASTSPK S LASTSPK="&nbsp;"
 W $$^%W1DICT("LASTSPK")_"</td>"
 D TDBOLD
  D
  .I '$G(SPK) W "&nbsp;" Q
  .W SPK_" "_$$H2U^%L1FRM($$NAME^W4SPK(SPK))
 W "</td>",!
 Q
 ;
LASTMHL(MHL) ;
 D TD N LASTMHL S LASTMHL="&nbsp;"
 W $$^%W1DICT("LASTMHL")_"</td>"
 D TDB W " align=""right"" id=""mhal"">"
 D
 .I '$G(MHL) W "&nbsp;" Q
 .W $J(MHL,2,2)
 W "</td>",!
 ;
 W "<td "_$$INV^%W1ALIGN_" >"
  W $$^%W1DICT("LASTMHZ")
 W "</td>",!
 ;
 D TDB W " align=""right"" id=""mhhz"">"
  W $J(MHL*$$KF(CODE),2,2)
 W "</td>",!
 Q
 ;
ZW(STAM) Q "<span style=""color:red"">*</span>"
 ;
TD ;
 W "<td "_$S($D(TDWIDTH):" width="""_TDWIDTH_"""",1:"")
 I $D(TDDIR) W " dir="""_TDDIR_""""
 I $D(TDSPAN) W " colspan="""_TDSPAN_""""
 I $D(TDSTYLE) W " style="""_TDSTYLE_""""
 I $D(TDALIGN) W " align="""_TDALIGN_""""
 I '$D(TDALIGN) W " align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""""
 W " >",!
 K TDSPAN,TDWIDTH,TDALIGN,TDDIR,TDSTYLE
 Q
 ;
INP(CODE,RKV,WD,SIZE,DIR,ID,FSZ) ;
 I $G(ID)="" S ID=RKV
 W $$INP1(CODE,$G(RKV),$G(WD),$G(SIZE),$G(DIR),$G(ID),$G(FSZ)) ;
 Q
 ;
INP1(CODE,RKV,WD,SIZE,DIR,ID,FSZ) ;
 N ST S ST=""
 ;
 I '$$VIEW,DIR'="D" D
 .S ST="<input type=""text"" maxlength="""_SIZE_""""
 .S ST=ST_" style=""width:"_WD
 .I $G(FSZ) S ST=ST_";font-size:"_$$^W3FSZ(FSZ)
 .I $$^%W1DIR="RTL",RKV'="EMAIL" S ST=ST_";text-align:right"
 .S ST=ST_""""
 .S ST=ST_" dir="""_DIR_""" name="""_RKV_""" id="""_ID_""""
 .S ST=ST_" onFocus=""this.select()"" "
 .S ST=ST_" onChange=""OnChangeInp('"_ID_"')"" "
 .
 .N RKVL S RKVL=$$RKV($G(CODE),RKV,DIR)
 .
 .D
 ..I RKV="MHMHIRA" S ST=ST_" value="""_$J(RKVL,2,2)_"""" Q
 ..S ST=ST_" value="""_$$H2U^%L1FRM(RKVL)_""""
 .S ST=ST_" />"
 ;
 I $$VIEW S ST=ST_"<a>"_$$RKV($G(CODE),0)_"<a/>"
 I '$D(NOTD) S ST=ST_"</td>"
 Q ST
 ;
 ;
INPC(RKV,WD,SIZE) ;
 I '$$VIEW D
 .N CD S CD=$$GET^%W1PRM("CODE")
 .W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 .W " dir=""LTR"" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""""
 .W " onKeyPress=""KeyPress(this,event)"""
 .W " onClick=""this.select()"""
 .N SUPER S SUPER=0 ;;I $$SUPER^W3PRM S SUPER=1
 .W " onChange=""Find('CODE','CODE','MLPAR','"_SUPER_"')"" ",!
 .W ">"
 ;
 I $$VIEW W "<a>"_$$RKV($G(CODE),0) ; NOM
 Q
 ;
 ;
RKV(CODE,FLD,DIR)
 N A I $G(FLD)=0 Q ""
 I $$P(FLD)'="",$$D(CODE) Q $$P(FLD)
 I $$P(FLD)'="" Q $$P(FLD)
 Q ""
 ;
 ;
P(FLD)
 I $G(FLD)="" Q ""
 N OK S OK=0
 I $G(CODE)="" Q ""
 I CODE["^" S CODE=$P(CODE,"^")
 I '$$D(CODE) Q ""
P1 I FLD="CODE" Q $G(CODE)
 ;;W "FLD="_FLD,!
 I $T(@("ML"_FLD))="" Q ""
 N A,P S A="S P=$$ML"_FLD_"(CODE)" X A
 Q P
 ;
 ;
SAVE(PRM) ;
 N (JB,%ARG,PRM)
 D KILL^%W3DEB("W4MLPRT")
 D PUT^%W3DEB("W4MLPRT","PRM=PRM")
 S MC="CODE~NAME!H~GROUP~EMHZM~EMSFR~MIN~NKHZM~RAMA~MAZAV~MHMHIRA~WEIGHT~MHAL~CMNT"
 ;
 D ^%W1SV(MC,PRM)
 ;
 ;;S CODE=$TR(CODE," -","")
 S CODE=$TR(CODE," ","")
 I CODE=""!(CODE=0) Q "CODE!D"
 I $$NOCODE(CODE) Q "CODE!D"
 ;
 S CODE=$$FUNC^%UCASE(CODE)
 ;
 I $G(EMHZM)="" Q "EMHZM!D"
 I $G(EMSFR)="" Q "EMSFR!D"
 ;
 N KF S KF=$$NEWKF^W4PRT(EMHZM,EMSFR,1)
 I KF="" Q "NOKFMD;"_$G(@$$^W4GL("MLMIDA")@(EMHZM))_";"_$G(@$$^W4GL("MLMIDA")@(EMSFR))
 I '$L(GROUP) Q "GROUP!D"
 ;
 S NAME=$TR(NAME,"\*","/X")
 I NAME?.P Q "NAME!D"
 ;
 ;;I '$$ONEGLPAR D
 D
 .S @$$GLMLPAR@(CODE)=NAME
 .S $P(@$$GLMLPAR@(CODE,1),"\",1)=GROUP
 .S $P(@$$GLMLPAR@(CODE,1),"\",2)=EMHZM
 .S $P(@$$GLMLPAR@(CODE,1),"\",3)=EMSFR
 .S $P(@$$GLMLPAR@(CODE,1),"\",4)=MIN
 .S $P(@$$GLMLPAR@(CODE,1),"\",5)=NKHZM
 .S $P(@$$GLMLPAR@(CODE,1),"\",6)=MAZAV
 .S $P(@$$GLMLPAR@(CODE,1),"\",8)=RAMA ; -- W4SETMLY
 .S $P(@$$GLMLPAR@(CODE,1),"\",10)=MHAL
 .S $P(@$$GLMLPAR@(CODE,1),"\",12)=$$INVH^%L1FRM(CMNT)
 .
 .D SET^W4IDKMLP(CODE,NAME)
 .
 .I $$ONEGLPAR D
 ..D PUT^W4P(CODE,"WEIGHT",WEIGHT)
 ..D PUT^W4P(CODE,"MH",MHMHIRA)
 ..D PUT^W4P(CODE,"SUG",GROUP)
 ;
 D ^%S2GLSV($$GLMLPAR_"("""_CODE_""")",$$^W4FGIB)
 ;
 I $$ONEGLPAR D ^W4SETNMH(CODE,NAME,MHMHIRA)
 ;
 N TMPPRT S TMPPRT=$$^W4MAIN("TMPPRT")
 ;
 N SP,SPPRC S SP="" F  S SP=$O(@TMPPRT@(CODE,SP)) Q:SP=""  D
 .S SPPRC=$G(^(SP)) Q:SPPRC=""
 .N VL S VL=$J(SPPRC,$$DR,$$DR)
 .S DISCSP=$P(SPPRC,"\",3)
 .S $P(VL,"\",3)=DISCSP
 ;
 K @TMPPRT
 ;
 Q 1
 ;
N(RKV,PR) ;
 I $G(PR)="M"!$L(RKV),RKV'?1N.N Q 0
 Q 1
 ;
FREE(CD) ;
 S CD=$G(CD)
 N N
 F N=CD+1:1 Q:'$D(@$$GLMLPAR@($$^W4CDSUPR(N)))
 Q $$^W4CDSUPR(N)
 ;
VIEW(STAM) ;
 I $G(%ARG("VIEW")) Q 1
 I $G(%ARG("MODE"))="VW" Q 1
 Q 0
 ;
GLMLPAR(STAM) ;
 ;;I $$ONEGLPAR Q $$^W4GL("PAR")
 Q $$^W4GL("MLPAR")
 ;
D(CODE) ;
 Q $D(@$$GLMLPAR@(CODE))
 ;
MLNAME(CODE) ;
 I $G(CODE)="" Q 0
 I $$ONEGLPAR Q $P($G(@$$^W4GL("PAR")@(CODE)),"**")
 N ST S ST=$P($G(@$$GLMLPAR@(CODE)),"**")
 Q $TR(ST,"\*","/X")
 ;
MLSUGP(CODE) ;
 I $G(CODE)="" Q ""
 I $$ONEGLPAR Q $$SUG^W4P(CODE)
 N SUGP S SUGP=$P($G(@$$GLMLPAR@(CODE,1)),"\",1)
 Q SUGP
 ;
 ;
MLDEP(CODE) ;
 I $G(CODE)="" Q ""
 N SUGP S SUGP=$$MLSUGP(CODE)
 I 'SUGP Q ""
 Q $$MLDEPG(SUGP)
 ;
MLDEPG(SUGP) ;
 I $G(SUGP)="" Q ""
 N DEP S DEP=$P($G(@$$GLSUGP@(SUGP,1)),"\")
 I DEP="",$$ONEGLPAR!$$SUPER^W3PRM S DEP=$$DEPG^W4P(SUGP)
 N DEP1 S DEP1=""
 I 'DEP Q ""
 Q DEP
 ;
 ;
MLDEP1(DEP) ;
 I $G(DEP)="" Q ""
 Q $G(@$$GLMLDEP@(DEP))
 ;
GLMLDEP(STAM) ;
 Q $$^W4GL("MLDEP")
 ;
PRMAM(MLDEP)
 I '$G(MLDEP) Q 1
 N PRMAM
 S PRMAM=$P($G(@$$GLMLDEP@(MLDEP,1)),"\") S:PRMAM="" PRMAM=0
 Q PRMAM
 ;
MLMAM(CODE) ;
 I $G(CODE)?.P!($G(CODE)?1"0"."0") Q 1
 I $D(@$$^W4GL("W4NOMAM")@(CODE)) Q 0
 N MLDEP S MLDEP=$$MLDEP(CODE)
 I 'MLDEP Q 1
 N PRMAM
 S PRMAM=$$PRMAM(MLDEP)
 Q PRMAM
 ;
AHMAM(CODE) ;
 I $$MLMAM(CODE) Q $$MAM^W4PRM
 Q 0
 ;
MLITRA(CODE) ;
 Q $$^W4GETMLY(CODE)
 ;
 ;
SELMIDA(PRM,ID) ;
 W $$SELMIDA1($G(PRM),$G(ID))
 Q
SELMIDA1(PRM,ID) ;
 N ST 
 S ST="<select id="""_ID_""" "
   S ST=ST_" onChange=""OnChangeEm('"_ID_"')"" "
  S ST=ST_">"
   S ST=ST_$$SELEM(PRM)
  S ST=ST_"</select>"
 Q ST
 ;
SELEM(PRM) ;
 I $G(CODE)="" S CODE=$$GETP^%W1PRM("CODE")
 N OPT
 S OPT="<option value="""">"_$$^%W1DICT("CHOICEDATA")_"</option>"
 N N,A S N="" F  S N=$O(@$$^W4GL("MLMIDA")@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S OPT=OPT_"<option value="""_N_""" "
 .N PPRM S PPRM=$$P(PRM)
 .I N=PPRM!(N=1&(PPRM="")) S OPT=OPT_" selected=""selected"" "
 .S OPT=OPT_"> "_$$H2U^%L1FRM(A)_"</option>"
 Q OPT
 ;
MLEMHZM(CODE) ;
 I $G(CODE)="" Q ""
 N EMHZM S EMHZM=$$EMHZ^W4PRT(CODE)
 S:EMHZM="" EMHZM=1
 Q EMHZM
 ;
MLEMSFR(CODE) ;
 I $G(CODE)="" Q ""
 N EMSFR S EMSFR=$$EMSFR^W4PRT(CODE)
 S:EMSFR="" EMSFR=1
 Q EMSFR
 ;
MLMIN(CODE) ;
 I $G(CODE)="" Q ""
 S MLMIN=$P($G(@$$GLMLPAR@(CODE,1)),"\",4)
 Q MLMIN
 ;
MLRAMA(CODE) ;
 I $G(CODE)="" Q ""
 S MLRAMA=$P($G(@$$GLMLPAR@(CODE,1)),"\",8)
 Q MLRAMA
 ;
MLNKHZM(CODE) ;
 I $G(CODE)="" Q ""
 Q $P($G(@$$GLMLPAR@(CODE,1)),"\",5)
 ;
MLMAZAV(CODE) ;
 I $G(CODE)="" Q 0
 Q $P($G(@$$GLMLPAR@(CODE,1)),"\",6)
 ;
MLMHER(CODE) ;
 I $G(CODE)="" Q 0
 N MHER S MHER=$P($G(@$$GLMLPAR@(CODE,1)),"\",7)
 I MHER'>0 S MHER=$$MHAL(CODE)
 Q $J(MHER,$$DR,$$DR)
 ;
INPMHAL(CODE) ;
 I $G(CODE)="" Q 0
 S MHAL=$$MHAL(CODE)
 Q $J(MHAL,$$DR,$$DR)
 ;
MLCMNT(CODE) ;
 I $G(CODE)="" Q ""
 Q $P($G(@$$GLMLPAR@(CODE,1)),"\",12)
 ;
TDB ;
 W "<td style=""font-weight:bold"" "
 Q
 ;
TDBOLD ;
 D TDB W ">"
 Q
 ;
SELDOC(VD) ;
 S TO="w4mlhist.jsp?JB="_JB_"&CODE="_$G(CODE)_"&VD="_VD
 W "<iframe id=""HIST"_VD_""" "
  W "style=""left:5%;height:120px;width:90%;font-size:"_$$^W3FSZ(11)_""" "
  W "src="""_TO_""">",!
 W "</iframe>",!
 Q
 ;
TEST(CODE) ;
 I $TR(CODE,"`","")?.A Q "FIND"
 I $$NOCODE(CODE) Q "FIND"
 S CODE=$$FUNC^%UCASE(CODE)
 I $D(@$$GLMLPAR@(CODE)) Q 1
 Q 0
 ;
NOCODE(CODE) ;
 N J,STP,OK S STP="!@#$%^&*()_+=\?'""/>< ",OK=1 ; -- WAS "-" TOO
 F J=1:1:$L(STP) I CODE[$E(STP,J) S OK=0 Q
 Q 'OK
 ;
LIST ;
 N DT,SUG,ORG,NOM,N,A
 I VD="IHB" S DOC="INVOICE"
 I VD="ITM" S DOC="DLVDOC"
 D DEFGLM^W4SETMLY
 S SUG="I"
 ;
 S DT="" F  S DT=$O(@GLML@(CODE,DT),-1) Q:DT=""  D
 .S ORG="" F  S ORG=$O(@GLML@(CODE,DT,SUG,ORG)) Q:ORG=""  D
 ..S NOM="" F  S NOM=$O(@GLML@(CODE,DT,SUG,ORG,VD,NOM),-1) Q:NOM=""  D
 ...S N="" F  S N=$O(@$$^W4GL("W4INP")@(ORG,VD,NOM,N)) Q:N=""  D
 ....S A=$G(^(N)) I $P(A,"\")=CODE D
 .....W "<option value="""_N_""">"
 ..... W $$^%W1DICT(DOC)_" : "_N
 ..... W "&nbsp;&nbsp;"
 ..... W $$^%W1DICT("SUPPLIER")_" : "_ORG_" "_$$H2U^%L1FRM($$NAME^W4SPK(ORG))
 ..... W "&nbsp;&nbsp;"
 ..... W $$^%W1DICT("PRICE")_" : "_$J($P(A,"\",3),2,2)
 ..... W "&nbsp;&nbsp;"
 ..... W $$^%W1DICT("QN")_" : "_$J($P(A,"\",4),2,2)
 .....W "</option>",!
 W "</select>",!
 Q
 ;
VWEM(CODE,PRM) ;
 N EM S EM=$$P(PRM)
 N EM1 S EM1=""
 I EM S EM1=$G(@$$^W4GL("MLMIDA")@(EM))
 W EM," ",$$H2U^%L1FRM(EM1)
 Q
 ;
GLSUGP(STAM) ;
 I $$ONEGLPAR Q $$^W4GL("PARSUG")
 Q $$^W4GL("MLSUGP")
 ;
ONEGLPAR(STAM) ;
 I $$ONEGLPAR^W3PRM Q 1
 Q 0
 ;
MHAL(CODE) ;
 I $G(CODE)="" Q ""
 N MHAL
 I $$MHAL^W3PRM S MHAL=$P($G(@$$GLMLPAR@(CODE,1)),"\",10) Q MHAL
 S MHAL=$J($$MHL(CODE)*(100-$$DISC(CODE))*.01,$$DR,$$DR)
 S $P(@$$GLMLPAR@(CODE,1),"\",10)=MHAL
 Q MHAL
 ;
MHL(CODE) ;
 I $G(CODE)="" Q ""
 N MHAL
 I $D(@$$GLEZM^W4EZM@(CODE))>9,$$MANOT^W4EZM(CODE) D  Q $J(MHAL,$$DR,$$DR)
 .S MHAL=$$TOTALUT^W4EZMIDK(CODE)/$$MANOT^W4EZM(CODE)
 ;
 N A S A=$$^W4MLLAST(CODE,+$H)
 Q $J($P(A,"\"),$$DR,$$DR)
 ;
 ;
DISC(CODE) ;
 N A S A=$$^W4MLLAST(CODE,+$H)
 Q $J($P(A,"\",6),2,2)
 ;
SPK(CODE) ;
 I $G(CODE)="" Q ""
 N A S A=$$^W4MLLAST(CODE,+$H)
 Q $P(A,"\",2)
 ;
AHREVAH(CODE) ;
 I $G(CODE)="" Q ""
 N SUGP S SUGP=$$MLSUGP(CODE) I SUGP="" Q ""
 Q $$AHRVG(SUGP)
 ;
AHRVG(SUGP) ;
 I $G(SUGP)="" Q ""
 N GLSUGP S GLSUGP=$$GLSUGP
 N AHRV I '$$ONEGLPAR S AHRV=$P($G(@GLSUGP@(SUGP,1)),"\",2)
 I $$ONEGLPAR S AHRV=$P($G(@GLSUGP@(SUGP,1)),"\",10)
 Q $J(AHRV,2,2)
 ;
SHOWAHREVAH(CODE)
 D TD
 I $$MHAL^W3PRM D
 . W $$^%W1DICT("COSTINGPRICE")
 .W $$NBSP^%L1FRM(5)
 .D
 ..N VL S VL="" I $G(CODE)'="" S VL=$$INPMHAL(CODE)
 ..W "<input type=""text"" id=""MHAL"" size=""8"" value="""_VL_""" "
 .. W " onFocus=""this.select() "" "
 .. W " onChange=""ChangeMhAl()"" "
 ..W "/>"
 ;
 W $$NBSP^%L1FRM(5)
  W $$^%W1DICT("PROFITPERCENT")
 W "</td>",!
 D TDB W " id=""AH"" >"
 D
 .I $G(CODE)="" W "&nbsp;" Q
 .W $$AHREVAH(CODE)
 W "</td>",!
 Q
 ;
 ;
SHOWMHEREH(CODE) ;
 D TD
  W $$^%W1DICT("VALUEPRICE")
 W "</td>",!
 D TDBOLD
 I $G(CODE)="" W "&nbsp;"
 E  W $$MLMHER(CODE)
 W "</td>",!
 Q
 ;
MHMUMLAZ(CODE) ;
 I $G(CODE)="" Q ""
 N MHAL S MHAL=$$MHAL(CODE)
 N AHRV S AHRV=$$AHREVAH(CODE)
 N AHMAM S AHMAM=$$MAMD^W4L(+$H)
 I '$$MLMAM(CODE) S AHMAM=0
 N MHMUML S MHMUML=$J(MHAL*(100+AHRV)*(100+AHMAM)*.0001,$$DR,$$DR)
 Q MHMUML
 ;
SHOWMHMUMLAZ(CODE) ;
 D TD
  W $$^%W1DICT("RECOMMENDEDPRICE")
 W "</td>",!
 ;
 D TDB
 W ">"
 N VL S VL="" I $G(CODE)'="" S VL=$$MHMUMLAZ(CODE)
 W "<input id=""MUMLAZ"" type=""text"" readonly=""readonly"" " 
  W " size=""8"" "
  W " value="""_VL_""" "
 W "/>"
 W "</td>",!
 Q
 ;
MLMHMHIRA(CODE) ;
 I $G(CODE)="" Q ""
 Q $$MH^W4P(CODE)
 ;
SHOWMHMHIRA(CODE) ;
 S TDSTYLE="font-weight:bold"
 D TD
  W $$^%W1DICT("CLIENTPRICE")
 W "</td>",!
 ;
 W "<td>"
 I $$ONEGLPAR D
 .N FSZ S FSZ=12 I $$SUPER^W3PRM S FSZ=18
 .N NOTD S NOTD="" D INP($G(CODE),"MHMHIRA",160,8,"LTR","",FSZ)
 .W $$NBSP^%L1FRM(5)
 .W "<input type=""button"" value="""_$$^%W1DICT("RECOMMENDED2CUST")_""" "
 . W " onClick=""Recommended2Cust()"" "
 .W " />"
 ;
 I '$$ONEGLPAR D
 .I $L($G(CODE)) W $J($$MH^W4P(CODE),2,2)
 .I '$L($G(CODE)) W "&nbsp;"
 W "</td>",!
 Q
 ;
 ;
CHGR(GR) ;
 N MHAL S MHAL=""
 I GR[";" S MHAL=$P(GR,";",2),GR=$P(GR,";")
 N CODE S CODE=$$GETP^%W1PRM("CODE")
 I MHAL="" S MHAL=$$MHAL(CODE)
 N AH,MUML
 N MLDEP S MLDEP=$$MLDEPG(GR)
 N MAMYN S MAMYN=$$PRMAM(MLDEP)
 N MAM S MAM=0
 I MAMYN S MAM=$$MAM^W4PRM
 ;
 S AH=$$AHRVG(GR)
 S MUML=$J(MHAL*(100+AH)*(100+MAM)*.0001,$$DR,$$DR)
 Q AH_";"_MUML_";"_$S(MLDEP="":"",1:$$CLWEB^%L1FRM($$MLDEP1(MLDEP)))_";"_$$MAM1(MAMYN)
 ;
DR() ; 
 Q 4 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
