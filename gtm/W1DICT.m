W1DICT ; [ 19.01.26 14:17 ] [ 16.06.17 12:57 ] [ 27.11.11 09:02 ] 
 N (JB,%ARG,%REM)
 S LNG1=$G(%ARG("LNG1"))
 S LNG2=$G(%ARG("LNG2"))
 W "<div dir=""LTR"" align=""center"" >",!
 ;
 D ^W4SBMBCK
 ;
 W "<table dir=""LTR"" id=""TblDict"" cellspacing=""1"" width=""90%"" border=""1"">",!
 ;
 W " <tr dir=""LTR"" style=""background-color:brown;color:white;font-weight:bold;text-align:center"">",!
 W "  <td>",!
 W "Index"
 W "  </td>",!
 W "  <td>",!
 D SEL(1)
 W "  </td>",!
 W "  <td>",!
 D SEL(2)
 W "  </td>",!
 W "  <td>",!
 W "Changed"
 W "  </td>",!
 W " </tr>",!
 ;
 I $G(LNG1)=0!($G(LNG1)="") G ETB
 ;
 S N="" F  S N=$O(^W1DICT(N)) Q:N=""  D
 .W " <tr id="""_N_""">",!
 .W "  <td>",!
 .D CODE(N)
 .W "  </td>",!
 .
 .W "  <td id=""vl1"_N_"""",!
 .I LNG1="H" W " align=""right"""
 .W " >"
 .D VL1(N)
 .W "  </td>",!
 .
 .W "  <td>",!
 .D VL2(N)
 .W "    <input type=""text"" id=""vl2"_N_""" maxlength=""80"" size=""60"" value="""_VL2_""" onKeyUp=""Changed('"_N_"')"""
 .I LNG2="H" W "style=""text-align:right;direction:RTL"""
 .W " >"
 .W "  </td>",!
 .
 .W "  <td align=""center"">",!
 .W "    <input type=""checkbox"" name=""chn"" id=""chn"_N_""" disabled=""disabled"" />"
 .W "  </td>",!
 .W " </tr>",!
 W "</table>",!
 ;
 W "<br/>"
 W "<div id=""divbut"">"
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
ETB ;
 W "</table>",!
 W "</div>",!
 Q
CODE(N) ;
 W N,!
 Q
SEL(NOM) ;
 W "<select id=""sel"_NOM_""" onChange=""ShowDict('"_NOM_"')"">",!
 W " <option value=""0"">Choice Dictionary</option>",!
 W " <option value=""H"" "_$$SELECTED("H",NOM)_">Hebrew</option>",!
 W " <option value=""E"" "_$$SELECTED("E",NOM)_">English</option>",!
 W " <option value=""R"" "_$$SELECTED("R",NOM)_">Russian</option>",!
 W "</select>",!
 Q
SELECTED(LNG,NOM) ;
 I @("LNG"_NOM)=LNG Q " selected=""selected"""
 Q ""
VL1(N) ;
 Q:LNG1=""  Q:LNG1=0
 S VL1=$G(^[$$^W3MAIN]W1DICT(N,LNG1))
 I LNG1="H" W $$H2U^%L1FRM(VL1) Q
 I VL1="" W "&nbsp;"
 W VL1
 Q
VL2(N) ;
 S VL2=""
 Q:LNG2=""  Q:LNG2=0
 S VL2=$G(^[$$^W3MAIN]W1DICT(N,LNG2))
 I LNG2="H" S VL2=$$H2U^%L1FRM(VL2)
 I LNG2="R" S VL2=$$CLHT^%L1FRM($$R2U^%L1FRM(VL2))
 Q
SAVE(PRM) ;
 D PUT^%W3DEB("W1DICT-SAVE","PRM=PRM")
 N IND,TXT,LNG
 S IND=$P(PRM,";") Q:IND=""
 S LNG=$P(PRM,";",2) Q:LNG=""
 S TXT=$P(PRM,";",3)
 S TXT=$$CNWEB^%L1FRM(TXT)
 I LNG="H" S TXT=$$INVH^%L1FRM(TXT)
 S ^[$$^W3MAIN]W1DICT(IND,LNG)=TXT
 Q
 
 
