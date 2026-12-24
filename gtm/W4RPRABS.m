W4RPRABS ; [ 06.04.25 00:26 ] [ 04.04.25 11:35 ] [ 25.02.20 05:59 ] 
 I $G(%ARG("FIRST")) D INIT
 N OVED S OVED=$TR($G(%ARG("OVED")),"-","")
 I OVED?1N.N S OVED=$$DOP^W4NAME(OVED)
 I $G(%ARG("MKDM")) D PUT^%W1PRM("MKDM",%ARG("MKDM"))
 D CRGL
 W "<div align=""center"">",!
 W "<br><br><br>",!
 S WDT=$S($$^W4TABLET=2:96,$$1024^W4WDSCR:70,1:60) 
 W "<table border=""0"" style=""width:"_WDT_"%;padding:10px;border:ridge 2px"" dir="""_$$^%W1DIR_""">",!
  D LINE
  W "<tr>"
    W "<td colspan=""4"">",!
    W " <table width=""100%"" dir="""_$$^%W1DIR_""" border=""0""><tr>",!
    W "  <td>" W $$^%W1DICT("WORKERNUMBER")_"</td>",!
    W "  <td>&nbsp;<input type=""text"" id=""oved""  maxlength=""5"" size=""5"" value="""_OVED_""" onClick=""this.select()"" onKeyUp=""ChangeCd()"" onChange=""Find('oved','oved','NAME')"" >",!
      W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" onClick=""Find('oved','oved!','NAME')"" >",!
    W "  </td>",!
    W "  <td width=""15%"" "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("NAME")_"</td>",!
    W "  <td "_$$^%W1ALIGN_" colspan=""2"" >&nbsp;<input type=""text"" id=""ovednm"" readonly=""readonly"" size=""30"" value="""_$$H2U^%L1FRM($$^W4NAME(OVED))_""">",!
    W "  </td>",!
    ;
    W "</tr>",!
  ;
  K VL,NM
  D LINE
  W "  <tr>"
  W "   <td>"
  W "    "_$$^%W1DICT("DONAME")
  W "   </td>"
  W "   <td>&nbsp;<input type=""text"" id=""doname"" size=""10"" ></td>"
  W "   <td>"
  ;I $$MKDM W "    "_$$^%W1DICT("PAYMENTKIND")
  I $$MKDM W "&nbsp;</td>"
  ;;I '$$MKDM D
  .W "    "_$$^%W1DICT("ABSENCECAUSE")
  .W "   </td>"
  .W "   <td>&nbsp;"
  . D SELCAUSE^W4RPRAB1($G(%ARG("OVED")))
  .W "    </select>",!
  .W "   </td>"
  W "  </tr>",!
  ;
  D LINE
  ;
  W "  <tr>",!
  W "    <td>"_$$^%W1DICT("MEDATE")_"</td>",!
  W "    <td id=""fromdate"" dir=""LTR"" "_$$^%W1ALIGN_" style=""font-weight:bold"">"
          D ^%W1DAT("MEDAT","")
  W "    </td>"
  W "    <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("ADDATE")_"</td>",!
  W "    <td id=""todate"" dir=""LTR"" align=""right"" style=""font-weight:bold"">"
          D ^%W1DAT("ADDAT","")
  W "    </td>"
  W "   </tr>",!
 ;
  W "  <tr><td colspan=""4"">&nbsp;</td></tr>",!
 ;
  W "<tr>",!
  W " <td>&nbsp;</td>",!
  W " <td>&nbsp;&nbsp;"
    D ROUNDBUT^%W1JS("repair",$$^%W1DICT("SUBMIT"),"Repair()","color:green","wh,22")
  W " &nbsp;</td>",!
  W "  <td>&nbsp;</td>",!
  W "  <td>&nbsp;&nbsp;"
    D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
  W "&nbsp;</td>",!
 W "</tr>",!
 ;
 D LINE
 W "</table>",!
 W "</div>",!
 ;; I '$G(OVED) Q
 ;
 W "<br /><br />",!
 W "<div>",!
 W "</div>",!
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
LINE ;
 W "<tr><td>&nbsp;</td><td>&nbsp;</td></tr>",!
 Q
 ;
TEST(OVED) ;
 N OK S OK=1
 I OVED?1N.N D  Q OK
 .S OVED=$TR($J(OVED,5)," ",0)
 .I '$D(@$$^W4GL("NAME")@(OVED)) S OK=0
 Q "FIND"
 ;
MKDM(STAM) ;
 I $G(%ARG("MKDM")) Q 1
 I $$GETP^%W1PRM("MKDM") Q 1
 Q 0
 ;
CRGL ;
 K @$$^W4GL("W4ABS")
 N I,T F I=1:1 S T=$T(SIBA+I) Q:T=""  Q:T["Q  ;"  D
 .S IND=$P(T,";",2)
 .S CONT=$P(T,";",3)
 .I IND'="",CONT'="" S @$$^W4GL("W4ABS")@(IND)=CONT
 ;
 D
 .N I,T F I=1:1 S T=$T(PAYM+I) Q:T=""  Q:T["Q  ;"  D
 ..S IND=$P(T,";",2)
 ..S CONT=$P(T,";",3)
 ..I IND'="",CONT'="" S @$$^W4GL("W4MKDM")@(IND)=CONT
 Q
 ;
SIBA ;
 ;HAG;bg;
 ;HF;yteg;
 ;MHL;dlgn;
 ;MHLY;cli zlgn;
 ;ML;mie`lin;
 ;HT;zexcrd;
 Q  ;
 ;SHON;zepey;
 ;
PAYM ;
 ;BONUS;qepea;
 ;HKDM;dncwn;
 ;SHON;zepey;
Q  ;
 ;KN;zeipw;
 ;NS;zeriqp;
 Q  ;
 ;
INIT ;
 D KILL^%W1PRM("OVED")
 D KILL^%W1PRM("DONAME")
 D KILL^%W1PRM("MKDM")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
