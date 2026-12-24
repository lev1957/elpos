W4ORLS(DOC,ORG,DAT) ; [ 16.03.23 12:58 ] [ 08.01.19 04:12 ] [ 06.01.19 21:35 ] 
 N (JB,%ARC,%REM,DOC,ORG,DAT)
 S SUG="O",GLD=$$^W4GL("W4ORDD")_"("""_ORG_""")",GL=$$^W4GL("W4ORD")
 ;
 I DOC="HZMH" S GLD=$$^W4GL("W4DIR")_"(""HZMH"")",GL=$$^W4GL("W4DOC")
 ;
 I ORG["_I" S ORG=$P(ORG,"_I"),SUG="I",DOC="IHZ",W4INP=$$^W4GL("W4INP")
 ;
 S TODOC=$$GETP^%W1PRM("DOC")
 ;
 W "<div align=""center"">",!
 W "<span style=""font-weight:bold"">"
 ;
 I SUG="I" D
  .S ORG1=$$NAME^W4SPK(ORG)
  .W $$^%W1DICT("SUPPLORDERLIST",ORG_"<>"_ORG1)
 ;
 I SUG="O" D
  .S ORG1=$$LKH^W4L(ORG)
  .N NMDOC S NMDOC="CUSTORDLIST"
  .I DOC="HZMH" S NMDOC="PRICEOFFERSLIST"
  .W $$^%W1DICT(NMDOC,ORG_"<>"_ORG1)
  ;
 W "</span>",!
 W "<br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""60%"">"
 W " <tr>"
 W "  <th>"_$$^%W1DICT("ORDERNUMBER")_"</th>"
 W "  <th>"_$$^%W1DICT("TODATE")_"</th>"
 W "  <th>"_$$^%W1DICT("ISSUETIME")_"</th>"
 W "  <th>"_$$^%W1DICT("SUM")_"</th>"
 W "  <th>"_$$^%W1DICT("SHOW")_"</th>"
 W "  <th>"_$$^%W1DICT("CHOICE")_"</th>"
 W "</tr>"
 ;
 I SUG="I" S N="" F  S N=$O(@W4INP@(ORG,DOC,N)) Q:N=""  D HZG(ORG,DOC,N)
 I SUG="O" S N="" F  S N=$O(@GLD@(N)) Q:N=""  D
 .N BLN
 .I $$NOMDOC^W4BLNORD(N) S BLN=$$ORDV^W4BLNORD(ORG,N) Q:BLN'?.P
 .D HZG(ORG,DOC,N)
 ;
 W "</table>",!
 ;
 W "<br>"
  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 W "</div>",!
 Q
 ;
 ;
HZG(ORG,DOC,NUMBER) ;
 N N
 I $$^W4DOCDEL(DOC,NUMBER) Q
 ;
 S N=""
 I SUG="I" S N=NUMBER
 ;
 I SUG="O" D  Q:'N
 .I DOC="HZ" S N=$$^W4ORDD(ORG,NUMBER) Q
 .S N=$G(@GLD@(NUMBER))
 ;
 D ^W4HSBGET(N,DOC,ORG)
 ;
 I SUG="I",$L(TODOC),$D(@W4INP@(ORG,DOC,N,TODOC)) Q
 I SUG="I",ORG'=$G(W4HSB("SPK")) Q
 ;
 I SUG="O",$G(W4HSB("NHB")) Q
 I SUG="O",$TR(ORG,"-","")'=$TR($G(W4HSB("LKH")),"-","") Q
 ;
 I $G(W4HSB("DT"))>$$^%L1DC(DAT,3) Q
 I $G(W4HSB("PRKUP"))="" S W4HSB("PRKUP")=1 ; -- 14/12/16 *** LEV
 ;
 I SUG="O",$$GETP^%W1PRM("PRKUP")=1,'$G(W4HSB("PRKUP")) Q
 I SUG="O",$$GETP^%W1PRM("PRKUP")=0,$G(W4HSB("PRKUP")) Q
  ;
 W " <tr id=""tr"_N_""" >"
  W "<td id=""td"_N_""" "
  I +NUMBER=+$$GETP^%W1PRM("DOCVWNUMBER") D
  .W "style=""border:2px brown solid"" "
  W ">"_NUMBER
   I $$NOMDOC^W4BLNORD(NUMBER) D
   .N BLN S BLN=$$ORDV^W4BLNORD(ORG,NUMBER) Q:BLN?.P
   .W " [ "_$$H2U^%L1FRM(BLN)_" ]"
  W "</td>"
  W "<td>"_$G(W4HSB("TODATE"))_"</td>"
  W "<td>"_$G(W4HSB("ISSUETIME"))_"</td>"
  W "<td>"_$G(W4HSB("TOT"))_"</td>"
  ;
  W "<td align=""center"">"
   W "<input type=""button"" value="""_$$^%W1DICT("SHOW")_""" "
   I SUG="I" D
   . W " "_$$^W4TOUCH_"=""ShowSupplOrd('"_ORG_"','"_N_"')"" >"
   I SUG="O" D
   . W " "_$$^W4TOUCH_"=""ShowCustOrd('"_ORG_"','"_NUMBER_"','"_DOC_"')"" >"
  W "</td>",!
  ;
  W "<td align=""center"">"
   W "<input type=""button"" value="""_$$^%W1DICT("CHOICE")_""" "
    W " onClick=""Choice('"_NUMBER_"')"" "
   W " />"
  W "</td>",!
 W "</tr>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
