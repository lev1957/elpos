W4PTICHA ; [ 04.02.24 15:28 ] [ 28.06.22 11:30 ] [ 27.12.20 15:06 ] 
 N (JB,%ARG,%REM)
 ;
 W "<br /><br />",!
 D DAF1
 ;
 W "<br/>"
 D DIVBUT
 Q
 ;
DIVBUT ;
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
  D DIVBUTTD
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
DIVBUTTD ;
 W "<td"
 W ">"
   D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
 W "</td>"
 W "<td>&nbsp;</td>"
 W "<td "
 W ">"
   D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 W "</td>"
 Q
 ;
TDN W "<td>&nbsp;</td>",!
 Q
 ;
 ;
DAF1 ;
 N (JB,%ARG)
 ;
 D GLTMP,GLTMP1,GETTMP
 ;
 W "<table dir="""_$$^%W1DIR_""" width="""_$$WDTBL_"%"" border=""0"" cellspacing=""0"">",!
 W " <tr>"
 W "<td "
  I $$^W4TABLET=2 W "colspan=""4"" "
 w ">"
  W "<input type=""text"" size=""14"" id=""search"" >"
  W "&nbsp;"
   D ROUNDBUT^%W1JS("srcbut",$$^%W1DICT("SEARCH"),"Search()","color:black",",,,60")
 W "</td>"
 ;
 I $$^W4TABLET=2 W "</tr><tr>"
 ;
 W "  <td>"
 W "  "_$$^%W1DICT("SORTINGPERCODE")_"&nbsp;"
 W "   <input type=""radio"" name=""prsort"" value=""N"" "_$S($$PRSORT="N":" checked=""checked""",1:"")_" onClick=""ChangeSort()"" >"
 W "  </td>"
 ;
 W "  <td>"
 W "  "_$$^%W1DICT("SORTINGPERNAME")_"&nbsp;"
 W "   <input type=""radio"" name=""prsort"" value=""A"" "_$S($$PRSORT="A":" checked=""checked""",1:"")_"onClick=""ChangeSort()"" >"
 W "  </td>",!
 ;
 W "  <td>"
 W "  "_$$^%W1DICT("SHOWCUSTWITHBALANCEONLY")_"&nbsp;"
 W "   <input type=""checkbox"" id=""itra"" "_$S($G(%ARG("ITRA")):"checked=""checked""",1:"")_" onClick=""ChangeShow()"" >"
 W "  </td>",!
 ;
 I $$^W4TABLET=2 W "</tr><tr>"
 ;
 D TDN,DIVBUTTD
 W " </tr>",!
 W "</table>",!
 ;
 W "<br /><br />",!
 W "<table id=""TblPticha"" dir="""_$$^%W1DIR_""" width=""90%"" border=""1"" cellspacing=""0"">",!
  ;
  W "<tr>"
  W " <th width=""20%"">"_$$^%W1DICT("CODE")_"</th>",!
  W " <th width=""40%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>",!
  W " <th width=""15%"">"_$$^%W1DICT("HOVA")_"</th>",!
  W " <th width=""15%"">"_$$^%W1DICT("ZHUT")_"</th>",!
  W " <th >"_$$^%W1DICT("ITRA")_"</th>",!
  W "</tr>",!
  ;
  ;
  S N="",I=0 F  S N=$O(@GLTMP1@(N)) Q:N=""  D
  .N LK S LK=N I N[":" S LK=$P(LK,":",2)
  .N NM S NM=$$NAME(LK)
  .N ITRA S ITRA=$$ITRA(LK)
  .I 'ITRA,$G(%ARG("ITRA")) Q
  .N SRC S SRC=$G(%ARG("SEARCH")) I SRC="" G NM
  .I SRC?1N.N,SRC'=LK Q
  .I SRC?1N.N G NM
  .S SRC=$$INVH^%L1FRM($G(%ARG("SEARCH")))
  .I $L(SRC),(" "_NM_" ")'[(SRC_" ") Q
  .
NM  .N NAME S NAME=$$SHOWNAME(NM)
  .
  .S I=I+1
  .W "<tr id=""trid"_I_""">"
  .W "<td id=""code"_I_""">"_LK_"</td>"
  .W " <td>"_NAME_"</td>"
  .W " <td align=""center""><input type=""text"" size=""8"" id=""hova"_I_""" maxlength=""8"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"')"" value="""_$$HOVA(LK)_"""></td>",!
  .W " <td align=""center""><input type=""text"" style=""color:red"" size=""8"" id=""zhut"_I_""" maxlength=""8"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"')"" value="""_$$ZHUT(LK)_"""></td>",!
  .W " <td dir=""LTR"" align=""right"" id=""itra"_I_""">"_ITRA_"</td>",!
  .W "</tr>",!
  ;
  W "</table>",!
  Q
  ;
PUT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D GLTMP
 S ST=PRM
 S CD=$P(ST,";") Q:CD=""
 S HOVA=$P(ST,";",2)
 S ZHUT=+$P(ST,";",3)
 S @GLTMP@(CD)=HOVA_"*"_ZHUT
 Q
 ;
 ;
SUBMIT(STAM) ; -- SAVE NEW
 N (JB,%ARG,%REM)
 ;
 D GLTMP,GLTMP1
 S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .S ST=$G(^(N)) ;;I '$P(ST,"*"),'$P(ST,"*",2) Q
 .S @$$^W4GL("KLPTCH")@(N)=$P(ST,"*")_"*"_$P(ST,"*",2)_"*"_$$YYMM
 .D ^%S3GLSV($$^W4GL("KLPTCH")_"("""_N_""")",$$^W4FGIB)
 .S @$$^W4GL("KLF")@(N,"KPM",20_$$YYMM)=$P(ST,"*")_"*"_$P(ST,"*",2)
 .D ^%S3GLSV($$^W4GL("KLF")_"("""_N_""")",$$^W4FGIB)
 ;
 K @GLTMP,@GLTMP1
 Q 1
 ;
 ;
GL ;
 S GL=$$^W4GL("KLPTCH")
 Q
 ;
GLTMP ;
 S GLTMP=$$^W4MAIN("TMPPT")
 Q
 ;
GLTMP1 ;
 S GLTMP1=$$^W4MAIN("TMP")
 Q
 ;
NAME(LK) ;
 Q $$LKH^W4L(LK)
 ;
SHOWNAME(NAME) ;
 Q $$H2U^%L1FRM(NAME)
 ;
NUM(RKV)
 I 'RKV Q "&nbsp"
 Q RKV
 ;
SPACE D TDN,TDN,TDN,TDN
 Q
 ;
RED(STAM) ;
 Q "color:red"
 ;
HOVA(LK) ;
 D GLTMP Q $P($G(@GLTMP@(LK)),"*")
 Q
ZHUT(LK) ;
 D GLTMP
 Q $P($G(@GLTMP@(LK)),"*",2)
ITRA(LK) ;
 Q $$HOVA(LK)-$$ZHUT(LK)
 ;
PRSORT()
 Q $$GET^%W1PRM("SORT")
 ;
GETTMP ;
 N SORT,NAME,IND
 S SORT=$$PRSORT
 N N,ST D GLTMP,GLTMP1
 K @GLTMP1
 I $$FIRST K @GLTMP
 S N=999 F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  D
 .I '$$^W4LKH,'$$ISCR^W4L(N) Q
 .S ST=$G(@GLTMP@(N))
 .I $$FIRST S ST=$G(@$$^W4GL("KLPTCH")@(N))
 .S @GLTMP@(N)=ST
 .S IND=N
 .I SORT="A" D
 ..S NAME=$$NAME(N)
 ..S NAME=$$INVH^%L1FRM(NAME)
 ..S IND=$$ENG^%L1FRM(NAME,10)_":"_N
 .S @GLTMP1@(IND)=""
 Q
 ;
FIRST(STAM) ;
 Q $G(%ARG("FIRST"))
 ;
YYMM(STAM) ;
 Q "1011"
 ;
WDTBL(STAM) ; 
 I $$1024^W4WDSCR Q 90
 Q 60 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
