W4TKDOC ; [ 19.04.26 13:35 ] [ 09.04.26 10:58 ] [ 06.01.25 13:13 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 S SPK=$G(%ARG("CODE"))
 ;
 W "<div dir="""_$$^%W1DIR_""">",!
 W "<br><br><br>",!
 D KOT
 W "<br><br>",!
 D LISTTK
 W "</div>",!
 Q
 ;
KOT ;
 W "<table width=""80%"" cellpadding=""3"" border=""0"" style=""padding:10px;border:ridge;2px"" dir="""_$$^%W1DIR_""">",!
  D LINE
  ;
  W "<tr>"
   D SPK
  W "</tr>",!
  W "<tr>"
   D DEP
   D DATE
  W "</tr>",!
  ;
  W "<tr>"
   D HOW
  W "</tr>",!
  ;
  D LINE
  ;
  W "<tr>"
   D BUTTONS
  W "</tr>",!
  ;
  D LINE
 W "</table>",!
 Q
 ;
 ;
BUTTONS ;
 W "<td>&nbsp;</td>"
 D NEWDOC
 W "<td>&nbsp;</td>"
 D BACK
 Q
 ;
 ;
NEWDOC ;
 W "<td>"
   D ROUNDBUT^%W1JS("newdoc",$$^%W1DICT("NEWDOC"),"NewDoc()","color:green","wh,22,,180")
 W "</td>",!
 Q
 ;
BACK ;
 W "<td>"
   D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22,,70")
 W "</td>",!
 Q
 ;
 ;
SPK ;
  W "<td width=""20%""> "
   W $$^%W1DICT("SUPPLCODE")
   D NOMUST
  W "</td>",!
  ;
  W "<td width=""35%"">"
   W "<input type=""text"" tabindex=""1"" id=""supplcd""  maxlength=""14"" "
    W "size=""14"" value="""_$G(SPK)_""" onClick=""this.select()"" "
    W "onKeyUp=""ChangeCd()"" "
    W "onChange=""Find('supplcd','supplcd!','W4SPK')"" >",!
   W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" onClick=""Find('supplcd','supplcd!','W4SPK')"" >",!
  W "  </td>",!
  ;
  W "  <td width=""20%"" >"_$$^%W1DICT("NAME")_"</td>",!
  ;
  W "  <td "_$$^%W1ALIGN_" colspan=""3"" >"
   N SPKNAME S SPKNAME=$$NAME^W4SPK(SPK)
   I $L($G(W4HSB("SPKNAME"))) S SPKNAME=W4HSB("SPKNAME")
   W "<input type=""text"" tabindex=""2"" id=""supplnm"" "
   W " readonly=""readonly"" "_" size=""30"" "
   W " value="""_$$H2U^%L1FRM(SPKNAME)_""">",!
  W "  </td>",!
 Q
 ;
 ;
NOMUST ;
 W " <span style=""color:red;font-size:"_$$^W3FSZ(8)_""">"_$$^%W1DICT("NOMUST")_"</span>"
 Q
 ;
 ;
DEP ;
 W "<td>"
  W $$^%W1DICT("DEPARTMENT")
 W "</td>"
 ;
 N DEP S DEP=$G(%ARG("DEP"))
 I DEP="",$$DELIS^W4PRM S DEP=9
 W "<td>"
  W "<select id=""dep"" >",!
   W "<option value=""0"" >"_$$^%W1DICT("ALLDEPS")_"</option>",!
   S N="" F  S N=$O(@$$^W4GL("MLDEP")@(N)) Q:N=""  D
   .W "<option value="""_N_""" "_$S(+N=DEP:" selected=""selected"" ",1:"")_" >",!
   . W $$H2U^%L1FRM($G(^(N)))
   .W "</option>",!
  W "</select>",!
 W "</td>",!
 Q
 ;
DATE ;
 W "<td>"
  W $$^%W1DICT("TOENDDAY")
 W "</td>",!
 W "<td dir=""LTR"" "_$$^%W1ALIGN_"  >"
  W "<table>",! 
   W "<tr>",!
   W "<td width=""30%"">&nbsp;</td>",!
   W "<td>"
    D
    .N DAT S DAT=$G(%ARG("DAT"))
    .I DAT="" S DAT=$ZD(+$H,"DD.MM.YY")
    .D ^%W1DAT("DAT",DAT)
   W "</td>",!
   W "</tr>",!
  W "</table>",!
 W "</td>",!
 Q
 ;
HOW ;
 W "<td >"_$$^%W1DICT("TYPEITEMSINDOC")_"</td>"
 W "<td>"
  W " <input type=""radio"" name=""how"" "_$S('$G(%ARG("HOW")):"checked=""checked"" ",1:"")_" >"
 W "</td>",!
 ;
 W "<td colspan=""3"">"
 W " <table dir="""_$$^%W1DIR_""">",!
 W "  <tr>"
 ;
 W "   <td>"_$$^%W1DICT("SHOWITEMSINDOCNUM")_"</td>"
 W "   <td>"
  W "    <input type=""radio"" name=""how"" "_$S($G(%ARG("HOW"))=1:"checked=""checked"" ",1:"")_" >"
 W "   </td>",!
 W "   <td>"_$$^%W1DICT("SHOWITEMSINDOCAB")_"</td>"
 W "   <td>"
  W "    <input type=""radio"" name=""how"" "_$S($G(%ARG("HOW"))=2:"checked=""checked"" ",1:"")_" >"
 W "   </td>",!
 W "  </tr>",!
 W " </table>",!
 W "</td>",!
 Q
 ;
 ;
LISTTK ;
 N DOCLIST
 S DOCLIST=$$^%W1DICT("TKDOCLIST")
 N SHOWKIND S SHOWKIND=$G(%ARG("SHOWKIND"))
 I 'SHOWKIND S SHOWKIND=1
 S ONCLICKSHOW=" onClick=""OnClickShow(this)"" "
 S BORDER="border:solid gray 1px"
 ;
 S WD="30%"
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr>"
 W " <td width="""_WD_""">"
  W "&nbsp;"
 W " </td>",!
 W " <td"
 W "  style=""color:black;font-size:"_$$^W3FSZ(14)
 W """>"_DOCLIST_"</td>"
 W " <td width=""3%"">&nbsp;</td>",!
 W " <td>"
 I '$G(PRINT) D
 .D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"PrintDocs()","color:blue","wh,22")
 W " </td>",!
 W "</tr>",!
 W "</table>",!
 ;
 D RADIOSHOW^W4LHB
 ;
 W "<table width=""84%"">",!
  W "<tr>",!
   W " <td align=""center"" >",!
    D ROUNDBUT^%W1JS("Show",$$^%W1DICT("SHOW"),"ShowListDocs()","color:green","wh,22")
   W " </td>",!
  W "</tr>",!
 W "</table>",!
 ;
 N WDT S WDT=98
 W "<table id=""listinvoices"" border=""1""  width="""_WDT_"%"" "
 W "cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 ;
 D LISTKOT
 ;
 N DT,CODDOC,SPK,NOM,ENDCYC
 N DIR S DIR=$$^W4GL("W4INPDIR")
 ;
 N MAX,SH
 S MAX=$$SHOWLAST^W4LHB
 I $G(PRINT) S MAX=99999999
 S CODDOC="ITK"
 ;
 S ENDCYC=0,SH=0
 S GL=$$GL^W4TKDOC1
 S NOM="" F  S NOM=$O(@GL@(NOM),-1) Q:NOM=""  D  Q:ENDCYC
 .D LINETK(NOM)
 ;
 W "</table>",!
 Q
 ;
 ;
LISTKOT ;
 W "<tr>"
  W "<th width=""12%"">"
   W $$^%W1DICT("NUMBEROFDOC")
  W "</th>"
  W "<th width=""12%"">"
   W $$^%W1DICT("TODATE")
  W "</th>"
  W "<th width=""20%"">"
   W $$^%W1DICT("SUPPLIER")
  W "</th>"
  W "<th width=""18%"">"
   W $$^%W1DICT("DEPARTMENT")
  W "</th>"
  W "<th>"
   W $$^%W1DICT("COMMENT")
  W "</th>"
 W "</tr>",!
 Q
 ;
LINETK(NOM)
 D ^W4HSBGET(NOM,"ITK",0)
 I $G(W4HSB("DT")),$G(MEDAT),$G(ADDAT),W4HSB("DT")<$$^%L1DC(MEDAT,3)!(W4HSB("DT")>$$^%L1DC(ADDAT,3)) Q
 I $L($G(CONTENT)),W4HSB("COMMENT")'[$$INVH^%L1FRM(CONTENT) Q
 ;
 W "<tr onClick=""ShowDoc('"_NOM_"')"" style=""cursor:pointer"">",!
  W "<td "
  I NOM=$$GETP^%W1PRM("LHBCUR") W " style=""border:solid 2px brown"" "
  W ">"_NOM_"</td>"
  W "<td>"_W4HSB("TODATE")_"</td>"
  W "<td>"_W4HSB("SPK")_" "_$$H2U^%L1FRM(W4HSB("SPKNAME"))_"</td>"
  W "<td>"_W4HSB("DEP")_" "_$$H2U^%L1FRM(W4HSB("DEPNAME"))_"</td>"
  W "<td>"_$S($L(W4HSB("COMMENT")):$$H2U^%L1FRM(W4HSB("COMMENT")),1:"&nbsp;")_"</td>"
 W "</tr>",!
 S SH=SH+1 I SH>MAX S ENDCYC=1
 Q
 ;
W4LKH(STAM) ;
 Q +$$^W4LKH
 ;
LINE ;
 W "<tr><td></td><td></td></tr>",!
 Q
 ;
DIR ;
 S DIR=$$^W4GL("W4INPDIR")
 Q
 ;
INIT ;
 I $G(%ARG("FIRST")) D
 .D KILL^%W1PRM("DAT")
 .D KILL^%W1PRM("LHBCUR")
 .D PUT^%W1PRM("DOC","ITK")
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 Q
 ;
VLDDAT(DAT) ;
 N DT S DT=$$^%L1DC(DAT,3)
 I DT<($H-365) Q 0
 I DT>$H Q 0
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
