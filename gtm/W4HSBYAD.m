W4HSBYAD ; [ 21.11.24 08:27 ] [ 29.08.24 20:54 ] [ 21.05.24 13:50 ] 
 ; ----------- NEW INVOICE ----------
 N (JB,%ARG,%REM)
 S W4LHBNEW=""
 N LKH S LKH=$G(%ARG("LKH"))
 N NOM S NOM=$G(%ARG("NOM"))
 ;
 I $TR(NOM,"0123456789","")="HI" D
 .S NOM=+NOM,%ARG("VD")="HI"
 .D KILL^%W1PRM("HI2HI")
 .I '$$GETP^%W1PRM("HI2HB") D PUT^%W1PRM("HI2HI",1)
 ;
 S DAT=$G(%ARG("DAT"))
 D KILL^%W1PRM("DAT")
 I DAT D PUT^%W1PRM("DAT",DAT)
 ;
 I NOM S COPY=1
 ;
 D KOTHSB(0,LKH,DAT)
 ;
 D DAF1(+NOM)
 ;
 I $$ACNTDOWN^W4PRM D ACNTDOWN^W4PCHBP
 ;
 W "<br/>"
 W "<div id=""divbut"">"
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
   I '$$HMK D
    .I '$$NOBIGMDP^W4PRM D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDPRINT"),"Submit('"_LKH_"','0')","color:green",",,,100")
    .
    .I $$CSR^W4LCBCR D
    ..W "</td>"
    ..W "<td>&nbsp;</td>"
    ..W "<td>"
    .. D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDCSRPRINT"),"Submit('"_LKH_"','1')","color:green",",,,220")
   ; 
   I $$HMK D
    .D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("PAY"),"Pay('"_LKH_"')","color:green",",,,100")
   ;
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
KOTHSB(NMB,LKH,DAT) ;
 D ^W4KOTHSB(NMB,LKH,DAT,$$VD)
 Q
 ;
VD(STAM) N VD S VD="HY"
 I $$HBZ S VD="TZ"
 I $$HMK S VD="HMK"
 I $$HI S VD="HI"
 Q VD
 ;
TD W "<td width=""30%"">"
 Q
TDLTR W "<td dir=""LTR"" "_$$^%W1ALIGN
 I $$HBZ,'$$PRINT^W4HSBYVW W " style=""color:red"" "
 Q
 ;
 ;
DAF1(NOM) ;----- CALL ALSO FROM ^W4HMKVW,^W4HSBYVW
 ;-- INPUT CMNT(), BFTAX(), AFTAX() , BFMAM (IF NOT NEW)
 N (JB,%ARG,NOM,W4LHBNEW,COPY)
 ;
 S NOM=$G(NOM)
 I $$HMK,'NOM D GETHSB^W4HSBYVW("HMK",0)
 I NOM D GETHSB^W4HSBYVW($$CODDOC(NOM),+NOM)
 I '$$HMK,'NOM D GETTMP($$TMP)
 ;
 I $G(COPY),NOM D
 .S AHMAM=$$AHMAM
 .I '$G(%ARG("COPYSUM")) D
 ..K BFTAX,AFTAX
 ..S (SHUM,BFMAM,MAM,SHUMLD,SHUMTD,SHUMTDI,DISCNIS,DISCA,DMSH,IGUL)=0 ; DISCPRC
 .N TMP S TMP=$$TMP
 .M @TMP=@$$GLHBN(NOM)
 .S @TMP=$G(DISCPRC)_"\"_$G(DISCNIS)_"\"_$G(DMSH)
 .I '$G(%ARG("COPYSUM")) D
 ..N N S N="" F  S N=$O(@TMP@(N)) Q:N=""  I N D
 ...S $P(^(N),"\")=""
 ...S $P(^(N),"\",3)=""
 .I $G(%ARG("COPYSUM")) D
 ..N N S N="" F  S N=$O(@TMP@(N)) Q:N=""  I N D
 ...S $P(^(N),"\",3)=$J($P($G(^(N)),"\")*(100+AHMAM)*.01,2,2)
 .K %ARG("NOM") S NOM=0 K COPY
 ;
 N WD,WD1 S WD=96,WD1=70
 I '$$^W4MAMHB,$G(NOM) S WD=96,WD1=80
 W "<table id=""TblInvcBd"" dir="""_$$^%W1DIR_""" width="""_WD_"%"" "
 I $G(NOM) W " border=""0"" cellspacing=""3"" "
 E  W " border=""1"" cellspacing=""0"" ",!
 W ">"
  W "<tr>"
   W "<th width="""_WD1_"%"">"_$$^%W1DICT("COMMENT")_"</th>"
   W "<th>"_$$^%W1DICT("BEFORETAX")_"</th>"
   I $$^W4MAMHB!'$G(NOM) D
   .W "<th>"_$$^%W1DICT("AFTERTAX")_"</th>"
  W "</tr>",!
  ;
  D COLST
  ;
  I 'NOM D  ;-- NEW
  .F I=1:1:COLST D
  ..W "<tr>"
  .. W "<td><input type=""text"" size=""60"" id=""cmnt"_I_""" size=""60"" maxlength=""60"" onBlur=""SaveTmp('"_I_"')"" value="""_$$H2U^%L1FRM($G(CMNT(I)),"",1)_"""></td>",!
  .. W "<td "_$$NUM^%W1ALIGN_" ><input type=""text"" size=""8"" id=""bft"_I_""" maxlength=""8"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"','1')"" value="""_$G(BFTAX(I))_""" onBlur=""OnChangeSum(this,'"_I_"')"" ></td>",!
  .. W "<td "_$$NUM^%W1ALIGN_" ><input type=""text"" size=""8"" id=""aft"_I_""" maxlength=""8"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"','2')"" value="""_$G(AFTAX(I))_""" onBlur=""OnChangeSum(this,'"_I_"')""></td>",!
  ..W "</tr>",!
  ;
  I NOM D
  .S BFMAM=0
  .F I=1:1:COLST D
  ..I $G(CMNT(I))="",'$G(BFTAX(I)),'$G(AFTAX(I)) Q
  ..W "<tr><td "_$$BORDER_">"_$$H2U^%L1FRM($G(CMNT(I)))_"</td>",!
  .. D TDLTR W $$BORDER_" >"_$J($G(BFTAX(I)),2,2)_"</td>",!
  .. S BFMAM=BFMAM+BFTAX(I)
  ..I $$^W4MAMHB D
  ... D TDLTR W $$BORDER_" >"_$J($G(AFTAX(I)),2,2)_"</td>",!
  ..W "</tr>",!
  .;
  ;
  D SHOWTOT(NOM)
  ;
DAF1E ;
  W "</table>",!
  ;
  ;
  W "<br /><br />"
  W "<div id=""divcmnt"">",!
   D DIVCMNT^W4LCBCR(NOM,0,$$COMMENT(NOM),$$PRV(NOM))
  W "</div>",!
  ;;S SHLN1=0
  ;;W "<p style=""page-break-before:always"">",!
 Q
 ;
 ;
PUT(PRM) ; -- SAVE NEW INVOICE
 N (JB,%ARG,%REM,PRM)
 ;
 ;;S ^AA("W4HSBYAD","PRM0")=PRM
 I $$GETP^%W1PRM("HI2HB") D
 .S %ARG("VD")="H"
 .D PUT^%W1PRM("VD","H")
 ;
 I $$GETP^%W1PRM("HI2HI") D
 .S %ARG("VD")="HI"
 .D PUT^%W1PRM("VD","HI")
 ;
 S CODDOC=$$CODDOC
 ;
 D GLHB,GLHBHR,COLST
 ;
 D GETTMP($$TMP)
 ;
 N GLB
 I '$$HMK D
 .L +@$$^W4GL("KLIN")@(CODDOC):1
 .S NUMBER=$O(@$$^W4GL("KLIN")@(CODDOC,9999999),-1)+1
 .S GLB=$$GLHBN(NUMBER)
 ;
 I $$HMK S GLB=$$TMPHBK
 ;
 S STRING=$TR($P(PRM,";"),"\","/")
 I STRING="" Q "NOCUSTNMB"
 ;
 ;;S ^AA("W4HSBYAD","PRM")=PRM
 S DAT=$P(PRM,";",2) I DAT="" Q "NOTDATE"
 S DAT2=$$^%L1DC(DAT,2)
 S TZ=$TR($P(PRM,";",3),"\","/")
 S HRA=$$CNWEB^%L1FRM($P(PRM,";",4))
 S PRV=$P(HRA,"~",2)
 S TZOPR=$P(PRM,"~",3)
 ;;S ^AA("W4HSBYAD","HRA")=HRA
 ;;S ^AA("W4HSBYAD","TZOPR")=TZOPR
 S HRA=$$INVH^%L1FRM($P(HRA,"~"))
 S HRA=$TR(HRA,"\","/")
 S PRM=$P(PRM,";",5,5+COLST-1)
 ;
 I 'SHUMTDI Q "NOSUM"
 ;
 ;;I '$L(TZ),$$PRMTZMAM,SHUMTDI'<$$PRMTZMAM Q "NOTTZ"
 ;;I TZ?1N.N,TZ,'$$^W4TZ(TZ) Q "ERRTZ"
 I '$$TZ^W4L(STRING),TZ D PUT^W4L(STRING,TZ,"TZ")
 ;
 L +@GLB:1
 N SH1 S SH1=0
 ;
 F SH="" F  S SH=$O(@$$TMP@(SH))  Q:'SH  D
 .N ST S ST=$G(^(SH))
 .S SUMLF=$P(ST,"\")
 .S SUMAF=$P(ST,"\",3)
 .S CMNT=$P(ST,"\",2)
 .I '$L(CMNT),'SUMLF,'SUMAF Q
 .S SH1=SH1+1
 .S @GLB@(SH1)=SUMLF_"\"_CMNT_"\"_SUMAF
 ;
 S @GLB=(SHUMTDI-MAM)_"\"_SHUMTDI_"\"_MAM_"\"_DAT2
 S $P(@GLB,"\",7)=$ZD($H,"DD.MM.YY  24:60")
 S $P(@GLB,"\",8)=$TR($$LKH^W4L(STRING),"\","/")
 S $P(@GLB,"\",9)=$TR($$KTVMM^W4L(STRING),"\","/")
 S $P(@GLB,"\",10)=$J(IGUL,2,2)
 S $P(@GLB,"\",11)=$J(AHMAM,2,2)
 S $P(@GLB,"\",12)=$J(DISCPRC,2,2)
 S $P(@GLB,"\",13)=$J(DISCA,2,2)
 S $P(@GLB,"\",14)=$J(DISCNIS,2,2)
 S $P(@GLB,"\",15)=$J(DMSH,2,2)
 ;
 I $G(TZOPR) S @GLB@("OPRTRTZ")=TZOPR
 ;
 N HI2HB S HI2HB=$$GETP^%W1PRM("HI2HB")
 I HI2HB D
 .S $P(@GLB,"\",22)=HI2HB
 .S $P(@GLB,"\",23)=SUMAF
 .
 .I $D(@$$^W4GL("KLF")@(STRING,"HI",HI2HB)) D
 ..S $P(@$$^W4GL("KLF")@(STRING,"HI",HI2HB),"\",22)=NUMBER
 ..S $P(@$$^W4GL("KLF")@(STRING,"HI",HI2HB),"\",23)=$P($G(@$$^W4GL("KLF")@(STRING,"HI",HI2HB)),"\",23)+SHUMTDI
 ..N NCB S NCB=$P(@$$^W4GL("KLF")@(STRING,"HI",HI2HB),"\",6) Q:'NCB
 ..I $D(@$$^W4GL("P1CHB")@(NCB,"["_HI2HB_"]")) D
 ...N PAID S PAID=$G(^("["_HI2HB_"]"))
 ...K @$$^W4GL("P1CHB")@(NCB,"["_HI2HB_"]")
 ...S @$$^W4GL("P1CHB")@(NCB,NUMBER)=PAID
 ;
 D KILL^%W1PRM("HI2HB")
 D KILL^%W1PRM("HI2HI")
 ;
 I $$HMK D  Q 0
 .S @GLB@("HRA")=$G(HRA)
 .S @GLB@("HRA","PRV")=$G(PRV)
 ;
 D ^%S3GLSV(GLB,$$^W4FGIB)
 ;
 L +@$$GLHBHRN(NUMBER):1
 S @$$GLHBHRN(NUMBER)=HRA
 S @$$GLHBHRN(NUMBER)@("PRV")=$G(PRV)
 D ^%S3GLSV($$GLHBHRN(NUMBER),$$^W4FGIB)
 L  ;
 ;
 D ^%S3GLSV($$^W4GL("KLF")_"("""_STRING_""","""_CODDOC_"P"","""_NUMBER_""")",$$^W4FGIB)
 ;
 N OPER S OPER=$S($$HBZ:"0D",1:"0H")
 D ^W4HSBSV(NUMBER,STRING,"",$$^%L1DC(DAT2,4),SHUMTDI,CODDOC,OPER)
 ;
 I $$USSUM^W4HBMAS($G(SHUMTDI)) D HBMAS^W4LHBNEW(NUMBER,CODDOC)
 ;
 D PUT^%W1PRM("MKRYD",NUMBER_$$VD)
PUTE ;
 Q NUMBER
 ;
 ;
GLHB ;
 S GLHB=$$^W4GL("KLF")_"(STRING,"""_$$CODDOC_""")"
 Q
 ;
GLHBHR ;
 S GLHBHR=$$^W4GL("KLF")_"(STRING,"""_$$CODDOC_"P"")"
 Q
 ;
GLHBN(NOM)
 I '$G(NOM) Q $$TMPHBK
 N CODDOC S CODDOC=$$CODDOC(NOM)
 I NOM[";" D  S NOM=$P(NOM,";")
 .I $P(NOM,";",2) S STRING=$P(NOM,";",2)
 I NOM<0 S NOM=-NOM
 I $G(STRING)="" S STRING=$$LK^W4STRING(CODDOC,+NOM)
 I STRING="" S STRING=0
 I $$HMK!($G(NOM)["HMK") Q $$^W4GL("KLF")_"(STRING,"""_CODDOC_""","""_+NOM_""",""HB"")"
 Q $$^W4GL("KLF")_"(STRING,"""_CODDOC_""","_+NOM_")"
 ;
GLHBHRN(NOM)
 I $G(STRING)="" S STRING=$$LK^W4STRING($$CODDOC(NOM),+NOM)
 I $$HMK!($G(NOM)["HMK") Q $$^W4GL("KLF")_"(STRING,"""_$$CODDOC(NOM)_""","""_+NOM_""",""HB"",""HRA"")"
 Q $$^W4GL("KLF")_"(STRING,"""_$$CODDOC(NOM)_"P"","""_NOM_""")"
 ;
COMMENT(NOM) ;
 I '$G(NOM) Q ""
 Q $G(@$$GLHBHRN(NOM))
 ;
PRV(NOM) ;
 I '$G(NOM) Q ""
 Q $G(@$$GLHBHRN(NOM)@("PRV"))
 ;
HOV(DT) ;
 K KLOST,KLOSTP
 I '$G(@$$^W4PRM@("ITRAHZ")) Q $$CBH^W4KLOST(LKH,DT)
 ;
 N DAT0,DAT2,DD,STRING,NN,BUY,PAY
 S DAT=$$^%L1DC($$^%L1DC(DT,1),2)
 S DAT0=DAT,DAT2=$$^%L1DC($$^%L1DC($H,1),2)
 S DD=$E(DAT,5,6)
 S STRING=LKH D ^W4KLOST
 Q ITRA0
 ;
COLST S COLST=10
 Q
PRMTZMAM(STAM) ;
 Q $G(@$$^W4PRM@("MINTZMAM"))
 ;
HMK(STAM)
 Q $$HMK^W4LHB
 ;
HI(STAM) L
 Q $$HI^W4LHB
 ;
CODDOC(STAM) ;
 I $G(STAM)["HMK" Q "HMK"
 I $G(STAM)["HI" Q "HI"
 ;
 N CODDOC
 I $G(%ARG("VD"))="H" Q "H"
 I $$HBZ Q "TZ"
 I $$HMK Q "HMK"
 I $$HI Q "HI"
 Q "H"
 ;
 ;
HBZ(STAM) ;
 I $G(%ARG("VD"))="H" Q 0
 I $G(%ARG("VD"))="HBZ" Q 1
 I $$GET^%W1PRM("VD")="HBZ" Q 1
 Q 0
 ;
TMP(STAM) ;
 Q $$^W4MAIN("TMPHB")
 ;
TMPHBK(STAM) ;
 Q $$^W4MAIN("TMPHBK")
 ;
GETTMP(TMP) ;
 N I,J,A,B
 K CMNT,BFTAX,AFTAX,SHUM,BFMAM,MAM
 S (SHUM,BFMAM,MAM)=0
 ;
 S AHMAM=$$AHMAM
 S I="" F  S I=$O(@TMP@(I)) Q:I=""   D
 .S B=$G(^(I))
 .S CMNT(I)=$TR($P(B,"\",2),"\*","/X")
 .S BFTAX(I)=$P(B,"\"),BFMAM=BFMAM+BFTAX(I)
 .S AFTAX(I)=$P(B,"\",3)
 .I $G(%ARG("COPYSUM")) S AFTAX(I)=$J(BFTAX(I)*(100+AHMAM*.01),2,2)
 .S SHUM=SHUM+AFTAX(I)
 ;
 S DISCPRC=$P($G(@TMP),"\",1)
 ;;I DISCPRC="",$G(%ARG("LKH")) S DISCPRC=$$AH^W4L(%ARG("LKH"))
 S DISCA=$J(SHUM*DISCPRC*.01,2,2)
 S DISCNIS=$P($G(@TMP),"\",2)
 S DMSH=$P($G(@TMP),"\",3)
 D GETTOT
 Q
 ;
GETTOT ;
 S SHUMTD=SHUM-DISCA-DISCNIS+DMSH
 S SHUMTDI=SHUMTD
 S IGUL=0
 ;
 I $$IGUL D
 .S IGUL=$J(SHUMTD,0,0)-SHUMTD
 .S SHUMTDI=SHUMTD+IGUL
 ;
 ;;W "SHUMTD="_SHUMTD_"  SHUMTDI="_SHUMTDI_"  IGUL="_IGUL_"  $$IGUL="_$$IGUL,! ; ***
 S MAM=$J(SHUMTDI*AHMAM/(100+AHMAM),2,2)
 Q
 ;
 ;
SHOWTOT(NOM)
  ; INPUT : SHUM,DISCA
  I $$IGUL,NOM,'$G(IGUL),'$G(DISCPRC),'$G(DISCNIS),'$G(DMSH) D  G ENDTOT
  .D SHOWMAM
  .D TOTAL(1)
  ;
  I $$IGUL!'NOM!$G(DISCPRC)!$G(DISCNIS)!$G(DMSH) D
  .W "<tr>"
  .D SPACE
  .W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
  .D TDLTR W " id=""bftot""><b>"_$J($G(BFMAM),2,2)_"</b></td>"
  .I $$^W4MAMHB D TDSP
  .W "</tr>",!
  .;
  .D AFTERTAX
  ;
  S DISCPRC=$G(DISCPRC)
  I $G(NOM),'DISCPRC G DISCNIS
  ;
  W "<tr>"
   D SPACE
   W " <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("DISCPERCENT")_"&nbsp;"
   I '$G(NOM) D
   .W " <input type=""text"" dir=""LTR"" onFocus=""FocSel(this)"" "
   .W "  style="""_$$RED_""" id=""discprc"" size=""3"" maxlength=""6"" "
   .W "  value="""_$J(DISCPRC,2,2)_""" onKeyUp=""ChangeSum('1')"" "
   .W " onBlur=""SaveTmp('0')"" >"
   I $G(NOM) D
   .W $J(DISCPRC,2,2)
   W " </td>"
   ;
   W " <td id=""disca"" style="""_$$RED_""">"_$G(DISCA)_"</td>"
   I $$^W4MAMHB D TDSP
  W "</tr>",!
  ;
DISCNIS ;
  S DISCNIS=$G(DISCNIS)
  I $G(NOM),'$G(DISCNIS) G DLVPAY
  W "<tr>"
   D SPACE
   W " <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("DISCNIS")_"&nbsp;</td>",!
   W " <td style="""_$$RED_""" >"
   I '$G(NOM) D
   .W "  <input type=""text"" dir=""LTR"" style="""_$$RED_""" "
   .W "   onFocus=""FocSel(this)"" id=""discnis"" size=""6"" maxlength=""6"" "
   .W "   value="""_$J(DISCNIS,2,2)_""" onKeyUp=""ChangeSum('1')"" onBlur=""SaveTmp('0')"" >"
   I $G(NOM) D
   .W $J(DISCNIS,2,2)
   W " </td>"
   I $$^W4MAMHB D TDSP
  W "</tr>",!
 ;
DLVPAY  ;
  S DMSH=$G(DMSH)
  I $G(NOM),'$G(DMSH) G MAMTOT
  ;
  W "<tr>"
  D SPACE
  W " <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("DLVPAY")_"&nbsp;</td>"
  W " <td>"
  ;
   I '$G(NOM) D
   .W " <input type=""text"" onFocus=""FocSel(this)"" "_$$LTR
   .W "  id=""dlvpay"" size=""6"" maxlength=""6"" "
   .W "  value="""_DMSH_""" onKeyUp=""ChangeSum('1')"" onBlur=""SaveTmp('0')"" >"
   ;
   I $G(NOM) W $J(DMSH,2,2)
   W " </td>"
   I $$^W4MAMHB D TDSP
  W "</tr>",!
  ;
MAMTOT ;
  I $$IGUL D
  .W "<tr>"
  . D SPACE
  . W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("IGUL")_"&nbsp;</td>"
  . D TDLTR W " id=""igul""><b>"_$J(IGUL,2,2)_"</b></td>"
  . I $$^W4MAMHB D TDSP
  .W "</tr>",!
  ;
  S SHUMTDI=$G(SHUMTDI)
  D SHOWMAM
  ;
  I $$IGUL D
  .W "<tr>" D SPACE
  . W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTALROUNDED")_"&nbsp;</td>"
  . D TDLTR W " id=""itot""><b>"_$J($J(SHUMTDI,0,0),2,2)_"</b></td>"
  . I $$^W4MAMHB D TDSP
  .W "</tr>",!
  ;
  I '$$IGUL D TOTAL(1)
  ;
ENDTOT Q  ;
  ;
  ;
SHOWMAM ;
  W "<tr>"
   D SPACE
   W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("BEFORETAX")_"&nbsp;</td>"
   D TDLTR W " id=""lmam"">&nbsp;"_$J(SHUMTDI-MAM,2,2)_"</td>"
   I $$^W4MAMHB D TDSP
  W "</tr>",!
  ;
  I AHMAM'["%" S AHMAM=AHMAM_"%"
  W "<tr>"
  D SPACE
  W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TAX",AHMAM)_"&nbsp;</td>"
   D TDLTR W " id=""tax"" "
   W " style=""font-weight:bold"" "
   W "><b>"_$J($G(MAM),2,2)_"</b></td>"
   I $$^W4MAMHB D TDSP
  W "</tr>",!
  Q
  ;
  ;
AFTERTAX ;
  W "<tr>"
   D SPACE
   W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("AFTERTAX")_"&nbsp;</td>"
   D TDLTR W " id=""tot"" "
   W " style=""font-weight:bold"" "
   W "><b>"_$J($G(SHUM),2,2)_"</b></td>"
   I $$^W4MAMHB D TDSP
  W "</tr>",!
 Q
 ;
TOTAL(BOLD) ;
 W "<tr>"
  D SPACE S SHUMTD=$G(SHUMTD)
  W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
  D TDLTR W " id=""total"" "
   I $G(BOLD) W " style=""font-weight:bold"" "
   W ">"_$S($G(BOLD):"<b>",1:"")_$J(SHUMTD,2,2)_$S($G(BOLD):"<b>",1:"")_"</td>"
  I $$^W4MAMHB D TDSP
 W "</tr>",!
 Q
 ;
SPACE ;
 Q
TDN W "<td>&nbsp;</td>",!
TDSP W "<td></td>",!
 Q
 ;
RED(STAM) ;
 Q "color:"_$S($$HBZ($G(NOM)):"black",1:"red")
 ;
LTR(STAM) ;
 Q " dir=""LTR"" align=""right"" style=""color:"_$S($$HBZ($G(NOM)):"red",1:"black")_""""
 ;
 ;
SAVETMP(PRM) ;
 N CMNT,BF,AF,SH
 S SH=$P(PRM,";") I 'SH G SAVETMP2
 N PRM1 S PRM1=$P(PRM,";",2)
 S CMNT=$$INVH^%L1FRM($$CNWEB^%L1FRM($P(PRM1,"~",1)))
 S CMNT=$TR(CMNT,"\*","/X")
 S BF=$P(PRM1,"~",2)
 S AF=$P(PRM1,"~",3)
 S @$$TMP@(SH)=BF_"\"_CMNT_"\"_AF
SAVETMP2 N PRM2,DISCPRC,DISCNIS,DMSH
 S PRM2=$P(PRM,";",3)
 S DISCPRC=$P(PRM2,"~")
 S DISCNIS=$P(PRM2,"~",2)
 S DMSH=$P(PRM2,"~",3)
 S @$$TMP=DISCPRC_"\"_DISCNIS_"\"_DMSH
 Q
 ;
AHMAM(STAM) ;
 I '$G(DAT) S DAT=$$GETP^%W1PRM("DAT")
 I $G(DAT) Q $$MAMD^W4L($$^%L1DC(DAT,3))
 Q $$MAM^W4PRM
 ;
BORDER(STAM) ; 
 N STYLE S STYLE="border:1px solid grey"
 I $$HBZ S STYLE=STYLE_";color:red"
 I $$PRINT^W4HSBYVW Q " style="""_STYLE_""" " 
 Q " class=""tdbd"" "
 ;
IGUL(STAM) ; 
 Q '$$^W4NOIGUL
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
