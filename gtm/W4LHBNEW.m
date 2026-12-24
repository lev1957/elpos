W4LHBNEW ; [ 03.12.26 15:58 ] [ 03.11.26 11:59 ] [ 17.06.26 10:55 ] 
 N (JB,%ARG,%REM)
 S W4LHBNEW=""
 N LKH S LKH=$G(%ARG("LKH"))
 I LKH[";" S LKH=$P(LKH,";")
 ;
 S DAT=$G(%ARG("DAT"))
 D PUT^%W1PRM("DAT",DAT)
 ;
 S TZ=$G(@$$^W4MAIN("VRM"))
 I TZ,$$^W4TZ(TZ),'$$TZ^W4L(LKH) D PUT^W4L(LKH,TZ,"TZ")
 ;
 D KOTHSB($$NOM,LKH,DAT)
 ;
 S (HZMS,HZMF)=""
 D NEWHSB(LKH,DAT,HZMS,HZMF) ; -- !!!
 ;
 S RES=$$HZGHB(LKH) I RES'=1 D BACK Q  ; --> TEMPLH(1)
 ;
 D TEMPLH
 S SHUM=$G(@TEMPLH@("SHUM")) ; --- !!!
 S SHUMMAM=$G(@TEMPLH@("SHUMMAM"))
 I SHUMMAM="" S SHUMMAM=SHUM
 S CMNT(0)=$P($G(@TEMPLH@(1)),"\",2)
 S BFTAX(0)=$J($P($G(@TEMPLH@(1)),"\",1),2,2)
 S AFTAX(0)=$J($P($G(@TEMPLH@(1)),"\",3),2,2) ; --- !!!
 S SHUM=AFTAX(0)
 ;
 I '$D(W4LHBNEW) D
 .S I=1 F  S I=$O(@TEMPLH@(I)) Q:I=""  I I D
 ..S CMNT(I-1)=$P($G(@TEMPLH@(I)),"\",2)
 ..S BFTAX(I-1)=$J($P($G(@TEMPLH@(I)),"\",1),2,2)
 ..S AFTAX(I-1)=$J($P($G(@TEMPLH@(I)),"\",3),2,2)
 ..I BFTAX(I-1),'AFTAX(I-1) D  ; --- ???
 ...S AFTAX(I-1)=$J(BFTAX(I-1)*(100+$$MAMD^W4L($$^%L1DC(DAT),3))*.01,2,2)
 ..S SHUM=SHUM+AFTAX(I-1)
 ..S SHUMMAM=SHUMMAM+AFTAX(I-1)
 ;
 D DAF1
 ;
 I '$G(%ARG("PRINT"))!$$GRNOW D DAF2
 ;
 I $G(%ARG("PRINT")),$G(%ARG("ORDLIST")),'$$GRNOW D
 .I '$$GETP^%W1PRM("MKRYD")&($G(%ARG("ORDLIST"))=2) Q
 .D DAF2
 ;
 W "<br/>"
 ;
 D DIVBUT
 Q
 ;
 ;
KOTHSB(NOM,LKH,DAT) ;
 D ^W4KOTHSB(NOM,LKH,DAT,$S($$HBZ:"HBZ",1:"HB"))
 Q
 ;
 ;
DAF1 ;
 ;-- INPUT CMNT(), BFTAX(), AFTAX() ,SHUM , LMAM (IF NOT NEW)
 N (JB,%ARG,LKH,DAT,CMNT,BFTAX,AFTAX,SHUM,SHUMMAM,LMAM,IGUL,AHMAM,W4LHBNEW,W4HSB)
 D TEMPLH
 ;
 I '$D(SHUMMAM) D  ; ***
 .I '$$NOM!'$G(LKH) S SHUMMAM=SHUM Q 
 .D GLHB
 .I $D(@GLHB@($$NOM,"HB","SHUMMAM"))#2 S SHUMMAM=^("SHUMMAM") Q
 .S SHUMMAM=SHUM
 ;
 W "<table id=""TblInvcBd"" dir="""_$$^%W1DIR_""" width=""96%"" border=""1"" cellspacing=""0"">",!
  W "<tr>"
    S WDLHB=70
    I $$NOLHBAFTAX^W4PRM S WDLHB=80
    W "<th width="""_WDLHB_"%"">"_$$^%W1DICT("COMMENT")_"</th>"
    W "<th>"_$$^%W1DICT("BEFORETAX")_"</th>"
    I '$$NOLHBAFTAX^W4PRM D
    .W "<th>"_$$^%W1DICT("AFTERTAX")_"</th>",!
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"_$$H2U^%L1FRM($G(CMNT(0)))_"</td>"
   W "<td dir=""LTR"" align=""right"">"_$$BF(0)_"</td>"
   I '$$NOLHBAFTAX^W4PRM D
   .W "<td dir=""LTR"" align=""right"">"_$$AF(0)_"</td>"
   ;
   S SLMAM=$G(BFTAX(0))
   S SAMAM=$G(AFTAX(0))
  W "</tr>",!
  ;
  D COLST
  ;
  S IGUL=0,AHMAM=$$MAMD^W4L($$^%L1DC(DAT,3))
  ;
  I $D(W4LHBNEW) D  ; -- DOP STROKI V NOV HSB
  .F I=1:1:COLST D
  ..W "<tr><td><input type=""text"" size=""60"" id=""cmnt"_I_""" size=""60"" maxlength=""60"" onBlur=""SetSt('"_I_"')""></td>",!
  .. W "<td><input type=""text"" dir=""LTR"" size=""8"" id=""bft"_I_""" maxlength=""8"" onKeyUp=""ChangeSum('"_I_"','1')"" onBlur=""SetSt('"_I_"')"" onFocus=""this.select()"" ></td>",!
  .. I '$$NOLHBAFTAX^W4PRM D
  .. .W "<td><input type=""text"" dir=""LTR"" size=""8"" id=""aft"_I_""" maxlength=""8"" onKeyUp=""ChangeSum('"_I_"','2')"" onBlur=""SetSt('"_I_"')"" onFocus=""this.select()"" ></td>",!
  ..W "</tr>",!
  .S SHUM=$J(SAMAM,2,2) ; --- ???
  ;
  I '$D(W4LHBNEW) D  ;--- DOP STROKI B HSB KAYEMET
  .F I=1:1:COLST D
  ..I $G(CMNT(I))="",'$G(BFTAX(I)),'$G(AFTAX(I)) Q
  ..W "<tr><td>"_$$H2U^%L1FRM($G(CMNT(I)))_"</td>"
  .. W "<td "_$$LTR_">"_$$BF(I)_"</td>" S SLMAM=SLMAM+$G(BFTAX(I))
  .. I '$$NOLHBAFTAX^W4PRM D
  ... W "<td "_$$LTR_">"_$$AF(I)_"</td>"
  .. S SAMAM=SAMAM+$G(AFTAX(I))
  .. S SHUMMAM=SHUMMAM+$G(AFTAX(I))
  ..W "</tr>",!
  .
  .;;S SHUM=SLMAM*(100+$$MAMD^W4L($$^%L1DC(DAT,3)))*.01 ; --- ??? ???
  .S SHUM=SAMAM ; --- 28/01/21
  .
  .I '$$^W4NOIGUL D
  ..N SHUM0 S SHUM0=SHUM
  ..S SHUM=$J($$SUM^W4IGUL(SHUM,1),2,2)
  ..S IGUL=$J(SHUM-SHUM0,2,2)
  ..I $$NOM D
  ...I $G(W4HSB("TOT")) S SHUM=W4HSB("TOT")
  ...I $G(W4HSB("IGUL")) S IGUL=W4HSB("IGUL")
  ..;;S LMAM=$J(SHUM*100/(100+AHMAM),2,2) ; -- ??? ???
  ..S LMAM=$J(SHUMMAM*100/(100+AHMAM)+(SHUM-SHUMMAM),2,2) ; -- 28/01/21
  ;
  ;;S MAM=$J(SHUM-SLMAM,2,2) ; --- ???
  S MAM=$J(SHUMMAM*AHMAM/(100+AHMAM),2,2) ; --- 28/01/21
  ;
  I $$NOM<0!$$NEWHBZ D
  .S MAM=-MAM,LMAM=-$G(LMAM),SHUM=-SHUM,SLMAM=-SLMAM,SAMAM=-SAMAM,SHUMMAM=-$G(SHUMMAM)
  ;
  W "<tr><td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
   W "<td id=""bftot"" "_$$LTR_$$STYLE_"><b>"_$J(SLMAM,2,2)_"</b></td>"
   I '$$NOLHBAFTAX^W4PRM D
   .W "<td id=""aftot"" "_$$LTR_$$STYLE_"><b>"_$J(SAMAM,2,2)_"</b></td>"
  W "</tr>",!
  ;
  I $$NOMAM^W4PRM D
  .W "<tr><td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("TOTALMAM")_"&nbsp;</td>"
  . W "<td id=""bfmam"" "_$$LTR_$$STYLE_"><b>"_$J(SHUMMAM*100/(100+AHMAM),2,2)_"</b></td>"
  . I '$$NOLHBAFTAX^W4PRM D
  . .W "<td id=""afmam"" "_$$LTR_$$STYLE_"><b>"_$J(SHUMMAM,2,2)_"</b></td>"
  .W "</tr>",!
  .W "<tr><td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("TOTALNOMAM")_"&nbsp;</td>"
  . W "<td id=""bfnomam"" "_$$LTR_$$STYLE_"><b>"_$J(SHUM-SHUMMAM,2,2)_"</b></td>"
  . I '$$NOLHBAFTAX^W4PRM D
  . .W "<td id=""afnomam"" "_$$LTR_$$STYLE_"><b>"_$J(SHUM-SHUMMAM,2,2)_"</b></td>"
  .W "</tr>",!
  ;
  I IGUL D
  .W "<tr>"
  . W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("IGUL")_"&nbsp;</td>"
  . W "<td id=""igul"" "_$$LTR_"><b>"_$J(IGUL*100/(100+AHMAM),2,2)_"</b></td>"
  . I '$$NOLHBAFTAX^W4PRM D
  . .W "<td id=""igul"" "_$$LTR_"><b>"_IGUL_"</b></td>"
  .W "</tr>",!
  ;
  W "<tr>"
   W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TAX",AHMAM_"%")_"&nbsp;</td>"
   W "<td id=""tax"" "_$$LTR_$$STYLE_"><b>"_MAM_"</b></td>"
   I '$$NOLHBAFTAX^W4PRM D
   .W "<td></td>"
  W "</tr>",!
  ;
  W "<tr><td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("AFTERTAX")_"&nbsp;</td>"
   W "<td id=""tot"" "_$$LTR_$$STYLE_"><b>"_$J(SHUM,2,2)_"</b></td>" ; --- ???
   I '$$NOLHBAFTAX^W4PRM D
   .W "<td></td>"
  W "</tr>",!
  ;
  W "</table>",!
  ;
  W "<br /><br />"
 Q
 ;
 ;
STYLE(STAM) ;
 I $$HBZ Q " style=""color:red"" "
 Q ""
 ;
DAF2 ;
 ;-- INPUT IT, SHUM
 ;         ^TEMPL
 ;  1       2      3      4      5     6      7
 ; ORDER ; CUST ; NAME ; DATE ; TIME ; SUM ; AUTH ;
 ;
 W "<div id=""page2"">",!
 ;
 D DEFTEMPL
 ;
 I $D(@$$^W4GL("P1EZLI")@(LKH))<10!($G(@$$^W4GL("P1EZLI")@(LKH))=0) D TEMPLSORTDATE
 ;
 N I F I=1:1 Q:'$D(@TEMPL@(I))
 I I>10 W "<p style=""page-break-before:always"">",!
 ;
 W "<div dir="""_$$^%W1DIR_""">",!
 D
 .N NOM,SUGD S NOM=$$NOM,SUGD=""
 .I NOM<0 S NOM=-NOM,SUGD="iekif"
 .W " <span style=""color:black;font-size:"_$$^W3FSZ(14)_";text-align:center"">"_$$^%W1DICT($S($$W4LKH:"DLVDOCSLIST",1:"ORDERSLIST"),NOM_"<>"_SUGD)_"</span>"
 .I $$^W4ISCDLK($G(LKH)) D
 ..W " <br><span style=""color:black;font-size:"_$$^W3FSZ(14)_";text-align:center"">"_$$H2U^%L1FRM($$LKH^W4L(LKH))_"</span>"
 W "</div>",!
 ;
 W "<table id=""TblInvcAp"" dir="""_$$^%W1DIR_""" width=""96%"" border=""1"" cellspacing=""0"">",!
 W "<tr>"
  W "<th>"_$$^%W1DICT($S($$W4LKH:"DELIVERYDOC",1:"ORDER"))_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>"
  I $$COMP^W3PRM D
  .W "<th>"_$$^%W1DICT("MAZMIN")_"</th>"
  W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("TIME")_"</th>"
  W "<th>"_$$^%W1DICT("BEFORETAX")_"</th>"
  W "<th>"_$$^%W1DICT("AFTERTAX")_"</th>"
  W "<th>"_$$^%W1DICT("DELIVERYDOC")_"</th>"
  D
  .I $$GIMA^W4PRM  W "<th>"_$$^%W1DICT("QNITEMS")_"</th>" Q
  .W "<th>"_$$^%W1DICT("AUTHORITY")_"</th>"
 W "</tr>",!
 ;
 N IT,SHUM,SLMAM,SHUMMAM S IT=0,SHUM=0,SHUMMAM=0,SHZ=0,SLMAM=0
 N ORD,CUST,NAME,MAZMIN,DATE,TIME,SUM,ASM,TM
 ;
 D TEMPLIT K @TEMPLIT
 ;
 F I=1:1 Q:'$D(@TEMPL@(I))  D
 .S IT=IT+1
 .N A S A=$G(^(I))
 .S ORD=$P(A,"\")
 .S CUST=$P(A,"\",2)
 .S NAME=$P(A,"\",3)
 .S MAZMIN=""
 .I ORD D
 ..S MAZMIN=$$MAZMIN^W4HZMST(ORD)
 ..D PARORD(ORD)
 .S DATE=$P(A,"\",4)
 .S TIME=$P(A,"\",5)
 .S SUM=$P(A,"\",6)
 .S ASM=$P(A,"\",7)
 .I $$HZM^W4MSL(ORD) S ASM=$$HZMLAK^W4HZMST(ORD)
 .I $$GIMA^W4PRM,ORD S ASM=$$SQN(ORD)
 .I ASM="",$L(MAZMIN) S ASM=MAZMIN
 .S TM=$P(A,"\",8)
 .I 'TM S TM=$$TM^W4HZMST(ORD)
 .W "<tr onClick=""CurrentBorder(this.cells[0]);ShowOrder('"_ORD_"','ifr','1')"" style=""cursor:pointer"" >"
 .W " <td>"_$$RKV(ORD)_"</td>"
 .W " <td>"_$$RKV(CUST)_"</td>"
 .W " <td>"_$$RKV(NAME,"H")_"</td>"
 .I $$COMP^W3PRM D
 ..W " <td>"_$$RKV(MAZMIN,"H")_"</td>"
 .W " <td align=""center"">"_$$RKV(DATE)_"</td>"
 .W " <td align=""center"">"_$$RKV(TIME)_"</td>"
 .
 .N DT S DT=$$^%L1DC(DATE,3)
 .N AHMAM S AHMAM=$$MAMD^W4L(DT)
 .S LMAM=$J(SUM*100/(100+AHMAM),2,2)
 .
 .I $$SPA^%L1FRM(CUST)'?.P D
 ..S SHUM=SHUM+SUM,SHZ=SHZ+1
 ..N KMAM S KMAM=$$KMAM(ORD) 
 ..I KMAM<1 D
 ...N SNOMAM S SNOMAM=SUM-(SUM*KMAM)
 ...S LMAM=$J(SUM*KMAM*100/(100+AHMAM)+SNOMAM,2,2)
 ..S SHUMMAM=SHUMMAM+(SUM*KMAM)
 ..S SLMAM=SLMAM+LMAM
 .
 .W " <td dir=""LTR"" align=""right"">"_$$RKV(LMAM,"N")_"</td>" ; --- !!!
 .W " <td dir=""LTR"" align=""right"">"_$$RKV(SUM,"N")_"</td>" ; --- !!!
 .W " <td align=""center"">"_$$RKV(TM)_"</td>"
 .W " <td>"_$$RKV(ASM,"H")_"</td>"
 .W "</tr>",!
 ;
 W "<tr style=""font-weight:bold"">"
  N COL S COL=4 I $$COMP^W3PRM S COL=5
  W "<td colspan="""_COL_""">"_$$^%W1DICT($S($$W4LKH:"TOTALDLVDOCS",1:"TOTALORDERS"))
   W " : <span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"_SHZ_"</span>"
  W "</td>"
  W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
  W "<td dir=""LTR"" "
   W "style=""color:black;font-size:"_$$^W3FSZ(12)_";text-align:right"">"
   W $$RKV($J(SLMAM,2,2),"N")
  W "</td>"
  ;
  W "<td dir=""LTR"" "
   W "style=""color:black;font-size:"_$$^W3FSZ(12)_";text-align:right"">"
   W $$RKV($J(SHUM,2,2),"N")
  W "</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
 W "</tr>",!
 W "</table>",!
 ;
 I $G(@$$^W4PRM@("PARHB")) D PARHB,SHOWPARHB
 ;
 W "</div>",!
 Q
 ;
 ;
RKV(VL,PR) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(VL)
 I $G(PR)["N" Q $S(VL<0!(PR="NZ"):"<span style=""color:red"">",1:"")_$J(VL,2,2)_$S(VL<0!(PR="NZ"):"</span>",1:"")
 Q VL
 ;
BF(I) ;
 N BF
 S BF=$J($G(BFTAX(I)),2,2)
 I $$NOM<0!$$NEWHBZ D
 .S BF="<span style=""color:red"">"_-BF_"</span>"
 Q BF
 ;
AF(I) ;
 N AF
 S AF=$J($G(AFTAX(I)),2,2)
 I $$NOM<0!$$NEWHBZ D
 .S AF="<span style=""color:red"">"_-AF_"</span>"
 Q AF
 ;
PARHB ;
 N (JB)
 D DEFTEMPL,TEMPLIT K @TEMPLIT
 F I=1:1 Q:'$D(@TEMPL@(I))  D
 .N A S A=$G(^(I))
 .S ORD=$P(A,"\")
 .I ORD D PARORD(ORD)
 Q
 ;
PARORD(ORD) ;
 N (JB,ORD)
 Q:$G(ORD)=""
 D TEMPLIT
 N N S N="" F  S N=$O(@$$^W4ORD@(ORD,N)) Q:N=""  I N D
 .S A=$G(^(N)),PAR=$P(A,"\") Q:$E(PAR)'?1N
 .S @TEMPLIT@(PAR)=$G(@TEMPLIT@(PAR))+$P(A,"\",5)
 .S @TEMPLIT@(PAR,ORD)=$G(@TEMPLIT@(PAR,ORD))+$P(A,"\",5)
 .S N1="" F  S N1=$O(@$$^W4ORD@(ORD,N,N1)) Q:N1=""  I $E(N1)?1N D
 ..S A1=$G(^(N1))  
 ..S @TEMPLIT@(N1)=$G(@TEMPLIT@(N1))+$P(A1,"\",3)
 ..S @TEMPLIT@(N1,ORD)=$G(@TEMPLIT@(N1,ORD))+$P(A1,"\",3)
 Q
 ;
SHOWPARHB ;
 N (JB) D TEMPLIT
 W "<p style=""font-size:"_$$^W3FSZ(14)_""">"
  W $$^%W1DICT("RIKUZPRITIM")
 W "</p>",! 
 W "<p></p>",!
 ;
 W "<table id=""TblPar"" dir="""_$$^%W1DIR_""" width=""36%"" border=""1"" cellspacing=""0"">",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th>"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th>"_$$^%W1DICT("QUANT")_"</th>"
 W "</tr>",!
 ;
 N N S N="" F  S N=$O(@TEMPLIT@(N)) Q:N=""  D 
 .N QN S QN=+$G(^(N)) 
 . W "<tr>" 
 .  W "<td>"_N_"</td>"
 .  W "<td>"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</td>"
 .  W "<td>"_QN_"</td>"
 . W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
NEWHSB(LKH,DAT,HZMS,HZMF) ;
 N (JB,%ARG,%REM,LKH,DAT,HZMS,HZMF,SHUM)
 S DATF=DAT,DF=$$^%L1DC(DATF,3)
 S HZMS=$G(HZMS)
 S HZMF=$G(HZMF)
 S IT=0,ITS=0,SHUM=0,SHUMMAM=0,SLKH=0,LKHO=""
 D GLHB
 ;
 D KILLTEMPL
 ;
 ;            ^TEMPL -SEFAH
 ;      ;     ^TMPLHB - FOR ^KLIN ( INVOICE IMAGE)
 ;
 I '$D(@$$^W4GL("P1EZLI")@(LKH))!($G(@$$^W4GL("P1EZLI")@(LKH))=0) D HSBL
 ;
 I $D(@$$^W4GL("P1EZLI")@(LKH)),$G(^(LKH))'=0 D  ;----- IHUD LAKOHOT
 .D HSBL
 .N LKHR S LKHR=LKH N LKH S LKH=""
 .F  S LKH=$O(@$$^W4GL("P1EZLI")@(LKHR,LKH)) Q:LKH=""  D
 ..S PRHZ=0,SLKH=0
 ..I LKH'=LKHR D HSBL I PRHZ D SLKH
 ;
 S @TEMPLH@("HZMS")=$G(HZMS)
 S @TEMPLH@("HZMF")=$G(HZMF)
 S @TEMPLH@("SHUM")=$G(SHUM) ; --- !!!
 S @TEMPLH@("SHUMMAM")=$G(SHUMMAM) ; --- !!!
 S @TEMPLH@("DF")=$G(DF)
 S @TEMPLH@("IT")=$G(IT)
 Q
 ;
 ;
KILLTEMPL ;
 D TEMPLH,TMPLHB,TEMPLIT,DEFTEMPL
 K @TEMPLH,@TMPLHB
 K @TEMPL,@TEMPLIT
 Q
 ;
 ;
HSBL ;--- POISK HAZM I FORM-E HESHB
 N N,FLST,HZM,TRH,ZMANK,SHAA,SHULA,ASR
 S PRHZ=0
 ;
 D P1HL1,P1HL2,P1HL3,P1HL4
 ;
 I $$HBZ D  G EHSBL
 .N END S END=0
 .S HZM="" F  S HZM=$O(@$$^W4MAIN("VRM")@(HZM)) Q:HZM=""  I $$CORRECT(HZM) D  Q:END
 ..I 'END,$D(@P1HL4@(HZM)) D HSBHZM4(LKH,HZM)
 ;
 I $$GRNONOW D  G EHSBL
 .N END S END=0
 .S N="" F  S N=$O(@P1HL2@(N)) Q:N=""  D  Q:END
 ..I $G(^(N))'>DF S HZM=N I $$^W4ISORD(HZM) D HSBHZM(LKH,HZM) I $$HBNOW(LKH) S END=1 Q
 .;
 .I 'END S N="" F  S N=$O(@P1HL3@(N)) Q:N=""  I $$CORRECT(N) D
 ..I $G(^(N))'>DF D HSBHZM3(LKH,N) ;
 ;
 ;--------- SINGLE
 N END S END=0
 S HZM="" F  S HZM=$O(@$$^W4MAIN("VRM")@(HZM)) Q:HZM=""  I $$CORRECT(HZM) D  Q:END
 .I HZM'["-" D HSBHZM(LKH,HZM) I $$HBNOW(LKH) S END=1 Q
 .I 'END,$D(@P1HL3@(HZM)) D HSBHZM3(LKH,HZM) I $$HBNOW(LKH) S END=1 Q
 ;
EHSBL I $G(HZMF)<$G(HZMF(LKH)) S HZMF=$G(HZMF(LKH))
 Q
 ;
 ;
HSBHZM(LKH,HZM) ;
 ;INP: LKH,HZM, LKHO,FLST
 ;OUT: HZMS,HZMF
 ;-------------------------
 N (JB,%ARG,LKH,HZM,LKHO,FLST,LKHR,HZMS,HZMF,KAMHZM,IT,ITS,SHUM,SHUMMAM,SLKH,W4LHBNEW,PRHZ)
 D P1HL1
 S A=0 D ^W4IN
 D GA^W4SCREF(HZSCR,$$^W4ORD_"(HZM)") Q:'SHULA
 I 'TRH S TRH=$P(ZMANK," "),SHAA=$P(ZMANK,"  ",2)
 ;
 I $$ITRA^W4HZMST(HZM)>.1!($$ITRA^W4HZMST(HZM)<-.1),'$$^W4CLOSE(HZM) Q
 I '$$^W4CLOSE(HZM) D SETCLOSE^W4HZMST(HZM)
 ;
 N PR0 S PR0=0
 I $G(@$$^W4GL("P1EZLI")@(LKH))=0,$D(^(LKH))=11 S PR0=1
 D
 .N N1 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB","ASR",N1)) Q:N1=""  D
 ..N STAS S STAS=$G(^(N1))
 ..N LKHZ S LKHZ=$P(STAS,"*")
 ..I 'PR0,LKHZ'=LKH Q
 ..I PR0,LKHZ'=LKH,$$LKHR^W4L(LKHZ)'=LKH Q
 ..I $D(@P1HL1@(HZM,N1,"HSB")) Q
 ..I $$^W4ISCDLK($G(LKHR)),$D(@$$^W4GL("P1HL1")@(LKHR,HZM,N1,"HSB")) Q
 ..S ASR=$P(STAS,"*",4)
 ..S TIPAS=$P(STAS,"*",20)
 ..S HZMLAK=$$HZMLAK^W4HZMST(HZM)
 ..I $$HZM^W4MSD(HZM),$P(@$$^W4ORD@(HZM,"CB","ASR",N1),"*",7)'="" D
 ...I $O(@$$^W4ORD@(HZM,"CB","ASR",1))>1!(HZMLAK="") D
 ....S HZMLAK=$P(@$$^W4ORD@(HZM,"CB","ASR",N1),"*",7) ; ASM
 ....I $TR(HZMLAK," ","")?1A.A,$TR(HZMLAK," ","")'?1U.U D
 .....S HZMLAK=$$H2U^%L1FRM($$INVH^%L1FRM(HZMLAK))
 ..D TEMPL
 ..S @$$^W4MAIN("TMPLHB")@(LKH,HZM)=(ASR+$G(@$$^W4MAIN("TMPLHB")@(LKH,HZM)))_"\"_$$^%L1DC(TRH,3)_"\"_$G(HZMLAK)_"\"_$G(SHAA)
 ..S @$$^W4MAIN("TMPLHB")@(LKH,HZM,N1)=""
 ;
 I '$D(FLST) S HZMS(LKH)=HZM,FLST="" D
 .I $G(HZMS)>HZMS(LKH)!'$G(HZMS) S HZMS=HZMS(LKH)
 ;
 S HZMF(LKH)=HZM,KAMHZM=IT-ITS
 Q
 ;
 ;
HSBHZM3(LKH,HZM) ;  ------ P1HL3 -- HAZMANOT MI SNIF AHER
 ;INP: LKH,HZM, LKHO,FLST
 ;OUT: HZMS,HZMF,SHUM,SHUMMAM,SLKH
 ;----------------------------
 N (JB,%ARG,%REM,LKH,HZM,LKHO,FLST,LKHR,HZMS,HZMF,KAMHZM,IT,ITS,SHUM,SHUMMAM,SLKH,PRHZ)
 D P1HL1,P1HL3,TMPLHB
 I $D(@P1HL1@(HZM,1,"HSB")) Q
 I $$^W4ISCDLK($G(LKHR)),$D(@$$^W4GL("P1HL1")@(LKHR,HZM,1,"HSB")) Q
 Q:'($D(@P1HL3@(HZM))#2)
 S A=0 D ^W4IN
 S ASR=$P(@P1HL3@(HZM),"*",2)
 S TRH=$P(@P1HL3@(HZM),"*",3)
 S SHAA=$P(@P1HL3@(HZM),"*",4)
 S HZMLAK=$P(@P1HL3@(HZM),"*",5)
 S LKH1=$P(@P1HL3@(HZM),"*",6)
 ;
 D TEMPL
 S @TMPLHB@(LKH,HZM)=(ASR+$G(@TMPLHB@(LKH,HZM)))_"\"_TRH_"\"_HZMLAK_"\"_SHAA_"\"_LKH1
 ;
 I '$D(FLST) D
 .S HZMS(LKH)=$P(HZM,"-",2),FLST=""
 .I $G(HZMS)>HZMS(LKH)!'$G(HZMS) S HZMS=HZMS(LKH)
 S HZMF(LKH)=$P(HZM,"-",2),KAMHZM=IT-ITS
 Q
 ;
 ;
HSBHZM4(LKH,HZM) ;  ------ P1HL4 -- TEUDOT HEHZER
 ;INP: LKH,HZM, LKHO,FLST
 ;OUT: HZMS,HZMF,SHUM,SHUMMAM,SLKH
 ;----------------------------
 N (JB,%ARG,%REM,LKH,HZM,LKHO,FLST,LKHR,HZMS,HZMF,KAMHZM,IT,ITS,SHUM,SLKH,PRHZ)
 D P1HL1,P1HL4,TMPLHB
 I $D(@P1HL1@(HZM,1,"HSB")) Q
 I $$^W4ISCDLK($G(LKHR)),$D(@$$^W4GL("P1HL1")@(LKHR,HZM,1,"HSB")) Q
 Q:'($D(@P1HL4@(HZM))#2)
 S A=0 D ^W4IN
 S ASR=$P(@P1HL4@(HZM),"*",2)
 S TRH=$P(@P1HL4@(HZM),"*",3)
 S SHAA=$P(@P1HL4@(HZM),"*",4)
 S HZMLAK=$P(@P1HL4@(HZM),"*",5)
 S LKH1=$P(@P1HL4@(HZM),"*",6)
 ;
 D TEMPL
 S @TMPLHB@(LKH,HZM)=(ASR+$G(@TMPLHB@(LKH,HZM)))_"\"_TRH_"\"_HZMLAK_"\"_SHAA_"\"_LKH1
 ;
 I '$D(FLST) D
 .S HZMS(LKH)=$P(HZM,"-",2),FLST=""
 .I $G(HZMS)>HZMS(LKH)!'$G(HZMS) S HZMS=HZMS(LKH)
 ;
 S HZMF(LKH)=$P(HZM,"-",2),KAMHZM=IT-ITS
 Q
 ;
 ;-------------------- PERUT HAZMANOT -----------------
TEMPL ; INP: LKH,LKHO,HZM,IT,TRH,ASR,HZMLAK           ;
 ;      OUT: SHUM,SHUMMAM,SLKH,IT,HZMS,  ^TEMPL($P,IT)        ;
 ;-----------------------------------------------------
 D DEFTEMPL
 I 'IT S LKHO=LKH,SLKH=0
 ;
 I HZM'["-" S LKH1="" N NMB,LKH1
 S NMB=LKH
 ;
 I $D(@$$^W4ORD@(HZM)) D
 .S NMB=$$NMB^W4HZMST(HZM),LKH1=$$NAME^W4HZMST(HZM)
 ;
 I $L(NMB)<4 S LKH1=$$LKH^W4L(LKH)
 I $L(NMB)>3,$G(LKH1)="" S LKH1=$$LKH^W4L(NMB)
 S IT=IT+1 S PRHZ=1
 S @TEMPL@(IT)=$P(HZM,"-",1,2)_"\"_$S($L(NMB)>3:NMB,1:LKH)_"\"_LKH1_"\"_TRH
 S @TEMPL@(IT)=@TEMPL@(IT)_"\"_$$^%L1CLRTM(SHAA)_"\"_ASR_"\"_$G(HZMLAK)_"\"_$G(TM)
 I IT=1,'$D(FLST) S (HZMS,HZMF)=HZM
 ;
 I $$CORRECT(HZM) D
 .S SHUM=SHUM+ASR,SLKH=SLKH+ASR ; --- !!!
 .N KMAM S KMAM=$$KMAM(HZM)
 .S SHUMMAM=SHUMMAM+(ASR*KMAM)
 Q
 ;
 ;
KMAM(HZM) ;
 N KMAM S KMAM=$G(@$$^W4ORD@(HZM,"KMAM")) I KMAM="" S KMAM=1
 Q KMAM
 ;
HZGHB(LKH) ;
 ; INP: LKH,HZMS,HZMF
 N (JB,%ARG,%REM,LKH)
 D DEFTEMPL,TEMPLH,GLHB
 I $D(@TEMPL)<10 Q "NODATA!"
 S SHUM=$J($G(@TEMPLH@("SHUM")),2,2) ; --- !!!
 S SHUMMAM=SHUM
 I $D(@TEMPLH@("SHUMMAM"))#2 S SHUMMAM=^("SHUMMAM")
 S HZMS=$G(@TEMPLH@("HZMS"))
 S HZMF=$G(@TEMPLH@("HZMF"))
 S DF=$G(@TEMPLH@("DF"))
 ;
 S DS=$$^%L1DC($P($G(@$$^W4ORD@(+HZMS)),"\",29),3)-$G(@$$^W4PRM@("ITRAHZ"))
 ;
 S HOV=$$HOV(DS),LKH1=$$LKH^W4L(LKH)
 ;
 D
 .N DATF S DATF=$ZD(DF,"DD.MM.YY")
 .N DATS,HSB0 S HSB0=$O(@GLHB@(LKH,999999),-1)
 .S DATS=""
 .I HSB0 S DATS=$ZD($P(@GLHB@(HSB0),"\",8)+1,"DD.MM.YY")
 .I $$^%L1DC(DATS,3)<$$^%L1DC("01."_$E(DATF,4,8),3) S DATS="01."_$E(DATF,4,8)
 .I HZMS,HZMS=HZMF D  Q 
 ..S HRA=HZMS_$S($$HBZ:" xfgd zcerz",1:" dpnfd")_" xear"
 .
 .N NMDOC S NMDOC="zepnfd"
 .I $$^W4LKH S NMDOC="gelyn zecerz"
 .I $$HBZ S NMDOC="xfgd zecerz"
 .
 .I DATS,$$^%L1DC(DATS,3)<$$^%L1DC(DATF,3) D
 ..S HRA=DATF_" cr "_DATS_"-n dtewza "_NMDOC_" xear"
 .
 .I DATS,$$^%L1DC(DATS,3)'<$$^%L1DC(DATF,3) S HRA=DATF_" - l "_NMDOC_" xear" Q
 .S HRA=DATF_" cr "_NMDOC_" xear"
 .
 ;
 I $D(@TEMPL)<10,$G(HB),$D(@GLHB@(HB))<10 Q "NODATA!"
 ;
 S RMAM=$$MAM^W4L(LKH,$G(DF))
 ;
 ;;S @TEMPLH@(1)=$J(SHUM*100/(100+RMAM),2,2)_"\"_HRA_"\"_SHUM_"\@@" ; --- ??? !!!
 S @TEMPLH@(1)=$J(SHUMMAM*100/(100+RMAM)+(SHUM-SHUMMAM),2,2)_"\"_HRA_"\"_SHUM_"\@@" ; --- ??? !!!
 ;
 Q 1
 ;
 ;
TEMPLSORTDATE ;
 D DEFTEMPL
 N TMP,TMP1,A,ORD,DATE,TIME,IND
 N I F I=1:1 Q:'$D(@TEMPL@(I))  D
 .S A=$G(^(I))
 .S ORD=$P(A,"\")
 .S DATE=$P(A,"\",4)
 .S TIME=$P(A,"\",5)
 .S IND=$$^%L1DC(DATE,3)_$TR($J(I,5)," ",0)
 .S TMP(IND)=I
 ;
 S I=0
 N TMPG S TMPG=$$^W4MAIN("TMP")
 K @TMPG
 S IND="" F  S IND=$O(TMP(IND)) Q:IND=""  D
 .S I=I+1,@TMPG@(I)=$G(@TEMPL@(TMP(IND)))
 K @TEMPL
 M @TEMPL=@TMPG
 K @TMPG
 Q
 ;
 ;
NEW(PRM) ; -- SAVE NEW INVOICE
 N (JB,%ARG,%REM,PRM)
 S P1DZ=$$^W4DZ
 S DAT=$$GET^%W1PRM("DAT")
 S DT=$$^%L1DC(DAT,3)
 ;
 S LKH=$P(PRM,";"),TZ=$P(PRM,";",2),GR=$P(PRM,";",3)
 ;
 D GLHB,TEMPLH,TMPLHB,TEMPLIT,DEFTEMPL
 ;
 S SHUM=$J($$TOTH,2,2)
 I 'SHUM Q "NODATA!"
 ;
 S CODDOC="H"
 I SHUM'<0 S HB=$$^W4NEWNMB("H"),HB1=HB
 I SHUM<0!$$HBZ S HB=-$$^W4NEWNMB("TZ"),CODDOC="TZ",HB1=-HB
 ;
 S %TIM=$ZD($H,"24:60")
 ;
 S DF=$G(@TEMPLH@("DF"))
 I 'DF Q -1
 I DT'>50000 S DT=DF
 ;
 I '$$TZ^W4L(LKH),TZ D PUT^W4L(LKH,TZ,"TZ")
 ;
 N IGUL S IGUL=0
 ;
 I '$$^W4NOIGUL D
 .I +SHUM\1'=+SHUM,'$$^W4NOIGUL D
 ..N SHUM0 S SHUM0=SHUM
 ..S SHUM=$$SUM^W4IGUL(SHUM,1)
 ..S IGUL=SHUM-$J(SHUM0,2,2)
 ..S @GLHB@(HB,"IGUL")=$J(IGUL,2,2)
 ;
 S @GLHB@(HB)=$G(@TEMPLH@("HZMS"))_"\"_$G(@TEMPLH@("HZMF"))
 S @GLHB@(HB)=@GLHB@(HB)_"\"_$$^%L1DC($H,1)_"  "_%TIM_"\"_SHUM
 S $P(@GLHB@(HB),"\",7,8)=DT_"\"_DF
 S $P(@GLHB@(HB),"\",9)=$G(HRA1)
 ;
 S @GLHB@(HB,"AHMAM")=$$MAMD^W4L(DT)
 ;
 S LKHNAME=$$LKH^W4L(LKH)
 I LKH=$$^WVLKH,$G(@TEMPLH@("HZMS"))=$G(@TEMPLH@("HZMF")) D
 .N HZM S HZM=$G(@TEMPLH@("HZMS")) Q:'HZM
 .S LKHNAME=$G(@$$^W4ORD@(HZM,"CB","VC",1,"NAME"))
;
 I $$DELIS^W4PRM,$$HBNOW^W4L(LKH) D
 .N HZ S HZ=$G(@TEMPLH@("HZMS"))
 .S LKHNAME=$$COMP^W4HZMST(HZ)
 ;
 S LKHADDR=$$KTVMM^W4L(LKH)
 ;
 L +@GLHB@(HB):1
 D COLST
 F I=1:1:COLST D
 .S $P(@GLHB@(HB),"\",9+I)=$P($G(@TEMPLH@(I)),"\",2) ;-- COMMENTS
 ;
 S @GLHB@(HB,"MKR")=""
 ;
 N I,J S J=1 F I=14:1:14+(COLST*2)-1 S:'(I#2) J=J+1 I $D(@TEMPLH@(J)) D
 .S $P(@GLHB@(HB),"\",I)=$P(@TEMPLH@(J),"\",$S(I#2:3,1:1))
 ;
 M @GLHB@(HB,"HB")=@TEMPLH
 M @GLHB@(HB,"HZ")=@TEMPL
 M @GLHB@(HB,"IT")=@TEMPLIT
 ;
 N QNORD S QNORD=$$QNHBORD(LKH_";"_HB)
 S @GLHB@(HB,"PR")=LKHNAME_"\"_LKHADDR_"\"_TZ
 L  ;
 D ^W4HSBSV(HB1,LKH,"+",DF,$S(CODDOC="TZ"&(SHUM<0):-SHUM,1:SHUM),CODDOC,"A") ; --> KLIN,KLF,KLUP
 ;
 L +@$$^W4GL("KLIN")@(CODDOC,HB1)
 S MAC1=TMPLHB,MAC2=$$^W4GL("KLIN")_"(CODDOC,HB1)" D ^%S1GC1
 ;
 N N,N1
 S N="" F  S N=$O(@TMPLHB@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@TMPLHB@(N,N1)) Q:N1=""  D
 ..L +@$$^W4GL("P1HL1")@(N,N1):1
 ..I $D(@TMPLHB@(N,N1))=1 S @$$^W4GL("P1HL1")@(N,N1,1,"HSB")=HB
 ..S N2="" F  S N2=$O(@TMPLHB@(N,N1,N2)) Q:N2=""  D
 ...S @$$^W4GL("P1HL1")@(N,N1,N2,"HSB")=HB
 ..
 ..I N1["DOC-" D
 ...N TM S TM=$P(N1,"-",2)
 ...N NDOC S NDOC=$P($G(@$$^W4KLIN@("TM",TM)),"W",2) Q:NDOC=""
 ...S @$$^W4GL("W4DOC")@(NDOC,"TM","HB")=HB
 ...D ^%S3GLSV($$^W4GL("W4DOC")_"("""_NDOC_""",""TM"",""HB"")",$$^W4FGIB)
 ..
 ..I '$$HBZ D
 ...L +@$$^W4GL("P1HL3A")@(N,N1):1
 ...M @$$^W4GL("P1HL3A")@(N,N1)=@$$^W4GL("P1HL3")@(N,N1)
 ...L +@$$^W4GL("P1HL2")@(N,N1):1
 ...L +@$$^W4GL("P1HL3")@(N,N1):1
 ...K @$$^W4GL("P1HL2")@(N,N1),@$$^W4GL("P1HL3")@(N,N1)
 ...I N1'["DOC-",'$D(@$$^W4ORD@(N1,"ETHB2")) D SGHZ^W4SUM(N1)
 ...
 ...D ^%S3GLSV($$^W4GL("P1HL1")_"("""_N_""","""_N1_""")",$$^W4FGIB)
 ...D ^%S3GLSV($$^W4GL("P1HL3A")_"("""_N_""","""_N1_""")",$$^W4FGIB)
 ...D ^%S3GLSV($$^W4GL("P1HL2")_"("""_N_""","""_N1_""")",$$^W4FGIB,"K")
 ...D ^%S3GLSV($$^W4GL("P1HL3")_"("""_N_""","""_N1_""")",$$^W4FGIB,"K")
 ...L  ;
 ..
 ..I $$HBZ D
 ...L +@$$^W4GL("P1HL4")@(N,N1):1
 ...K @$$^W4GL("P1HL4")@(N,N1)
 ...D ^%S3GLSV($$^W4GL("P1HL4")_"("""_N_""","""_N1_""")",$$^W4FGIB,"K")
 ...L  ;
 ;
 D GLHB
 N TZOPR S TZOPR=$$GETP^%W1PRM("TZOPR")
 I TZOPR S @GLHB@(HB,"OPRTRTZ")=TZOPR
 ;
 D PUT^%W1PRM("MKRYD",HB_"HB")
 D PUT^%W1PRM("QNHBORD",QNORD)
 ;
 
 I $$SUM^W4HBMAS D HBMAS(HB,CODDOC)
 ;
 D KILLTEMPL
 Q HB
 ;
 ;
TOTH(STAM) ;
 N I,SUM,LF,AF S SUM=0
 N AHMAM S AHMAM=$$MAM^W4PRM
 ;
 S I="" F  S I=$O(@TEMPLH@(I)) Q:I=""  I I D
 .S LF=$P($G(^(I)),"\")
 .;;S AF=$J(LF*(100+AHMAM)*.01,2,2) ; --- ??? ???
 .S AF=$P($G(^(I)),"\",3) ; --- 28.01.21
 .S SUM=SUM+AF
 .I LF,'$P($G(^(I)),"\",3) S $P(^(I),"\",3)=$J(LF*(100+AHMAM)*.01,2,2)
 ;
 Q SUM
 ;
 ;
SLKH ;
 S IT=IT+1,@$$^W4MAIN("TEMPL")@(IT)="------- "_$G(LKH)_"\------\---------------\------\: -----\"_SLKH_"\\@@"
 S IT=IT+1,@$$^W4MAIN("TEMPL")@(IT)="\\\\\\\@@"
 S ITS=ITS+2
 Q
 ;
 ;------------------------------------- SOF HAZMANA HADASHA ----
LKHB ;
 D GLHB
 S NSTART="",NFIN=9999999,HB0=$ZP(@GLHB@(9999999))
 I HB0 S NSTART=$P(@GLHB@(HB0),"\",2)
 S RMAM=$G(@$$^W4PRM@("MAM")) I $$NOMAM^W4L(LKH) S RMAM=0
 Q
 ;
GLHB ;
 S GLHB=$$^W4GL("P1LHB")_"(LKH)"
 Q
P1HL1 ;
 S P1HL1=$$^W4GL("P1HL1")_"(LKH)"
 Q
P1HL2 ;
 S P1HL2=$$^W4GL("P1HL2")_"(LKH)"
 Q
P1HL3 ;
 S P1HL3=$$^W4GL("P1HL3")_"(LKH)"
 Q
P1HL4 ;
 S P1HL4=$$^W4GL("P1HL4")_"(LKH)"
 Q
TEMPLH ;
 S TEMPLH=$$^W4MAIN("TEMPLH")
 Q
TMPLHB ;
 S TMPLHB=$$^W4MAIN("TMPLHB")
 Q
DEFTEMPL ;
 S TEMPL=$$^W4MAIN("TEMPL")
 Q
 ;
TEMPLIT ;
 S TEMPLIT=$$^W4MAIN("TEMPLIT")
 Q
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
COLST S COLST=3
 Q
 ;
PRMTZMAM(STAM) ;
 Q $$PRMTZMAM^W4HSBYAD
 ;
ERR(LKH,ER) ;
 S @$$^W4MAIN("TMPHBERR")@(LKH)=ER
 Q
 ;
CORRECT(HZM) ;
 I $$^W4ISORD(HZM) Q 1
 I $P(HZM,"DOC-",2)>0 Q 1
 I $P(HZM,"TMZ-",2)>0 Q 1
 Q 0
 ;
PUTST(PRM) ;
 D TEMPLH
 N SH,CMNT,BF,AF
 S SH=$P(PRM,";") Q:SH<1
 S CMNT=$$CNWEB^%L1FRM($P(PRM,";",2))
 S BF=$J($P(PRM,";",3),2,2)
 S AF=$J($P(PRM,";",4),2,2) ; --- !!!
 N DT,DAT S DAT=$$GETP^%W1PRM("DAT") 
 I 'DAT S DT=$$^W4DZ
 I DAT S DT=$$^%L1DC(DAT,3)
 ;
 N AHMAM S AHMAM=$$MAMD^W4L(DT)
 I BF,'AF,AHMAM S AF=$J(BF*(100+AHMAM)*.01,2,2)
 S @TEMPLH@(SH+1)=BF_"\"_$$INVH^%L1FRM(CMNT)_"\"_AF
 Q
 ;
LTR(STAM) ;
 Q " dir=""LTR"" align=""right"" "
 ;
W4LKH(STAM) ;
 I $$^W4LKH Q 1
 Q 0
 ;
NOM(STAM) ;
 Q $G(%ARG("NOM"))
 ;
DIVBUT ;
 W "<div id=""divbut"">"
 D LISTCONT
 ;
 W "<br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   I '$$NOBIGMDP^W4PRM D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDPRINT"),"Submit('"_LKH_"')","color:green",",,,100")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   ;
   I $$CSR^W4LCBCR D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("CSRPrint",$$^%W1DICT("SUBMITANDCSRPRINT"),"Submit('"_LKH_"',1)","color:green",",,,200")
   .W "</td>"
   .W "<td>&nbsp;</td>",!
   ;
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
CHECKED(LKH) ;
 Q ""
 ;
CHECKORDLIST(LKH,NS) ;
 N VL S VL=+$$ORDLIST^W4L(LKH)
 I VL=NS Q " selected=""selected"" "
 Q ""
 ;
CHECKORDCONT(LKH,NS) ;
 N VL S VL=$$ORDCONT^W4L(LKH)
 I +VL=+NS Q " selected=""selected"" "
 Q ""
 ;
LISTCONT ;
 W "<div id=""listcont"" >",!
 W "<table dir="""_$$^%W1DIR_""" width=""60%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("PRINTORDERLIST")_" "
    W "<select id=""ordlist"">"
     W "<option value=""1"" "_$$CHECKORDLIST(LKH,1)_" >"_$$^%W1DICT("PRINTINORGONLY")_"</option>",!
     W "<option value=""2"" "_$$CHECKORDLIST(LKH,2)_" >"_$$^%W1DICT("PRINTINORGANDCOPY")_"</option>",!
     W "<option value=""0"" "_$$CHECKORDLIST(LKH,0)_" >"_$$^%W1DICT("NOPRINT")_"</option>",!
    W "</select>",!
   W "</td>"
   W "<td>"
     W $$^%W1DICT("PRINTORDERSCONTENT")_" "
     W "<select id=""ordcont"">"
      W "<option value=""0"" "_$$CHECKORDCONT(LKH,0)_" >"_$$^%W1DICT("NOPRINT")_"</option>",!
      W "<option value=""1"" "_$$CHECKORDCONT(LKH,1)_" >"_$$^%W1DICT("PRINTINORGONLY")_"</option>",!
      W "<option value=""2"" "_$$CHECKORDCONT(LKH,2)_" >"_$$^%W1DICT("PRINTINORGANDCOPY")_"</option>",!
     W "</select>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
QNHBORD(PRM) ; INPUT: LKH ,HB
 N LKH,HB
 S LKH=$P(PRM,";"),HB=$P(PRM,";",2)
 I '$$^W4ISCDLK(LKH) Q 0
 I 'HB Q 0
 D GLHB
 N HZ,NP,K S NP="",K=0
 F  S NP=$O(@GLHB@(HB,"HZ",NP)) Q:NP=""  D
 .S HZ=$P($G(^(NP)),"\") I HZ S K=K+1
 Q K
 ;
QNHBORDP(PRM)
 N LKH,HB
 S LKH=$P(PRM,";"),HB=$P(PRM,";",2)
 I 'LKH Q 0
 I 'HB Q 0
 I '$$ORDCONT^W4L(LKH) Q 0
 Q $$QNHBORD(PRM)
 ;
HBNOW(LKH) ; 
 I $$HBNOW^W4L(LKH),$$HBNOWMONTH^W4PRM Q 1
 Q 0 
 ;
GRNONOW(STAM) ; 
 N GR S GR=$G(%ARG("GROUP"))
 I GR,GR'=1.5 Q 1
 Q 0
 ;
GRNOW(STAM) ;
 Q ($G(%ARG("GROUP"))=1.5)
 ;
BACK ; 
 W "<script>",!
 I '$$GRNONOW W "MsgA('"_RES_"');",!
 W " Back()",!
 W "</script>",!
 Q
 ;
MELKH(STAM) ; 
 Q $$GETP^%W1PRM("LHBGMELKH")
 ; 
ADLKH(STAM) ; 
 Q $$GETP^%W1PRM("LHBGADLKH")
 ; 
MESUGL(STAM) ; 
 Q $$GETP^%W1PRM("LHBGMESUGL")
 ; 
ADSUGL(STAM) ; 
 Q $$GETP^%W1PRM("LHBGADSUGL")
 ; 
HBZ(STAM) ; 
 I $$GETP^%W1PRM("VD")="HBZ"!($G(%ARG("VD"))="HBZ") Q 1 
 Q 0 
NEWHBZ(STAM) ; 
 Q '$$NOM&$$HBZ 
 ;
SQN(ORD) ; 
 I '$G(ORD) Q 0
 N SQN S SQN=0 
 N N S N="" F  S N=$O(@TEMPLIT@(N)) Q:N=""  D
 .I $G(^(N,ORD)) S SQN=SQN+^(ORD)
 Q SQN 
 ;
 ; 
HBMAS(HB,CODDOC) ; 
 N (JB,%ARG,%REM,HB,CODDOC)
 ;;S ^AA("W4LHBNE-HBMAS","HB")=HB
 ;;S ^AA("W4LHBNE-HBMAS","CODDOC")=CODDOC
 S (RES,HBMAS)=""
 S DZ=$$^W4DZ
 N HBMAS S HBMAS=$$GETNOM^W4HBMAS(HB,CODDOC) I HBMAS Q
 S VUID=DZ_"_"_$$^W4MYDVN_"_"_$P($H,",",2)_"_"_CODDOC_"_"_HB
 S VATNUM=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",4))),"#",""),"_")
 S VATUN=$$SPA^%L1FRM($$MEUHAD^W4PRM)
 ;
 D ^W4HSBGET(HB,CODDOC)
 ;
 S AHMAM=$$MAMD^W4L(DZ)
 ;
 N SUMHB S SUMHB=W4HSB("TOT")
 ;
 S HBMASSUM=$$SUM^W4HBMAS
 S LMAM=$J(W4HSB("LMAM"),2,2)
 I $$ABS^%L1FRM(LMAM)<HBMASSUM!'HBMASSUM Q
 ;
 I '$D(W4HSB("TODATE")) S W4HSB("TODATE")=$ZD("DD.MM.YY")
 I '$D(W4HSB("ISSUETIME")) S W4HSB("ISSUETIME")=$ZD("DD.MM.YY")
 ;
 S HBDAT=$$DAT^W4HBMAS(W4HSB("TODATE"))
 S DATPC=$P(W4HSB("ISSUETIME")," ")
 S HBDATPC=$$DAT^W4HBMAS(DATPC)
 ;
 S DISC=$G(W4HSB("DISCNIS"))
 S DISC=$J(DISC*100/(100+AHMAM),2,2)
 ;
 S MAM=W4HSB("MAM")
 ;
 S VATLK=$G(W4HSB("TZ"))
 I 'VATLK S VATLK=$$VATLK^W4HBMAS(HB,CODDOC)
 ;
 ;;S TZOPR=$G(W4HSB("OPRTRTZ"))
 S TZOPR=$G(@$$^W4GL("W4HBMAS")@(CODDOC,HB,"OPRTRTZ"))
 I 'TZOPR S TZOPR=$G(@$$^W4PL@("OPRTRTZ"))
 S TZOPR=+TZOPR
 ;
 S PARAM=VUID_";"_+VATNUM_";"_+VATUN_";"_+VATLK
 S PARAM=PARAM_";"_HBDAT_";"_HBDATPC_";;;"_LMAM_";"_DISC_";"_MAM_";"_TZOPR
 ;;S ^AA("W4LHBNEW-HBMAS","PARAM")=PARAM
 ;
 K @$$^W4GL("W4HBMAS")@(CODDOC,HB,"ERROR")
 ;
 D ^W4HBMAS("HBMAS",PARAM)
 Q
 ;
 ;
GET(NM) ; 
 Q $$GET^W4EMV4(NM) 
 ;
ERHBMAS(PRM) 
 N HB,CODDOC
 S HB=$P(PRM,";")
 S CODDOC=$P(PRM,";",2)
 N HBMAS S HBMAS=$$GETNOM^W4HBMAS(HB,CODDOC) I HBMAS Q 0 
 N ER S ER=$$ERROR^W4HBMAS(HB,CODDOC) I ER=""!(ER=0)!(ER=200) Q 0
 Q ER 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


