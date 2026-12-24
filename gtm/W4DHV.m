W4DHV ; [ 18.03.25 16:45 ] [ 19.01.25 14:24 ] [ 07.01.25 12:44 ] 
 N (JB,%ARG,%REM)
 I '$G(%ARG("DAT")) D ASK Q
 ;
 D ^%W1ARG
 D MEADSUGL^W4DLKM ; MEKVZ --> MESUGL,MESUGL1, ADKVZ --> ADSUGL,ADSUGL1
 I '$G(MELKH) S MELKH=1000
 I '$G(ADLKH) S ADLKH=99999999999
 D CRTMP(DAT)
 D CREX
 D DIVBUT W "<br><br>",!
 D SHOW
 S DIVDOWN=""
 D DIVBUT
 W "<br><br>",!
 D TMP K @TMP
 K @TMPEX@("GLOUT")
 Q
 ;
ASK ;
 W "<div id=""divask"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""50%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td dir=""LTR"">"
    D
    .N D,MM
    .S MM=$$MM^%L1DC($H)
    .F D=+$H:-1:1 Q:MM'=$$MM^%L1DC(D)
    .S DAY=$$^%L1DC(D,1)
    S %W1DAT("NODAY")=""
    D ^%W1DAT("DAT",DAY,"<b>&nbsp;"_$$^%W1DICT("SHOWREPORTTODATE")_"&nbsp;</b>")
   W "</td>"
   W "<td width=""10%"">&nbsp;</td>",!
   W " <td>"
    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
CRTMP(DAT) ;
 D ^%W1ARG
 N LKH,TMP,STRING,ITRA,LK,W4HSB
 D LKH,TMP
 S DT=$$^%L1DC(DAT,3)
 K @TMP
 ;
 S STRING="" F  S STRING=$O(@LKH@(STRING)) Q:STRING=""  D
 .I MELKH,$TR(STRING,"-","")<$TR(MELKH,"-","") Q
 .I ADLKH,$TR(STRING,"-","")>$TR(ADLKH,"-","") Q
 .I MESUGL,$$SUGL^W4L(STRING)<MESUGL Q
 .I ADSUGL,$$SUGL^W4L(STRING)>ADSUGL Q
 .S ITRA=$$CBH^W4KLOST(STRING,DT,2) Q:ITRA<1  ; -- 2 - KOLEL TZ
 .
 .S IND=$$IND(STRING)
 .
 .S @TMP@(IND)=STRING
 .S @TMP@(IND,"ITRA")=ITRA
 ;
 S KLIN=$$^W4GL("KLIN")
 ;
 N N S N="" F  S N=$O(@KLIN@("H",N)) Q:N=""  D
 .S LK=$G(^(N))
 .S LK=$$^W4CLRLK(LK)
 .I LK["-" S LK=$TR(LK,"-","")
 .Q:LK=""
 .S IND=$$IND(LK)
 .I '$D(@TMP@(IND)) Q
 .I $P(@TMP@(IND,"ITRA"),";",3) Q
 .D ^W4HSBGET(N,"H",LK)
 .I $$^%L1DC(W4HSB("TODATE"),3)>$$^%L1DC(%ARG("DAT"),3) Q
 .I $G(W4HSB("TOT"))-$G(W4HSB("PAID"))<1 Q
 .S $P(@TMP@(IND,"ITRA"),";",2)=$G(W4HSB("TODATE"))
 .S $P(@TMP@(IND,"ITRA"),";",3)=N
 Q
 ;
 ;
CREX ;
 N I,HD,N,LNG,STRING,ITRA,OPENINVDATE,OPENINV,ST
 D TMP
 S TMPEX=$$^%W1GLPRM K @TMPEX@("GLOUT")
 S I=1,LNG=$$^%W1LNG
 S HD=$$TV^%W1DICT(LNG,"CUSTOMNUMBER")
 S HD=HD_"*"_$$TV^%W1DICT(LNG,"CUSTOMNAME")
 S HD=HD_"*"_$$TV^%W1DICT(LNG,"CITY")
 S HD=HD_"*"_$$TV^%W1DICT(LNG,"ADDRESS")
 S HD=HD_"*"_$$TV^%W1DICT(LNG,"TEL")
 S HD=HD_"*"_$$TV^%W1DICT(LNG,"FIRSTOPENINVCNMB")
 S HD=HD_"*"_$$TV^%W1DICT(LNG,"FIRSTOPENINVCDATE")
 S HD=HD_"*"_$$TV^%W1DICT(LNG,"ITRA")
 ;;S HD=$$INVD^%L1FRM(HD,"*","*")
 ;
 S @TMPEX@("GLOUT",1)=HD
 ;
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 .S STRING=$$IND2STRING(N)
 .S ITRA=$G(^(N,"ITRA"))
 .S OPENINVDATE=$P(ITRA,";",2)
 .S OPENINV=$P(ITRA,";",3)
 .S ITRA=$J(+ITRA,2,2)
 .S ST=STRING
 .S ST=ST_"*"_$$LKH^W4L(STRING)
 .S ST=ST_"*"_$$CITY^W4L(STRING)
 .S ST=ST_"*"_$$KTV2^W4L(STRING)
 .S ST=ST_"*"_$$TEL^W4L(STRING)
 .S ST=ST_"*"_OPENINV
 .S ST=ST_"*"_$G(OPENINVDATE)
 .S ST=ST_"*"_ITRA
 .S I=I+1
 .S @TMPEX@("GLOUT",I)=ST
 Q
 ;
 ;
SHOW ;
 W "<div align=""center"">",!
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 D DIVEXC^%W1PC1("W4DHV","%W1PCEX")
 D HEAD
 D HEADTBL
 N N D TMP S SITRA=0
 S IL=0,PG=1,RSIZE=22,SHLN=3,SSHLN=0
 ;
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 .S ITRA=$G(^(N,"ITRA"))
 .S SHLN=SHLN+1,SSHLN=SSHLN+1
 .I SHLN>RSIZE D PAGEBREAK
 .N LK S LK=$G(@TMP@(N)) S:LK="" LK=N
 .D SHOWLINE(LK,ITRA)
 .S SITRA=SITRA+ITRA
 ;
 D FOOT
 ;
 W "</div>",!
 ;
 I 'SSHLN D
 .W "<script>",!
 .W " MsgA('NODATA!')"
 .W "</script>",!
 Q
 ;
 ;
HEAD ;
 W "<div style=""text-align:center;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_""" >",!
  W $$^%W1DICT("DEBTREPORTTODATE",DAT)
 W "</div>",!
 W "<div align=""center"">",!
  W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_""" width=""60%"">"
   D MEADL^W4DLKP
  W "</table>",!
  W "<br />",!
 W "</div>",!
 Q
 ;
HEADTBL ;
 W "<table id=""TblHv"" width=""100%"" style=""font-size:"_$$^W3FSZ(10)_""" "
 W "dir="""_$$^%W1DIR_""" class=""rep"" border=""0"" cellspacing=""0"">",!
 W "<tr>"
 W " <th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>",!
 W " <th>"_$$^%W1DICT("CUSTOMNAME")_"</th>",!
 W " <th>"_$$^%W1DICT("CITY")_"</th>",!
 W " <th>"_$$^%W1DICT("ADDRESS")_"</th>",!
 W " <th>"_$$^%W1DICT("TEL")_"</th>",!
 ;;W " <th>"_$$^%W1DICT("LASTPAYMSUM")_"</th>",!
 W " <th>"_$$^%W1DICT("FIRSTOPENINVCNMB")_"</th>",!
 W " <th>"_$$^%W1DICT("FIRSTOPENINVCDATE")_"</th>",!
 W " <th>"_$$^%W1DICT("BALANCE")_"</th>",!
 I $$CORR^W4PRM D
 .W " <th>"_$$^%W1DICT("CORRESPONDENCE")_"</th>",!
 W "</tr>",!
 Q
 ;
SHOWLINE(STRING,ITRA) ;
 S STRING=$$IND2STRING(STRING)
 W "<tr style=""cursor:pointer"" "
 W " id=""tr"_STRING_""" "
 W " onMouseOver=""ChangeColor(this)"" "
 W " onMouseOut=""RestColor(this)"" "
 W " >"
 S OPENINVDATE=$P(ITRA,";",2)
 S OPENINV=$P(ITRA,";",3)
 S ITRA=+ITRA
 D TD
 W "> "_STRING_"</td>",!
 D TD W " > "_$$RKVH($$LKH^W4L(STRING))_" </td>",!
 D TD W " > "_$$RKVH($$CITY^W4L(STRING))_" </td>",!
 D TD W " > "_$$RKVH($$KTV2^W4L(STRING))_" </td>",!
 D TD W " > "_$$RKVH($$TEL^W4L(STRING))_" </td>",!
 ;
 ;
 D TD W " dir=""LTR"" align=""center"" >"
  W "&nbsp;"_OPENINV_"&nbsp;"
 W "</td>",!
 ;
 D TD W " align=""center"" id=""fd"_STRING_"""> "_$G(OPENINVDATE)_" </td>",!
 D RKV(ITRA)
 ;
 I $$CORR^W4PRM D
 .W "<td align=""center"" >"
  .N CLRBUT S CLRBUT="green"
  .I $D(@$$^W4GL("W4CORHB")@(STRING,+OPENINV))>9 S CLRBUT="red"
  .D ^W4BUTTON("corr",$$^%W1DICT("CORRESPONDENCE"),"ShowCorr('"_+OPENINV_"')","color:"_CLRBUT)
 .W "</td>" 
 W "</tr>",!
 Q
 ;
 ;
TD ;
 W "<td onClick=""OnClickTr('"_STRING_"')"" "
 Q
 ;
FOOT ;
 D STSUM
 W "</table>",!
 Q
 ;
STSUM ;
 W "<tr style=""background-color:yellow;font-weight:bold;font-size:"_$$^W3FSZ(11)_""">"
 W " <td>"_$$^%W1DICT("TOTAL")_"</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 D RKV(SITRA,"balack",1)
 W "</tr>",!
 Q
 ;
LKH N GL D GL^W4L
 S LKH=GL
 Q
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
IND2STRING(STRING)
 I $L(STRING)>20 S STRING=$E(STRING,$L(STRING)-11,$L(STRING))
 Q STRING
 ;
RKV(VL,COLOR,IT) ;
 D RKV^W4DLKM($G(VL),$G(COLOR),$G(IT))
 Q
 ;
RKVH(VL) ;
 I $G(VL)="" Q "&nbsp;"
 Q $$H2U^%L1FRM(VL)
 ;
PAGEBREAK ;
 W "</table>",!
 W "<p style=""page-break-before:always"">",!
 S PG=PG+1
 D HEADTBL
 S SHLN=0,RSIZE=24
 Q
 ;
DIVBUT ;
 D DIVBUT^W4DLKM(1)
 Q
 ;
MEDAT(DAT) ;
 N DD,MM,YY
 I $G(DAT)="" Q ""
 S DAT=$TR(DAT,"./","")
 S DD=$E(DAT,1,2)
 S MM=$E(DAT,3,4)
 S YY=$E(DAT,5,6)
 I DD<28 Q "01."_$S(MM>1:$TR($J(MM-1,2)," ",0),1:12)_"."_$S(MM>1:YY,1:$TR($J(YY-1,2)," ",0))
 ;;Q "01."_MM_"."_YY
 Q "01.01."_$S(MM>3:YY,1:$TR($J(YY-1,2)," ",0))
 ;
DAT0 ;
  N D,MM
  S MM=$$MM^%L1DC($H)
  F D=+$H:-1:1 Q:MM'=$$MM^%L1DC(D)
  S DAT=$$^%L1DC(D,1)
 Q
 ;
IND(STRING)
 N IND
 S IND=STRING
 I $G(%ARG("SORT")) S IND=$$^W4ABCIND(STRING,$$LKH^W4L(STRING))
 Q IND
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
