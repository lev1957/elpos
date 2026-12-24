W4CRULPR(CRD) ; [ 11.09.18 13:01 ] [ 13.11.17 04:34 ] [ 14.03.16 15:24 ] 
 N (JB,%ARG,%REM,CRD)
 S LINE=$P(CRD,"-")
 S COL=$P(CRD,"-",2)
 ;
 S MAIN=$$CELLMAINI^W4CRULAM(LINE,COL)
 ;
 I MAIN,MAIN["-" S LINE=$P(MAIN,"-"),COL=$P(MAIN,"-",2)
 S MAIN=LINE_"-"_COL
 ;
 D PUT^%W1PRM("CELLMAIN",MAIN)
 ;
 S TYPE=$$CELLTYPE^W4CRULAM(LINE,COL)
 I TYPE=""!(TYPE=0) S TYPE=$S($$UR:"T",1:"S")
 ;
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 W "<table border=""1"" "
  W "cellspacing=""0"" cellpadding=""3"" >"
  W " <tr>"
   W "  <td>"
    W $$^%W1DICT("MAINCELL")
   W "  </td>"
   W "  <td>"
    W LINE_"-"_COL_" ( "_$$^%W1DICT("LINE")_" "_LINE_" "_$$^%W1DICT("COLUMN")_" "_COL_" )"
   W "  </td>"
  W " </tr>",!
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("COLUMNS")
  W " </td>"
  W " <td>"
    D SELCOLS(LINE,COL,TYPE)
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("LINES")
  W " </td>"
  W " <td>"
   D SELLINES(LINE,COL,TYPE)
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("TYPE")
  W " </td>"
  W " <td>"
   W " <select id=""type"" onChange=""ChangeType()"">"
    I +$$UR=0 D
    .W " <option value=""S"" "_$$SEL(LINE,COL,"S")_" >",!
    . W $$^%W1DICT("SHULHAN")
    .W " </option>",!
    W " <option value=""T"" "_$$SEL(LINE,COL,"T")_" >",!
     W $$^%W1DICT("TEXT")
    W " </option>",!
    W " <option value=""I"" "_$$SEL(LINE,COL,"I")_" >",!
     W $$^%W1DICT("IMAGE")
    W " </option>",!
   W " </select>",!
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W $$^%W1DICT("CONTENT")
  W " </td>"
  S CONT=$$CONT(LINE,COL)
  ;
  D PUT^%W3DEB("W4CRULPR","CONT=CONT&TYPE=TYPE&LINE=LINE&COL=COL")
  W " <td id=""tdcont"">"
   I TYPE="S" W $$SELTBL(CONT)
   I TYPE="T" W $$INPUT(CONT)
   ;
   I TYPE="I" D
   .W $$PICSHOW(CONT)
  W " </td>"
  W "</tr>",!
  ;
  D TXTSHOW(TYPE)
  ;
  D BORDER(LINE,COL)
  ;
 W "</table>",!
 W "<br><br>",!
 W "<div id=""divbut"">",!
 W "<table>",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_MAIN_"','"_+$G(%ARG("ACT"))_"')","color:green",",,,70")
   W "</td>"
   ;
   D TMPUL
   I $D(@TMPUL@(MAIN)) D
   .W "<td>&nbsp;</td>"
   .I TYPE'="S" D
   ..W "<td>"
   ..  D ROUNDBUT^%W1JS("Copy",$$^%W1DICT("COPY"),"Copy('"_MAIN_"')","color:darkgreen",",,,70")
   ..W "</td>"
   ..W "<td>&nbsp;</td>"
   .;
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Move",$$^%W1DICT("MOVE"),"Move('"_MAIN_"')","color:darkblue",",,,70")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   .;
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Delete",$$^%W1DICT("DELETE"),"Delete('"_MAIN_"')","color:darkred",",,,70")
   .W "</td>"
   ;;.W "<td>&nbsp;</td>"
   ;;;
   ;;W "<td>"
   ;;  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,70")
   ;;W "</td>"
  W "</tr>",!
  W "<tr>"
   W "<td colspan=""8"" >"
    W "<div id=""newmain"" style=""visibility:hidden"" >",!
    W $$^%W1DICT("NEWCELLLINE")
    W "&nbsp;"
    W "<select id=""newline"" >",!
    D
    .N I
    .F I=1:1:$$LINEMAX^W4CRULAM-1 W "<option>"_I_"</option>"
    W "</select>"
    ;
    W "&nbsp;&nbsp;"
    W $$^%W1DICT("NEWCELLCOL")
    W "<select id=""newcol"" >",!
    D
    .N I
    .F I=1:1:$$COLMAX^W4CRULAM-1 W "<option>"_I_"</option>"
    W "</select>"
    W "&nbsp;"
    W " <input type=""button"" value="""_$$^%W1DICT("DO")_""" onClick=""DoIt()"" />"
    W "</div>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",! ;-- DIVBUT
 ;
 W "</div>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D PUT^%W3DEB("W4CRULPR-SUBMIT","PRM=PRM")
 S LINEMAX=$$LINEMAX^W4CRULAM-1
 S COLMAX=$$COLMAX^W4CRULAM-1
 S ACT=$P(PRM,";",1) ; - 0 - NORMAL, "C" - COPY , "M" - MOVE
 S CELL=$P(PRM,";",2)
 S MI=$P(CELL,"-"),MJ=$P(CELL,"-",2)
 ;;S MAIN=$$CELLMAINI^W4CRULAM(MI,MJ)
 ;;I MAIN,MAIN["-" S MI=$P(MAIN,"-"),MJ=$P(MAIN,"-",2)
 S MAIN=MI_"-"_MJ
 S LINES=$P(PRM,";",3)
 I LINES<1 S LINES=1
 I MI>LINEMAX!(MJ>COLMAX) Q "MAINCELLWRONG"
 I MI+LINES-1>LINEMAX Q "TOOMUCHOBJECTLINES"
 S COLS=$P(PRM,";",4)
 I COLS<1 S COLS=1
 I MJ+COLS-1>COLMAX Q "TOOMUCHOBJECTCOLS"
 S TYPE=$P(PRM,";",5)
 D PUT^%W3DEB("W4CRULPR-SUBMIT","TYPE=TYPE")
 S CONT=$P(PRM,";",6)
 S CONT=$$CNWEB^%L1FRM(CONT)
 I CONT'["." S CONT=$$INVH^%L1FRM($$CNWEB^%L1FRM(CONT))
 S DOP=$P(PRM,";",7,20)
 S OLDMAIN=$$GETP^%W1PRM("CELLMAIN")
 S MIO=$P(OLDMAIN,"-"),MJO=$P(OLDMAIN,"-",2)
 I TYPE="S",'CONT Q "SHULHANMUSTBENUMBER"
 I TYPE="S",$L(CONT)>3 Q "SHULHANNUMBERMAX3"
 I TYPE="S",'$$D^W4L(CONT) Q "SHULHANNUMBERNOTDEFINED"
 ;
 I TYPE="I",CONT="" D
 .S CONT=$$CNWEB^%L1FRM($$GETP^%W1PRM("UPLPICFILE"))
 .I CONT="" S CONT=$$CELLCONT^W4CRULAM(MIO,MJO)
 I TYPE="I",CONT'["." Q "TYPEIMAGEISWRONG"
 I TYPE="I" D
 .I CONT["/" S CONT=$P(CONT,"/",$L(CONT,"/"))
 .S CONT=$$FUNC^%LCASE(CONT)
 .I $L(CONT),$E(CONT,1,4)'="crul" S CONT="crul"_CONT
 ;;I ACT="M"!(ACT="C"),OLDMAIN=MAIN Q "SAMECELL"
 ;
 I TYPE="S",ACT'="M",ACT'="?" S DBL=$$DOUBLE(MAIN,CONT) I DBL Q "CELLDOUBLE;"_DBL
 ;
 N CNF S CNF=$$CONFLICT(MI,MJ,LINES,COLS,TYPE,ACT,CONT)
 D PUT^%W3DEB("W4CRULPR-SUBMIT","CNF=CNF")
 I CNF Q "CELLCONFLICT;"_CNF
 ;
 D SET^W4CRULCN
 ;
 I ACT="?" Q 1
 ;
 D TMPUL,TMPULI,TMPULZ,TMPULSI,TMPULSU
 I ACT'="C",OLDMAIN'="" D DEL(OLDMAIN)
 D SAVE(MAIN,TYPE,CONT,LINES,COLS,DOP)
 Q 1
 ;
 ;
SAVE(MAIN,TYPE,CONT,LINES,COLS,DOP)
 S @TMPUL@(MAIN)=TYPE_";"_CONT_";"_LINES_";"_COLS_";"_DOP
 I TYPE="S",$L(CONT) S @TMPULSI@(CONT)=MAIN
 S MI=$P(MAIN,"-"),MJ=$P(MAIN,"-",2)
 ;
 N I,J
 F I=MI:1:MI+LINES-1 D
 .F J=MJ:1:MJ+COLS-1 D
 ..S @TMPUL@(MAIN,I_"-"_J)=""
 ..S @TMPULI@(I,J)=TYPE_","_MAIN
 ;
 D SET^W4CRULCN
 ;
 I TYPE'="S" Q
 ;------------------ ZONE ---------------
 N BGI,BGJ
 S BGI=MI-1 I BGI<1 S BGI=1
 S BGJ=MJ-1 I BGJ<1 S BGJ=1
 ;
 S GI=MI+LINES
 I GI>LINEMAX S GI=GI-1
 F I=BGI:1:GI D
 .I MJ>1 S @TMPULZ@(I,MJ-1,MAIN)=""
 .I (MJ+COLS)'>COLMAX D
 ..S @TMPULZ@(I,MJ+COLS,MAIN)=""
 ;
 S GJ=MJ+COLS
 I GJ>COLMAX S GJ=GJ-1
 F J=BGJ:1:GJ D
 .I MI>1 S @TMPULZ@(MI-1,J,MAIN)=""
 .I (MI+LINES)'>LINEMAX D
 ..S @TMPULZ@(MI+LINES,J,MAIN)=""
 ;
 Q
 ;
 ;
DEL(MAIN)
 N TMPUL,TMPULI,TMPULZ
 D TMPUL,TMPULI,TMPULZ
 N I,J,TYPE
 S TYPE=$$CELLTYPE^W4CRULAM(+$P(MAIN,"-"),+$P(MAIN,"-",2))
 K @TMPUL@(MAIN)
 S I="" F  S I=$O(@TMPULI@(I)) Q:I=""  D
 .S J="" F  S J=$O(@TMPULI@(I,J)) Q:J=""  D
 ..I $P($G(^(J)),",",2)=MAIN K @TMPULI@(I,J)
 ;
 D KILL^%W1PRM("UPLPICFILE")
 I TYPE'="S" Q
 ;
 S I="" F  S I=$O(@TMPULZ@(I)) Q:I=""  D
 .S J="" F  S J=$O(@TMPULZ@(I,J)) Q:J=""  D
 ..K @TMPULZ@(I,J,MAIN)
 ;
 Q
 ;
 ;
TMPUL S TMPUL=$$^W4MAIN("TMPUL")
 Q
TMPULI S TMPULI=$$^W4MAIN("TMPULI")
 Q
TMPULZ S TMPULZ=$$^W4MAIN("TMPULZ")
 Q
 ;
TMPULSI S TMPULSI=$$^W4MAIN("TMPULSI")
 Q
 ;
TMPULSU S TMPULSU=$$^W4MAIN("TMPULSU")
 Q
 ;
 ;
UR(STAM)
 Q $$UR^W4CRULAM
 ;
COLS(L,C) ;
 S C=$$CELLCOLS^W4CRULAM(L,C) ;
 I C<1 S C=1
 Q C
 ;
LINES(L,C) ;
 S L=$$CELLROWS^W4CRULAM(L,C) ;
 I L<1 S L=1
 Q L
 ;
SEL(L,C,V) ;
 N T S T=$$CELLTYPE^W4CRULAM(L,C)
 I T=V Q " selected=""selected"" "
 Q ""
 ;
SELALGN(L,C,V)
 N T S T=$$CELLALGN^W4CRULAM(L,C)
 I T=V Q " selected=""selected"" "
 Q ""
CONT(L,C) ;
 Q $$CELLCONT^W4CRULAM(L,C)
 ;
CONFLICT(T,L,ROWS,COLS,TYPE,ACT,CONT) ;
 D PUT^%W3DEB("W4CRULPR-CONFLICT","T=T&L=L&ROWS=ROWS&COLS=COLS&TYPE=TYPE")
 N A,I,J,K,OK,CELL,TMPULI,TMPULZ
 D TMPULI,TMPULZ
 ;
 N OLDMAIN S OLDMAIN=$$GET^%W1PRM("CELLMAIN")
 ;
 S OK=0
 F I=T:1:T+ROWS-1 D  Q:OK
 .F J=L:1:L+COLS-1 D  Q:OK
 ..I $D(@TMPULI@(I,J)) D
 ...S A=$G(^(J))
 ...S CELL=$P(A,",",2)
 ...S CELLCONT=$$CONT(+$P(CELL,"-"),+$P(CELL,"-",2))
 ...I CELLCONT=CONT,TYPE="S" Q
 ...I CELL=OLDMAIN Q
 ...I $G(ACT)="M"!($G(ACT)="C") S OK=CELL Q
 ...I CELL'=(T_"-"_L),$L(CELL) S OK=CELL
 ;
 D PUT^%W3DEB("W4CRULPR-CONFLICT","OK1=OK")
 Q OK ; --- NEW
 ;
 I TYPE'="S"!'$G(@$$^W4PRM@("ULAMTBLB")) Q OK
 ;
 F I=T:1:T+ROWS-1 D  Q:OK
 .F J=L:1:L+COLS-1 D  Q:OK
 ..I $D(@TMPULZ@(I,J)) D
 ...S K="" F  S K=$O(@TMPULZ@(I,J,K)) Q:K=""  D  Q:OK
 ....S CELLCONT=$$CONT(+$P(K,"-"),+$P(K,"-",2))
 ....I CELLCONT=CONT,TYPE="S" Q
 ....I K'=(T_"-"_L),$L(K) S OK=K
 ;
 D PUT^%W3DEB("W4CRULPR-CONFLICT","OK2=OK")
 ;
 Q OK
 ;
 ;
DOUBLE(MAIN,CONT) ;
 D TMPUL N C,N,OK S OK=0
 S N="" F  S N=$O(@TMPUL@(N)) Q:N=""  D  Q:OK
 .S C=$P($G(^(N)),";",2)
 .I C=CONT,N'=MAIN S OK=N
 Q OK
 ;
SELTBL(CONT) ;
 N A,I,MAIN,SUGL1 D TMPULSI,TMPULSU
 S MAIN=$$GETP^%W1PRM("CELLMAIN")
 S A="<select id=""content"">"
  F I=1:1:999 I $D(@$$^W4GL("LKH")@(I))=11 D
  .I $D(@TMPULSI@(I)),I'=CONT Q
  .I $D(@TMPULSU@(I)) Q
  .S SUGL1=$$SUGL1^W4L(I) Q:SUGL1?.P
  .S A=A_"<option value="""_I_""" "
  .I +I=+CONT S A=A_" selected=""selected"" "
  .S A=A_">"
  .S A=A_I_$S(I<10:"&nbsp;&nbsp;",I<100:"&nbsp;",1:"")_" "_$$H2U^%L1FRM(SUGL1)
  .S A=A_"</option>"
 S A=A_"</select>"
 Q A
 ;
INPUT(CONT) ;
 N A
 S A=" <input type=""text"" id=""content"" size=""30"" "
 S A=A_" value="""_$$H2U^%L1FRM(CONT)_""" />"
 Q A
 ;
PICSHOW(PIC) ;
 D PUT^%W3DEB("W4CRULPR-PICSHOW","PIC=PIC")
 I $G(PIC)="",$$GETP^%W1PRM("UPLPICFILE")'="" D
 .S PIC=$$CNWEB^%L1FRM($$GETP^%W1PRM("UPLPICFILE"))
 .;;D KILL^%W1PRM("UPLPICFILE")
 N A,MSD S MSD=$$GETP^%W1PRM("MSD")
 S A="<form name=""uploadForm"" "
 S A=A_"action=""w3upload.jsp?JB="_JB_"&CD=&MSD="_MSD_"&PRE=crul"""
 S A=A_" enctype=""multipart/form-data"" method=""post"">"
 S A=A_" <div align=""center"">"
 S A=A_$$FUNC^%LCASE(PIC)_"<br>"
 S A=A_" <input id=""content"" type=""file"" name=""file"" "
 S A=A_"accept=""image/*"" size=""40"" value="""_PIC_""" "
 S A=A_" onClick=""document.getElementById('divbut').style.visibility='hidden'"" "
 S A=A_"onChange=""document.uploadForm.submit()"" />"
 ;;S A=A_" <input type=""button"" name=""Upload"" Value=""Upload"" "
 ;;S A=A_" onClick=""this.value='Uploading...';"
 ;;S A=A_"document.uploadForm.submit()"" >"
 S A=A_" </div></form>"
 Q A
 ;
 ;
TXTSHOW(TYPE) ;
 N FN
 W "<tr id=""trfonts"" "
  I $G(TYPE)'="T" W " style=""visibility:collapse"" "
 W ">"
  W "<td>"_$$^%W1DICT("FONT")_"</td>"
  W "<td><select id=""fonts"" dir=""LTR"" "_$$FONTCHANGE
       ;;I $G(TYPE)'="T" W "disabled=""disabled"" "
       S FN=$$CELLFN(LINE,COL)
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
 W "<tr id=""trfontsize"" "
  I $G(TYPE)'="T" W " style=""visibility:collapse"" "
 W ">"
  W "<td>"_$$^%W1DICT("FONTSIZE")_"</td>"
  W "<td><select id=""fontsize"" dir=""LTR"" "_$$FONTCHANGE
   ;;I $G(TYPE)'="T" W "disabled=""disabled"" "
   W ">",!
   D
   .N I F I=7:1:11,12:2:28,36,48 D
   ..W "<option "
   ..S FSZ=$$CELLFNSZ(LINE,COL) I 'FSZ S FSZ=12
   ..I I=FSZ W " selected=""selected"" "
   ..W " value="""_I_""">"_I_"</option>"
   W "</select>",!
  W "</td>",!
 W "</tr>",!
 ;
 W "<tr id=""tralign"" "
  I $G(TYPE)'="T" W " style=""visibility:collapse"" "
 W " >"
  W "<td>"_$$^%W1DICT("ALIGN")_"</td>"
  W "<td dir=""LTR""><select id=""align"" dir=""LTR"" "_$$FONTCHANGE
  ;;I $G(TYPE)'="T" W "disabled=""disabled"" "
  W " >",!
    D
    .N I F I="center","left","right" D
    ..W " <option "_$$SELALGN(LINE,COL,I)_">"_I_"</option>",!
   W "</select>",!
   ;
   K M S M(1)="bold",M(2)="italic",M(3)="underline"
   F I=1:1:3 D
   .W "&nbsp;"_M(I)_" <input type=""checkbox"" id=""font"_M(I)_""" "_$$FONTSTYLE(LINE,COL,I)_" onChange=""OnFontChange()"" "
   .;;I $G(TYPE)'="T" W "disabled=""disabled"" "
   .W " />"
  W "</td>",!
 W "</tr>",!
 ;
 W "<tr id=""trcolor"" "
  ;;I TYPE'="T" W " style=""color:grey"" "
  I $G(TYPE)'="T" W " style=""visibility:collapse"" "
  W ">"
  W "<td>"_$$^%W1DICT("COLOR")_"</td>"
  W "<td>"
   W "<table>",!
    W "<tr height=""60px"" "
      W ">"
      W "<td onClick=""OnClickColor()"" "
      W " id=""color"" style=""top:0;left:0;width:100%;height:100%"
      .
      I TYPE="T" D
      .N BG,FG S BG=$$CELLBG(LINE,COL),FG=$$CELLFG(LINE,COL)
      .N FST S FST=$$CELLFST(LINE,COL)
      .N FSZ S FSZ=$$CELLFNSZ(LINE,COL)
      .I '$L(BG) S BG="RBG(255 ,255 ,255)"
      .I '$L(FG) S FG="RBG(0 ,0 ,0)"
      .I $L(BG) W ";background-color:"_BG
      .I $L(FG) W ";color:"_FG
      .W ";font-size:"_FSZ_"pt"
      .I FST#2 W ";font-weight:bold"
      .I (FST\2)#2 W ";font-style:italic"
      .I (FST\4)#2 W ";text-decoration:underline"
      ;
      I TYPE'="S" D SHOWBORDER^W4CRULAM(LINE,COL)
      W """ "
      W " >"
       I TYPE="I" ;;D
       .N CURPIC,W4CRULPR
       .S CURPIC=$$CNWEB^%L1FRM($$GETP^%W1PRM("UPLPICFILE"))
       .I CURPIC="" S W4CRULPR="" D SHOWIMG^W4CRULAM(LINE,COL)
       .I CURPIC'="" D
       .. W "<img src="""_$$PATHWEB^W3UPLPIC($$GETP^%W1PRM("MSD"))
       .. W $$FUNC^%LCASE(CURPIC)_""" "
       .. W """ />"
       ;
       I TYPE="T" W $$^%W1DICT("TODEFINECOLORPRESSHERE")
       I TYPE="S" W $$^%W1DICT("TODEFINECOLORPRESSONDEFTBLBUTTON")
     W "</td>",!
    W "</tr>",!
   W "</table>",!
  W "</td>",!
 W "</tr>",!
 Q
 ;
BORDER(LINE,COL) ;
  N I,M
  W "<tr id=""trborder"" "
   I $G(TYPE)="S" W " style=""visibility:collapse"" "
  W ">"
  W " <td>"_$$^%W1DICT("BORDER")_"</td>"
  W " <td>"
   W "<table id=""tblborder"" width=""100%"" height=""100%"" "
   W ">",!
    W "<tr>"
     W "<td>"
      W $$^%W1DICT("WIDTH")
     W "</td>"
     W "<td>"
      W "<select id=""borderwidth"" onChange=""BorderWidth()"">"
       F I=0:1:5 W "<option "_$$BORDWIDTH(LINE,COL,I)_">"_I_"</option>",!
      W "</select>"
     W "</td>"
    W "</tr>",!
    ;
    W "<tr>"
     W "<td>"
      W $$^%W1DICT("COLOR")
     W "</td>"
     W "<td>"
      W "<input type=""text"" id=""bordercolor"" readonly=""readonly"" "
      W " style=""background-color:"_$$BORDCOLOR(LINE,COL)_""" "
      W " onClick=""ClickBorderColor()"" />"
     W "</td>"
    W "</tr>",!
    ;
    W "<tr>"
     W "<td>"
      W $$^%W1DICT("KIND")
     W "</td>"
     W "<td>"
      K M
      S M(1)="solid"
      S M(2)="groove"
      S M(3)="ridge"
      S M(4)="inset"
      S M(5)="outset"
      ;
      W "<select id=""borderkind"">"
       S I="" F  S I=$O(M(I)) Q:I=""  W "<option "_$$BORDKIND(LINE,COL,M(I))_">"_M(I)_"</option>",!
      W "</select>"
     W "</td>"
    W "</tr>",!
    ;
    ;
    W "<tr "
    W ">"
     W "<td>"
      W $$^%W1DICT("MIKUM")_" : "
     W "</td>"
     W "<td>"
      K M
      S M(1)="LEFT"
      S M(2)="RIGHT"
      S M(3)="TOP"
      S M(4)="BOTTOM"
      ;
      F I=1:1:4 D
      .W $$^%W1DICT(M(I))_"&nbsp;"
      .W "<input type=""checkbox"" name=""borderplace"" "
      .W $$BORDMIKUM(LINE,COL,I)_">&nbsp;&nbsp;"
     W "</td>"
    W "</tr>",!
   W "</table>",!
  W " </td>",!
  W "</tr>"
  Q
  ;
FONTSTYLE(LINE,COL,I)
  N FST S FST=$$CELLFST^W4CRULAM(LINE,COL)
  I FST#2,I=1 Q "checked=""checked"" "
  I (FST\2)#2,I=2 Q "checked=""checked"" "
  I (FST\4)#2,I=3 Q "checked=""checked"" "
  Q ""
  ;
BORDWIDTH(LINE,COL,I)
  N BW S BW=$$CELLBW^W4CRULAM(LINE,COL)
  I +BW=+I Q " selected=""selected"" "
  Q ""
  ;
BORDCOLOR(LINE,COL,I)
  Q $$CELLBC^W4CRULAM(LINE,COL)
  ;
BORDKIND(LINE,COL,KIND)
  N BK S BK=$$CELLBK^W4CRULAM(LINE,COL)
  I BK=KIND Q "selected=""selected"" "
  Q ""
  ;
BORDMIKUM(LINE,COL,I)
  N BM S BM=$$CELLBM^W4CRULAM(LINE,COL)
  I BM#2,I=1 Q "checked=""checked"" "
  I (BM\2)#2,I=2 Q "checked=""checked"" "
  I (BM\4)#2,I=3 Q "checked=""checked"" "
  I (BM\8)#2,I=4 Q "checked=""checked"" "
  Q ""
  ;
FONTCHANGE(STAM) ;
 Q " onChange=""OnFontChange()"" "
 ;
CELLFN(I,J) ;
 Q $$CELLFN^W4CRULAM(I,J)
 ;
CELLFNSZ(I,J) ;
 Q $$CELLFNSZ^W4CRULAM(I,J)
 ;
CELLALGN(I,J) ;
 Q $$CELLALGN^W4CRULAM(I,J)
 ;
CELLBG(I,J) ;
 Q $$CELLBG^W4CRULAM(I,J)
 ;
CELLFG(I,J) ;
 Q $$CELLFG^W4CRULAM(I,J)
 ;
CELLFST(I,J) ;
 Q $$CELLFST^W4CRULAM(I,J)
 ;
SELCOLS(LINE,COL,TYPE) ;
 W "<select id=""cols"" >",!
 D
 .N I
 .F I=1:1:$$COLMAX^W4CRULAM-COL-(TYPE="S") D
 ..W "<option "_$S(I=$$COLS(LINE,COL):"selected=""selected"" ",1:"")_" >"
 .. W I
 ..W "</option>"
 W "</select>"
 Q
 ;
SELLINES(LINE,COL,TYPE) ;
 W "<select id=""lines"" >",!
 D
 .N I
 .F I=1:1:$$LINEMAX^W4CRULAM-LINE-(TYPE="S") D
 ..W "<option "_$S(I=$$LINES(LINE,COL):"selected=""selected"" ",1:"")_" >"
 .. W I
 ..W "</option>"
 W "</select>"
 Q
 
 
 
 
