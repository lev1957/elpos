W4HZMHCV ; [ 24.01.11 11:19 ] [ 12.01.11 18:34 ] [ 08.01.11 16:17 ]
 N (JB,%ARG,%REM)
 S NOM=+$G(%ARG("NOM")) Q:'NOM
 S LKH=$$LKH^W4HZMHC(NOM)
 ;
 S DAT=$$DAT(NOM)
 D KOTHSB(NOM,LKH,DAT)
 ;
 ;W "<table dir="""_$$^%W1DIR_""" width=""40%"" border=""0"" cellspacing=""0"">",!
  ;W "<tr>"
  ; W " <td>"_$$^%W1DICT("DESCRIPTION")_"</td>"
  ; W " <td colspan=""3"">"_$$DESCR(NOM)_"</td>",!
  ;W "</tr>",!
  ;W "<tr>"
  ; W " <td>"_$$^%W1DICT("CUSTOMNAME")_"</td>"
  ; W " <td colspan=""3"">"_$$LKHNAME(NOM)_"</td>",!
  ;W "</tr>",!
  ;W "<tr>"
  ; W " <td>"_$$^%W1DICT("TEL1")_"</td>"
  ; W " <td>"_$$TEL1(NOM)_"</td>",!
  ; W " <td>"_$$^%W1DICT("TEL2")_"</td>"
  ; W " <td>"_$$TEL2(NOM)_"</td>",!
  ;W "</tr>",!
 ;W "</table>",!
 ;
 W "<br />",!
 ;
 D DAF1
 ;
 I '$G(%ARG("PRINT")) W "<br />" D DIVBUT
 Q
 ;
KOTHSB(NOM,LKH,DAT) ;
 D ^W4KOTHSB(NOM,LKH,DAT,"HZMHC")
 Q
 ;
TD W "<td width=""30%"">"
 Q
TDLTR W "<td dir=""LTR"" "_$$^%W1ALIGN
 Q
TDN W "<td>&nbsp;</td>",!
 Q
 ;
DAF1 ;
 N (JB,%ARG,NOM)
 ;
 W "<table id=""TblInvcBd"" dir="""_$$^%W1DIR_""" width=""95%"" border=""1"" cellspacing=""0"">",!
  ;
  D COLST
  ;
  W "<tr>"
  W " <th>"_$$^%W1DICT("TYPE")_"</th>",!
  W " <th width=""50%"">"_$$^%W1DICT("ITEMNAME")_"</th>",!
  W " <th>"_$$^%W1DICT("FOREIGNTYPE")_"</th>",!
  W "</tr>",!
  ;
  F I=1:1:COLST D
  .;;I $$NO($$TYPE(NOM,I)),$$NO($$NAME(NOM,I)),$$NO($$TYPEF(NOM,I)) Q
  .I $$NO($$NAME(NOM,I)) Q
  .W "<tr>"
  .W " <td>"_$$TYPE(NOM,I)_"</td>",!
  .W " <td dir="""_$$DIRNAME^W4HZMHC_""" width=""70%"">"_$$SHOWNAME^W4HZMHC($$NAME(NOM,I))_"</td>",!
  .W " <td dir=""LTR"">"_$$TYPEF(NOM,I)_"</td>",!
  .W "</tr>",!
  ;
  W "</table>",!
  ;
  W "<br />",!
  ;
  W "<table id=""TblTot"" dir="""_$$^%W1DIR_""" width=""70%"" border=""0"">",!
  W "<tr style=""font-size:"_$$^W3FSZ(16)_";color:black"">"
   W "<td "_$$INV^%W1ALIGN_" width=""20%"">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
   D TDLTR W " ><b>"_$J($$SUMTD(NOM),2,2)_"</b></td>"
  W "</tr>",!
  ;
  S AHMAM=$$AHMAM(NOM)_"%"
  W "<tr>"
  W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TAX",AHMAM)_"&nbsp;</td>"
   D TDLTR W " id=""tax""><b>"_$J($$MAM(NOM),2,2)_"</b></td>"
   W "<td></td>"
  W "</tr>",!
  ;
  W "<tr>"
   W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("BEFORETAX")_"&nbsp;</td>"
   D TDLTR W " id=""bftot""><b>"_$J($$SUMTD(NOM)-$$MAM(NOM),2,2)_"</b></td>"
   W "<td></td>"
  W "</tr>",!
  ;
  W "<tr>" D TDN,TDN,TDN W "</tr>",!
  ;
  W "<tr>"
   W "<td>"_$$^%W1DICT("COMMENT")_" : </td>"
   W "<td>"_$$CMNT(NOM)_"</td>"
   W "</tr>",!
  W "</table>",!
  ;
 Q
 ;
DIVBUT ;
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:black",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Edit",$$^%W1DICT("EDIT"),"Edit('"_NOM_"')","color:darkblue",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("New",$$^%W1DICT("CREATENEWDOC"),"NewDoc('"_NOM_"')","color:green",",,,180")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Delete",$$^%W1DICT("DELETE"),"Delete('"_NOM_"')","color:darkred",",,,180")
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
GL ;
 D GL^W4HZMHC
 Q
 ;
COLST S COLST=$$COLST^W4HZMHC
 Q
 ;
TYPE(NOM,SH) ;
 Q $$TYPE^W4HZMHC(NOM,SH)
 ;
TYPEF(NOM,SH) ;
 Q $$TYPEF^W4HZMHC(NOM,SH)
 ;
NAME(NOM,SH) ;
 Q $$NAME^W4HZMHC(NOM,SH)
 ;
DESCR(NOM) ;
 Q $$DESCR^W4HZMHC(NOM)
 ;
LKH(NOM)
 Q $$LKH^W4HZMHC(NOM)
 ;
LKHNAME(NOM) ;
 Q $$LKHNAME^W4HZMHC(NOM)
 ;
TEL1(NOM) ;
 Q $$TEL1^W4HZMHC(NOM)
 ;
TEL2(NOM) ;
 Q $$TEL2^W4HZMHC(NOM)
 ;
AHMAM(NOM) ;
 Q $$AHMAM^W4HZMHC(NOM)
 ;
SUMTD(NOM) ;
 Q $$SUMTD^W4HZMHC(NOM)
 ;
MAM(NOM) ;
 Q $$MAM^W4HZMHC(NOM)
 ;
DAT(NOM) ;
 Q $$DAT^W4HZMHC(NOM)
 ;
CMNT(NOM) ;
 Q $$CMNT^W4HZMHC(NOM)
 ;
IGUL(NOM) ;
 Q $$IGUL^W4HZMHC(NOM)
 ;
NO(RKV) ;
 I $G(RKV)="" Q 1
 I $G(RKV)="&nbsp;" Q 1
 I $G(RKV)["<UNDEF" Q 1
 I $G(RKV)?." " Q 1
 Q 0
 ;
DELETE(PRM) ;
 I $G(PRM)="" Q 0
 D GL
 K @GL@(PRM)
 Q 1
