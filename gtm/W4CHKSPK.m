W4CHKSPK ; [ 19.07.20 07:35 ] [ 23.04.20 12:30 ] [ 20.04.20 12:37 ] 
 ;--- INPUT - DAT1,DAT2
 N (JB,%ARG,%REM)
 ;
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) D ASK Q
 ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 ;
 D DIVBUT(1)
 ;
 S DR=1
 ;
 D VRM
 D FRM
 D PC
 W "<br><br>",!
 ;
 ;;D DIVBUT(2)
 K @VRM
 Q
 ;
ASK ;
 W "<div id=""divask"" align=""center"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""98%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td width=""12%"">"
    W "&nbsp;"
   W "</td>"
   W " <td dir=""LTR"">"
    D ^%W1DAT("MEDAT","","<b>&nbsp;"_$$^%W1DICT("FROMDATE")_"&nbsp;</b>")
   W "</td>"
   W " <td dir=""LTR"">"
    D ^%W1DAT("ADDAT","","<b>&nbsp;"_$$^%W1DICT("TODATE")_"&nbsp;</b>")
   W "</td>"
   W "<td width=""2%"">&nbsp;</td>",!
   W " <td>"
    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,80")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,80")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
VRM S VRM=$$^W4MAIN("VRM")
 Q
 ;
FRM ;
 K @VRM
 S NOM="" F  S NOM=$O(@$$^W4GL("W4TSHL")@(NOM)) Q:NOM=""  D FRMTSH(NOM)
 Q
 ;
FRMTSH(NOM) ;
 N (JB,%ARG,NOM,MEDT,ADDT)
 D VRM
 ;
 S SPK=$$SPK^W4PY(NOM) Q:'SPK
 S DATPY=$$PAYMDAT^W4PY(NOM)
 ;
 S N="" F  S N=$O(@$$^W4GL("W4TSHL")@(NOM,"C",N)) Q:N=""  I N?."-"1N.N D
 .S ST=$G(^(N))
 .S DAT=$$DATPR^W4PY(NOM,N)
 .S DT=$$^%L1DC(DAT,3)
 .I DT<MEDT!(DT>ADDT) Q
 .S SUM=$$NETTO^W4PY(NOM,N)
 .I $$MZ^W4PY(NOM) S @VRM@(DT,SPK,NOM,1,"MZ")=SUM
 .S SUGT=$$SUGT^W4PY(NOM)+1 ;;Q:SUGT=1
 .S CHK=$$CHECK^W4PY(NOM,N) S:CHK="" CHK=0
 .S PAD=$$PAD^W4PY(NOM,N) S:CHK="" CHK=0
 .S PADDAT=$$PADDAT^W4PY(NOM,N) S:CHK="" CHK=0
 .I $G(%ARG("MESHUM")),SUM<%ARG("MESHUM") Q
 .I $G(%ARG("ADSHUM")),SUM>%ARG("ADSHUM") Q
 .S @VRM@(DT,SPK,NOM,SUGT,CHK)=SUM_"\"_DATPY_"\"_PAD_"\"_PADDAT
 Q
 ;
SUM(A)
 Q $P(A,"\")
 ;
DT(A)
 Q $$^%L1DC($P(A,"\",7),3)
 ;
CHK(A)
 Q $P(A,"\",6)
 ;
 ;
PC ;
 W "<div align=""center"">",!
 S IL=0,PG=1,RSIZE=37,SHLN=3,SSHLN=0,TOT=0,TOTPD=0,ITRA=0
 D KOT
 ;
 S SSUM=0
 ;
 S DT="" F  S DT=$O(@VRM@(DT)) Q:DT=""  D
 .S FIRST=1
 .W "</tr>",!
 .S ORG="" F  S ORG=$O(@VRM@(DT,ORG)) Q:ORG=""  D
 ..S NOM="" F  S NOM=$O(@VRM@(DT,ORG,NOM)) Q:NOM=""  D
 ...S SUGT="" F  S SUGT=$O(@VRM@(DT,ORG,NOM,SUGT)) Q:SUGT=""  D
 ....S CHK="" F  S CHK=$O(@VRM@(DT,ORG,NOM,SUGT,CHK)) Q:CHK=""  D
 .....S ST=$G(^(CHK))
 .....S SUM=+ST
 .....S DATPY=$P(ST,"\",2)
 .....S PAD=$J($P(ST,"\",3),DR,DR)
 .....I PAD,$$CHECKS=2 Q
 .....I 'PAD,$$CHECKS=1 Q
 .....I FIRST D KOTST S FIRST=0
 .....S PADDAT=$P(ST,"\",4)
 .....S SHLN=SHLN+1
 .....I SHLN>RSIZE,$$PRINT D PAGEBREAK
 .....W "<tr "
 ..... W " style=""color:darkred"" "
 .....W ">"
 .....
 .....W " <td>&nbsp;"_ORG_" "_$$H2U^%L1FRM($$NAME^W4SPK(ORG))_"&nbsp;</td>"
 .....
 .....W " <td>&nbsp;"_$$^W3SHOWTS(SUGT,1)_"&nbsp;</td>"
 .....
 .....W " <td align=""center"" style=""cursor:pointer"
 ..... I SHLN=$$GET^%W1PRM("CASHCUR") W ";border:solid 2px brown"
 .....W """ "
 .....W " onClick=""OnClickTr('"_SHLN_"','"_ORG_"','"_NOM_"')"" "
 .....W ">&nbsp;"_NOM_"&nbsp;</td>"
 .....
 .....W " <td align=""center"" >"_DATPY_"</td>"
 .....
 .....W " <td>&nbsp;"_CHK_"&nbsp;</td>"
 .....
 .....W " <td align=""center"" >"
 ..... D
 ..... .I $$PRINT W $J(SUM,DR,DR) Q
 ..... .W " <input type=""text"" size=""9"" id=""sum"_NOM_"_"_CHK_""" readonly=""readonly"" "
 ..... . W " value="""_$J(SUM,DR,DR)_""" "
 ..... .W " />"
 .....W "</td>"
 .....
 .....S TOT=TOT+SUM,TOTPD=TOTPD+PAD
 .....
 .....I '$$PRINT!$$NOVWPAD D
 ......W " <td align=""center"" >"
 ...... D
 ...... .W " <input type=""checkbox"" id=""padsgn"_NOM_"_"_CHK_""" "
 ...... . W $S(PAD:" checked=""checked"" ",1:"")
 ...... . W " onClick=""ClickPad('"_NOM_"','"_CHK_"')"" "
 ...... .W " />"
 ......W "</td>"
 .....I $$PRINT,$$NOVWPAD Q
 .....
 .....W " <td align=""center"" >"
 ..... D
 ..... .I $$PRINT W $J(PAD,DR,DR) Q
 ..... .W " <input type=""text"" size=""7"" id=""pad"_NOM_"_"_CHK_""" readonly=""readonly"" "
 ..... . W " value="""_$J(PAD,DR,DR)_""" "
 ..... .W " />"
 .....W "</td>"
 .....
 .....W "<td align=""center"" dir=""LTR"" >"
 ..... D
 ..... .I $$PRINT W $S(PAD:PADDAT,1:"") Q
 ..... .S %W1DAT("NODAY")=""
 ..... .;;I $$1024^W4WDSCR S %W1DAT("OLDDAT")=1
 ..... .D ^%W1DAT("paddat"_NOM_"_"_CHK,PADDAT)
 .....W "</td>"
 .....
 .....W " <td align=""center"" >"
 ..... D
 ..... .I $$PRINT W $J(SUM-PAD,DR,DR) Q 
 ..... .W " <input type=""text"" size=""7"" id=""itra"_NOM_"_"_CHK_""" readonly=""readonly"" "
 ..... . W " value="""_$J(SUM-PAD,DR,DR)_""" "
 ..... .W " />"
 .....W "</td>"
 .
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"" >"
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>"_$$^%W1DICT("TOTAL")_"</td>",!
 ;
 D RKV($J(TOT,DR,DR),"darkblue",1)
 I '$$PRINT!$$NOVWPAD D
 .W " <td>&nbsp;</td>",!
 ;
 I $$PRINT,$$NOVWPAD G ETR
 W " <td align=""center"" >"
  D
  .I $$PRINT W $J(TOTPD,DR,DR) Q
  .W " <input type=""text"" size=""7"" id=""totpd"" readonly=""readonly"" "
  . W " value="""_$J(TOTPD,DR,DR)_""" "
  .W " />"
 W "</td>"
 ;
 W " <td>&nbsp;</td>",!
 ;
 W " <td align=""center"" >"
  D
  .I $$PRINT W $J(TOT-TOTPD,DR,DR) Q
  .W " <input type=""text"" size=""7"" id=""itra"" readonly=""readonly"" "
  . W " value="""_$J(TOT-TOTPD,DR,DR)_""" "
  .W " />"
 W "</td>"
ETR ;
 W "</tr>",!
 W "</table>",!
 ;
 I 'SHLN D
 .W "<script>",!
 .W " MsgA('NODATA!')"
 .W "</script>",!
 ;
 W "</div>",!
 ;
 Q
 ;
PAGEBREAK ;
 W "</table>",!
 W "<p style=""page-break-before:always"">",!
 S PG=PG+1
 D KOT
 S SHLN=0
 Q
 ;
KOT ;
 W "<table dir="""_$$^%W1DIR_""" width=""98%"" style=""font-size:"_$$^W3FSZ(12)_";color:black"" >"
 W " <tr>"
 W "  <td width=""15%"">&nbsp;</td>",!
 W "  <td>"_$$^%W1DICT("MEDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_MEDAT_"</td>",!
 W "  <td>"_$$^%W1DICT("ADDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_ADDAT_"</td>",!
 W "  <td width=""15%"">&nbsp;</td>",!
 W "  <td>"_$$^%W1DICT("PAGE")_" : <span "_$$HDSTYLE_">"_PG_"</span></td>",!
 W " </tr>",!
 W "</table>",!
 ;
 W "<br />",!
 ;
 W "<table id=""TblChk"" dir="""_$$^%W1DIR_""" border=""1"" width=""98%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 N WD S WD=$S($$1024:22,1:24)
 W "  <th width="""_WD_"%"">"_$$^%W1DICT("SUPPLNAME")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("PAYMENTKIND")_"</th>"
 W "  <th width=""6%"">"_$$^%W1DICT("PAYMENTNUMBER")_"</th>"
 W "  <th width=""6%"">"_$$^%W1DICT("PAYDATE")_"</th>"
 W "  <th width=""8%"">"_$$^%W1DICT("NCHECK")_"</th>"
 W "  <th width=""8%"">"_$$^%W1DICT("SUM")_"</th>"
 I '$$PRINT!$$NOVWPAD W "  <th width=""6%"">"_$$^%W1DICT("SIGNPAD")_"</th>"
 I '$$PRINT!'$$NOVWPAD D
 .W "  <th width=""8%"">"_$$^%W1DICT("PAD")_"</th>"
 .S WD=$S($$1024:16,1:12)
 .W "  <th width="""_WD_"%"">"_$$^%W1DICT("PADDAT")_"</th>"
 .W "  <th width=""8%"">"_$$^%W1DICT("ITRA")_"</th>"
 W " </tr>",!
 Q
 ;
RKV(RKV,COLOR,IT) ;
 I $G(COLOR)="" S COLOR="black"
 I 'RKV S RKV=""
 I RKV S RKV=$J(RKV,DR,DR)
 S STYLE=" style=""color:"_COLOR
 I RKV<0 S STYLE=" style=""color:red"
 I $G(IT) S STYLE=STYLE_";font-weight:bold"
 S STYLE=STYLE_""""
 W "<td dir=""LTR"" "_$$^%W1ALIGN_" "_STYLE_" >&nbsp;"_RKV_"&nbsp;</td>"
 Q
 ;
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
 ;
DIVBUT(IND) ;
 I $$PRINT Q
 W "<div id=""divbut"_IND_""" >"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""98%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>" 
    W $$^%W1DICT("FROMSUM")_" "
    W "<input type=""text"" id=""meshum"" size=""6"" value="""_$G(%ARG("MESHUM"))_""" />"
   W "</td>"
   W "<td>" 
    W $$^%W1DICT("UNTILSUM")_" "
    W "<input type=""text"" id=""adshum"" size=""6"" value="""_$G(%ARG("ADSHUM"))_""" />"
   W "</td>"
   W "<td>" 
    W $$^%W1DICT("ALLCHECKS")_" "
    W "<input type=""radio"" name=""checks"" value=""0"" onClick=""ClickPadKind('0')"" "_$S('$$CHECKS:"checked=""checked""",1:"")_" />"
   W "</td>"
   W "<td>" 
    W $$^%W1DICT("PADONLY")_" "
    W "<input type=""radio"" name=""checks"" value=""1"" onClick=""ClickPadKind('1')"" "_$S($$CHECKS=1:"checked=""checked""",1:"")_" />"
   W "</td>"
   W "<td>" 
    W $$^%W1DICT("NOPADONLY")_" "
    W "<input type=""radio"" name=""checks"" value=""2"" onClick=""ClickPadKind('2')"" "_$S($$CHECKS=2:"checked=""checked""",1:"")_" />"
   W "</td>"
   W "<td>&nbsp;</td>"
   W " <td>"
    D ROUNDBUT^%W1JS("Show",$$^%W1DICT("SHOW"),"Show()","color:darkgreen",",,,80")
   W "</td>"
   W " <td>"
    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Sbm()","color:green",",,,80")
   W "</td>"
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:blue",",,,80")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,80")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVE(PRM) ; 
 N (JB,%ARG,PRM) 
 S NOM=$P(PRM,";")
 S CHK=$P(PRM,";",2)
 S PAD=$P(PRM,";",3)
 S PADDAT=$P(PRM,";",4)
 S TS=$$^W4GL("W4TSHL")
 S N="" F  S N=$O(@TS@(NOM,"C",N)) Q:N=""  D
 .S A=$G(^(N))
 .I $P(A,"\",4)=CHK D
 ..S $P(@TS@(NOM,"C",N),"\",6)=PAD
 ..S $P(@TS@(NOM,"C",N),"\",7)=PADDAT
 Q
 ;
PRINT(STAM) ;
 Q $G(%ARG("PRINT"))
 ;
CHECKS(STAM) ;
 Q $G(%ARG("CHECKS"))
 ;
KOTST ; 
 I SHLN+4>RSIZE,$$PRINT D PAGEBREAK
 S SHLN=SHLN+3
 W "<tr>",!
 W " <td colspan=""10"" style=""text-align:center;color:darkgreen;font-weight:bold"" >",!
 W "<br>"_$$^%W1DICT("DATEPRAON")_" "_$ZD(DT,"DD.MM.YY")_"<br><br>",!
 W " </td>",!
 W "</tr>",!
 Q
 ;
1024(STAM) ; 
 I $$1024^W4WDSCR!$$^W4TABLET Q 1 
 Q 0 
 ;
NOVWPAD(STAM) ; 
 Q $G(@$$^W4PRM@("NOVWPAD")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
