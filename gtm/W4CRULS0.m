W4CRULSH ; [ 29.12.12 20:32 ] [ 23.12.12 07:08 ] [ 22.12.12 21:21 ]
 N (JB,%ARG,%REM)
 D ^%W1ARG
 I '$G(TYPE) S TYPE=$O(@$$^W4GL("SUGS")@(""))
 I TYPE="" Q
 I '$G(STAT) S STAT=0
 D PUT^%W1PRM("TBLTYPE",TYPE)
 D PUT^%W1PRM("TBLSTAT",STAT)
 S PIC=$G(PIC)
 D TMPULS
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 W "<table>",!
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("TYPE")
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
  W "<td>"
   W $$^%W1DICT("TBLSTAT")
  W "</td>"
  W "<td>"
   W "<select id=""tblstat"" onChange=""ChangeStatus()"" >"
    W "<option value=""0"" "_$S(STAT=1:"",1:"selected=""selected"" ")_">"_$$^%W1DICT("FREE")_"</option>"
    W "<option value=""1"" "_$S(STAT=1:"selected=""selected"" ",1:"")_">"_$$^%W1DICT("BUSY")_"</option>"
   W "</select>"
  W "</td>"
  W "</tr>"
 W "</table>",!
 W "<br>",!
 ;
 W "<table border=""1"" "
  W "cellspacing=""0"" cellpadding=""3"" >"
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("BASICPIC")
  W " </td>"
  ;
  W " <td id=""tdpic"">"
   W $$PICSHOW(TYPE,STAT)
  W " </td>"
  W "</tr>",!
  ;
  D TXTSHOW(TYPE,STAT)
  ;
 W "</table>",!
 ;
 W "<br><br>",!
 ;
 W "<table>",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,70")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,70")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D TMPULS
 D ^%W3DEB("W4CRULSH-SUBMIT","PRM=PRM")
 S TYPE=$P(PRM,";",1)
 I 'TYPE Q "TBLTYPEWRONG"
 S STAT=$P(PRM,";",2)
 I STAT="" Q "TBLSTATWRONG"
 S PIC=$P(PRM,";",3)
 S PIC=$$CNWEB^%L1FRM(PIC)
 S DOP=$P(PRM,";",4,20)
 I PIC="" D
 .S PIC=$$CNWEB^%L1FRM($$GETP^%W1PRM("UPLPICFILE"))
 .I PIC="" S PIC=$$SHULHPIC(TYPE,STAT)
 I PIC'="" D
 .S PIC=$$FUNC^%LCASE(PIC)
 .I $L(PIC),$E(PIC,1,4)'="crul" S PIC="crul"_PIC
 .S PIC=$P(PIC,".")_".jpg"
 ;
 D DEL(TYPE,STAT)
 D SAVE(TYPE,STAT,PIC,DOP)
 Q 1
 ;
DELPIC(PRM) ;
 S TYPE=$P(PRM,";",1)
 I 'TYPE Q "TBLTYPEWRONG"
 S STAT=$P(PRM,";",2)
 I STAT="" Q "TBLSTATWRONG"
 D TMPULS
 I $D(@TMPULS@(TYPE,STAT)) S $P(@TMPULS@(TYPE,STAT),";")=""
 D KILL^%W1PRM("UPLPICFILE")
 Q 1
 ;
 ;
DEL(TYPE,STAT) ;
 I $G(TYPE)=""!($G(STAT)="") Q
 K @TMPULS@(TYPE,STAT)
 D KILL^%W1PRM("UPLPICFILE")
 Q
 ;
SAVE(TYPE,STAT,PIC,DOP)
 S @TMPULS=$P(DOP,";",1,2)
 S @TMPULS@(TYPE,STAT)=PIC_";"_$P(DOP,";",3,12)
 Q
 ;
 ;
TMPULS S TMPULS=$$^W4MAIN("TMPULS")
 Q
 ;
 ;
PICSHOW(TYPE,STAT) ;
 S PIC=$$GETPIC(TYPE,STAT)
 D PUT^%W3DEB("W4CRULPR-PICSHOW","PIC=PIC")
 S PIC=$$SHULHPIC(TYPE,STAT)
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
 S A=A_"onChange=""document.uploadForm.submit()"" />"
 S A=A_"<input type=""button"" value="""_$$^%W1DICT("DELETE")_""" "
 S A=A_" onClick=""DelPic('"_TYPE_"','"_STAT_"')"" "
 S A=A_" </div></form>"
 Q A
 ;
GETPICWEB(STAM) ;
 N TYPE,STAT,PIC
 S TYPE=$$GETP^%W1PRM("TBLTYPE")
 S STAT=$$GETP^%W1PRM("TBLSTAT")
 S PIC=$$GETPIC(TYPE,STAT) I PIC="" Q "NOK"
 Q $$CLWEB^%L1FRM($$PATHWEB^W3UPLPIC($$GETP^%W1PRM("MSD"))_PIC)
 ;
GETPIC(TYPE,STAT)
 N PIC I $G(TYPE)=""!($G(STAT)="") Q ""
 S PIC=$$SHULHPIC(TYPE,STAT)
 I $$GETP^%W1PRM("UPLPICFILE")'="" D
 .S PIC=$$CNWEB^%L1FRM($$GETP^%W1PRM("UPLPICFILE"))
 Q PIC
 ;
TXTSHOW(TYPE,STAT) ;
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
 W "<tr >"
  W "<td>"_$$^%W1DICT("COLOR")_"</td>"
  W "<td>"
   W "<table>",!
    W "<tr height=""60px"">"
      W "<td onClick=""OnClickColor()"" "
      W " id=""color"" style=""top:0;left:0;width:100%;height:100%"
      N BG,FG S BG=$$SHULHBG(TYPE,STAT),FG=$$SHULHFG(TYPE,STAT)
      I $L(BG) W ";background-color:"_BG
      I $L(FG) W ";color:"_FG
      W """ "
      W " >"
       W $$^%W1DICT("TODEFINECOLORPRESSHERE")
     W "</td>",!
    W "</tr>",!
   W "</table>",!
  W "</td>",!
 W "</tr>",!
 Q
 ;
FONTCHANGE(STAM) ;
 Q " onChange=""OnFontChange()"" "
 ;
SHULHFN(STAM) ;
 D TMPULS
 Q $P($G(@TMPULS),";",1)
 ;
SHULHFNSZ(TYPE,STAT) ;
 D TMPULS
 Q $P($G(@TMPULS),";",2)
 ;
SHULHPIC(TYPE,STAT) ;
 D TMPULS
 Q $P($G(@TMPULS@(TYPE,STAT)),";",1)
 ;
SHULHBG(TYPE,STAT) ;
 D TMPULS
 Q $P($G(@TMPULS@(TYPE,STAT)),";",2)
 ;
SHULHFG(TYPE,STAT) ;
 D TMPULS
 Q $P($G(@TMPULS@(TYPE,STAT)),";",3)
 ;
