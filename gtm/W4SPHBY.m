W4SPHBY ; [ 04.02.24 15:43 ] [ 29.01.19 07:00 ] [ 28.02.14 15:36 ] 
 N (JB,%ARG,%REM)
 N SPK S SPK=$G(%ARG("SPK"))
 S NOM=+$G(%ARG("NOM"))
 S VD=$G(%ARG("VD"))
 S SHOW=0
 S NODET=1
 S EXIST=$$DOCEXIST^W4SPDOC(SPK_";"_VD_";"_NOM)
 S EDIT=$$EDIT(SPK_";"_VD_";"_NOM)
 D PUT^%W3DEB("W4SPHBY","SPK=SPK&NOM=NOM&VD=VD&EDIT=EDIT&NODET=NODET")
 ;
 ;
 S DAT=""
 D ^W4HSBGET(NOM,VD,SPK) S DAT=$$DAT
 ;
 I 'DAT S DAT=$ZD($H,"DD.MM.YY")
 D KOTHSB(NOM,SPK,DAT,VD)
 ;
 D DAF
 ;
 W "<br/>"
 W "<div id=""divbut"" align=""center"" dir="""_$$^%W1DIR_""">"
 I $G(W4HSB("PAID")) D
 .W "<span style=""color:red;font-weight:bold"">"_$$^%W1DICT("INVOICEPAIDNOCHANGE")_"</span>",!
 .W "<br /><br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"" align=""center"" >",!
  W "<tr>"
   I $G(EDIT) D
   .W "<td align=""center"">"
   .  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_VD_"','"_SPK_"','"_NOM_"')","color:green",",,,100")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   ;
   I $G(EXIST),'$G(EDIT) D
   .W "<td align=""center"">"
   .  D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print('"_VD_"','"_SPK_"','"_NOM_"')","color:black",",,,100")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   .
   .I '$G(W4HSB("PAID")),'$G(%ARG("VIEWONLY")),$G(EXIST) D
   ..W "<td align=""center"">"
   ..  D ROUNDBUT^%W1JS("Update",$$^%W1DICT("UPDATE"),"Update('"_VD_"','"_SPK_"','"_NOM_"')","color:blue",",,,100")
   ..W "</td>"
   ..W "<td>&nbsp;</td>"
   ..W "<td align=""center"">"
   ..  D ROUNDBUT^%W1JS("Delete",$$^%W1DICT("DELETE"),"Delete('"_VD_"','"_SPK_"','"_NOM_"')","color:darkred",",,,100")
   ..W "</td>"
   ..W "<td>&nbsp;</td>"
   ;
   W "<td align=""center"">"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
KOTHSB(NOM,SPK,DAT,PR,EDIT) ;
 D ^W4KOTINP(NOM,SPK,DAT,PR,$G(EDIT))
 Q
 ;
TD W "<td width=""30%"">"
 Q
TDLTR W "<td dir=""LTR"" "_$$^%W1ALIGN
 Q
 ;
 ;
DAF ;
 N (JB,%ARG,SPK,DAT,NOM,VD,SHOW,EDIT,NODET,W4HSB)
 ;
 I $G(NOM) D ^W4HSBGET(NOM,VD,SPK)
 ;
 S WD=80
 I $$NEWMLY^W3PRM S WD=$S($$TM^W4SPDOC!$$ITZ^W4SPDOC:30,1:70)
 ;
 W "<br />",!
 W "<table id=""TblInvoice"" width="""_WD_"%"" cellpadding=""5"" border=""0"" "
  W "style=""padding:15px;border:ridge;2px"" dir="""_$$^%W1DIR_""""
 W ">",!
 W "<tr>"
  ;
  S W4SPK=""
  W "    <td colspan=""1"">"_$$^%W1DICT("DATE")_"</td>"
  W "    <td dir=""LTR"" "_$$^%W1ALIGN_" >" D SHOWDAT($G(DAT),NOM) W "</td>"
  I '$$TM^W4SPDOC,'$$ITZ^W4SPDOC D
  .W "    <td width=""15%"">&nbsp;</td>"
  .W "    <td colspan=""1"" "_$$^%W1ALIGN_" >"_$$^%W1DICT("PAYMENTDATE")_"</td>"
  .W "    <td dir=""LTR"" "_$$^%W1ALIGN_" >" D SHOWPDAT($G(DAT),SPK,NOM) W "</td>"
  W "</tr>",!
  ;
  I NODET D
  .W "<tr><td>"_$$^%W1DICT("DESCRIPTION")_"</td>"
  .W "    <td colspan=""5"">"_$$INP(NOM,"descr",85,"H","",1)_"</td>"
  .W "</tr>",!
  .W "<tr><td>"_$$^%W1DICT("BEFORETAX")_"</td><td>"_$$INP(NOM,"sumbft",7,2," onKeyUp=""OnChangeSum('1')"" ")_"</td>"
  .S AHMAM=$$MAMD^W4L(+$H)
  .I $G(NOM),$G(W4HSB("SPK")) S AHMAM=$G(W4HSB("AHMAM"))
  .W "    <td colspan=""2"">"_$$^%W1DICT("TAX")_"<span id=""ahmam"" >"_AHMAM_"</span>%&nbsp;&nbsp;&nbsp;"_$$INP(NOM,"tax",7,2,"readonly=""readonly"" ")_"</td>"
  .W "    <td colspan=""2"">"_$$^%W1DICT("AFTERTAX")_"&nbsp;&nbsp;&nbsp;"_$$INP(NOM,"sumaft",7,2," onKeyUp=""OnChangeSum('2')"" ")_"</td>"
  .W "</tr>",!
  ;
  I VD'="IHBZ",VD'="ITM",VD'="ITZ" D
  .W "<tr><td>"_$$^%W1DICT("PAID")_"</td><td id=""paid"">"_$$PAID_"</td>"
  .W " <td colspan=""2"">"_$$^%W1DICT("PAYMENTNUMBER")_$$SPC(8)_"<b>"_$$PAYMENT_"</b></td>"
  .W " <td colspan=""2"">"_$$^%W1DICT("ITRA")_$$SPC(10)_"<span id=""itra"" style=""font-weight:bold;color:red"">"_$$ITRA_"</span></td>"
  .W "</tr>",!
  ;
  I NODET D
  .W "<tr>"
  .I EDIT D
  ..W "<td colspan=""2"" >"
  .. D ROUNDBUT^%W1JS("Upload",$$^%W1DICT("UPLOADPICTURE"),"Upload(event)","color:darkblue",",,,180")
  ..W "</td>",!
  .I NOM,$$PICDOC(NOM)'="" D
  ..W "<td colspan=""2"" >"
  .. D ROUNDBUT^%W1JS("Show",$$^%W1DICT("SHOWDOCUMENT"),"ShowDoc('"_$G(NOM)_"')","color:darkred",",,,180")
  ..W "</td>",!
  .W "</tr>",!
 W "</table>",!
 Q
 ;
PUT(PRM) ; -- SAVE NEW INVOICE
 N (JB,%ARG,%REM,PRM)
 D PUT^%W3DEB("W4SPHBY-PUT","PRM=PRM")
 ;
 D PRS^%L1FRM(PRM,"EDIT;VD;SPK;NUMBER;DAT;PDAT;DESCR;SUM;MAM;PIC;HRA",";")
 N I
 F I="VD","SPK","NUMBER","DAT","PDAT","DESCR","SUM","MAM","PIC","HRA" D
 .S @I=$TR($G(@I),"\","/")
 ;
 I '$L(VD) Q "-1;DOCKINDISWRONG"
 ;
 S GLS=$$^W4GLS I GLS="" Q "-2;DOCKINDISWRONG"
 ;
 I $G(NUMBER)="" Q "-3;DOCNUMBERISWRONG"
 I '$G(SPK) Q "-4;SUPPLNUMBERISWRONG"
 ;
 N STHD S STHD=$G(@$$^W4MAIN("TMPHB"))
 ;
 I $D(@GLS@(SPK,VD,NUMBER)),'EDIT Q "-5;DOCEXIST"
 ;
 S DTOLD=$P(STHD,"\",4)
 I $D(@GLS@(SPK,VD,NUMBER)),EDIT,DTOLD D
 .S DTOLD=$$^%L1DC(DTOLD,3)
 .K @$$^W4INPDIR@(DTOLD,SPK,VD,NUMBER)
 ;
 L +@GLS@(SPK,VD,NUMBER):1
 ;
 K @GLS@(SPK,VD,NUMBER)
 S $P(STHD,"\",4)=DAT
 S AHMAM=$$MAMD^W4L($$^%L1DC(DAT,3))
 S $P(STHD,"\",5)=AHMAM
 S MAM=$J(SUM*AHMAM/(100+AHMAM),2,2)
 S $P(STHD,"\",6)=SUM
 S $P(STHD,"\",7)=MAM
 S $P(STHD,"\",8)=$ZD($H,"DD.MM.YY  24:60")
 S $P(STHD,"\",9)=$$HBR(HRA)
 S $P(STHD,"\",16)=$$HBR(DESCR)
 S $P(STHD,"\",17)=PDAT
 ;
 D SETITRA^W4SPK(SPK,$S(VD="IHBZ":-SUM,1:SUM))
 ;
 S @GLS@(SPK,VD,NUMBER)=STHD
 N DT S DT=$$^%L1DC(DAT,3)
 S @$$^W4INPDIR@(DT,SPK,VD,NUMBER)=$H
 ;
 L -@GLS@(SPK,VD,NUMBER)
 ;
PUTE ;
 ;;K @$$^W4MAIN("TMPHB")
 Q NUMBER
 ;
 ;
HBR(TXT) ;
 S TXT=$$CNWEB^%L1FRM(TXT)
 Q $$INVH^%L1FRM(TXT)
 ;
INP(NOM,ID,LN,PR,DOP,NOMXL) ;
 N VL S VL=""
 I $G(NOM) D  I '$G(EDIT) Q $$RKV(VL)
 .N FNC S FNC=$$FUNC^%UCASE(ID)
 .X "S VL=$$"_FNC
 .I $G(PR)="H" S VL=$$H2U^%L1FRM(VL)
 .I $G(PR)?1N.N D
 ..S VL=$J($S(VD="IHBZ":-VL,1:VL),PR,PR)
 ..I VD="IHBZ",'$G(EDIT) D
 ...S VL="<span style=""color:red"">"_$J(VL,PR,PR)_"</span>"
 ;
 N W S W="<input type=""text"" size="""_LN_""" "
 I '$G(NOMXL) S W=W_" maxlength="""_LN_""" "
 I ID'="descr" S W=W_" onClick=""this.select()"" "
 I $G(PR)="H" S W=W_" dir=""RTL"""
 E  S W=W_"  dir=""LTR"""
 N COLOR I VD="IHBZ" S COLOR=$S(VL'<0:"red",1:"black")
 E  S COLOR=$S(VL'<0:"black",1:"red")
 S W=W_" style=""color:"_COLOR_""" "
 S W=W_" id="""_ID_""""
 I $L($G(DOP)) S W=W_" "_DOP
 ;
 I $G(NOM) D
 .S W=W_" value="""_VL_""" "
 S W=W_">"
 ;
 Q W
 ;
 ;
DELETE(PRM) ;
 N VD,SPK,NOM,OK,W4HSB
 S OK=$$GETPRM(PRM) I 'OK Q OK  ; --> VD,DPK,NOM
 N GLS S GLS=$$^W4GLS I GLS="" Q "PRMWRONG"
 N GLSB S GLSB=$E(GLS,1,$L(GLS)-1)
 I '$D(@GLS@(SPK,VD,NOM)) Q "NOTDOCNMB"
 N GLSD S GLSD=$$^W4GLS("DEL")
 M @GLSD@(SPK,VD,NOM)=@GLS@(SPK,VD,NOM)
 N GLSDB S GLSDB=$E(GLSD,1,$L(GLSD)-1)
 D ^%S3GLSV(GLSDB_","""_SPK_""","""_VD_""","""_NOM_""")",$$^W4FGIB)
 D ^W4HSBGET(NOM,VD,SPK)
 I $G(W4HSB("DT")) D
 .K @$$^W4INPDIR@(W4HSB("DT"),SPK,VD,NOM)
 .D ^%S3GLSV($$^W4INPDIR_"("""_W4HSB("DT")_""","""_SPK_""","""_VD_""","""_NOM_""")",$$^W4FGIB,"K")
 K @GLS@(SPK,VD,NOM)
 D TIKITRA^W4SPK(SPK)
 D ^%S3GLSV(GLSB_","""_SPK_""","""_VD_""","""_NOM_""")",$$^W4FGIB,"K")
 Q 1
 ;
INVOICENMB(STAM)
 Q $G(NOM)
 ;
SPK(STAM) ;
 Q $G(W4HSB("SPK"))
 ;
SPK1(STAM) ;
 Q $G(W4HSB("SPKNAME"))
 ;
DAT(STAM) ;
 Q $G(W4HSB("TODATE"))
 ;
PDAT(STAM) ;
 Q $G(W4HSB("PDATE"))
 ;
DESCR(STAM) ;
 Q $G(W4HSB("DESCR"))
 ;
SUMBFT(STAM) ;
 Q $G(W4HSB("LMAM"))
 ;
SUMAFT(STAM) ;
 Q $G(W4HSB("TOT"))
 ;
TAX(STAM) ;
 Q $G(W4HSB("MAM"))
 ;
PAID(STAM) ;
 Q $G(W4HSB("PAID"))
 ;
PAYMENT(STAM) ;
 Q $P($G(W4HSB("NPY")),":",2)
 ;
ITRA(STAM) ;
 Q $J($G(W4HSB("TOT"))-$G(W4HSB("PAID")),2,2)
 ;
SHOWDAT(DAT,NOM) ;
 N DT
 I '$G(EDIT),$G(DAT) W $$RKV($$^%L1DC(DAT,".")) Q
 ;
 I $G(DAT) S DT=$$^%L1DC(DAT,3)
 I '$G(DAT) S DT=+$H
 D ^%W1DAT("DAT",DT)
 Q
 ;
SHOWPDAT(DAT,SPK,NOM) ;
 D PUT^%W3DEB("W4HSBY-SHOWPDAT","DAT=DAT&SPK=SPK&NOM=NOM")
 N DT
 I $G(DAT) S DT=$$^%L1DC(DAT,3)
 I '$G(DAT) S DT=+$H,DAT=$ZD(DT,"DD.MM.YY")
 N PDAT S PDAT=$$PDAT
 I 'PDAT S PDAT=$$PDATE^W4HSBGET(SPK,DAT)
 D PUT^%W3DEB("W4HSBY-SHOWPDAT","PDAT=PDAT")
 I '$G(EDIT) W $$RKV(PDAT) Q
 ;
 N DTP S DTP=$$^%L1DC(PDAT,3)
 D ^%W1DAT("PDAT",DTP)
 Q
 ;
RKV(TXT) ;
 Q "<font style=""font-weight:bold"">"_TXT_"</font>"
 ;
GETTMP(PRM) ;
 D PUT^%W3DEB("W4SPHBY-GETTMP","PRM=PRM")
 N VD,SPK,NOM,OK
 S OK=$$GETPRM(PRM) I 'OK Q OK
 ;
 K @$$^W4MAIN("TMPHB")
 S @$$^W4MAIN("TMPHB")=$G(@$$^W4GLS@(SPK,VD,NOM))
 I $P($G(@$$^W4MAIN("TMPHB")),"\")="" D
 .S $P(@$$^W4MAIN("TMPHB"),"\")=SPK
 Q 1
 ;
GETPRM(PRM) ;
 S VD=$P(PRM,";")
 S SPK=$P(PRM,";",2)
 S NOM=$P(PRM,";",3)
 I VD="" Q "NOVD"
 I 'SPK Q "NOSPK"
 I 'NOM Q "NONOM"
 Q 1
 ;
SPC(N) ;
 N SP,J S SP=""
 F J=1:1:N S SP=SP_"&nbsp;"
 Q SP
 ;
PICDOC(NOM) ;
 N MSD
 S MSD=$$GET^%W1PRM("MSD")
 N PATH,PATHL,TYPE,NOPIC,PICNAME,FLPIC,FLPICL,NOPIC
 S PATH=$$WEB^W3MAIN
 S PATH=PATH_MSD_"/itp/"
 S PATHL=$$WEBL^W3MAIN
 S PATHL=PATHL_MSD_"/itp/"
 S TYPE="jpg"
 S:'$D(PRE) PRE="IHB"
 ;
 S NOPIC=PRE_"logo."_TYPE
 I NOM="" Q ""  ;Q "0~"_PATH_NOPIC
 ;
 S PICNAME=PRE_NOM_"."_TYPE
 S FLPIC=PATH_PICNAME
 S FLPICL=PATHL_PICNAME
 I '$$EXIST^%L1ZOS(FLPICL) Q "" ;;Q "1~"_PATH_NOPIC
 D PUT^%W3DEB("W4SPHBY-PIC","CD=CD & FLPICL=FLPICL & FLPIC=FLPIC")
 Q FLPICL_"~"_FLPIC
 ;
INIT ;
 D ^%W1ARG,^W3CSS Q:'$G(%ARG("FIRST"))
 K @$$^W4MAIN("TMPHB")
 N SPK,STHD
 S SPK=$G(%ARG("SPK")) Q:SPK=""
 D PUT^%W1PRM("SPK",SPK)
 S $P(STHD,"\")=SPK
 I SPK,'$G(%ARG("EDIT")) D
 .S $P(STHD,"\",2)=$$NAME^W4SPK(SPK)
 .S $P(STHD,"\",3)=$$KTVM^W4SPK(SPK)
 .S $P(STHD,"\",15)=$$TZ^W4SPK(SPK)
 S @$$^W4MAIN("TMPHB")=STHD
 S %ARG("NOM")=+$G(%ARG("NOM"))
 Q
 ;
NODET(SPK,VD,NOM)
 I $G(VD)="" Q '$$NEWMLY^W3PRM
 I $G(SPK)="" Q '$$NEWMLY^W3PRM
 I VD="ITM"!(VD="ITZ") Q 0
 I '$G(NOM) Q '$$NEWMLY^W3PRM
 I NOM["[-]" S NOM=+NOM,VD="IHBZ"
 N TOT S TOT=$P($G(@$$^W4GL("W4INP")@(SPK,VD,NOM)),"\",6)
 I '$D(@$$^W4GL("W4INP")@(SPK,VD,NOM)) Q 1
 I $D(@$$^W4GL("W4INP")@(SPK,VD,NOM)),'$D(@$$^W4GL("W4INP")@(SPK,VD,NOM,1)) Q 1
 Q 0
 ;
EDIT(PRM)
 N EDIT,EXIST,SPK,VD,NOM S EDIT=0
 S SPK=$P(PRM,";")
 S VD=$P(PRM,";",2)
 S NOM=$P(PRM,";",3)
 ;
 S EXIST=$$DOCEXIST^W4SPDOC(SPK_";"_VD_";"_NOM)
 I $G(%ARG("EDIT")) S EDIT=1
 I 'EXIST S EDIT=1
 Q EDIT
 
 
 
 
