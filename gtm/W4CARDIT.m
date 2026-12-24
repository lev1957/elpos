W4CARDIT(CODE,PRM) ; [ 25.06.26 08:07 ] [ 05.12.25 06:16 ] [ 24.03.25 16:00 ] 
 N (JB,%ARG,CODE,PRM)
 I $G(PRM)="" S PRM="IN"
 S CODE=$G(CODE)
 D MSD
 N TDWIDTH,TDALIGN,TDDIR
 D PUT^%W3DEB("W4CARDIT","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 K @$$^W4MAIN("TMPPRT")
 ;
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0 I $G(CODE)["NEW" S CODE="",PRNEW=1
 D PUT^%W1PRM("CODE",CODE)
 ;
 W "<div align=""center"">",!
 W "<table id=""TblHeadVw"" class=""hdvw"" width=""100%"" style=""font-size:"_$$^W3FSZ($S(PR800:16,1:18))_""" border=""1"">",!
 W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"
   W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("ITEMCARD")
 W "</td></tr>",!
 W "</table>",!
 ;
 W "<br>",!
 W "<span style='color:red'>"_$$^%W1DICT("FLDMUSTASTR")_"</span>",!
 W "<br><br>",!
 ;
 I $$^W4TABLET=2 G TBLPHONE
 ;
 W "<table width=""90%"" dir="""_$$^%W1DIR_""" border=""0"">",!
 W "<tr>"
  D TDCODE,TDNAME,TDMAZAV
 W "</tr>",!
 W "</table>",!
 ;
 W "<br>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" cellpadding=""14"" width=""90%"" border=""0"" dir="""_$$^%W1DIR_""" >",!
 ;
 W "<tr>"
  D TDGROUP
  D TDDEP
 W "</tr>",!
 ;
 W "<tr>"
  W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("PRICE")_"</td>"
  W "<td colspan=""3"">"
   W "<table width="""_(77-$$1024^W4WDSCR)_"%"" border=""0""><tr>"
    D TDPRICE
    D TDPRICETAW
    D TDPRICEDLV
   W "</tr></table>"
  W "</td>" 
 W "</tr>",!
 ;
 W "<tr>"
  D TDMSK
  D TDDESC
 W "</tr>",!
 ;
 W "<tr>",!
  D TDLINK
  D TDHRA
 W "</tr>",!
 ;
 W "<tr>",!
  D TDPRINT
  D TDCOLOR
 W "</tr>",!
 ;
 W "<tr>",!
  W "<td colspan=""4"">"
   D FLAGS
  W "</td>"
 W "</tr>",!
 ;
 W "</table>",!
 W "<br>",!
 D DIVBUT
 ;
 Q
 ;
 ;
FLAGS ;
 W "<table width=""100%"" ",!
 W " >"
  W "<tr>"
   D TDFLAG("ITEMWITHOUTDISCOUNT","nohnh","PRTBH")
   D TDFLAG("ITEMWITHPASSWORD","psw","PRTMB")
   D TDFLAG("ITEMWITHVARIABLEPRICE","varprc","P1BLRD")
   ;
   D TD
    W $$^%W1DICT("STAY2SALE")_" "
   W "</td>"
   W "<td>"
    W "<input type=""text"" id=""prtend"" size=""6"" onClick=""this.select()"" "
     D
     .I CODE="" Q
     .W " value="""_$G(@$$^W4GL("PRTEND")@($$^W4DZ,CODE))_""" "
     .I $$VIEW W " disabled=""disabled"" "
    W " />"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
TDFLAG(NM,ID,GLNM) ;
 D TD
  W $$^%W1DICT(NM)
 W "</td>"  
 W "<td>"
  W "<input type=""checkbox"" id="""_ID_""" "
   D
   .I CODE="" Q
   .W $S($D(@$$^W4GL(GLNM)@(CODE)):" checked=""checked"" ",1:"")
   .I $$VIEW W " disabled=""disabled"" "
  W " />"
  W "</td>"
 Q
 ;
 ;
DIVBUT ;
 W "<div align=""center"">",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""30%""><tr>",!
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
 .
 . W "<td>"
 .  D ROUNDBUT^%W1JS("rbtlabels",$$^%W1DICT("MDBPC"),"PrintLabels('"_$G(CODE)_"')","color:blue","wh,22")
 . W "</td>"
 .I $G(@$$^W4PRM@("BCPRINT")) D
 ..W "<td>"
 ..     D ROUNDBUT^%W1JS("rbtbcode",$$^%W1DICT("PCBCODE"),"PrintLabels('"_$G(CODE)_"','1')","color:blue","wh,22")
 ..W "</td>"
 ;
 I $G(%ARG("CODE"))?.P W "<td>&nbsp;</td><td>&nbsp;</td>",!
 ;
 W "<td align=""center"">"
  W "<img src=""w3calc.jpg"" alt=""Calculator"" "
  I $$^W4TABLET=2 W "width=""65px"" height=""65px"" "
  W " onClick=""BOCalc('25','80')"" "
  W " style=""cursor:pointer"" />"
 W "</td>",!
 ;
 W "<td>",!
      D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W "</td>"
 W "</tr>",!
 ;
 W "<tr><td colspan=""5"">"
  W "<div id=""meaddat"" style=""display:none"" align=""center"" >"
  W "<table width=""100%"" >",!
   W "<tr>"
     N MEDAT,ADDAT
     S MEDAT=$$^%L1DC($$^W4DZ,1)
     S ADDAT=$$^%L1DC($$^W4DZ,1)
     W $$MEADDAT^W4LHB(MEDAT,ADDAT)
     W "<td>"
      D ROUNDBUT^%W1JS("rbtshowmv",$$^%W1DICT("SHOW"),"ShowMv()","color:darkgreen","wh,22")
     W "</td>",!
   W "</tr>",!
  W "</table>",!
  W "</div>",!
  ;
  W "<div id=""divmdb"" style=""display:none"" >"
  W "<table width=""100%"" >",!
   W "<tr>"
     W "<td colspan=""3"">"
      W $$^%W1DICT("QNLABS")_"&nbsp;"
      W "<input id=""qnlabs"" type=""text"" size=""2"" maxlength=""3"" onFocus=""this.select()"">",!
      W "&nbsp;&nbsp;&nbsp;"
      D ROUNDBUT^%W1JS("prnlabs",$$^%W1DICT("PRINT"),"PrintLabs('"_$G(CODE)_"')","color:darkgreen","wh,22")
     W "</td>",!
   W "</tr>",!
  W "</table>",!
  W "</div>",!
 W "</td></tr>",!
 W "</td></tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
TDCODE ;
 W "<td "_$$^%W1ALIGN
  I $$^W4TABLET=2 W "width=""23%"" "
 W ">"
 W $$ZW_$$^%W1DICT("ITEMCODE")_"&nbsp;"
 I $$VIEW W "<b>"_CODE_"</b></td>" Q
 ;
 I $$^W4TABLET W "</td><td>"
 ;
 W "<div style=""display:inline-flex;align-items:center;position:relative"">"
 D INPC("CODE",$$^W4KF(90),14)
 W $$NBSP^%L1FRM(2)
  W "<img id=""filter"" src=""w3filter.jpg"" "
  ;;I $$^W4TABLET=1 W "style=""position:absolute;top:4px"" "
  W " width="""_$$^W4KF(25)_"px  height="""_$$^W4KF(25)_""" "
 W " "_$$^W4TOUCH_"=""Find('CODE','CODE','PAR')"" >",!
 W $$NBSP^%L1FRM(5)
 D ROUNDBUT^%W1JS("rbtfree",$$^%W1DICT("FREE"),"Free()","color:green","wh,22")
 W $$NBSP^%L1FRM(5)
 D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W "</div>",!
 W "</td>",!
 Q
 ;
TDNAME ;
 I $$^W4TABLET=2 S TDALIGN="right"
 D TD
 W $$ZW_$$^%W1DICT("NAME")_"<br><br>"_$$^%W1DICT("ENGLISHNAME")_"</td>"
 I $$VIEW D  Q
 .N SM S SM=$$NBSP^%L1FRM(3)
 .D TDBOLD W SM_$$H2U^%L1FRM($$NAME(CODE))
 .W "<br><br>"
 .W SM_$$H2U^%L1FRM($$SHEML^W4P(CODE))
 .W "</td>"
 ;
 W "<td>"
  D INP($G(CODE),"NAME",360,50,$$^%W1DIR)
  W "<br><br>"
  D INP($G(CODE),"ENGNAME",360,50,$$^%W1DIR)
 W "<br>"
 Q
 ;
 ;
TDGROUP ;
  S TDWIDTH="15%"
  I $$^W4TABLET=2 S TDWIDTH="20%"
  ;
  D TD W $$^%W1DICT("ITEMSGROUP")_"<br><br>"_$$^%W1DICT("SUBGRNAME")_"</td>"
  ;
  I $$VIEW D TDBOLD D  W "</td>" Q
  .N SUGP S SUGP=$$SUGP(CODE)
  .N SUGP1 S SUGP1=""
  .I SUGP S SUGP1=$G(@$$GLSUGP@(SUGP))
  .W SUGP_" "_$$H2U^%L1FRM(SUGP1)
  .W "<br><br>"
  .W $$H2U^%L1FRM($$TATSUG1^W4P(CODE))
  ;
  D GROUPTD($G(CODE))
  ;
  Q
  ;
  ;
GROUPTD(CODE) ;
  W "<td "
   I $$^W4TABLET=2 W "width=""70%"" colspan=3 "
   I $$^W4TABLET'=2 W "width=""40%"" "
  W ">" 
  W "<select id=""GROUP"" onChange=""ChangeGroup()"">",!
   W "<option value="""">"_$$^%W1DICT("CHOICEDATA")_"</option>",!
   W $$GROUPSEL($G(CODE)),!
  W "</select>",!
  D EDITBUT("GroupEdit()")
  W "<br>",!
  D SUBGROUP
 W "</td>",!
 Q
 ;
GROUPSEL(CODE) ;
 I $G(CODE)="" S CODE=$$GETP^%W1PRM("CODE")
 N SELECTED,SEL
 S SEL=""
 N N S N="" F  S N=$O(@$$GLSUGP@(N)) Q:N=""  D
 .S SELECTED=""
 .I $G(CODE),$$SUGP(CODE)=N S SELECTED=" selected=""selected"""
 .S SEL=SEL_"<option value="""_N_""" "_SELECTED_" >"
 .S SEL=SEL_N_" "_$$H2U^%L1FRM($G(@$$GLSUGP@(N)))
 .S SEL=SEL_"</option>"
 Q SEL
 ;
SUBGROUP ;
  W $$NBSP^%L1FRM(5)
  ;
  N SUGP S SUGP=$$SUGP(CODE)
  W $$NBSP^%L1FRM(3)
   W $$SUBGR^W3PRTIDK(CODE_";"_SUGP)
  Q
  ;
EDITBUT(PRM) ;
 W "<input type=""button"" value="""_$$^%W1DICT("EDIT")_""" "
 W " style=""color:blue"" "
 W " onClick="""_PRM_""" "
 W ">"
 Q
 ;
TDDEP ;
 D TD
  W $$^%W1DICT("DEPARTMENT")
 W "</td>"
 D TDB W " id=""dep"" >"
  W $$H2U^%L1FRM($$DEP1(CODE))
 W "</td>",!
 Q
 ;
TDDESC D TD W $$^%W1DICT("DESCRIPTION")_"</td>"
 W "<td dir="""_$$^%W1DIR_""">"
  W "<textarea cols=""40"" rows=""2"" id=""desc"" "
   I $$VIEW W " disabled=""disabled"" "
  W ">"
   N RKV S RKV=$$RKV($G(CODE),"DESC")
   I $TR(RKV," ","")="&nbsp;" S RKV=""
   W RKV
  W "</textarea>",!
 W "</td>"
 Q
 ;
TDMAZAV ;
 D TD
 W $$^%W1DICT("SHOWINMENU")_"</td><td>"
 W "<input type=""checkbox"" id=""MAZAV"" "
 I $$VIEW W " disabled=""disabled"" "
 W $S($E($$P("MAZAV"))'=0&$G(CODE):" checked=""checked""",1:"")_" />"
 W "</td>",!
 Q
 ;
TDPRICE ;
 I $$VIEW D  Q
 .D TDBOLD W $$H2U^%L1FRM($$PRICE(CODE)),"</td>"
 ;
 W "<td "_$$^%W1ALIGN_" >"
 D INP($G(CODE),"PRICE",$$^W4KF(60),8,$$^%W1DIR)
 Q
 ;
TDPRICETAW ;
 D TD W $$^%W1DICT("PRICETAW")_"</td>"
 I $$VIEW D  Q
 .D TDBOLD W $$H2U^%L1FRM($$PRICETAW(CODE)),"</td>"
 ;
 W "<td>"
 D INP($G(CODE),"PRICETAW",$$^W4KF(60),8,$$^%W1DIR)
 Q
 ;
TDPRICEDLV ;
 D TD W $$^%W1DICT("PRICEDLV")_"</td>"
 I $$VIEW D  Q
 .D TDBOLD W $$H2U^%L1FRM($$PRICEDLV(CODE)),"</td>"
 ;
 W "<td "_$$^%W1ALIGN_" >"
 D INP($G(CODE),"PRICEDLV",$$^W4KF(60),8,$$^%W1DIR)
 Q
 ;
TDMSK ;
 D TD W $$^%W1DICT("SHAKIL")_"</td>"
 W "<td "_$$^%W1ALIGN_" >"
 I $G(CODE)="" W "&nbsp;</td>" Q
 
 N MSK S MSK=$$MSK^W4P(CODE) I MSK="k" S MSK=1
  W "<input type=""checkbox"" id=""MSK"" "
  I $$VIEW W " readonly=""readonly"" "
  W $S(MSK:" checked=""checked"" ",1:"")_" />"
 W "</td>"
 Q
 ;
TDHRA ;
 D TD W $$^%W1DICT("CONNECTCOMMENT")_"</td>"
 I $$VIEW D  Q
 .D TDBOLD W $$H2U^%L1FRM($$HRA(CODE)),"</td>"
 ;
 W "<td>"
 D INP($G(CODE),"HRA",240,36,$$^%W1DIR)
 Q
 ;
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
INP(CODE,RKV,WD,SIZE,DIR,ID) ;
 I $G(ID)="" S ID=RKV
 I '$$VIEW,DIR'="D" D
 .W "<input type=""text"" maxlength="""_SIZE_""""
 .W " style=""width:"_WD
 .I $$^%W1DIR="RTL",RKV'="EMAIL" W ";text-align:right"
 .W """"
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_ID_""""
 .I RKV["PRICE"!(RKV="prtend") W " onFocus=""this.select()"" "
 .W " onChange=""OnChangeInp('"_ID_"')"" "
 .
 .N RKVL S RKVL=$$RKV($G(CODE),RKV,DIR)
 .
 .D
 ..W " value="""_$$H2U^%L1FRM(RKVL)_""""
 .W " />",!
 ;
 I $$VIEW W "<a>"_$$RKV($G(CODE),0)_"<a/>"
 Q
 ;
 ;
INPC(RKV,WD,SIZE) ;
 I '$$VIEW D
 .N CD S CD=$$GET^%W1PRM("CODE")
 .W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 .W " dir=""LTR"" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""""
 .W " onKeyPress=""KeyPress(this,event)"""
 .W " onClick=""this.select()"""
 .W " onChange=""Find('CODE','CODE','PAR')"" >",!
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
 I '$$D(CODE) Q ""
P1 I FLD="CODE" Q $G(CODE)
 ;;W "FLD="_FLD,!
 I $T(@FLD)="" Q ""
 N A,P S A="S P=$$"_FLD_"(CODE)" X A
 Q P
 ;
 ;
SAVE(PRM) ;
 D KILL^%W3DEB("W4CARDIT")
 D PUT^%W3DEB("W4CARDIT","PRM=PRM")
 S MC="CODE~NAME!H~ENGNAME~MAZAV~GROUP~SUBGROUP~PRICE~PRICETAW~PRICEDLV~MSK~DESC!H~LINK~HRA!H~PRINTER~BGCLR~FGCLR~NOHNH~PSW~VARPRC~PRTEND"
 ;
 D ^%W1SV(MC,PRM)
 ;
 S CODE=$TR(CODE," ","")
 I CODE=""!(CODE=0) Q "CODE!D"
 I $$NOCODE(CODE) Q "CODE!D"
 S CODE=$$FUNC^%UCASE(CODE)
 ;
 I '$L(GROUP) Q "GROUP!D"
 ;
 S NAME=$TR(NAME,"\*","/X")
 I NAME?.P Q "NAME!D"
 ;
 S ENGNAME=$TR(ENGNAME,"\*","/X")
 ;
 S @$$GLPAR@(CODE)=NAME
 N SV S SV=0
 D
 .S $P(@$$GLPAR@(CODE),"**",1)=NAME
 .S $P(@$$GLPAR@(CODE),"**",14)=ENGNAME
 .S $P(@$$GLPAR@(CODE),"**",2)=PRICE
 .S $P(@$$GLPAR@(CODE),"**",5)=GROUP
 .S $P(@$$GLPAR@(CODE),"**",15)=SUBGROUP
 .S $P(@$$GLPAR@(CODE),"**",11)=PRINTER
 .S $P(@$$GLPAR@(CODE),"**",12)=BGCLR_"-"_FGCLR
 .S $P(@$$GLPAR@(CODE),"**",13)=HRA
 .I 'MAZAV S @$$^W4GL("W3PAR")@(CODE)=0 S SV=1
 .I MAZAV S @$$^W4GL("W3PAR")@(CODE)=1 S SV=1
 .
 .I PRICETAW'="" S @$$^W4GL("PARTA")@(CODE)=PRICETAW S SV=SV+2
 .I PRICETAW=""!(+PRICETAW=+PRICE) K @$$^W4GL("PARTA")@(CODE)
 .
 .I PRICEDLV'="" S @$$^W4GL("PARMS")@(CODE)=PRICEDLV S SV=SV+4
 .I PRICEDLV=""!(+PRICEDLV=+PRICE) K @$$^W4GL("PARMS")@(CODE)
 .
 .S $P(@$$GLPAR@(CODE),"**",3)=MSK
 .
 .I DESC'="" S @$$^W4GL("L1TIP")@("MTK",CODE,1)=DESC S SV=SV+8
 .I DESC="" K @$$^W4GL("L1TIP")@("MTK",CODE,1)
 .
 .I NOHNH S @$$^W4GL("PRTBH")@(CODE)="" S SV=SV+16
 .I 'NOHNH K @$$^W4GL("PRTBH")@(CODE)
 .I PSW S @$$^W4GL("PRTMB")@(CODE)="" S SV=SV+32
 .I 'PSW K @$$^W4GL("PRTMB")@(CODE)
 .I VARPRC S @$$^W4GL("P1BLRD")@(CODE)="" S SV=SV+64
 .I 'VARPRC K @$$^W4GL("P1BLRD")@(CODE)
 .I PRTEND'="" S @$$^W4GL("PRTEND")@($$^W4DZ,CODE)=PRTEND S SV=SV+128
 ;
 N FGIB S FGIB=$$^W4FGIB
 D ^%S2GLSV($$GLPAR_"("""_CODE_""")",FGIB)
 I (SV#4)\2 D ^%S2GLSV($$^W4GL("PARTA")_"("""_CODE_""")",FGIB)
 I (SV#8)\4 D ^%S2GLSV($$^W4GL("PARMS")_"("""_CODE_""")",FGIB)
 I (SV#16)\8 D ^%S2GLSV($$^W4GL("L1TIP")_"(""MTK"","""_CODE_""")",FGIB)
 I (SV#32)\16 D ^%S2GLSV($$^W4GL("PRTBH")_"("""_CODE_""")",FGIB)
 I (SV#64)\32 D ^%S2GLSV($$^W4GL("PRTMB")_"("""_CODE_""")",FGIB)
 I (SV#128)\64 D ^%S2GLSV($$^W4GL("P1BLRD")_"("""_CODE_""")",FGIB)
 ;
 I $G(@$$^W4PRM@("BOLET")) D ^W4PARMSK
 Q 1
 ;
FREE(CD) ;
 N N
 S:$G(CD)="" CD=1
 F N=CD+1:1 Q:'$D(@$$GLPAR@(N))
 Q N
 ;
VIEW(STAM) ;
 I $G(%ARG("VIEW")) Q 1
 I $G(%ARG("MODE"))="VW" Q 1
 Q 0
 ;
D(CODE) ;
 I $G(CODE)="" Q 0
 Q $D(@$$GLPAR@(CODE))
 ;
NAME(CODE) ;
 Q $$SHEM^W4P(CODE)
 ;
ENGNAME(CODE) ;
 Q $$SHEML^W4P(CODE)
 ;
SUGP(CODE) ;
 Q $$SUG^W4P(CODE)
 ;
DESC(CODE) ;
 Q $$DESC^W4P(CODE)
 ;
HRA(CODE) ;
 Q $$HRA^W4P(CODE)
 ;
 ;
GLPAR(STAM) ;
 Q $$^W4GL("PAR")
 ;
DEP(CODE) ;
 I $G(CODE)="" Q ""
 Q $$DEP^W4P(CODE)
 ;
DEP1(CODE) ;
 Q $$DEP1^W4P(CODE)
 ;
GLDEP(STAM) ;
 Q $$^W4GL("DEP")
 ;
SHOW(CODE) ;
 I $G(CODE)="" Q 0
 Q $P($G(@$$GLPAR@(CODE,1)),"\",6)
 ;
TDNAMETDB ;
 W "<td style=""font-weight:bold"" "
 Q
 ;
TDB ;
 W "<td style=""font-weight:bold"" "
 Q
 ;
TDBOLD ;
 D TDB W ">"
 Q
 ;
TEST(CODE) ;
 I CODE["%60" S CODE=$$RPL^%L1FRM(CODE,"%60","`")
 I $TR(CODE,"`","")?1A.A Q "FIND"
 I $$NOCODE(CODE) Q "FIND"
 S CODE=$$FUNC^%UCASE(CODE)
 I CODE="" Q 0
 I $D(@$$GLPAR@(CODE)) Q 1
 Q 0
 ;
NOCODE(CODE) ;
 I '$$NONUMIT^W4PRM,$TR(CODE,".","")'?1N.N Q 1
 N J,STP,OK S STP="!@#$%^&*()_+=\?'""/>< ",OK=1 ; -- WAS "-" TOO
 F J=1:1:$L(STP) I CODE[$E(STP,J) S OK=0 Q
 Q 'OK
 ;
GLSUGP(STAM) ;
 Q $$^W4GL("PARSUG")
 ;
PRICE(CODE) ;
 I $G(CODE)="" Q ""
 Q $$MH^W4P(CODE)
 ;
PRICETAW(CODE) ;
 I $G(CODE)="" Q ""
 N MH S MH=$G(@$$^W4GL("PARTA")@(CODE))
 ;;I MH="" S MH=$$MH^W4P(CODE)
 Q MH
 ;
PRICEDLV(CODE) ;
 I $G(CODE)="" Q ""
 N MH S MH=$G(@$$^W4GL("PARMS")@(CODE))
 ;;I MH="" S MH=$$MH^W4P(CODE)
 Q MH
 ;
MAZAV(CODE) ;
 I $G(CODE)="" Q ""
 Q $$^W4PRTVW(CODE)
 ;
TDLINK ;
 D TD W $$^%W1DICT("LINK2OTHERITEMS")_"</td>"
 W "<td>"
  N CARDIT S CARDIT=""
  W $$^W4PARLNK($G(CODE))
 W "</td>"
 Q
 ;
TDPRINT ;
 D TD W $$^%W1DICT("PRINTERS")_"</td>"
 N PRINT S PRINT=$$PRINT^W4P(CODE) S:PRINT=""&CODE PRINT="G"
 I $$VIEW D TDB W " dir=""LTR"" "_$$^%W1ALIGN_" >" W PRINT W "</td>" Q
 W "<td>"
 W " <input type=""text"" size=""20"" dir=""LTR"" "
 W " id=""PRINTER"" onMouseOver=""ShowPrinters(this,event)"" "
 W " onMouseOut=""ClosePrinters()"" "
 W "value="""_PRINT_""" />"
 I PRINT="G",$G(CODE) D
 .W "<br><span dir=""LTR"" style=""color:grey"">"_$$GRPRINT^W3PRMDP($$SUG^W4P(CODE))_"</span>",!
 W "</td>",!
 Q
 ;
TDCOLOR ;
 N N S N=$G(CODE)
 D TD W $$^%W1DICT("SHOWCOLOR")_"&nbsp;</td>"
 W "<td>"
  W "<div id=""itclr"" "
  I '$$VIEW W " OnClick=""ItemColor(event,'"_N_"')"" "
  W " align=""right"" "
  W " style=""border:solid 1px grey; text-align:center;background-color:"_$$BGIT(N,1)_";color:"_$$FGIT(N,1)_";font-weight:bold;width:50%;height:100%"
  I '$$VIEW W ";cursor:pointer"""
  W """ "
  W ">PREVIEW</div>"
 W "</td>"
 Q
 ;
BGIT(N,DFLT) ;
 Q $$BGIT^W4P(N,DFLT)
 ;
FGIT(N,DFLT) ;
 Q $$FGIT^W4P(N,$G(DFLT))
 ;
MSD S MSD=$G(%ARG("MSD"))
 I MSD="" S MSD=$$GETP^%W1PRM("MSD")
 Q
 ;
 ; 
TBLPHONE ;
 W "<table width=""90%"" dir="""_$$^%W1DIR_""" border=""0"">",!
 W "<tr>"
  D TDCODE
 W "</tr>",!
 ;
 W "<tr>"
  D TDNAME,TDMAZAV
 W "</tr>",! 
 W "</table>",!
 ;
 W "<br>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" cellpadding=""14"" width=""90%"" border=""0"" dir="""_$$^%W1DIR_""" >",!
 ;
 W "<tr>"
  D TDGROUP
 W "</tr>",!
 ;
 W "<tr>"
  D TDDEP
 W "</tr>",!
 ;
 W "<tr>"
  W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("PRICE")_"</td>"
  D TDPRICE
 W "</tr>",!
 ;
 W "<tr>"
    D TDPRICETAW
 W "</tr>",!
 ;
 W "<tr>"
    D TDPRICEDLV
 W "</tr>"
 ;
 W "<tr>"
  D TDMSK
 W "</tr>",!
 ;
 W "<tr>" 
  D TDDESC
 W "</tr>",!
 ;
 W "<tr>",!
  D TDLINK
 W "</tr>",!
 ;
 W "<tr>"
  D TDHRA
 W "</tr>",!
 ;
 W "<tr>",!
  D TDPRINT
 W "</tr>",!
 ;
 W "<tr>"
  D TDCOLOR
 W "</tr>",!
 ;
 W "<tr>",!
  W "<td colspan=""4"">"
   D FLAGS
  W "</td>"
 W "</tr>",!
 ;
 W "</table>",!
 W "<br>",!
 D DIVBUT
 ;
 Q
 ;
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
