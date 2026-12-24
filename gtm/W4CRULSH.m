W4CRULSH ; [ 29.12.19 10:23 ] [ 12.05.14 16:23 ] [ 26.04.14 18:01 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG D KILL^%W1PRM("CRULSHCN"),KILL^%W1PRM("MUSTSAVE")
 I '$G(TYPE) S TYPE=$O(@$$^W4GL("SUGS")@(""))
 I TYPE="" Q
 D PUT^%W1PRM("TBLTYPE",TYPE)
 S PIC=$G(PIC)
 D TMPULS
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 ; -------------------------- GENERAL PARAMETERS --------------------
 W "<table border=""1"" cellpadding=""1"" cellspacing=""0"">",!
  W "<tr>"
   W "<td colspan=""2"" style=""font-weight:bold;text-align:center"" >"
    W $$^%W1DICT("GENERALPARAMETERS")
   W "</td>",!
  W "</tr>",!
  ;
  D TXTSHOW
  D BORDER
  ;
 W "</table>",!
 ;
 W "<br>" ; -------------- TABLE TYPES LIST
 W "<table>",!
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("KINDOFTABLE")
  W " </td>"
  W " <td>"
   W " <select id=""tbltype"" onChange=""ChangeType()"">"
   S N="" F  S N=$O(@$$^W4GL("SUGS")@(N)) Q:N=""  D
   .S A=$G(^(N))
   .W "<option value="""_N_""" "
   .I N=TYPE W " selected=""selected"" "
   .W ">"_$$H2U^%L1FRM(A)_"</option>"
   W " </select>",!
  W " </td>"
  ;
 W "</table>",!
 W "<br>",!
 ;
 ; ---------------------------- TABLE TYPE PARAMETERS
 W "<table border=""1"" "
  W "cellspacing=""0"" cellpadding=""1"" >"
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("BASICPIC")
  W " </td>"
  ;
  W " <td id=""tdpic"">"
   W $$PICSHOW(TYPE)
  W " </td>"
  W "</tr>",!
  ;
  W "<tr >"
   W "<td>"_$$^%W1DICT("TABLEBGCOLOR")_"</td>"
   W "<td>"
    W "<table>",!
     W "<tr>"
      W "<td>"
        W "<input type=""text"" id=""tablebgcolor"" "
        W " readonly=""readonly"" size=""30"" "
        W " style="""
        S BG=$$SHULHBG(TYPE)
        I BG'="",BG'=0 W "background-color:"_BG,!
        W " ;font-size:"_$$SHULHFNSZ_"pt",!
        W " ;font-family:"_$$SHULHFN,!
        W " ;font-weight:bold",!
        W " ;color:"_$$SHULHFG(TYPE,0)
        W " ;text-align:center",!
        W """ "
        D VLCOLOR
        W " onClick=""OnClickBgColor()"""
        W "/>"
      W "</td>",!
      W "<td>&nbsp;</td>"
      W "<td>"
        W "<input type=""text"" id=""tablebgcolorbusy"" "
        W " readonly=""readonly"" size=""30"" "
        W " value="""_$$^%W1DICT("TABLEBUSY")_""" "
        W " style="""
        S BG=$$SHULHBG(TYPE)
        I BG'="",BG'=0 W "background-color:"_BG,!
        W " ;color:"_$$SHULHFG(TYPE,1)
        W " ;font-family:"_$$SHULHFN,!
        W " ;font-size:"_$$SHULHFNSZ_"pt",!
        W " ;font-weight:bold",!
        W " ;text-align:center",!
        W """ />"
      W "</td>"
     W "</tr>",!
    W "</table>",!
   W "</td>",!
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("TABLENUMBERCOLORFREE")
   W "</td>"
   W "<td>"
    W "<input type=""text"" id=""tablenumbercolorfree"" "
    W " style=""background-color:"_$$SHULHFG(TYPE,0)_""" "
    W " readonly=""readonly"" size=""30"" "
    D VLCOLOR
    W " onClick=""ClickTableNumberColor('0')"" />"
   W "</td>"
  W "</tr>",!
    ;
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("BORDERCOLORFREE")
   W "</td>"
   W "<td>"
    W "<input type=""text"" id=""bordercolorfree"" "
    W " style=""background-color:"_$$BORDCOLOR(TYPE,0)_""" "
    W " readonly=""readonly"" size=""30"" "
    D VLCOLOR
    W " onClick=""ClickBorderColor('0')"" />"
   W "</td>"
  W "</tr>",!
 ;
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("TABLENUMBERCOLORBUSY")
   W "</td>"
   W "<td>"
    W "<input type=""text"" id=""tablenumbercolorbusy"" "
    W " readonly=""readonly"" size=""30"" "
    W " style=""background-color:"_$$SHULHFG(TYPE,1)_""" "
    D VLCOLOR
    W " onClick=""ClickTableNumberColor('1')"" />"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("BORDERCOLORBUSY")
   W "</td>"
   W "<td>"
    W "<input type=""text"" id=""bordercolorbusy"" readonly=""readonly"" "
    W " style=""background-color:"_$$BORDCOLOR(TYPE,1)_""" "
    W " readonly=""readonly"" size=""30"" "
    D VLCOLOR
    W " onClick=""ClickBorderColor('1')"" />"
   W "</td>"
  W "</tr>",!
  W "</table>",!
 ;
 W "<br><br>",!
 ;
 W "<div id=""divbut"" align=""center"">",!
 W "<table>",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,70")
   W "</td>"
   W "<td>&nbsp;</td>"
   I '$$GET^%W1PRM("MUSTSAVE") D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,70")
   .W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 W "</div>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D TMPULS
 D ^%W3DEB("W4CRULSH-SUBMIT","PRM=PRM")
 S FONTFN=$P(PRM,";")
 S FONTSZ=$P(PRM,";",2)
 S BORDKIND=$P(PRM,";",4)
 S BORDWIDTH=$P(PRM,";",5)
 S BORDPLACE=$P(PRM,";",6)
 S TYPE=$P(PRM,";",7)
 I 'TYPE Q "TBLTYPEWRONG"
 ;
 S PIC=$P(PRM,";",8)
 S PIC=$$CNWEB^%L1FRM(PIC)
 I PIC="" D
 .S PIC=$$CNWEB^%L1FRM($$GETP^%W1PRM("UPLPICFILE"))
 .I PIC="" S PIC=$$SHULHPIC(TYPE)
 I PIC'="" D
 .S PIC=$$FUNC^%LCASE(PIC)
 .I $L(PIC),$E(PIC,1,4)'="crul" S PIC="crul"_PIC
 .S PIC=$P(PIC,".")_".jpg"
 ;
 S SHULHBG=$P(PRM,";",9)
 ;
 S SHULHFGFREE=$P(PRM,";",10)
 S BORDCOLORFREE=$P(PRM,";",11)
 S SHULHFGBUSY=$P(PRM,";",12)
 S BORDCOLORBUSY=$P(PRM,";",13)
 ;
 D SET^W4CRULCN
 D DEL(TYPE)
 D SAVE
 Q 1
 ;
 ;
DEL(TYPE) ;
 I $G(TYPE)="" Q
 K @TMPULS@(TYPE)
 D KILL^%W1PRM("UPLPICFILE")
 Q
 ;
SAVE ;
 S @TMPULS=FONTFN_";"_FONTSZ_";;"_BORDKIND_";"_BORDWIDTH_";"_BORDPLACE
 S @TMPULS@(TYPE)=PIC_";"_SHULHBG
 S @TMPULS@(TYPE,0)=SHULHFGFREE_";"_BORDCOLORFREE
 S @TMPULS@(TYPE,1)=SHULHFGBUSY_";"_BORDCOLORBUSY
 Q
 ;
TMPULS S TMPULS=$$^W4MAIN("TMPULS")
 Q
 ;
 ;
TXTSHOW ;
 N FN
 W "<tr >"
  W "<td>"_$$^%W1DICT("FONT")_"</td>"
  W "<td><select id=""fonts"" dir=""LTR"" "_$$FONTCHANGE
       S FN=$$SHULHFN
       W ">"
   W "<script>",!
    W "var flist=FontSelector()",!
    W "var cellfn='"_FN_"'",!
    W "var opt",!
    W "for ( var i=0 ; i<flist.length ; i++ )",!
    W "{",!
     W "opt='<option>'",!
     W "if ( flist[i] == cellfn ) { opt='<option selected=""selected"" >' }",!
     W "document.write(opt+flist[i]+""</option>"")",!
    W "}",!
   W "</script>",!
   W "</select>",!
  W "</td>",!
 W "</tr>",!
 ;
 W "<tr >"
  W "<td>"_$$^%W1DICT("FONTSIZE")_"</td>"
  W "<td><select id=""fontsize"" dir=""LTR"" "_$$FONTCHANGE
   W ">",!
   D
   .N I F I=12:2:16 D
   ..W "<option "
   ..S FSZ=$$SHULHFNSZ I 'FSZ S FSZ=12
   ..I I=FSZ W " selected=""selected"" "
   ..W " value="""_I_""">"_I_"</option>"
   W "</select>",!
  W "</td>",!
 W "</tr>",!
 ;
 Q
 ;
 ;
BORDER ;
  N I,M
  W "<tr>"
  W " <td>"_$$^%W1DICT("BORDER")_"</td>"
  W " <td>"
   W "<table id=""tblborder"" width=""100%"" height=""100%"" "
   W ">",!
    W "<tr>"
     W "<td>"
      W $$^%W1DICT("WIDTH")
     W "</td>"
     W "<td>"
      W "<select id=""borderwidth"" onChange=""BorderWidth()"" >"
       F I=0:1:5 W "<option "_$$BORDWIDTH(I)_">"_I_"</option>",!
      W "</select>"
     W "</td>"
    W "</tr>",!
    ;
    W "<tr>"
     W "<td>"
      W $$^%W1DICT("KIND")
     W "</td>"
     W "<td>"
      S M(1)="solid"
      S M(2)="groove"
      S M(3)="ridge"
      S M(4)="inset"
      S M(5)="outset"
      ;
      W "<select id=""borderkind"">"
       S I="" F  S I=$O(M(I)) Q:I=""  W "<option "_$$BORDKIND(M(I))_">"_M(I)_"</option>",!
      W "</select>"
     W "</td>"
    W "</tr>",!
    ;
    ;
    W "<tr>"
     W "<td>"
      W $$^%W1DICT("MIKUM")_" : "
     W "</td>"
     W "<td>"
      S M(1)="LEFT"
      S M(2)="RIGHT"
      S M(3)="TOP"
      S M(4)="BOTTOM"
      ;
      F I=1:1:4 D
      .W $$^%W1DICT(M(I))_"&nbsp;"
      .W "<input type=""checkbox"" name=""borderplace"" "
      .W $$BORDMIKUM(I)_">&nbsp;&nbsp;"
     W "</td>"
    W "</tr>",!
   W "</table>",!
  W " </td>",!
  W "</tr>"
  Q
  ;
FONTCHANGE(STAM) ;
 Q " onChange=""OnFontChange()"" "
 ;
SHULHFN(STAM) ;
 D TMPULS
 Q $P($G(@TMPULS),";",1)
 ;
SHULHFNSZ(STAM) ;
 D TMPULS
 Q $P($G(@TMPULS),";",2)
 ;
BORDKIND(KIND)
  N BK S BK=$P($G(@TMPULS),";",4)
  I BK=KIND Q "selected=""selected"" "
  Q ""
  ;
BORDWIDTH(I)
  N BW S BW=$P($G(@TMPULS),";",5)
  I BW="" S BW=2
  I +BW=+I Q " selected=""selected"" "
  Q ""
  ;
BORDMIKUM(I)
  N BM S BM=$P($G(@TMPULS),";",6)
  I BM="" S BM=31
  I BM#2,I=1 Q "checked=""checked"" "
  I (BM\2)#2,I=2 Q "checked=""checked"" "
  I (BM\4)#2,I=3 Q "checked=""checked"" "
  I (BM\8)#2,I=4 Q "checked=""checked"" "
  Q ""
  ;
SHULHPIC(TYPE) ;
 D TMPULS
 Q $P($G(@TMPULS@(TYPE)),";",1)
 ;
SHULHBG(TYPE) ;
 D TMPULS
 N BG S BG=$P($G(@TMPULS@(TYPE)),";",2)
 I BG="" S BG=$$BGCOLORS^W4HZGSH(TYPE) D PUT^%W1PRM("CRULSHCN",1)
 Q BG
 ;
PICSHOW(TYPE) ;
 S PIC=$$GETPIC(TYPE)
 D PUT^%W3DEB("W4CRULPR-PICSHOW","PIC=PIC")
 S PIC=$$SHULHPIC(TYPE)
 I $$GETP^%W1PRM("UPLPICFILE")'="" D
 .S PIC=$$CNWEB^%L1FRM($$GETP^%W1PRM("UPLPICFILE"))
 ;
 N A,MSD S MSD=$$GETP^%W1PRM("MSD")
 S A="<form name=""uploadForm"" "
 S A=A_"action=""w3upload.jsp?JB="_JB_"&CD=&MSD="_MSD_"&PRE=crul"""
 S A=A_" enctype=""multipart/form-data"" method=""post"">"
 S A=A_" <div align=""center"">"
 S A=A_$$FUNC^%LCASE(PIC)_"<br>"
 S A=A_" <input id=""tblpic"" type=""file"" name=""file"" "
 S A=A_"accept=""image/*"" size=""90"" value="""_PIC_""" "
 S A=A_"style=""font-size:10pt"" "
 S A=A_"onChange=""SetChange();document.uploadForm.submit()"" />"
 S A=A_"<input type=""button"" value="""_$$^%W1DICT("DELETE")_""" "
 S A=A_" onClick=""DelPic('"_TYPE_"')"" "
 S A=A_" </div></form>"
 Q A
 ;
GETPICWEB(STAM) ;
 N TYPE,PIC
 S TYPE=$$GETP^%W1PRM("TBLTYPE")
 S PIC=$$GETPIC(TYPE) I PIC="" Q "NOK"
 Q $$CLWEB^%L1FRM($$PATHWEB^W3UPLPIC($$GETP^%W1PRM("MSD"))_PIC)
 ;
GETPIC(TYPE)
 N PIC I $G(TYPE)="" Q ""
 S PIC=$$SHULHPIC(TYPE)
 I $$GETP^%W1PRM("UPLPICFILE")'="" D
 .S PIC=$$CNWEB^%L1FRM($$GETP^%W1PRM("UPLPICFILE"))
 Q PIC
 ;
 ;
SHULHFG(TYPE,STAT) ;
 D TMPULS
 N FG S FG=$P($G(@TMPULS@(TYPE,STAT)),";",1)
 I FG="",$G(STAT)=1 S FG="#FF0000" D PUT^%W1PRM("MUSTSAVE",1)
 I FG="",'$G(STAT) S FG=$$FGCOLORS^W4HZGSH(TYPE) D PUT^%W1PRM("CRULSHCN",1)
 Q FG
 ;
BORDCOLOR(TYPE,STAT)
 N BORD S BORDC=$P($G(@TMPULS@(TYPE,STAT)),";",2)
 I BORDC="",$G(STAT)=1 S BORDC="#FF0000"
 Q BORDC
 ;
DELPIC(PRM) ;
 S TYPE=$P(PRM,";",1)
 I 'TYPE Q "TBLTYPEWRONG"
 D TMPULS
 I $D(@TMPULS@(TYPE)) S $P(@TMPULS@(TYPE),";")=""
 D KILL^%W1PRM("UPLPICFILE")
 Q 1
 ;
VLCOLOR ;
 W " value="""_$$^%W1DICT("TODEFINECOLORPRESSHERE")_""" "
 Q
 ;
CHANGE ;
 D PUT^%W1PRM("CRULSHCN",1)
 Q
 
 
 
 
 
