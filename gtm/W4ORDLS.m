W4ORDLS ; [ 09.01.26 04:01 ] [ 18.12.25 17:04 ] [ 14.01.22 08:19 ] 
 N (JB,%ARG,%REM)
 D KILL^%W3DEB("W4ORDLS")
 I '$G(JB) Q
 ;
 D TMPS^W4MENU
 ;
 D INIT
 ;
 S (SPAY,SHZ,SSOAD)=0
 I $G(%REM) D PUT^%W1PRM("REM",%REM)
 ;
 S DRC=-1
 ;
 K @$$^W4MAIN("TMP")
 ;
 S MLZR=$$GETP^%W1PRM("MLZR")
 ;
 I $G(MEDAT),$G(ADDAT) F DT=MEDAT:1:ADDAT D
 .N N S N="" F  S N=$O(@$$^W4GL("P1H")@(DT,N)) Q:N=""  D
 ..I $G(%ARG("MYORDERS")),'$G(%ARG("MGR")),MLZR'=$$MKBL^W4HZMST(N) Q
 ..N MORD S MORD=$$GET^W4TMPANS(VP,"MORD")
 ..I $L(MORD),","_MORD_","'[(","_N_",") Q
 ..I $$NMB^W4HZMST(N)<$$GET^W4TMPANS(VP,"FROMTABLE") Q
 ..I $$NMB^W4HZMST(N)>$$GET^W4TMPANS(VP,"UNTILTABLE") Q
 ..I $$TSHL^W4HZMST(N)<$$GET^W4TMPANS(VP,"FROMSUM") Q
 ..I $$TSHL^W4HZMST(N)>$$GET^W4TMPANS(VP,"UNTILSUM") Q
 ..N HZMLK,HZMLAK S HZMLK=$$GET^W4TMPANS(VP,"HZMLK")
 ..S HZMLAK=$$CRHZMLK^W4HZMST(N)
 ..I HZMLK'?.P,(","_HZMLAK_",")'[(","_HZMLK_",") Q
 ..N CREDITCARD S CREDITCARD=$$GET^W4TMPANS(VP,"CREDITCARDNUMBER")
 ..I CREDITCARD,'$$^W4SRCCA(N,CREDITCARD) Q
 ..N SUGT S SUGT=+$$GET^W4TMPANS(VP,"KINDOFPAYMENT")
 ..N SUGTS S SUGTS=$$SUGTS^W4HZMST(N)
 ..I SUGT,SUGTS'[SUGT Q
 ..D ^W4OPORD(N)
 ..N SUGORD S SUGORD=+$$GET^W4TMPANS(VP,"KINDOFORDER")
 ..I SUGORD=1,'$$^W4CLOSE(N) Q
 ..I SUGORD=2,$$^W4CLOSE(N) Q
 ..S @$$^W4MAIN("TMP")@(N)=""
 ;
 S N=$G(@TMPS@(1,"LAST")) ; - ?
 ;
 S NPP=0
 S PRMHD=$P($T(P10+1),";",2,50)
 S PRMWD=$P($T(P10+2),";",2,50)
 ;
 W "<table id=""TblOrd"" style=""table-layout:fixed;text-align:center"" dir="""_$$^%W1DIR_""" border=""1"" width=""100%"" cellpadding=""16"">",!
 S J=0 ;
 F  S N=$O(@$$^W4MAIN("TMP")@(N),-1) Q:N=""  D
 .S SHZ=SHZ+1
 .S SPAY=SPAY+$$TSHL^W4HZMST(N)
 .S SSOAD=SSOAD+$$SOAD^W4HZMST(N)
 .N BGCOLOR S BGCOLOR=$$BGCOLOR(N)
 .
 .W "<tr style=""background-color:"_BGCOLOR_";cursor:pointer;font-size:"_$$^W3FSZ(12)_""" >"
 . S NPP=NPP+1
 . S J=J+1 W "<td style=""width:3%;background-color:#fafad2"">"_NPP_"</td>"
 . N DOP S DOP="" I N=$$GETP^%W1PRM("HZM") S DOP="border:3px brown solid"
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J,DOP)_" "_$$SHOWORD(N)
 . I N=$$GETP^%W1PRM("HZM") W " style=""border:2px brown solid"" "
 . W " >"_$$RKV1(N)_"</td>"
  .
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_" padding=""1px"">"_$$RKV($P($$DATK^W4HZMST(N),".",1,2))_"</td>"
 .
 . N NMB S NMB=$$NMB^W4HZMST(N)
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_" ><b>"_$$RKV(NMB)_"</b>"
 . I $$^W4MSL(NMB) W "<br><span style=""color:grey;font-size:"_$$^W3FSZ(10)_"""> "_$$H2U^%L1FRM($$NAME^W4HZMST(N))_"</span>"
 .         W "</td>",!
 .
 . S J=J+1 W "<td dir=""LTR"""_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_" >"_$$RKV($$SOAD^W4HZMST(N))_"</td>"
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_" >"_$$RKV($$ZMANK^W4HZMST(N))_"</td>"
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_" >"_$$RKV($$^W4NAME($$MKBL^W4HZMST(N)),"H")_"</td>"
 . S J=J+1 W "<td dir=""LTR"""_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_" >"_$$RKV($J($$TSHL^W4HZMST(N),2,2))_"<br>"_$$RCODTS(N)_"</td>"
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_" "_$$SHOWORD(N)_" >"_$$RKV($J($$ITRA^W4HZMST(N),2,2))_"</td>"
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_" >" D
 .. I $$DELPAYM,$$CLOSE^W4HZMST(N) W "&nbsp;</td>" Q
 .. W "<input type=""button"" "
 .. W " style=""height:"_$$^W4KF(50)_"px;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_""" "
 ..I '$$DELPAYM D
 ... W "value="""_$$^%W1DICT("TOGO")_""" "
 ... W $$^W4TOUCH_"=""ToGo('"_N_"')"" "
 ..I $$DELPAYM D
 ... W "value="""_$$^%W1DICT("PAY")_""" "
 ... W $$^W4TOUCH_"=""ToPay('"_N_"')"" "
 ..W "</td>"
 .W "</tr>",!
 ;
 I N="" S N="END"
 S @TMPS@(1,"LAST")=N
 ;
 I 'NPP D
 .W "<script>",!
 .W " MsgI('NOTORDERSTOSHOW')",!
 .W "</script>",!
 ;
 G EN
 ;
RCODTS(HZ) ;
 N RCODTS,RCODTS1
 S RCODTS=$$RCODTS^W4HZMST(HZ)
 I RCODTS="" Q ""
 S RCODTS1=""
 N J F J=1:1:$L(RCODTS,",") D
 .N CDTS S CDTS=+$P(RCODTS,",",J)
 .N SUMTS S SUMTS=$P($P(RCODTS,",",J),":",2)
 .S RCODTS1=RCODTS1_SUMTS_" "_$$^W4SHOWTS(HZ,CDTS)
 .I J<$L(RCODTS,",") S RCODTS1=RCODTS1_"<br>"
 Q "<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(8)_";color:darkblue"" dir="""_$$^%W1DIR_"""> "_RCODTS1_" </span>"
 ;
TOT W "<tr"
 W " style=""font-size:"_$$^W3FSZ(18)_";background-color:yellow"""
 W "><td>&nbsp;"
 W $$^%W1DICT("TOTAL")
 W "</td>",!
 W "<td>&nbsp;</td>",!
 W "<td>&nbsp;</td>",!
 W "<td>"_SSOAD_"</td>"
 W "<td>&nbsp;</td>",!
 W "<td>&nbsp;</td>",!
 W "<td>"_$J(SPAY,2,2)_"</td>"
 W "<td>&nbsp;</td>",!
 W "</tr>",!
 ;
EN W "</table>",!
 W "<br>",!
 ;
 W "</div>",!
 W "<br /><br /><br />",!
END Q
 ;
RKV(FLD,REG) ;
 I FLD="" Q "&nbsp;"
 I $G(REG)="H" Q $$H2U^%L1FRM(FLD)
 Q FLD
RKV1(FLD,REG) ;
 I FLD="" Q "&nbsp;"
 I $G(REG)="H" S FLD=$$H2U^%L1FRM(FLD)
 I FLD["::" S FLD=$$^%W1DICT($P(FLD,"::",2))
 Q "<span style=""font-weight:bold"">"_FLD_"</span>"
 ;
WASDEL(HZ) ;
 I $$DEL^W4DEL(HZ) Q 1
 I $$CLOSE^W4HZMST(HZ),$$TSHL^W4HZMST(HZ)<0 Q 1
 Q 0
 ;
HEADER ;
 D TMPS^W4MENU
 ;
 I $D(@$$^W4MAIN("TMPANSLS")) D
 .K @$$^W4MAIN("TMPANS")
 .M @$$^W4MAIN("TMPANS")=@$$^W4MAIN("TMPANSLS")
 ;
 D INIT
 ;
 S MLZR=$$GET^%W1PRM("MLZR")
 ;
 W "<div align=""center"">",!
 W "<table style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";width:100%"" dir="""_$$^%W1DIR_""" >"
  W "<tr>"
    W "<td><input type=""button"" class=""btn"" value="""_$$^%W1DICT("PGDN")_""" "_$$^W4TOUCH_"=""PageDown()""></td>"
    W "<td><input type=""button"" class=""btn"" value="""_$$^%W1DICT("PGUP")_""" "_$$^W4TOUCH_"=""PageUp()""></td>"
    W "<td width=""10%"">&nbsp;</td>"
    W "<td style=""font-size:"_$$^W3FSZ(20)_";color:"_$$BGCOLOR^W4CSS_""">"
     W $$^%W1DICT("RESULTOFLOOKINGFORORDERS")
    W "</td>"
    W "<td style=""color:darkblue"">"_$S($$MGR(MLZR):$$^%W1DICT("MGR"),1:$$^W4WAITER_" : "_$$H2U^%L1FRM($$SHORT^W4NAME(MLZR)))_"</td>"
    W "<td><input type=""button"" class=""btn"" style=""width:100%;color:red"" value="""_$$^%W1DICT("EXIT")_""" "_$$^W4TOUCH_"=""Back()""></td>"
    W "<td>&nbsp;</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" >",!
  W "<tr>",!
   W "<td>"_$$^%W1DICT("MEDATE")_"</td><td>"_$$RKV1($$^%L1DC($$GET^W4TMPANS(VP,"MEDATE"),"."))_"</td>"
   W "<td>"_$$^%W1DICT("ADDATE")_"</td><td>"_$$RKV1($$^%L1DC($$GET^W4TMPANS(VP,"ADDATE"),"."))_"</td>"
   W "<td>"_$$^%W1DICT("FROMTABLE")_"</td><td align=""center"">"_$$RKV1($$GET^W4TMPANS(VP,"FROMTABLE"))_"</td>"
   W "<td>"_$$^%W1DICT("UNTILTABLE")_"</td><td align=""center"">"_$$RKV1($$GET^W4TMPANS(VP,"UNTILTABLE"))_"</td>"
   W "<td>"_$$^%W1DICT("FROMSUM")_"</td><td dir=""LTR"" align=""center"">"_$$RKV1($$GET^W4TMPANS(VP,"FROMSUM"))_"</td>"
   W "<td>"_$$^%W1DICT("UNTILSUM")_"</td><td dir=""LTR"" align=""center"">"_$$RKV1($$GET^W4TMPANS(VP,"UNTILSUM"))_"</td>"
  W "</tr>",!
  W "<tr>"
   W "<td>"_$$^%W1DICT("KINDOFORDER")_"</td><td>"_$$RKV1($$GET^W4TMPANS(VP,"KINDOFORDER"))_"</td>"
   W "<td>"_$$^%W1DICT("CREDITCARDNUMBER")_"</td><td>"_$$RKV1($$GET^W4TMPANS(VP,"CREDITCARDNUMBER"))_"</td>"
   W "<td>"_$$^%W1DICT("HZMLK")_"</td><td>"_$$RKV1($$GET^W4TMPANS(VP,"HZMLK"))_"</td>"
   W "<td>"_$$^%W1DICT("KINDOFPAYMENT")_"</td><td>"_$$RKV1($$GET^W4TMPANS(VP,"KINDOFPAYMENT"))_"</td>"
   W "<td>&nbsp;</td><td>&nbsp;</td>",!
   W "<td style=""text-align:"_$S($$^%W1DIR="RTL":"left",1:"right")_";font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_""">"_$$^%W1DICT("PAGE")_"</td>"
   W "<td style=""font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_";color:"_$$BGCOLOR^W4CSS_""">"_$G(@TMPS@(1,"PG"))_"</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<table id=""TblOrd"" style=""table-layout:fixed;text-align:center"" dir="""_$$^%W1DIR_""" border=""1"" width=""98%"" cellpadding=""16"">",!
 W "<tr style="""
  W "height:40;"
  W "color:white"""
 W "  >",!
 S PRMHD=$P($T(P10+1),";",2,50)
 S PRMWD=$P($T(P10+2),";",2,50)
 ;W "PRMHD="_PRMHD,!
 F J=1:1:$L(PRMHD,";")-1 D
 .W "<th "_$$FIXSTYLE(PRMWD,J)_">"_$$^%W1DICT($P(PRMHD,";",J))_"</th>"
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q  ;
 ;
 ;
MGR(MLZR)
 I '$G(MLZR) Q 0
 I MLZR=$$^W4PSW(1) Q 1
 Q 0
 ;
INIT ;
 D ^W4IN
 S VP="FNDORD"
 ;
 I $G(%ARG("TABLEHIST")) D  G EI
 .N NMB S NMB=%ARG("TABLEHIST")
 .D ^W4KLNEW(NMB)
 .K @$$^W4TMPORD
 .S SDVIG=0 I $$^W4MSL(NMB) S SDVIG=60
 .I '$$GET^W4TMPANS(VP,"MEDATE") D PUT^W4TMPANS(VP,"MEDATE",$ZD(P1DZ,"DD.MM.YY"))
 .I '$$GET^W4TMPANS(VP,"ADDATE") D PUT^W4TMPANS(VP,"ADDATE",$ZD(P1DZ+SDVIG,"DD.MM.YY"))
 .D PUT^W4TMPANS(VP,"CREDITCARDNUMBER","")
 .D PUT^W4TMPANS(VP,"HZMLK","")
 .D PUT^W4TMPANS(VP,"FROMSUM",-99999)
 .D PUT^W4TMPANS(VP,"UNTILSUM",99999)
 .D PUT^W4TMPANS(VP,"FROMTABLE",NMB)
 .D PUT^W4TMPANS(VP,"UNTILTABLE",NMB)
 .D PUT^W4TMPANS(VP,"KINDOFORDER","")
 .D PUT^W4TMPANS(VP,"KINDOFPAYMENT","")
 ;
 I $G(%ARG("MYORDERS")) D  G EI
 .K @$$^W4TMPORD N SDVIG S SDVIG=60
 .D PUT^W4TMPANS(VP,"MEDATE",$ZD(P1DZ,"DD.MM.YY"))
 .D PUT^W4TMPANS(VP,"ADDATE",$ZD(P1DZ+SDVIG,"DD.MM.YY"))
 .D PUT^W4TMPANS(VP,"CREDITCARDNUMBER","")
 .D PUT^W4TMPANS(VP,"HZMLK","")
 .D PUT^W4TMPANS(VP,"FROMSUM",-99999)
 .D PUT^W4TMPANS(VP,"UNTILSUM",99999)
 .D PUT^W4TMPANS(VP,"FROMTABLE",1)
 .D PUT^W4TMPANS(VP,"UNTILTABLE",999)
 .D PUT^W4TMPANS(VP,"KINDOFORDER","")
 .D PUT^W4TMPANS(VP,"KINDOFPAYMENT","")
 ;
EI S GL=$$^W4ORD
 S MEDAT=$$^%L1DC($$GET^W4TMPANS(VP,"MEDATE"),3)
 S ADDAT=$$^%L1DC($$GET^W4TMPANS(VP,"ADDATE"),3)
 ;
 Q
 ;
 ;
FIXSTYLE(PRMWD,J,DOP) ;
 N WD S WD=$P(PRMWD,";",J)
 S WD=$$SPA^%L1FRM(WD)_"%"
 N A S A=" style=""width:"_WD_";text-align:center"
 I $G(DOP)'="" S A=A_";"_DOP
 Q A_""""
 ;
SHOWORD(N) ;
 Q " "_$$^W4TOUCH_"=""ShowOrd(this,"_+N_")"""
 Q
P10 ;
 ;NPP;ORDERNUMBER;CSRDATE;TABLENUMBER;GUESTSQN;ZMANK;WAITERNAME;TOPAY;ITRA;TOGO;
 ; 3 ;     8     ;   5   ;      6    ;   5    ;  12 ;  10      ;  7  ;  7 ;7 ;
 Q  ;
 ;
DELPAYM(STAM) ;
 Q $$GETP^%W1PRM("DELPAYMORD")
 ;
BGCOLOR(N) 
 I $$WASDEL(N) Q "pink"
 I $$TAKEAWAY^W4HZMST(N) Q "orange"
 I $$^W4HZMH(N) Q "#96ce98"
 I '$$^W4CLOSE(N) Q "#eaeaea"
 Q "white"
 ;
IN ;
 D TMPS^W4MENUBT K @TMPS
 D INITUR^W4MENU(1) S @TMPS@(1,"RSIZE")=7
 D SAVETMP
 Q 
 ;
SAVETMP ; 
 K @$$^W4MAIN("TMPANSLS")
 M @$$^W4MAIN("TMPANSLS")=@$$^W4MAIN("TMPANS")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
