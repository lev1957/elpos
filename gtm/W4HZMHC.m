W4HZMHC ; [ 26.03.16 09:31 ] [ 29.09.15 10:28 ] [ 25.07.11 09:34 ] 
 N (JB,%ARG,%REM)
 S NOM=+$G(%ARG("NOM"))
 I NOM,$G(%ARG("LKH"))'=$$LKH(NOM) S %ARG("NEWCUST")=1
 S LKH=$$GETLKH(NOM)
 S DAT=$$DAT(NOM)
 D GL K @$$^W4MAIN("TMPHD")
 ;
 I $G(%ARG("FIRST")),NOM D
 .K @$$^W4MAIN("TMPHM")
 .S I="" F  S I=$O(@GL@(NOM,I)) Q:I=""  I I?1N.N D
 ..M @$$^W4MAIN("TMPHM")@(I)=@GL@(NOM,I)
 ;
 I $G(NOM) D
 .W "<br />",!
 .W " <span style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""" >"
 .  W $$^%W1DICT("PRCOFRNMB")_" "_NOM
 .  I $G(%ARG("NEWDOC")) D
 .  .W " - "_$$^%W1DICT("COPY2NEWDOC")
 .W "</span>",!
 .W "<br />",!
 ;
 D CUSTCARD^W4LHB(LKH)
 ;
 ;;D KOTHSB(NOM,LKH,DAT)
 ;
 ;;W "<span style=""font-weight:bold;font-size:"_$$^W3FSZ(18)_""">"_$$^%W1DICT("HZMH")_"</span>",!
 ;
 W "</table>",!
 W "<br/>"
 ;
 D DESCKOT
 ;
 D DAF1
 ;
 I $G(%ARG("NEWDOC")),NOM D
 .S @$$^W4MAIN("TMPHD")=$G(@GL@(NOM))
 .K %ARG("NOM") S NOM=0
 ;
 W "<br/>"
 ;
 D DIVBUT
 Q
 ;
KOTHSB(NOM,LKH,DAT) ;
 D ^W4KOTHSB(NOM,LKH,DAT,"HZMHC")
 Q
 ;
DIVBUT ;
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDPRINT"),"Submit('"_NOM_"')","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
TD W "<td width=""30%"">"
 Q
TDLTR W "<td dir=""LTR"" "_$$^%W1ALIGN
 Q
TDN W "<td>&nbsp;</td>",!
 Q
 ;
 ;
DAF1 ;
 N (JB,%ARG,LKH,DAT,NOM)
 ;
 I '$D(NOM) S NOM=0
 ;
 W "<table id=""TblInvcBd"" dir="""_$$^%W1DIR_""" width=""95%"" border=""1"" cellspacing=""0"">",!
  ;
  W "<tr>"
  W " <th>"_$$^%W1DICT("TYPE")_"</th>",!
  W " <th>"_$$^%W1DICT("FOREIGNTYPE")_"</th>",!
  W " <th>"_$$^%W1DICT("ITEMNAME")_"</th>",!
  W " <th>"_$$^%W1DICT("COSTINGPRICE")_"</th>",!
  W " <th>"_$$^%W1DICT("PROFITPERCENT")_"</th>",!
  W " <th>"_$$^%W1DICT("CLIENTPRICE")_"</th>",!
  W "</tr>",!
  ;
  S COLST=$$COLST
  ;
  N ONCHANGE
  F I=1:1:COLST D
  .S ONCHANGE=" onChange=""OnChange('"_I_"')"" "
  .W "<tr>"
  .W " <td><input type=""text"" size=""12"" "_ONCHANGE_"id=""type"_I_""" maxlength=""12"" value="""_$$TYPE(NOM,I)_"""></td>",!
  .W " <td><input type=""text"" "_ONCHANGE_" dir=""LTR"" "_$$^%W1ALIGN_" size=""12"" id=""typef"_I_""" "
  . ;;W " onKeyUp=""EnglishOnly(event,'typef"_I_"')"" "
  . W "  maxlength=""12"" value="""_$$TYPEF(NOM,I)_"""></td>",!
  .S DIRNAME=$$DIRNAME
  .N NAME S NAME=$$SHOWNAME($$NAME(NOM,I))
  .N KEYUP S KEYUP=""
  .;;I DIRNAME="LTR" S KEYUP=" onKeyUp=""EnglishOnly(event,'name"_I_"')"" "
  .W " <td><input type=""text"" dir="""_DIRNAME_""" "_ONCHANGE_" size=""55"" id=""name"_I_""" size=""60"" maxlength=""60"" "_KEYUP_" value="""_NAME_"""></td>",!
  .W " <td><input type=""text"" dir=""RTL"" "_ONCHANGE_" size=""7"" id=""bft"_I_""" maxlength=""8"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"','1')"" onBlur=""OnChangeSum(this)"" value="""_$$BFTAX(NOM,I)_"""></td>",!
  .W " <td><input type=""text"" dir=""RTL"" "_ONCHANGE_" size=""6"" id=""percent"_I_""" maxlength=""8"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"','1')"" onBlur=""OnChangeSum(this)"" value="""_$J($$PERCENT(NOM,I),2,2)_"""></td>",!
  .W " <td><input type=""text"" dir=""RTL"" "_ONCHANGE_" size=""8"" id=""aft"_I_""" maxlength=""8"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"','2')"" onBlur=""OnChangeSum(this)"" value="""_$$AFTAX(NOM,I)_"""></td>",!
  .W "</tr>",!
  ;
  S MAM=$$MAM(NOM)
  S SHUM=$$SUMTD(NOM)
  ;
  W "<tr>"
  D TDN,TDN
  W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
  D TDLTR W " id=""bftot""><b>"_$J(SHUM-MAM,2,2)_"</b></td>"
  D TDLTR W " >&nbsp;</td>"
  D TDLTR W " id=""aftot""><b>"_$J(SHUM,2,2)_"</b></td>"
  W "</tr>",!
  ;
  G ET
  ;
  S DT=$$^%L1DC(DAT,3)
  S AHMAM=$$AHMAM(NOM)_"%"
  W "<tr>"
  D TDN,TDN,TDN
  W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TAX",AHMAM)_"&nbsp;</td>"
   D TDLTR W " id=""tax""><b>"_$J($G(MAM),2,2)_"</b></td>"
   W "<td></td>"
  W "</tr>",!
  ;
  W "<tr>"
   D TDN,TDN,TDN
   W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("AFTERTAX")_"&nbsp;</td>"
   D TDLTR W " id=""tot""><b>"_$J($G(SHUM),2,2)_"</b></td>"
   W "<td></td>"
  W "</tr>",!
  ;
  W "<tr>"
   D TDN,TDN,TDN
   W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("IGUL")_"&nbsp;</td>"
   D TDLTR W " id=""igul""><b>"_$J($J(SHUM,0,0)-$J($G(SHUM),2,2),2,2)_"</b></td>"
   W "<td></td>"
  W "</tr>",!
  ;
  W "<tr>" D TDN,TDN,TDN
   W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
   D TDLTR W " id=""itot""><b>"_$J($J(SHUM,0,0),2,2)_"</b></td>"
   W "<td></td>"
  W "</tr>",!
  ;
ET ;
  W "</table>",!
  ;
  W "<br /><br />"
  W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
   W $$^%W1DICT("COMMENT")_" : "
   W "<input type=""text"" size=""70"" id=""cmnt"" value="""_$$CMNT(NOM)_""">",!
  W "</div>",!
 Q
 ;
 ;
PUTST(PRM) ;
 N SH,ST,TYPE,TYPEF,NAME,SUMBF,SUMAF
 S SH=$P(PRM,";") I 'SH Q 0
 S ST=$P(PRM,";",2)
 S TYPE=$$INVH^%L1FRM($$CNWEB^%L1FRM($P(ST,"~",1)))
 S TYPEF=$$CNWEB^%L1FRM($P(ST,"~",2))
 S NAME=$$CNWEB^%L1FRM($P(ST,"~",3))
 I $$DIRNAME="RTL" S NAME=$$INVH^%L1FRM(NAME)
 S SUMBF=$P(ST,"~",4)
 S SUMAF=$P(ST,"~",5)
 S PERCENT=$P(ST,"~",6)
 S @$$^W4MAIN("TMPHM")@(SH)=TYPE_"\"_TYPEF_"\"_NAME_"\"_SUMBF_"\"_SUMAF_"\"_PERCENT
 Q 1
 ;
PUT(PRM) ; -- SAVE NEW
 N (JB,%ARG,%REM,PRM)
 D PUT^%W3DEB("W4HZMHC-PUT","PRM=PRM")
 D GL,GLHR S COLST=$$COLST
 ;
 S NOM=$P(PRM,";",1)
 ;
 S LKHDET=$P(PRM,";",2)
 ;
 D IFNEWLKH^W4LHB(LKHDET)
 ;
 D GETDETLKH^W4LHB(LKHDET)
 ;
 S LKH=$$^W4CDLK($P(LKHDET,"~"))
 ;
 S DESCR=$P(PRM,";",3)
 S DESCR=$$CNWEB^%L1FRM(DESCR)
 S DESCR=$$INVH^%L1FRM(DESCR)
 ;
 S HRA=$P(PRM,";",4)
 S HRA=$$CNWEB^%L1FRM(HRA)
 S HRA=$$INVH^%L1FRM(HRA)
 ;
 I 'NOM S NUMBER=$$LASTNOM+1
 I NOM D
 .S NUMBER=NOM
 .K @GL@(NUMBER)
 ;
 S (SSUMBF,SSUMAF)=0
 L +@GL@(NUMBER):1
 ;
 N TMPHM S TMPHM=$$^W4MAIN("TMPHM")
 S SH="" F  S SH=$O(@TMPHM@(SH))  Q:SH=""  I SH?1N.N D
 .N ST S ST=$G(^(SH))
 .S SUMBF=$P(ST,"\",4),SSUMBF=SSUMBF+SUMBF
 .S SUMAF=$P(ST,"\",5),SSUMAF=SSUMAF+SUMAF
 ;
 S IGUL=$J($J(SSUMAF,0,0)-$J(SSUMAF,2,2),2,2)
 S SUMTD=$J(SSUMAF,0,0)
 ;
 S SH="" F  S SH=$O(@TMPHM@(SH))  Q:SH=""  I SH?1N.N D
 .S @GL@(NUMBER,SH)=$G(@TMPHM@(SH))
 ;
 S AHMAM=$$AHMAM(0)
 S MAM=SUMTD*AHMAM/(100+AHMAM)
 S MAM=$J(MAM,2,2)
 ;
 S @GL@(NUMBER)=DESCR_"\"_W4LKH1_"\"_W4TEL_"\"_W4PELE_"\"_AHMAM_"\"_SUMTD_"\"_MAM_"\"_$ZD($H,"DD.MM.YY")_"\"_HRA
 S $P(@GL@(NUMBER),"\",10)=IGUL
 S $P(@GL@(NUMBER),"\",11)=W4FAX
 S $P(@GL@(NUMBER),"\",12)=LKH
 D ^%S2GLSV(GL_"("_NUMBER_")",$$^W4FGIB)
 L -@GL@(NUMBER)
 ;
 S @$$^W4GL("W4HZMHC")@(LKH,NUMBER)=$H
 D ^%S2GLSV($$^W4GL("W4HZMHC")_"("""_LKH_""","""_NUMBER_""")",$$^W4FGIB)
PUTE ;
 K @$$^W4MAIN("TMPHM")
 Q NUMBER
 ;
GL ;
 S GL=$$^W4GL("HZMHC")
 Q
 ;
GLHR ;
 S GLHR=$$^W4GL("HZMHC")_"(NUMBER,""CMNT"")"
 Q
 ;
COLST(STAM) Q 25
 ;
TYPE(NOM,SH) ;
 D GL
 N ST S ST=$G(@GL@(NOM,SH))
 Q $$H2U^%L1FRM($P(ST,"\",1))
 ;
TYPEF(NOM,SH) ;
 D GL
 N ST S ST=$G(@GL@(NOM,SH))
 Q $P(ST,"\",2)
 ;
NAME(NOM,SH) ;
 D GL
 N ST S ST=$G(@GL@(NOM,SH))
 Q $P(ST,"\",3)
 ;
BFTAX(NOM,SH) ;
 D GL
 N ST S ST=$G(@GL@(NOM,SH))
 Q $P(ST,"\",4)
 ;
PERCENT(NOM,SH) ;
 N PERCENT
 D GL
 N ST S ST=$G(@GL@(NOM,SH))
 S PERCENT=$P(ST,"\",6)
 N BFTAX S BFTAX=$$BFTAX(NOM,SH)
 I 'PERCENT,'NOM!'BFTAX S PERCENT=$G(@$$^W4PRM@("PROFIT"))
 I 'PERCENT,NOM,BFTAX D
 .S PERCENT=$$AFTAX(NOM,SH)/$$BFTAX(NOM,SH)
 .S PERCENT=PERCENT*100/(100+$$MAMD^W4L($$^%L1DC($$DAT(NOM),3)))
 .S PERCENT=$J((PERCENT-1)*100,2,2)
 Q PERCENT
 ;
AFTAX(NOM,SH) ;
 D GL
 N ST S ST=$G(@GL@(NOM,SH))
 Q $P(ST,"\",5)
 ;
LASTNOM(STAM)
 Q $O(@GL@(999999),-1)
 ;
DESCR(NOM) ;
 Q $$H2U^%L1FRM(DSCR(NOM)) ;
 ;
DSCR(NOM) ;
 I '$G(NOM) Q ""
 D GL
 Q $P($G(@GL@(NOM)),"\",1)
 ;
LKH(NOM) ;
 I '$G(NOM) Q ""
 D GL
 N LKH
 S LKH=$P($G(@GL@(NOM)),"\",12)
 I LKH="" D
 .S LKH=$$^W4CDLK($$TEL1(NOM))
 Q LKH
 ;
LKHNAME(NOM) ;
 Q $$H2U^%L1FRM($$LKHNM(NOM))
 ;
LKHNM(NOM)
 I '$G(NOM) Q ""
 D GL
 Q $P($G(@GL@(NOM)),"\",2)
 ;
TEL1(NOM) ;
 I '$G(NOM) Q ""
 D GL
 Q $P($G(@GL@(NOM)),"\",3)
 ;
TEL2(NOM) ;
 I '$G(NOM) Q ""
 D GL
 Q $P($G(@GL@(NOM)),"\",4)
 ;
AHMAM(NOM) ;
 I '$G(NOM) Q $G(@$$^W4PRM@("MAM"))
 D GL
 Q $P($G(@GL@(NOM)),"\",5)
 ;
SUMTD(NOM) ;
 I '$G(NOM) Q ""
 D GL
 Q $P($G(@GL@(NOM)),"\",6)
 ;
MAM(NOM) ;
 I '$G(NOM) Q ""
 D GL
 Q $P($G(@GL@(NOM)),"\",7)
 ;
DAT(NOM) ;
 I '$G(NOM) Q $ZD($H,"DD.MM.YY")
 D GL
 Q $P($G(@GL@(NOM)),"\",8)
 ;
CMNT(NOM) ;
 I '$G(NOM) Q ""
 D GL
 Q $$H2U^%L1FRM($P($G(@GL@(NOM)),"\",9))
 ;
IGUL(NOM) ;
 I '$G(NOM) Q ""
 D GL
 Q $P($G(@GL@(NOM)),"\",10)
 ;
DIRNAME()
 Q $$DIRNAME^W3PRM
 ;
SHOWNAME(NAME) ;
 I $$DIRNAME="RTL" Q $$H2U^%L1FRM(NAME)
 Q NAME
 ;
DESCKOT ;
 W "<table dir="""_$$^%W1DIR_""" width=""40%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td>"_$$^%W1DICT("DESCRIPTION")_"</td>"
   W " <td colspan=""3""><input type=""text"" size=""38"" id=""descr"" value="""_$$DESCR(NOM)_"""></td>",!
  W "</tr>",!
  ;
  ;D OLDKOT
 ;
 W "</table>",!
 W "<br />",!
 Q
 ;
OLDKOT ;
  W "<tr>"
   W " <td>"_$$^%W1DICT("CUSTOMNAME")_"</td>"
   W " <td colspan=""3""><input type=""text"" size=""38"" id=""lkh"" value="""_$$LKHNAME(NOM)_"""></td>",!
  W "</tr>",!
  W "<tr>"
   W " <td>"_$$^%W1DICT("TEL1")_"</td>"
   W " <td><input type=""text"" size=""11"" maxlength=""11"" id=""tel1"" value="""_$$TEL1(NOM)_"""></td>",!
   W " <td>"_$$^%W1DICT("TEL2")_"</td>"
   W " <td><input type=""text"" size=""11"" maxlength=""11"" id=""tel2"" value="""_$$TEL2(NOM)_"""></td>",!
  W "</tr>",!
  Q
  ;
GETLKH(NOM) ;
 I $G(%ARG("LKH")) Q %ARG("LKH")
 I $G(NOM) Q $$LKH(NOM)
 Q ""
 
 
