W4IHBTM ; [ 20.12.23 21:11 ] [ 05.12.22 18:52 ] [ 10.01.19 19:33 ] 
 N (JB,%ARG,%REM,W4LHBNEW)
 N $ZT S $ZT="G SVER^%L1X"
 N SPK S SPK=$G(%ARG("SPK"))
 S DAT=$G(%ARG("DAT"))
 ;
 I $G(%ARG("NOM")) D KOTHSB($G(%ARG("NOM")),SPK,DAT)
 ;
 D PUT^%W3DEB("W4IHBTM","%ARG=[%ARG")
 ;
 D DEFTEMPS
 K @TEMPS
 S IT=0
 ;
 D HSBS(SPK)
 ;
BDK I '$D(@TEMPS) D  Q
 .W "<script>",!
 .W "MsgA('NODATA!');",!
 .W " Back()",!
 .W "</script>",!
 ;
 D DAF
 ;
 W "<br/>",!
 W "<div id=""divbut"" align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr align=""center"" >"
   I '$$VIEWTM D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_SPK_"')","color:green",",,,100")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
KOTHSB(NOM,SPK,DAT) ;
 D ^W4KOTHSB(NOM,SPK,DAT,"IHB")
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
 ;
DAF ;
 ;-- INPUT IT, SHUM
 ;         ^TEMPS
 ;  1       2      3      4      5
 ; ORDER ; CUST ; NAME ; DATE ; SUM ;
 D DEFTEMPS
 ;
 W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT($S($$IHBZTM:"DLVBACKDOCLIST",1:"DLVDOCLIST"))_"</span>",!
 ;
 I '$$VIEWTM D
 .W "<table dir="""_$$^%W1DIR_""" width=""70%"" border=""0"" cellspacing=""0"">",!
 .W " <tr><td colspan=""6"" "_$$INV^%W1ALIGN_" >"
 . W $$^%W1DICT("SIGNALL")_"&nbsp;&nbsp;"
  .W "<input type=""checkbox"" id=""SignAll"" "_$S($G(%ARG("FIRST")):"checked=""checked"" ",1:"")_""" onClick=""SignOrDeleteAll(this)"">",!
 .W " </td></tr>",!
 .W "</table>",!
 ;
 W "<table id=""TblOrd"" dir="""_$$^%W1DIR_""" width=""70%"" border=""1"" cellspacing=""0"">",!
 W "<tr>"
  W "<th width=""12%"">"_$$^%W1DICT($S($$IHBZTM:"DLVBACKDOC",1:"DELIVERYDOC"))_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("SPKNUMBER")_"</th>"
  W "<th width=""28%"">"_$$^%W1DICT("SPKNAME")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("DATE")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("BEFORETAX")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("AFTERTAX")_"</th>"
  I '$$VIEWTM W "<th width=""12%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 N IT,SLMAM,SAMAM S IT=0,SAMAM=0,SLMAM=0
 F I=1:1 Q:'$D(@TEMPS@(I))  D
 .N A S A=$G(^(I))
 .N ND S ND=$P(A,"\")
 .W "<tr>"
 .W " <td " D STYLE W ">"_$$RKV(ND)_"</td>"
 .W " <td " D STYLE W ">"_$$RKV($P(A,"\",2))_"</td>" ; -- SPK
 .W " <td " D STYLE W ">"_$$RKV($P(A,"\",3),"H")_"</td>" ; -- SPK NAME
 .W " <td align=""center"" " D STYLE W ">"_$$RKV($P(A,"\",4))_"</td>" ;-- DATE
 .S LMAM=$P(A,"\",5)
 .S AMAM=$P(A,"\",6)
 .W " <td dir=""LTR"" align=""right"" " D STYLE W ">"_$$RKV(LMAM,"N")_"</td>" ; SUM
 .W " <td dir=""LTR"" align=""right"" " D STYLE W ">"_$$RKV(AMAM,"N")_"</td>" ; SUM
 .I $D(@$$^W4MAIN("VRM")@(ND))!$$VIEWTM D
 ..S SLMAM=SLMAM+LMAM
 ..S SAMAM=SAMAM+AMAM
 ..S IT=IT+1
 .I '$$VIEWTM D
 ..W " <td align=""center""><input type=""checkbox"" id=""chk"_I_""" "
 ..W $S($G(%ARG("FIRST"))!$D(@$$^W4MAIN("VRM")@(ND)):"checked=""checked"" ",1:"")_" "
 ..W " onClick=""Sign(this,'"_I_"')"" />"
 ..W " </td>"
 .W "</tr>",!
 ;
 W "<tr style=""font-weight:bold"">",!
  W "<td colspan=""2"" id=""it"">"_$$^%W1DICT($S($$IHBZTM:"TOTALDLVBACKDOCS",1:"TOTALDLVDOCS"))_" : <span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"_IT_"</span></td>",!
  W "<td colspan=""2"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>",!
  W "<td id=""lmam"" dir=""LTR"" style=""color:black;font-size:"_$$^W3FSZ(12)_";text-align:right"">"_$$RKV(SLMAM,"N")_"</td>",!
  W "<td id=""amam"" dir=""LTR"" style=""color:black;font-size:"_$$^W3FSZ(12)_";text-align:right"">"_$$RKV(SAMAM,"N")_"</td>"
  I '$$VIEWTM W "<td>&nbsp;</td>"
 W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
RKV(VL,PR) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(VL)
 I $G(PR)="N" Q $S(VL<0:"<span style=""color:red"">",1:"")_$J(VL,2,2)_$S(VL<0:"</span>",1:"")
 Q VL
 ;
HSBS(SPK) ;--- POISK HAZM I FORM-E HESHB
 I $G(SPK)="" Q
 N DATF,DF,N,GL,IT,DT
 S DATF=DAT,DF=$$^%L1DC(DATF,3)
 S SLMAM=0,SAMAM=0
 D DEFTEMPS
 ;
 S GLFREE=$$^W4GL("W4FREEDOC")
 S IT=0
 N VRMTM S VRMTM=$$^W4MAIN("VRMTM") K @VRMTM
 ;
 I '$$VIEWTM D
 .N VDTM F VDTM="ITM","ITZ" D
 ..I $$IHBZTM,VDTM="ITM" Q
 ..S N="" F  S N=$O(@GLFREE@(SPK,VDTM,N)) Q:N=""  D
 ...N A S A=$G(^(N))
 ...N DTM S DTM=$$^%L1DC($P($G(@$$^W4GL("W4INP")@(SPK,VDTM,N)),"\",4),3)
 ...;;W "N="_N_" DTM="_DTM_" DF="_DF,!
 ...I N>0,DTM>DF Q
 ...I $$IHB^W4SPDOC(SPK,VDTM,N) D  Q
 ....K @GLFREE@(SPK,VDTM,N)
 ...S DT=$P(A,"\")
 ...S @VRMTM@(SPK,DT,VDTM,N)=""
 ;
 I $$VIEWTM D
 .S N="" F  S N=$O(@$$^W4GL("W4INP")@(SPK,"IHB",+$G(%ARG("NUMBER")),"ITM",N)) Q:N=""  D
 ..N VD S VD="ITM"
 ..N TM S TM=+N I TM<0 S TM=-TM,VD="ITZ"
 ..N A S A=$G(@$$^W4GL("W4INP")@(SPK,VD,TM)) Q:A=""
 ..S DT=$$^%L1DC($P(A,"\",4),3) Q:'DT
 ..S @VRMTM@(SPK,DT,VD,N)=""
 ;
 S DT="" F  S DT=$O(@VRMTM@(SPK,DT)) Q:DT=""  D
 .F VDTM="ITM","ITZ" D
 ..S N="" F  S N=$O(@VRMTM@(SPK,DT,VDTM,N)) Q:N=""  D
 ...D HSBITM(SPK,VDTM,N) ;
 ;
 K @VRMTM
 Q
 ;
 ;
HSBITM(SPK,VD,ND) ;
 ;INP: SPK,ITM, SPKO,FLST
 ;----------------------------------
 N (JB,%ARG,%REM,SPK,SLMAM,SAMAM,IT,VD,ND)
 ;
 ;;S GLINP=$$^W4GL("W4INP")_"("""_SPK_""","""_VD_""","""_ND_""")"
 D ^W4HSBGET(ND,VD,SPK) Q:$D(W4HSB)<10
 D DEFTEMPS
 ;
 S IT=IT+1
 S SUML=$G(W4HSB("LMAM"))
 S SUMA=$G(W4HSB("TOT"))
 I VD="ITZ",'$$IHBZTM S ND=-ND,SUML=-SUML,SUMA=-SUMA
 S @TEMPS@(IT)=ND_"\"_SPK_"\"_W4HSB("SPKNAME")_"\"_W4HSB("TODATE")_"\"_$J(SUML,2,2)_"\"_$J(SUMA,2,2)
 S SLMAM=SLMAM+SUML
 S SAMAM=SAMAM+SUMA
 Q
 ;
 ;
DEFTEMPS ;
 S TEMPS=$$^W4MAIN("TEMPS")
 Q
 ;
CRVRM(PRM) ;
 N TM,FLAG
 D PUT^%W3DEB("W4IHBTM-CRVRM","PRM=PRM")
 S TM=$P(PRM,";")
 S FLAG=$P(PRM,";",2)
 I FLAG S @$$^W4MAIN("VRM")@(TM)=""
 I 'FLAG K @$$^W4MAIN("VRM")@(TM)
 Q
 ;
CRALL(FUNC) ;
 N A,I,TEMPS,ND
 D DEFTEMPS
 ;
 K @$$^W4MAIN("VRM")
 ;
 I 'FUNC G CRALLE
 F I=1:1 Q:'$D(@TEMPS@(I))  S A=$G(^(I)) D
 .S ND=$P(A,"\")
 .S @$$^W4MAIN("VRM")@(ND)=""
CRALLE Q
 ;
 ;
STYLE ;
 N NOMD S NOMD=ND_"ITM"
 I ND<0,'$$IHBZTM S NOMD=-ND_"ITZ"
 I $$IHBZTM S NOMD=ND_"ITZ"
 W " style=""cursor:pointer"
 I $$IHBZTM W ";color:red"
 W """ onClick=""ShowSupplInvoice('"_SPK_"','"_NOMD_"','ifr','','1')"" "
 Q
 ;
FRMTMP(PRM) ;
 N (JB,%ARG,%REM,PRM)
 S (SHNH,SDMSH,SSUM,SMAM)=0
 S SPK=$P(PRM,";")
 S DAT=$P(PRM,";",2)
 S IHBZTM=($P(PRM,";",3)="IHBZTM")
 I '$G(SPK) Q "0;NOTSUPPLIER"
 N VRM,GLTMP S VRM=$$^W4MAIN("VRM")
 D GLTMP^W4DOC K @GLTMP
 N VRM1 S VRM1=$$^W4MAIN("VRM1") K @VRM1
 N VD
 ;
 N N S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S HD=$G(@$$INP(SPK,N,IHBZTM))
 .S HNAH=$P(HD,"\",12)
 .S SUM=$P(HD,"\",6)
 .S MAM=$P(HD,"\",7)
 .S HNH=$P(HD,"\",13)
 .S DMSH=$P(HD,"\",14)
 .I N<0,'IHBZTM S SUM=-SUM,MAM=-MAM,HNH=-HNH,DMSH=-DMSH
 .S DISCA=$J((SUM+HNH-DMSH)*100/(100-HNAH),2,2)-(SUM+HNH-DMSH)
 .S SHNH=SHNH+HNH+DISCA
 .S SDMSH=SDMSH+DMSH
 .S SSUM=SSUM+SUM
 .S SMAM=SMAM+MAM
 .S DLM="^"
 .N N1 S N1="" F  S N1=$O(@$$INP(SPK,N,IHBZTM)@(N1)) Q:N1=""  I N1 D
 ..S A=$G(^(N1))
 ..S CD=$P(A,"\")
 ..S MH=$J($P(A,"\",3),2,2)
 ..S QN=+$P(A,"\",4)
 ..I N<0 S QN=-QN
 ..S EM=$P(A,"\",7)
 ..S SER=$P(A,"\",8)
 ..S DISC=+$P(A,"\",5)
 ..S @VRM1@(CD_DLM_EM_DLM_MH_DLM_DISC_DLM_SER)=$G(@VRM1@(CD_DLM_EM_DLM_MH_DLM_DISC_DLM_SER))+QN
 .
 .S @GLTMP@("ITM",N)=""
 ;
 ;
 S I=0,AHMAM=$$MAM^W4PRM
 S DLM="^"
 S N="" F  S N=$O(@VRM1@(N)) Q:N=""  D
 .S QN=$G(^(N)) Q:'QN
 .S CD=$P(N,DLM),EM=$P(N,DLM,2),MH=$P(N,DLM,3),DISC=$P(N,DLM,4)
 .S SER=$P(N,DLM,5)
 .S I=I+1,@GLTMP@(I)=CD_"\"_$$MLNAME^W4MLPRT(CD)_"\"_MH_"\"_QN_"\"_DISC
 .S $P(^(I),"\",7)=EM
 .S $P(^(I),"\",8)=SER
 ;
 S $P(@GLTMP,"\")=SPK
 S $P(@GLTMP,"\",2)=$$NAME^W4SPK(SPK)
 S $P(@GLTMP,"\",3)=$$KTVM^W4SPK(SPK)
 S $P(@GLTMP,"\",4)=$$^%L1DC(DAT,".")
 S $P(@GLTMP,"\",5)=$$MAM^W4PRM
 S $P(@GLTMP,"\",6)=SSUM
 S $P(@GLTMP,"\",7)=SMAM
 S $P(@GLTMP,"\",13)=SHNH
 S $P(@GLTMP,"\",14)=SDMSH
 ;
 K @VRM1
 Q 1
 ;
 ;
INP(SPK,ND,IHBZTM) ;
 N NOMD S NOMD=ND I ND<0 S NOMD=-ND
 N INP S INP=$$^W4GL("W4INP")_"("""_SPK_""",""ITM"","""_NOMD_""")"
 I ND<0 S INP=$$^W4GL("W4INP")_"("""_SPK_""",""ITZ"","""_NOMD_""")"
 I $G(IHBZTM) S INP=$$^W4GL("W4INP")_"("""_SPK_""",""ITZ"","""_NOMD_""")"
 Q INP
 ;
IHBZTM(STAM) ;
 I $G(%ARG("VD"))="IHBZTM" Q 1
 Q 0
 ;
SHOWNAME(CD) ;
 I $G(CD)="" Q "&nbsp;"
 Q $$H2U^%L1FRM($$MLNAME^W4MLPRT(CD))
 ;
VIEWTM(STAM) ; 
 Q +$G(%ARG("VIEWTM")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
