W4RPRAB1 ; [ 08.08.18 17:53 ] [ 20.05.14 10:36 ] [ 08.12.13 11:52 ] 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 I $G(%ARG("OVED")) D PUT^%W1PRM("OVED",%ARG("OVED"))
 S OVED=$$GETP^%W1PRM("OVED")
 I 'OVED W " A WORKER NOT DEFINED !" Q
 S OVED1=$$^W4NAME(OVED)
 S DAT1=$G(%ARG("MEDAT"))
 S DAT2=$G(%ARG("ADDAT"))
 S ARGCS=$G(%ARG("CAUSE"))
 ;
 I $G(%ARG("FIRST")) D INIT
 ;
 W "<span style=""font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS_""" >"
  I '$$MKDM W $$^%W1DICT("WORKERABSENCECAUSES",OVED_"<>"_OVED1_"<>"_DAT1_"<>"_DAT2)
  I $$MKDM W $$^%W1DICT("PAYMENTKIND",OVED_"<>"_OVED1_"<>"_DAT1_"<>"_DAT2)
 W "</span>",!
 W "<br><br>",!
 ;
 W " <table id=""Tbl"" >",!
 W "  <tr>",!
  W "  <th>"_$$^%W1DICT("DATE")_"</th>",!
  I '$$MKDM W "  <th>"_$$^%W1DICT("ABSENCECAUSES")_"</th>",!
  I $$MKDM W "  <th>"_$$^%W1DICT("KINDOFPAYMENT")_"</th>",!
  W "  <th>"_$$^%W1DICT("TOPAY")_"</th>",!
  W "  <th>"_$$^%W1DICT("COMMENT")_"</th>",!
 W "  </tr>",!
 ;
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 F DT=DT1:1:DT2 D
 .W "<tr id="""_DT_""">",!
 .
 . W "<td id=""date"_DT_""" >"
 .  W $$^%L1DC(DT,1)
 . W "</td>"
 .
 . S AVAD=$$AVAD(OVED,DT)
 . W "<td>"
 . D
 . . N VL
 . . I AVAD'="",'$$MKDM D  Q
 . . . W $$RED($$^%W1DICT("WORKERWORKED",$$AVAD(OVED,DT)))
 . .
 . . S VL=$$CAUSE(OVED,$G(DT))
 . .
 . . I '$$MKDM,ARGCS'="",VL=ARGCS!(VL="") D  Q
 . . .W $$H2U^%L1FRM($G(@$$GLOB@(ARGCS)))
 . . .W "<input type=""text"" id=""cause"_DT_""" size=""2"" "
 . . .W " value="""_ARGCS_""" "
 . . .W " style=""visibility:hidden"" />"
 . .
 . . D SELCAUSE(OVED,DT)
 . W "</td>"
 .
 . W "<td>"
 .  D
 .  .I '$$MKDM,AVAD'="" W "&nbsp;" Q
 .  .W "<input type=""text"" id=""tshl"_DT_""" size=""7"" maxlength=""8"" "
 .  .I $$MKDM,$$CAUSE(OVED,DT)="" W " disabled=""disabled"" style=""color:grey"" "
 .  .I '$$MKDM!($$CAUSE(OVED,DT)'="") W " onClick=""this.select()"" "
 .  .W " value="""_$J($$TSHL(OVED,DT),2,2)_""" />"
 . W "</td>"
 .
 . W "<td>"
 .  D
 .  .I '$$MKDM,AVAD'="" W "&nbsp;" Q
 .  .W "<input type=""text"" id=""cmnt"_DT_""" size=""30"" maxlength=""50"" "
 .  .I $$MKDM,$$CAUSE(OVED,DT)="" W " disabled=""disabled"" style=""color:grey"" "
 .  .W " value="""_$$H2U^%L1FRM($$CMNT(OVED,DT))_""" />"
 . W "</td>"
 .W "</tr>",!
 ;
 W " </table>",!
 W "<br><br>",!
 D DIVBUT
 W "</div>",!
 Q
 ;
SELCAUSE(OVED,DT) ;
 I $G(DT)="" G SELC1
 S VL=$$CAUSE(OVED,$G(DT))
 S ARGCS=$G(%ARG("CAUSE"))
 I '$$MKDM,ARGCS'="",VL=ARGCS!(VL="") W $$H2U^%L1FRM($G(@$$GLOB@(ARGCS))) Q
SELC1 ;
 N N,ID
 S ID="cause"
 I $G(DT) S ID=ID_DT
 W "<select id="""_ID_""" "
  I $G(DT) W " onChange=""ChangeCause('"_DT_"')"" "
 W ">",!
  I '$$MKDM W "<option value=""0"">"_$$^%W1DICT("CHOICECAUSE")_"</option>",!
  I $$MKDM W "<option value=""0"">"_$$^%W1DICT("CHOICEPAYMENT")_"</option>",!
  S N="" F  S N=$O(@$$GLOB@(N)) Q:N=""  D
  .W "<option value="""_N_""" "
  . I $G(VL)'="",N=VL W " selected=""selected"" "
  . W " >"
  . W $$H2U^%L1FRM(^(N))
  .W "</option>",!
 W "</select>",!
 Q
 ;
 ;
CAUSE(OVED,DT) ;
 D FL
 N DAT S DAT=$ZD(DT,"YYMMDD")
 N N,OK S N="",OK=""
 F  S N=$O(@$$GLOB@(N)) Q:N=""  I $D(@FILE@(OVED,DAT,N)) S OK=N Q
 Q OK
 ;
TSHL(OVED,DT) ;
 D FL
 N VL S VL=$$CAUSE(OVED,DT) I VL="" Q ""
 N DAT S DAT=$ZD(DT,"YYMMDD")
 Q $G(@FILE@(OVED,DAT,VL,"TSHL"))
 ;
CMNT(OVED,DT) ;
 D FL
 N VL S VL=$$CAUSE(OVED,DT) I VL="" Q ""
 N DAT S DAT=$ZD(DT,"YYMMDD")
 Q $G(@FILE@(OVED,DAT,VL,"TXT"))
 ;
AVAD(COD,DT)
 N AVAD
 S AVAD=$P($$^W4LEVTIM(COD,$ZD(DT,"YYMMDD")),"\")
 Q AVAD
 ;
DIVBUT ;
  W "<table>",!
   W "<tr>",!
   W "  <td>"
    D ROUNDBUT^%W1JS("repair",$$^%W1DICT("SUBMIT"),"Save()","color:green","wh,22")
   W "  </td>"
   W "<td>&nbsp;</td>"
   W "  <td>"
    D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
   W "  </td>",!
  W "</tr>",!
 Q
 ;
RED(RKV) ;
 Q "<span style=""color:red;"_$$FONTFM^W3CSS_""">"_RKV_"</span>"
 ;
FL ;
 S FILE=$$^W4GL("FILE")
 Q
 ;
INIT ;
 N DT,DT1,DT2,DAT D FL
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 K @$$^W4MAIN("TMPABS")
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .M @$$^W4MAIN("TMPABS")@(DAT)=@FILE@(OVED,DAT)
 Q
 ;
 ;
SAVE(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D FL
 S OVED=$$GETP^%W1PRM("OVED") Q:OVED=""
 S DONAME=$$DONAME
 ;
 F I=1:1:$L(PRM,";") D
 .S GR=$P(PRM,";",I)
 .S DT=$P(GR,"~")
 .S DAT=$ZD(DT,"YYMMDD")
 .S CAUSE=$P(GR,"~",2) Q:CAUSE=""
 .S TSHL=$P(GR,"~",3)
 .S CMNT=$$INVH^%L1FRM($$CNWEB^%L1FRM($P(GR,"~",4)))
 .S CAUSEOLD=$$CAUSE(OVED,DT)
 .S TSHLOLD=$$TSHL(OVED,DT)
 .S CMNTOLD=$$CMNT(OVED,DT)
 .
 .I $L(CAUSEOLD),CAUSE'=CAUSEOLD!(+TSHL'=+TSHLOLD)!(CMNTOLD'=CMNT) D
 ..D PROT(OVED,DAT,"DEL",CAUSEOLD)
 ..K @FILE@(OVED,DAT,CAUSEOLD)
 .
 .S @FILE@(OVED,DAT,CAUSE)=1
 .S @FILE@(OVED,DAT,CAUSE,"MVC")=DONAME_"\"_$H
 .I CAUSE="BONUS"!(CAUSE="HKDM") S @FILE@(OVED,DAT,CAUSE)=TSHL
 .S @FILE@(OVED,DAT,CAUSE,"TSHL")=TSHL
 .S @FILE@(OVED,DAT,CAUSE,"TXT")=CMNT
 .D PROT(OVED,DAT,"SET",CAUSE)
 Q  ;
 ;
 ;
PROT(OVED,DAT,ACT,CAUSE) ;
 D FL
 S @$$^W4GL("FILEPROT")@(DAT,OVED,ACT,CAUSE)=$H_"\"_$$DONAME
 M @$$^W4GL("FILEPROT")@(DAT,OVED,ACT,CAUSE)=@FILE@(OVED,DAT,CAUSE)
 Q
 ;
DONAME(STAM) ;
 Q $$GETP^%W1PRM("DONAME")
 ;
GLOB(STAM) ;
 I $$MKDM Q $$^W4GL("W4MKDM")
 Q $$^W4GL("W4ABS")
 ;
MKDM(STAM) ;
 Q $$MKDM^W4RPRABS
 
 
