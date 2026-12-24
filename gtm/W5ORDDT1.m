W5ORDDT1(PRM,CODE) ; [ 17.10.18 13:08 ] [ 29.09.18 15:09 ] [ 13.10.13 13:51 ] 
 ;;I $G(NMB)="" K ^[$$^W3MAIN]TMPORD(JB)
 N FUTDAT,TODAT,TOTIME,PRMENU,GL,W3ORDDET
 N MSD S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W3DEB("W3ORDDET","PRM=PRM & CODE=CODE & MSD=MSD")
 Q:'$G(MSD)  Q:'$G(JB)
 ;
 S PRMENU=1
 S W3ORDDET=""
 ;---------------------------- FILL ^TMPORD ----
 I CODE["$" S CODE=$TR(CODE,"$","")
 S CODE=$$SPA^%L1FRM(CODE)
 I $L($G(CODE))>3 D PUT^%W1PRM("CODE",CODE)
 I $L($G(CODE))<4 S CODE=$$GET^%W1PRM("CODE") I CODE["UNDEF" S CODE=""
 ;
 N NMB S NMB="" I $$NMB^W3HZMST(JB) S NMB=$$NMB^W3HZMST(JB)
 ;
 I 'NMB S NMB=$P(CODE,"~")
 ;
 D GL ; -- TMPORD
 ;
 N HOMEPRM S HOMEPRM=""
 I CODE["~" S HOMEPRM=$P(CODE,"~",2),CODE=$P(CODE,"~")
 ;
 I CODE["!" D  ; ---- NEW CUST
 .S NMB=$$SPA^%L1FRM($P(CODE,"!")),CODE=""
 .S ^[$$^W3MAIN]TMPORD(JB,"NOCODE")=""
 .I NMB["~" S NMB=$P(NMB,"~")
 .D FILL(NMB) ; ---------------- FROM ^LKHA
 .I '$$NMB^W3HZMST(JB) D
 ..S $P(^[$$^W3MAIN]TMPORD(JB),"~",1)=$TR(NMB,"-","")
 ;
 I $G(CODE)="",$$LKH^W3L(NMB)="" S CODE=$G(NMB)
 ;
 D KILL^%W3DEB("W3ORDDET")
 D PUT^%W3DEB("W3ORDDET","ARG=[%ARG & CODE=CODE & JB=JB &MSD=MSD &NMB=NMB")
 ;
 D PUT^%W1PRM("NMB",NMB)
 ;
 I $G(CODE),$$D^W3L(CODE),$$NMB^W3HZMST(JB)?.P!($$NAME^W3HZMST(JB)?.P) D  G FORM
 .S $P(@GL@(JB),"~",1)=CODE
 .S $P(@GL@(JB),"~",2)=$$LKH^W3L(CODE)
 .S $P(@GL@(JB),"~",3)=$$KTV^W3L(CODE)
 .S $P(@GL@(JB),"~",7)=$TR($$CMNT^W3L(CODE),"~\","-/")
 .S $P(@GL@(JB),"~",13)=$$KOMA^W3L(CODE)
 .S $P(@GL@(JB),"~",14)=$$DIRA^W3L(CODE)
 .S $P(@GL@(JB),"~",15)=$$BAIT^W3L(CODE)
 .S $P(@GL@(JB),"~",16)=$$CNISA^W3L(CODE)
 .S $P(@GL@(JB),"~",27)=$TR(CODE,"-$","")
 .S $P(@GL@(JB),"~",31)=$$IR^W3L(CODE)
 .S $P(@GL@(JB),"~",32)=$$PELE^W3L(CODE)
 .S $P(@GL@(JB),"~",56)=$$EMAIL^W3L(CODE)
 .S $P(@GL@(JB),"~",59)=$$TELB^W3L(CODE)
 .
 .N COMP S COMP=$$COMP^W3L(CODE)
 .I $$^%W1LNG="H",COMP?.E1U.E D
 ..N J F J=1:1:$L(COMP) I $A(COMP,J)>95,$A(COMP,J)<123 D
 ..S COMP=$$FUNC^%UCASE($$INVH^%L1FRM(COMP))
 .S $P(@GL@(JB),"~",47)=COMP
 .D PUT^%W1PRM("NMB",CODE)
 ;
 ;
FORM ;--------------------------------------------------------------------
 ;
 ;------------------------------ PRM="INP" -----------
 ;
 W "<div align=""center"">",!
 ;
 W "<span style=""color:brown;font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_""">"
  W $$^%W1DICT("FILLORDERDETAILS")
 W "</span>",!
 W "<br />",!
 ;
 D OPTABLE W ">",!
  W "<tr>"
  S WIDTH="18%"
  W " <td width="""_WIDTH_""" >"
   K WIDTH W "&nbsp;"_$$ZW_$$^%W1DICT("MAZMINNAME") D TDE
   D TD D INP("NAME","70%",20,$$^%W1DIR,"T") D TDE
  W "</tr>",!
  ;
  W "<tr>"
   D TD W $S($$MUSTCOMP^W3PRM:$$ZW,1:" ")_$$^%W1DICT("COMPANYNAME") D TDE
   D TD D INP("COMP","70%",20,$$^%W1DIR,"T") D TDE
  W "</tr>",!
  ;
  W "<tr>"
  D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL") D TDE
  D
  .N TEL S TEL="TELB"
  .D TD D INP(TEL,"70%",14,"LTR") D TDE
  W "</tr>",!
  ;
  W "<tr>"
   D TD W $$^%W1DICT("MOBIL") D TDE
   D TD D INP("PELE","70%",14,"LTR") D TDE
  W "</tr>",!
  ;.
  W "<tr>"
   D TD W $$^%W1DICT("EMAIL") D TDE
   D TD D INP("EMAIL","90%",60,"LTR") D TDE
  W "</tr>",!
  ;
  W "<tr><td></td></tr>",!
 W "</table>" ;
 ;
 W "<br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr>"
 W " <td>",!
  W "  <input type=""button"" value="""_$$^%W1DICT("BACK2ORDER")_""""
  W "   onClick=""Back2Order()"" "
  W "  style=""color:red"""
 W " </td>"
 W " <td>",!
  W "  <input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""""
  W "    onClick=""Continue()"" "
  W "    style=""color:green"" "
 W " </td>"
 W " </tr>",!
 W "</table>",!
 ;---------------------------- END BUTTONS ---
 W "</div>",!
 ;
 Q
 ;
 ;
 ;
TD ;
 W "<td "_$S($D(WIDTH):" width="""_WIDTH_"""",1:"")
 I $G(SPAN) W " colspan="""_SPAN_""""
 I $D(ALIGN) W " align="""_ALIGN_""""
 I $D(SIZE) W " style=""font-size:"_SIZE_""""
 I $D(DIR) W " dir="""_DIR_""""
 W " >",!
 K SPAN,WIDTH,ALIGN,SIZE,DIR
 Q
TDE W "</td>",!
 Q
 ;
 ;
INP(RKV,WD,SIZE,DIR,PRTX) ;
 D INP^W3ORDDET(RKV,$G(WD),$G(SIZE),$G(DIR),$G(PRTX)) ;
 Q
 ;
 ;
 ;
FILL(NMB) ;
 I $G(JB),'$G(CODE),$L($G(NMB))>3,$$NMB^W3HZMST(JB)?.P!($$NAME^W3HZMST(JB)?.P) D
 .N EXIST S EXIST=0
 .I $$D^W3L(NMB) D EXIST
 .
 .N NMB1 S NMB1=$TR(NMB,"-","") Q:NMB1=""
 .I EXIST D HOMEPRM(NMB1) Q
 .I $$D^W3L(NMB1) D EXIST D HOMEPRM(NMB1) Q
 .
 .N GL,GLTMP S GL=$$GLL^W3L
 .I '$$D^W3L(NMB1,GL),$G(@$$^W4GL("LKHAT")@(NMB1)) D
 ..S NMB1=@$$^W4GL("LKHAT")@(NMB1)
 ..I NMB1 D PUT^%W1PRM("CODE",NMB1_"!") S NMB=NMB1
 .I '$$D^W3L(NMB1,GL),$$^%W1LNG="H" D
 ..I $E(NMB1,1,2)="02" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="03" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="04" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="08" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="09" S NMB1=$E(NMB1,3,12) Q
 .
 .I $$D^W3L(NMB1) D EXIST D HOMEPRM(NMB1) Q
 .
 .I '$$D^W3L(NMB1,GL) D HOMEPRM(NMB1) Q
 .
 .I $G(HOMEPRM)?1N.N,+$$BAIT^W3L(NMB1,GL)'=+HOMEPRM D HOMEPRM(NMB1) Q
 .
 .S $P(@$$^W3TMPORD@(JB),"~",1)=NMB1
 .S $P(@$$^W3TMPORD@(JB),"~",2)=$$LKH^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",3)=$$KTV^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",7)=$$CMNT^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",13)=$$KOMA^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",14)=$$DIRA^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",15)=$$BAIT^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",16)=$$CNISA^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",31)=$$IR^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",32)=$$PELE^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",59)=$$TELB^W3L(NMB1,GL)
 Q
 ;
 ;
EXIST ;
 W "<script>",!
 W " MsgA(""PHONEOFMEMBER"")",!
 W "</script>",!
 S EXIST=1 Q
 ;
HOMEPRM(NMB1) ;
 I $G(HOMEPRM) S $P(^[$$^W3MAIN]TMPORD(JB),"~",15)=HOMEPRM Q
 Q
 ;
OPTABLE ;
 W "<table border=""0"" "
 W " id=""orddt1"" class=""tbround"" "
 W " cellspacing=""20px"" "
 W " cellpadding=""20px"" "
 W " style=""width:90%"" dir="""_$$^%W1DIR_""""
 Q
 ;
SUBMIT ;
 Q
 ;
ZW(STAM) ;
 I $G(PRM)="VW" Q " "
 Q "<span style=""color:red"">*</span>"
 ;
GL ;
 S GL="^[$$^W3MAIN]TMPORD"
 Q
 ;
CLR(TXT) ;
 Q $$SPA^%L1FRM($$CLEAR^%L1FRM($$CNWEB^%L1FRM(TXT)))
 ;
VLD(PRM) ;
 N NAME,COMP,NMB,PELE,EMAIL,REZ
 S REZ="OK"
 S NAME=$P(PRM,";",1,1)
 S COMP=$P(PRM,";",2,2)
 S NMB=$TR($P(PRM,";",3,3),"-._","")
 S PELE=$TR($P(PRM,";",4,4),"-._","")
 S EMAIL=$P(PRM,";",5,5)
 ;
 I $L(NAME)<2 Q "FLDMUST^NAME!D^NAME"
 I $L(COMP)<2,$$MUSTCOMP^W3PRM Q "FLDMUST^COMPANYNAME!D^COMP"
 I $L(NMB)<2 Q "FLDMUST^PHONE!D^NMB"
 I $L(NMB)<7 Q "FLDMIN^PHONE!D;7^NMB"
 I $L(NMB)>11 Q "FLDMAX^PHONE!D;11^NMB"
 I NMB'?1N.N Q "FLDNUM^PHONE!D^NMB"
 I $L(PELE),$L(PELE)<7 Q "FLDMIN^PELE!D;7^PELE"
 I $L(PELE)>11 Q "FLDMAX^PELE!D;11^PELE"
 I $L(PELE),PELE'?1N.N Q "FLDNUM^PELE!D^PELE"
 I $L(EMAIL),EMAIL'["@",EMAIL'["." Q "FLDERR^EMAIL!D^EMAIL"
 I $L(EMAIL),$F(EMAIL,".")<$F(EMAIL,"@") Q "FLDERR^EMAIL!D^EMAIL"
 Q REZ
 
 
 
 
 
 
