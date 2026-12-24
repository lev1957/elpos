W4ORDVW(ORD,COMPRADD,COMPRDEL,BO) ; [ 16.12.26 18:36 ] [ 14.09.26 17:40 ] [ 10.09.26 12:21 ] 
 ;----------------------------------------------------------------------------
 N (%ARG,JB,ORD,%REM,COMPRADD,COMPRDEL,BO,W4PCHBP) D ^W4IN
 S COMPRADD=+$G(COMPRADD)
 S COMPRDEL=+$G(COMPRDEL)
 S BO=+$G(BO)
 S PR800=$$GET^%W1PRM("PR800")
 D KILL^%W3DEB("W4ORDVW")
 D PUT^%W3DEB("W4ORDVW","W3ORDLS=W3ORDLS & ARG=[%ARG")
 Q:'$G(ORD)
 Q:$$^W4GETHZ(ORD)'=1
 I '$$TSTMRG^W4HZMST(ORD) S COMPRDEL=0
 ;
 D TMPS^W4MENU
 ;
 D ^W4OPORD(ORD)
 ;
 ;-------------  HEADER ------------------------------
 ;
 D W("<div align=""center"" >")
 ;
 I $G(@$$^W4ORD@(ORD,"ZICER")) D
 .W "<span style=""position:absolute;top:0;left:0;width:100%;height:4%;background-color:red;color:yellow;font-size:"_$$^W3FSZ(12)_";text-align:center;font-weight:bold"" >"
 . W $$^%W1DICT("WASREFUNDERRORSININTERNET")
 .W "</span>",!
 .W "<br>",!
 ;
 I $$LKMCARD^W4HZMST(ORD) D
 .W $$KOTSPAN("brown")
 . N LKMCARD,LKMNAME 
 . S LKMCARD=$$LKMCARD^W4HZMST(ORD)
 . S LKMNAME=$$H2U^%L1FRM($$LKMNAME^W4HZMST(ORD))
 . W $$^%W1DICT("CUSTCLUB")_" :  "_LKMCARD_" "_LKMNAME
 .W "</span><br>",!
 .
 ;
 I $$MM^W4PRM D
 .N MSD S MSD=$$MSDHZM^W4HZMST(ORD)
 .W $$KOTSPAN("darkgreen")
 . W $S($$GETP^%W1PRM("FAXHTM"):"",1:MSD_" ")_$$H2U^%L1FRM($$MSD^W3R(MSD))
 . I $$TSHL^W4HZMST(ORD)<0 D KOTDEL(ORD)
 .W "</span><br>",!
 ;
 N ORDZIC S ORDZIC=$$ZICHLK(ORD)
 ;
 I ORDZIC D
 .N TSZIC S TSZIC=$$TSHL^W4HZMST(ORD)
 ;
 I $G(@$$^W4GL("W4ZICER")@(ORD))'="" D  G MV
 .N A S A=^(ORD)
 .W "<div dir="""_$$^%W1DIR_""" >",!
 .W "<span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(22)_""">"
 . N PRM S PRM=$P(A,"\",2)
 . W $$^%W1DICT($P(A,"\"),PRM) 
 .W "</span>"
 .W "</div>",!
 ;
 I $G(@$$^W4GL("W4ZICI")@(ORD)) D
 .N ZICI S ZICI=^(ORD)
 .W "<div dir="""_$$^%W1DIR_""" "_$$^W4TOUCH_"=""ShowOrd('"_ZICI_"')"" >",!
 .W "<span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(22)_";text-decoration:underline;cursor:pointer"">"
 . W $$^%W1DICT("REFUNDOFORDER",ZICI) 
 .W "</span>"
 .W "</div>",!
 ;
 I $D(@$$^W4GL("W4ZIC")@(ORD))>9 D
 .W "<div dir="""_$$^%W1DIR_""" >",!
 .W "<span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(22)_""">"
 . W $$^%W1DICT("ORDERREFUNDEDBYORDER")_" " 
 .W "</span>"
 .N ZICORD
 .S ZICORD="" F  S ZICORD=$O(@$$^W4GL("W4ZIC")@(ORD,ZICORD)) Q:ZICORD=""  D
 ..W "<span "_$$^W4TOUCH_"=""ShowOrd('"_ZICORD_"')"" style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(22)_";text-decoration:underline;cursor:pointer"">"
 ..W ZICORD,"&nbsp;"
 ..W "</span>",! 
 .W "</div>",!
 ;
 I $$I^W4DEL(ORD) D
 .N ORDDEL S ORDDEL=$G(^(ORD))
 .W "<span "_$$^W4TOUCH_"=""ShowOrd('"_ORDDEL_"')"" style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(22)_";text-decoration:underline;cursor:pointer"">"
 .W $$^%W1DICT("DELETINGOFORDER",ORDDEL)
 .W "</span>",!
 .W "<br>",!
 ;
 ;
 I $$^W4DEL(ORD) D  G NOHN
 .N ORDDEL S ORDDEL=$G(^(ORD))
 .W "<span dir="""_$$^%W1DIR_""" "_$$^W4TOUCH_"=""ShowOrd('"_ORDDEL_"')"" style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(22)_";text-decoration:underline;cursor:pointer"">"
 .W $$^%W1DICT("DELETEDBYORDER",ORDDEL)
 .I $$MM^W4PRM D KOTDEL(ORDDEL)
 .W "</span><br>",!
MV ;
 I $G(@$$^W4GL("P1MOVE")@(P1DZ,ORD)) D  G NOHN
 .N NMBOLD S NMBOLD=$P($G(^(ORD)),"\",2)
 .W " <span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_""">"
 .W $$^%W1DICT("MOVINGFROMTABLE",NMBOLD)
 .W "</span><br>",!
 ;
 I $G(@$$^W4ORD@(ORD,"COPYDEL")) D
 .N ORDFROM S ORDFROM=$G(^("COPYDEL"))
 .W "<span "_$$^W4TOUCH_"=""ShowOrd('"_ORDFROM_"')"" style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(22)_";text-decoration:underline;cursor:pointer"">"
 .W $$^%W1DICT("RESTOREDFROMORDER",ORDFROM)
 .W "</span><br>",!
 ;
NOHN ;
 I $$PARNOHN(ORD) D
 .W " <span dir="""_$$^%W1DIR_""" style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_""">"
 .W $$^%W1DICT("MSGDISC*")
 .W "</span><br>",!
 ;--------------------------------------------------------------------------
 ;                       BODY
 ;--------------------------------------------------------------------------
 N WDTB S WDTB=100
 I $$NOCOMMENT S WDTB=98
 I $G(%ARG("WDTB")) S WDTB=%ARG("WDTB")
 ;
 S NODISC=$$NODISC
 ;
 N TB S TB="<table id=""TbOrd"" width="""_WDTB_"%"" cellspacing=""0"" class=""vw"""
 S TB=TB_" border=""1"" "
 S TB=TB_" style=""font-size:"_$$^W3FSZ(12)
 S TB=TB_""" "
 S TB=TB_"dir="""_$$^%W1DIR_""" id=""TblOrdVw"" name=""TblOrdVw"" >"
 D W(TB)
 N TR S TR="<tr style=""background-color:"_$$FNFG^W4CSS_";color:white"">"
 I $G(%ARG("PRINT"))!$G(%ARG("MAIL"))!$G(%ARG("FAX")) D
 .S TR="<tr style=""background-color:white;color:black"">"
 D W(TR)
 S CC=0
 S WD=4 I $$PICIT S WD=3
 S CC=CC+1 D W("  <th style=""width:"_WD_"%"">"_$$^%W1DICT("NPP")_"</th>")
 I '$$NOPCHBCD D
 .S WD=11 I $$PICIT S WD=9
 .S CC=CC+1 D W("  <th style=""width:"_WD_"%"">"_$$^%W1DICT("ITEMCODE")_"</th>")
 ;
 S WD=24 I $$PICIT S WD=20
 S CC=CC+1 D W("  <th style=""width:"_WD_"%"">"_$$^%W1DICT("ITEMNAME")_"</th>")
 ;
 I $$PICIT D
 .S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("PICTURE")_"</th>")
 ;
 I '$$NOPRC D
 .S CC=CC+1 D W("  <th style=""width:10%"">"_$$^%W1DICT("PRICE")_"</th>")
 S CC=CC+1 D W("  <th style=""width:8%"">"_$$^%W1DICT("QUANT")_"</th>")
 ;
 I '$$NOPRC D
 .I 'NODISC D
 ..S WD=10 I $$PICIT S WD=8
 ..S CC=CC+1 D W("  <th style=""width:"_WD_"%"">"_$$^%W1DICT("DISCOUNT")_"</th>")
 .S WD=12 I $$PICIT S WD=10
 .S CC=CC+1 D W("  <th style=""width:"_WD_"%"">"_$$^%W1DICT("SUM")_"</th>")
 ;
 I '$$NOCOMMENT D
 .I $$PICIT,$D(W4PCHBP) Q
 .S CC=CC+1  D W("  <th>"_$$^%W1DICT("COMMENT")_"</th>")
 D W(" </tr>")
 ;
 S MC=CC
 I $$BSL^W4PRM,$$BSCARD^W3HZMST(JB) D
 .W "<tr><td colspan="""_MC_""" style=""background-color:yellow;text-align:center;cursor:pointer"" "
 . W " "_$$^W4TOUCH_"=""BLShowBonus()"" "
 . W ">"_$$H2U^%L1FRM($$BSCLUB1^W3HZMST(JB))_"<br>"
 . W $$BSCARD^W3HZMST(JB)_" "_$$H2U^%L1FRM($$BSNAME^W3HZMST(JB))
 . W "</td>",!
 .W "</tr>",!
 ;
 S PR0=1
 N K
 I '($D(@TMPS@(2,"LAST"))#2) S @TMPS@(2,"LAST")=1
 S K=+$G(@TMPS@(2,"LAST"))
 N K1 S K1=$G(@TMPS@(2,K)) I K1<1 S K1=1
 N QNIT0,QN0,QNR,CDST0
 S CDST0="",QN0="",QNIT0="",QNIT1="",QNR="",PRMIN=0,CMAH="",AHST=""
 ;
 N I S I=K1-1 F  S I=$O(@$$^W4TMPORD@(I)) Q:I=""  I I D  D FIRE^W4HZORD(I,8)
 .N A,URST S A=$G(^(I)),URST=$P(A,"~")
 .S QNR=$$QNR^W3HZMST(JB,I),QN0=QNR
 .I QNR<0,COMPRDEL,$$TSHL^W3HZMST(JB)'<0 Q
 .
 .I URST=0 D  S PR0=1
 ..I $$PICIT,K>1 D
 ...D W("<tr style=""height:4px;font-size:"_$$^W3FSZ(5)_"""><td colspan="""_MC_""">&nbsp;</td></tr>")
 ..S HNT="",AHST="",QNIT1=""
 ..S QNIT0=$$ITRAST^W3HZMST(JB,I)
 ..I $G(COMPRDEL),'QNIT0,$$NOVWDEL Q
 ..S PRMIN=0 I QNR<0 S PRMIN=1
 ..I PRMIN,$G(@$$^W4TMPORD@("MVTO",I)) S PRMIN=2
 ..I '$$NOCOMMENT,'$D(W4PCHBP) D SENDED^W4HZORD(I,8)
 ..N PRT S PRT=$$CD(A)
 ..I $D(W4PCHBP),PRT=$$HZMH^W3PRM Q
 ..S CDST0=PRT
 ..N DELIMST0 S DELIMST0=$$DELIM^W4P(CDST0)
 ..N DLMST0 S DLMST0=$$DLM^W4P(CDST0)
 ..S PRT=$$SMB^W4BLNMVC(PRT)_PRT
 ..S STYLE=""
 ..I $$BSLPAR(CDST0) D
 ...S STYLE=" style=""background-color:lightyellow"" "
 ..I DELIMST0 D
 ...S STYLE=$$^W4DLMSTL
 ...S PRT=""
 ..I DLMST0 D
 ...S STYLE=$$DLM^W4DLMSTL
 ...S PRT=""
 ..
 ..D W("<tr id=""LV0"_I_""" name=""LV0"_I_""" "_$$CLASSBG_" "_STYLE_">")
 ..D K
 ..
 ..I '$$NOPCHBCD D
 ...N PRTCD S PRTCD=$$PRTCD(PRT)
 ...D W("  <td>&nbsp;"_PRTCD_"</td>")
 ..
 ..S PRT=$TR(PRT,"* ","")
 ..
 ..N NAM,DOP S NAM=$$NAM(A)_$$DESC(PRT)
 ..I '$$NOCOMMENT S DOP="" D DOP(I) S NAM=NAM_DOP
 ..D W("   <td style='font-size:"_$$^W3FSZ(12)_";font-weight:bold'>&nbsp;"_NAM_"</td>")
 ..
 ..I $$PICIT D
 ...D W("   <td align=""center"" >&nbsp;"_$S(DELIMST0!DLMST0:"&nbsp;",1:$$SHOWPIC(PRT))_"</td>")
 ..
 ..I DELIMST0!DLMST0 D  Q
 ...N COLSPAN S COLSPAN=MC-4+$$NOPCHBCD-$$PICIT
 ...I $$NOCOMMENT,'$$NOPRC S COLSPAN=COLSPAN+1
 ...I '$$NOPRC!'$$PICIT!'$D(W4PCHBP) D
 ....D W("   <td colspan="""_COLSPAN_""">&nbsp;</td>")
 ...I '$$NOCOMMENT D W("<td>"_$$H2U^%L1FRM($$CMNST^W3HZMST(JB,I))_"</td>")
 ..
 ..I '$$NOPRC D
 ...N MH S MH=$$MH(A)
 ...D W("   <td align=""center"" dir=""LTR"">&nbsp;"_$$SHOWMH(MH,A)_"</td>")
 ..
 ..N QNIT S QNIT=$$QNIT(I)
 ..I $G(PRT) D
 ...S QNIT=QNIT_$$SMB(PRT)
 ..D W("   <td align=""center"" dir=""LTR"" "_$S(PRMIN:$$CLASS(PRMIN),1:"")_">&nbsp;"_QNIT_"</td>")
 ..
 ..I '$$NOPRC D
 ...S CMAH=$$CMAH(I)
 ...S AHST=$$AHST(I)
 ...S NOTSFMVC=$$NOTSFMVC(I)
 ...I 'NODISC D
 ....D W("   <td class=""disc"" >&nbsp;"_AHST_CMAH_"</td>")
 ...
 ...N STR S STR="   <td align=""center"" dir=""LTR"" "_$$CLASS(PRMIN)
 ...I $$BSLPAR($$CD(A)) S STR=STR_" style=""background-color:lightyellow"" "
 ...S STR=STR_" >&nbsp;"_$$SUM(I)_"</td>"
 ...D W(STR)
 ..
 ..I '$$NOCOMMENT,'$$PICIT!'$D(W4PCHBP) D CMTD(I)
 ..D W("</tr>")
 ..I '$$NOCOMMENT,$$PICIT,$D(W4PCHBP),$L($$CMNTT(I)) D TRCMNT
 .
 .
 .I URST>0 D  ;---------- ADDONS ----------------
 ..;
 ..I $$CDC(A)!$$CDH(A) Q
 ..
 ..I COMPRADD D  S PR0=0 Q  ;----- LO LEHAZIG TOSAFOT
 ...Q:'PR0
 ...S MHADD=$$MHADD(I,QNIT0)
 ...I MHADD<0,'COMPRDEL S MHADD=-MHADD
 ...
 ...D W("  <tr "_$$CLASSBG_" style=""color:green;font-size:"_$$^W3FSZ(11)_""" id=""ADD"_I_""" name=""ADD"_I_""" >")
 ...D K
 ...
 ...I '$$NOPCHBCD D
 ....D W("    <td>&nbsp;</td>")
 ...
 ...D W("   <td>"_$$^%W1DICT("ADDITIONS")_"</td>")
 ...
 ...I $$PICIT D W("<td>&nbsp;</td>")
 ...
 ...I '$$NOPRC D
 ....N ST S ST="   <td dir=""LTR"" align=""center"""
 ....I MHADD S ST=ST_" style=""color:black"""
 ....S ST=ST_">&nbsp;&nbsp;"_$J(MHADD,2,2)_"&nbsp;</td>"
 ....D W(ST)
 ...
 ...D W("   <td>&nbsp;</td>")
 ...
 ...I '$$NOPRC,'NODISC D
 ....D W("   <td>&nbsp;</td>")
 ....
 ...N ST S ST=""
 ...I '$$NOPRC D
 ....S ST="   <td dir=""LTR"" align=""center"""
 ....I MHADD,'$G(PRMIN) S ST=ST_" style=""color:black"""
 ....S ST=ST_$$CLASS(PRMIN)
 ....N SUMADD
 ....S SUMADD=MHADD*$S($G(PRMIN):-1,1:1)
 ....I 'QNIT0,COMPRDEL S SUMADD=0
 ....S ST=ST_">&nbsp;&nbsp;"_$J(SUMADD,2,2)_"&nbsp;</td>"
 ...
 ...I '$$NOCOMMENT,'$$PICIT!'$D(W4PCHBP) S ST=ST_"<td>&nbsp;</td>"
 ...D W(ST_"</tr>")
 ..;
 ..I '$$QNIT(I),'$$CDA(A) Q
 ..
 ..;-------------- LEHAZIG TOSAFOT ---------------------
 ..N QNITI S QNITI=$$QNIT(I)
 ..S ST="  <tr "_$$CLASSBG
 ..S ST=ST_" style=""color:"_$$COLORADD^W4CSS(URST)_";font-size:"_$$^W3FSZ(11)_""" "
 ..S ST=ST_" id=""LV"_URST_I_""" name=""LV"_URST_I_""" >"
 ..D W(ST)
 ..
 ..D K
 ..
 ..I '$$NOPCHBCD D
 ...D W("    <td>&nbsp;"_$S($$CDA(A)!$$CDC(A)!$$CDH(A):"&nbsp;",1:$$CD(A))_"</td>")
 ..;
 ..D W("   <td")
 .. I $$CDA(A) D
 ... N FSZ S FSZ=12 I $E($$CD(A),2,20)>999 S FSZ=10
 ... D W(" style=""font-size:"_$$^W3FSZ(FSZ)_";font-weight:bold;color:brown"" ")
 .. I $$CDC(A) D W(" class=""hdgr"" style=""font-size:"_$$^W3FSZ(12)_""" ")
 ..D W(">")
 ..D W("&nbsp;&nbsp;&nbsp;&nbsp;"_$$NAM(A)_$$DESC($$CD(A))_"</td>")
 ..
 ..I $$PICIT D
 ...N CDT S CDT=$$CD(A)
 ...N PIC S PIC=$S($$PICEX(CDT):$$SHOWPIC(CDT),1:"&nbsp;")
 ...D W("   <td align=""center"" >"_PIC_"</td>")
 ..
 ..N MHADD S MHADD=$$MH(A)
 ..N HNT S HNT=$$AHP(A)
 ..
 ..I '$$NOPRC D
 ...N ST S ST="   <td dir=""LTR"" style=""text-align:center"
 ...S ST=ST_""""
 ...S ST=ST_">&nbsp;"_$S($$CDA(A)!$$CDC(A)!$$CDH(A):"&nbsp;",1:$$SHOWMH(MHADD,A))_"</td>"
 ...D W(ST)
 ...
 ..S ST="<td dir=""LTR"" "_$$CLASS(PRMIN)_" style=""text-align:center"">"
 ..;
 ..S ST=ST_"&nbsp;"_$S($$CDA(A)!$$CDC(A)!$$CDH(A):"&nbsp;",1:QNITI)
 ..S ST=ST_"</td>"
 ..D W("   "_ST)
 ..
 ..I '$$NOPRC D
 ...I 'NODISC D AHSTADD
 ...
 ...S ST="<td dir=""LTR"" style=""text-align:center"""_$$CLASS(PRMIN)_" >"
 ...N SUM S SUM=$$SUMA(A,I)
 ...N ST1 S ST1=SUM
 ...S ST=ST_"&nbsp;"_$S($$CDA(A)!$$CDC(A)!$$CDH(A):"&nbsp;",1:ST1)
 ...S ST=ST_"</td>"
 ...D W(ST)
 ..
 ..I '$$NOCOMMENT,'$$PICIT!'$D(W4PCHBP) D CMTD(I)
 ..
 ..D W("  </tr>")
 ..
 ..I '$$NOCOMMENT,$$PICIT,$D(W4PCHBP),$L($$CMNTT(I)) D TRCMNT
 ;
 W !
 ;
 I '$$NOCOMMENT,'$D(W4PCHBP) D SENDED^W4HZORD(99999,8)
 ;
 D W("</table>")
 D W("</div>")
 ;
 D W("<br>")
 ;
 ;
 S ERMSG=$$GET^%W1PRM("ERMSG")
 I ERMSG["<UNDEF" S ERMSG=""
 ;
 ;
 I $L(ERMSG) D
 .W "<script>",!
 .N MSG 
 .D
 ..I ERMSG?1N.N1"*".E S MSG=$P(ERMSG,"*",2,20) Q
 ..I ERMSG?1"ER:"1N.E S MSG=$P(ERMSG,":",3) Q
 ..S MSG=$P(ERMSG,";",2,2)
 .W " MsgA('"_$$CLWEB^%L1FRM(MSG)_"')",!
 .D KILL^%W1PRM("ERMSG")
 .W "</script>",!
 Q
 ;
HDST(I) ;
 N A S A=$G(@$$^W4TMPORD@(I))
 I $P(A,"~",18)'="" Q 1
 Q 0
 ;
HDSTNM(I) ;
 N A S A=$G(@$$^W4TMPORD@(I))
 N A1 S A1=$P(A,"~",18)
 Q $P(A1,"^",2)
 ;
KOTSPAN(COLOR) ;
 N ST S ST="<span dir="""_$$^%W1DIR_""" "
 S ST=ST_"style=""color:"_COLOR_";"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(16)_""" >"
 Q ST
 ;
KOTDEL(ORD) ;
 W $$KOTSPAN("red")
 I $G(@$$^W4ORD@(ORD,"MYDISC")) W " [ "_$$^%W1DICT("OURDEL")_" ]</span>" Q
 I '$G(@$$^W4ORD@(ORD,"MYDISC")) W " [ "_$$^%W1DICT("RESTDEL")_" ]</span>" Q
 Q
 ;
PRTCD(PRT)
 I $G(@$$^W4PRM@("HBBCODE")),$D(W4PCHBP) D  I PRT,$G(@$$^W4GL("W4BCODE")@(PRT)) Q $G(^(PRT))
 .S PRT=$TR(PRT,"*","")
 Q PRT
 ;
CLASS(PRMIN) ;
 I PRMIN=1 Q " class=""vwmin1"""
 I PRMIN=2 Q " class=""vwmin2"""
 I COMPRDEL,'$G(QNIT0) Q " class=""vwmin1"""
 Q " class=""vw0"""
 ;
CLASSBG(STAM) ;
 I PRMIN=1!($G(QNITI)<0) Q "class=""vwmin1"""
 I PRMIN=2 Q "class=""vwmin2"""
 I COMPRDEL,'$G(QNIT0) Q "class=""vwmin1"""
 Q "class=""vw0"""
 ;
 ;
MHADD(I,QNIT0) ;
 N MHADD,A1,A0,CD0,A1 S MHADD=0,A0="",A1="",CD0=""
 N I0 S I0=I+1 F  S I0=$O(@$$^W4TMPORD@(I0),-1) Q:I0=""  I I0 S A0=$G(^(I0)) Q:'$P(A0,"~")
 I $P(A0,"~")=0 S CD0=$P(A0,"~",2)
 ;
 N IT1 S IT1=1
 N I1 S I1=I-1 F  S I1=$O(@$$^W4TMPORD@(I1)) Q:I1=""  I I1 S A1=$G(^(I1)) Q:'$P(A1,"~")  D
 .N QNA,MHA
 .N KDISC S KDISC=$$KDISCADD(A1,$G(AHST))
 .S MHA=$J($P(A1,"~",4)*KDISC,2,2)
 .S QNA=$$QNA(A1)
 .I COMPRDEL,$$TSHL^W3HZMST(JB)>0,QNA<0 Q
 .I COMPRDEL,$$LV^W3HZMST(A1)=1 S QNA=$$ITRAST^W3HZMST(JB,I1)
 .
 .I COMPRDEL,$$LV^W3HZMST(A1)=2 D
 ..S QNA=$$QNA^W3HZMST(A1)
 ..S QNA=$$QNIT1^W3HZMST(JB,I1)*QNA
 .
 .I QNA["*" D
 ..N QN0 S QN0=$P(QNA,"*",2) I QN0="" S QN0=1
 ..S QNA=QNA*QN0
 .
 .;;W "A1="_A1_"  QNA="_QNA_" MHA="_MHA,!
 .S MHADD=MHADD+(MHA*QNA)
 ;
 I $$LMAM S MHADD=MHADD*100/(100+$$AHMAM^W4HZMST(ORD))
 Q MHADD
 ;
 ;
SHOWMH(MH,A)
 N NMB S NMB=$$NMB^W4HZMST(ORD)
 I NMB,$G(W4PCHBP)="TM",$$TMBLIMH^W4L(NMB) Q "&nbsp;"
 Q $J(MH,5,2)_$S($$^W4PRTBH($$CD(A))&MH:$$ZW,1:"")
 ;
LVIT(I) ;
 Q $$LVST^W3HZMST(JB,I)
 ;
ALIGN(STAM) ;
 I $$^%W1DIR="RTL" Q " align=""left"""
 Q " align=""right"""
 ;
CDA(A) ;
 I $E($$CD(A))="A" Q 1
 I $$CD(A)[$$H2U^%L1FRM("A") Q 1
 Q 0
 ;
SUG(A) ;
 I $G(A)="" Q "&nbsp;"
 I $G(ORD) N JB S JB=+ORD
 Q $$H2U^%L1FRM($$SUG1^W4P($$CD(A)))
 ;
CDC(A) ;
 I $$CD(A)["-C" Q 1
 Q 0
 ;
CDH(A) ;
 I $E($$CD(A))="H" Q 1
 Q 0
 ;
LV(A) ;
 Q $P(A,"~")
 ;
CD(A) ;
 N NM
 S NM=$TR($P(A,"~",2),"* ","")
 I NM="" Q "&nbsp;"
 Q NM
 ;
NAM(A) ;
 N NM
 ;
 S NM=$$H2U^%L1FRM($$CNWEB^%L1FRM($P(A,"~",3)))
 S NM=$$IT^W4NM($$CD(A),NM,1)
 I NM="" Q "&nbsp;"
 I $$NOMAM^W4P($$CD(A)) S NM="**"_NM
 ;;I $$^W4PRTBH($$CD(A)) S NM=$$ZW_NM
 Q NM
 ;
MH(A) ;
 N MH
 S MH=$P(A,"~",4)
 I MH="" Q "&nbsp;"
 I $$LMAM S MH=MH*100/(100+$$AHMAM^W4HZMST(ORD))
 Q $J(MH,2,2)
 ;
QNIT(I) ;
 N A S A=$G(@$$^W4TMPORD@(I))
 N LV S LV=$P(A,"~")
 N PREZATI S PREZATI=$$PREZATI^W3HZMST(JB,I)
 ;
 I LV,'PREZATI,COMPRDEL Q $$QNITTA(A,I)
 ;
 ;
 N ST,QN,QNR S QN=$$QN(A),QNR=$$QNR(A) ; -- WAS $$QN(A)
 N MRG S MRG=$$MRG^W3HZMST(JB,I)
 ;
 I 'MRG!(QNR<0) D  Q QNR_" "_$$PCQN^W4PIZZA(QN)
 .I QNR[":" S QNR=$P(QNR,":")
 .I QNR["|" S QNR=$P(QNR,"|")
 ;
 N QN2 S QN2=$$QNA(A)
 ;
 S QN=QNR
 I $E(QN,1,2)="1*" S QN=$E(QN,3,255)
 ;
 I 'COMPRDEL D
 .S ST=QN_"<span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(8)_""">"
 .S ST=ST_-MRG_"="_(QN-MRG)_"</span>"
 ;
 I COMPRDEL D
 .S ST=(QN-MRG)_"&nbsp;<span style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(8)_""">"
 .S ST=ST_QN_"-"_MRG_"="_(QN-MRG)_"</span>"
 ;
 Q ST
 ;
 ;
AHST(I) ;
 I $$LVIT(I)'=0 Q ""
 N A S A=$G(@$$^W4TMPORD@(I))
 N AHST S AHST=$$AHP(A)
 I 'AHST Q "&nbsp;"
 Q $J(AHST,2,2)
 ;
AHP(A) Q $P(A,"~",6)
 ;
CMAH(I) ;
 I $$LVIT(I)'=0 Q ""
 I '$$AHST(I) Q ""
 N SRVCMNT S SRVCMNT=$$HRP^W3HZMST(JB,I)
 I $D(@$$^W4TMPORD@("HNH",I)) D
 .N A S A=$G(^(I))
 .N SB1 S SB1=$P(A,"*",4)_" [ "_$$^W4NAME($P(A,"*",2))_" ]" I $L(SB1) D
 ..S SRVCMNT=$S($L(SRVCMNT):SRVCMNT_";",1:"")_SB1
 I '$L(SRVCMNT) Q ""
 Q "<br><span style=""color:darkblue;font-size:"_$$^W3FSZ(8)_""">"_$$H2U^%L1FRM(SRVCMNT)_"</span>"
 ;
NOTSFMVC(I) ;
 I $$LVIT(I)'=0 Q ""
 N A S A=$G(@$$^W4TMPORD@(I))
 N NOTSFMVC S NOTSFMVC=$$NOTSFHNH(A)
 Q NOTSFMVC
 ;
NOTSFHNH(A) Q $P(A,"~",8)
 ;
 ;
QNITT(I) ;
 N A S A=$G(@$$^W4TMPORD@(I))
 Q $$QNITTA(A,I)
 ;
 ;
QNITTA(A,I) ;
 N ST,QN S QN=$$QN(A)
 N LV S LV=$$LV^W3HZMST(A)
 N MULTY S MULTY=$$^W4MULTY
 ;
 I LV=1,$G(CDST0) D
 .I $$^W4EZI(CDST0)=1 S MULTY=1
 ;
 S QNIT1=$$QNIT1^W3HZMST(JB,I)
 ;
 N IT S IT=$S(LV=0:"",LV=1&MULTY:$G(QNIT0),LV=1&'MULTY:QNIT1,LV=2:QNIT1,1:"")
 N QN1 S QN1=$$QN1^W3HZMST(JB,I)
 S ST=""
 ;
 I 'IT Q ST
 ;
 D
 .I QN="" Q
 .I QN["*",LV=1 S ST=IT_"*"_$P(QN,"*",2,3) Q
 .I QN["*",LV=2,$L(QN,"*")=3 S ST=IT_"*"_$P(QN,"*",3) Q
 .I QN["*",LV=2,$L(QN,"*")=2 S ST=IT_"*"_$P(QN,"*",2) Q
 .;
 .N QN2 S QN2=QN
 .I QN2<0 S QN2=-QN2
 .I LV=1,'MULTY S ST=IT Q
 .I LV=1 S ST=$S(QN0:+QN2\QN0,1:QN2)*IT Q
 .I LV=1 S ST=$S(QN0:+QN2\QN0,1:QN2)*IT Q
 .I LV=2,IT=1 S ST=$S(QN1:+QN2\QN1,1:QN2) Q
 .I LV=2,IT'=1 S ST=IT_"*"_$S(QN1:+QN2\QN1,1:QN2) Q
 ;
 S ST=$$^W4QNR(ST)
 ;
 I $$QNPIZZA(QN) S ST=ST_"<br>"_$$^W4SHOWPZ(QN)
 Q ST
 ;
 ;
QNITR(I) ;
 Q $$ITRAST^W3HZMST(JB,I)
 ;
QNA(A)
 Q $P(A,"~",5)
 ;
QNL(A)
 N QN S QN=$$QN(A)
 I QN["*" S QN=$P(QN,"*",$L(QN,"*"))
 Q QN
 ;
QN(A) ;
 N QN S QN=$$QNA(A)
 ;;I $E(QN,1,2)="1*" Q $P(QN,"*",2)
 I QN="" Q "&nbsp;"
 Q QN
 ;
QNDIF(A) Q $P(A,"~",11)
 ;
QNR(A) ;
 N QN S QN=$$QN(A)
 Q $$QNR1(QN)
 ;
QNR1(QN) ;
 I QN["*" S QN=$$^W4QNR(QN)
 Q QN
 ;
 ;
KDISC(A)
 N CD S CD=$$CD(A)
 I $$^W4PRTBH(CD) Q 1
 Q (100-$$AHP(A))*.01
 ;
KDISCADD(A,AHST)
 N CD S CD=$$CD(A)
 N AHST1 S AHST1=$G(AHST)
 I $$^W4PRTBH(CD) Q 1
 I $G(NOTSFMVC) S AHST1=""
 Q (100-AHST1)*(100-$$AHP(A))*.0001
 ;
SUM(I) N A
 N NMB S NMB=$$NMB^W4HZMST($G(ORD))
 I NMB,$G(W4PCHBP)="TM",$$TMBLIMH^W4L(NMB) Q "&nbsp;"
 ;
 N A S A=$G(@$$^W4TMPORD@(I))
 Q $$SUMA(A,I)
 ;
 ;
SUMA(A,I) I $P(A,"~")=1,$G(NOTSFMVC) S AHST=""
 N QN
 I $G(COMPRDEL) S QN=$$QNITR(I)
 I '$G(COMPRDEL) S QN=$$QNR(A)
 ;
 N KDISC S KDISC=$S($$LV(A):$$KDISCADD(A,$G(AHST)),1:$$KDISC(A))
 N MH S MH=$$MH(A)
 ;
 Q $J(QN*MH*KDISC,2,2)
 ;
 ;
TOT(STAM) ;
 N AHUZ
 S AHUZ=$$HNHAH^W4HZMST(ORD)
 N TOT S TOT=$$TOTORD
 N TOTHN S TOTHN=$$TOTHN^W4HZORD(ORD)
 S DMS=$$DMSH^W4HZMST(ORD)
 S TOT=TOT+DMS-(TOTHN*AHUZ*.01)
 Q $J(TOT,2,2)
 ;
TOTORD(STAM) ;
 Q $$TOTORD^W3HZMST(JB)
 ;
AHSTADD ;
 N AHST1 S AHST1=AHST
 I $G(NOTSFMVC) S AHST1=""
 I $$^W4PRTBH($$CD(A)) S AHST1="",HNT=$S(MHADD:0,1:"")
 I 'MHADD S (AHST1,HNT)=""
 N VL
 S VL=$S($G(AHST1)&$G(HNT):+AHST1_"%*"_+HNT_"%",$G(AHST1):+AHST1_"%",$G(HNT):+HNT_"%",HNT=0:0,1:"")
 I $G(NOTSFMVC),'$G(HNT) S VL=""
 I 'VL S VL=$S(VL="":"&nbsp;",1:"0%")
 D W("   <td style=""color:brown;font-size:"_$$^W3FSZ(11)_""">"_VL_"</td>")
 Q
 ;
NMTD(SH) ;
 Q "QN"_SH
 ;
NMTDI(SH) ;
 Q "QNID"_SH
 ;
CMTD(I) ;
 N TD S TD="   <td id=""cmtd"_I_""" class=""hdgr"" "
 I $$PICIT,$D(W4PCHBP) S TD=TD_" colspan="""_(MC-1)_""" "
 S TD=TD_"style=""font-size:"_$$^W3FSZ(12)_";background-color:white;"
 S TD=TD_"text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""" >"
 D W(TD_"&nbsp;")
 I $D(TRCMNTSP) D W("</td>") Q
 ;
 N SRVCMNT
 S SRVCMNT=$$HRP^W3HZMST(JB,I)
 S SRVCMNT=$$^W4CLHRMV(SRVCMNT,1)
 ;
 I '$D(W4PCHBP) D
 .N MANA S MANA=$$GETI^W4DEFMN($$MANA^W3HZMST(JB,I))
 .I $L(MANA) S SRVCMNT=MANA_" "_SRVCMNT
 ;
 I $L(SRVCMNT)&($$LVIT(I)=0) D
 .S SRVCMNT="<span style=""color:black;font-size:"_$$^W3FSZ(9)_""">"_$$H2U^%L1FRM(SRVCMNT)_" </span>"
 .I $$AHST^W3HZMST(JB,I) S SRVCMNT=""
 ;
 N CMNTT S CMNTT=$$CMNTT(I)
 ;
 N CMNT S CMNT=""
 ;
 N A S A=$G(@$$^W4TMPORD@(I+1))
 ;
 I $$CD(A),$$CDC(A),+$$CD(A)=$$GCOUPIT^W4PRM,$$GCOUPIT^W4HZMST(ORD) D
 .S CMNTT=$$GCOUPRCP^W4HZMST(ORD)_" --> "
 .S CMNTT=CMNTT_" [ "_$$GCOUPTEL^W4HZMST(ORD)_" ] "_$$GCOUPPAYER^W4HZMST(ORD)
 .S SRVCMNT=""
 ;
 I $L(CMNTT) D
 .S CMNT="<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)
 .S CMNT=CMNT_";color:"_$S($$LVIT(I):"green",1:$$BGCOLOR^W4CSS)_""">"
 .S CMNT=CMNT_"<b>"_$$H2U^%L1FRM(CMNTT)_"<b/>"
 .S CMNT=CMNT_"</span>"
 ;
 S CMNT=SRVCMNT_CMNT
 ;
 I $D(W4PCHBP) D  Q
 .D W(CMNT_"</td>")
 ;
 I $D(@$$^W4TMPORD@("MVFROM",I)) D  Q
 .N A S A=$G(^(I))
 .N NMBFROM,ORDFROM
 .S ORDFROM=$P(A,";")
 .S NMBFROM=$P(A,";",2)
 .S CMNT="<span style=""color:darkblue;font-size:"_$$^W3FSZ(10)_""">"_ORDFROM_" "_$$^%W1DICT("TABLESHORT")_NMBFROM_"</span>&nbsp;"_CMNT
 .D W(CMNT)
 .D W("   </td>")
 ;
 I $D(@$$^W4TMPORD@("MVTO",I)),'$D(@$$^W4TMPORD@("MVFROM",I)) D  Q
 .N A S A=$G(^(I))
 .N NMBTO
 .S NMBTO=A
 .S CMNT="<span style=""color:darkblue;font-size:"_$$^W3FSZ(10)_"""> "_$$^%W1DICT("TABLESHORT")_NMBTO_"</span>&nbsp;"_CMNT
 .D W(CMNT)
 .D W("   </td>")
 ;
 I 'COMPRDEL,$$QNR^W3HZMST(JB,I)<0,$$LVIT(I)=0,'$D(@$$^W4ORD@(ORD,"BITHLK")),'$D(@$$^W4ORD@(ORD,"MPCHZ")) D  Q
 .N ST
 .S ST="<span style=""color:"_$$BGCOLOR^W4CSS_"""><b>"_$$H2U^%L1FRM($$SIBA1^W3HZMST(JB,I))_"</b></span><br/>"
 .S ST=ST_"<span style=""color:"_$S($$EX2KITCH^W3HZMST(JB,I):"red",1:"darkblue")_";font-size:"_$$^W3FSZ(8)_""" >"
 .S ST=ST_"&nbsp;"_$$H2U^%L1FRM($$WHODEL1^W3HZMST(JB,I))
 .S ST=ST_" "_$$TIMEDEL^W3HZMST(JB,I)_" </span>"
 .S ST=ST_"</td>"
 .D W(ST)
 ;
 N GLIST S GLIST=$$GLIST^W3HZMST(JB,I)
 I $L(GLIST) D
 .S CMNT=CMNT_" <span style=""color:black;font-size:"_$$^W3FSZ(8)_""">"
 .I GLIST="*" S GLIST=$$TV^%W1DICT($$^%W1LNG,"ALL")
 .S CMNT=CMNT_$$^%W1DICT("GLIST",GLIST)_"</span>"
 ;
 I CMNT="" S CMNT="&nbsp;"
 D W(CMNT)
 D W("   </td>")
 Q
 ;
HD ;
 Q
 ;
CMNTT(I) ;
 N CMNTT S CMNTT=$$CMNST^W3HZMST(JB,I)
 S CMNTT=$$^W4CLRCMN(CMNTT,1)
 Q CMNTT
 ;
K ;
 I $G(@TMPS@(2,"LAST"))=1 S @TMPS@(2,K)=I
 D W("  <td style=""text-align:center;background-color:orange"">"_K_"</td>")
 S K=K+1
 Q
 ;
W(TXT)
 W TXT,!
 Q
 ;
REM(STAM) S REM=$$GET^%W1PRM("REM")
 I REM["UNDEF" S REM="UNKNOWN"
 Q REM
 ;
KB ;
 N ORD S ORD=$G(%ARG("ORD")) Q:'ORD
 D W("<div>")
 D W("<table width=""100%"" dir="""_$$^%W1DIR_"""><tr>")
  D W("<td style=""color:red;font-weight:bold;font-size:"_$$^W3FSZ(12)_""">")
   D W($$H2U^%L1FRM($$HODAA^W4HZMST(ORD)))
  D W("</td>")
  D W("<td style=""color:darkblue;font-weight:bold;font-size:"_$$^W3FSZ(12)_""">")
   D W($$H2U^%L1FRM($$HRA2^W4HZMST(ORD)))
  D W("</td>")
 D W("</tr></table>")
 D W("</div>")
 ;
 I $D(@$$^W4ORD@(ORD,"BEFOREDEL")) D 
 .D W("<div style=""position:absolute;text-align:center;top:79%;width:99%"">")
 . D BEFOREDEL
 .D W("</div>")
 ;
 D W("<div style=""position:absolute;align:center;top:83%;width:760px"">")
 D W("<table width=""100%"" cellspacing="""_$$^W4KF(10)_""" class=""vw"" border=""0"" dir="""_$$^%W1DIR_""" >")
 N OKTSF S OKTSF=0
 N OKDEL S OKDEL=0
 D W("<tr>")
  D W("<td width=""4%"">&nbsp;</td>")
  D W("<td style=""font-size:"_$$^W3FSZ(16)_";color:brown"">")
  I $$^W4DEL(ORD) D 
  .N WHODEL,WHODEL1 S WHODEL1=""
  .N IND S IND=$O(@$$^W4ORD@(ORD,"BIT",9999),-1) I IND="" D W("&nbsp;") Q
  .S WHODEL=$$WHODEL^W4HZMST(ORD,IND)
  .I 'WHODEL D W("&nbsp;") Q
  .S WHODEL1=$$H2U^%L1FRM($$^W4NAME(WHODEL))
  .N POS,TIME S POS=$$DELPOS^W4HZMST(ORD,IND)
  .S TIME=$$ZMANDEL^W4HZMST(ORD,IND)
  .N ST S ST=$$^%W1DICT("WHODEL")_" : "_WHODEL1_"<br><span style=""color:darkblue;font-size:"_$$^W3FSZ(10)_""">"_TIME_" "_$$^%W1DICT("POSNUMBER")_" "_$$DELPOS^W4HZMST(ORD,IND)_"</span>"
  .D W(ST) 
  ;
  D W("</td>")
  D W("<td width=""20%"" align=""center"">")
  D
  .D  ; -- BDIKA IM ESH TOSAFOT
  ..N I
  ..S I="" F  S I=$O(@$$^W4ORD@(ORD,I)) Q:I=""  I I,$D(^(I))>10 S OKTSF=1 Q
  .D  ; -- BDIKA IM ESH BITULIM
  ..N I
  ..S I="" F  S I=$O(@$$^W4ORD@(ORD,I)) Q:I=""  I I,$$QN^W4HZMST(ORD,I)<0 S OKDEL=1 Q
  .;
  .I OKTSF D
  ..D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT($S(COMPRADD:"OPENVIEW",1:"COMPRESSVIEW"))_""" onClick="""_$S(COMPRADD:"OpenAdd()",1:"CloseAdd()")_""" />")
  .I 'OKTSF D W("&nbsp;")
  .D W("</td><td width=""20%"">")
  .I OKDEL,$$TSTMRG^W4HZMST(ORD) D
  ..D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT($S(COMPRDEL:"OPENDEL",1:"COMPRDEL"))_""" onClick="""_$S(COMPRDEL:"OpenDel()",1:"CloseDel()")_""" />")
  .I 'OKDEL D W("&nbsp;")
  ;
  D W("</td>")
  ;
  D W("<td width=""13%"">")
   D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT("PGDN")_""" "_$$^W4TOUCH_"=""PageDown()"" />")
  D W("</td><td width=""13%"" align=""center"">")
   D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT("PGUP")_""" "_$$^W4TOUCH_"=""PageUp()"" />")
  D W("</td>")
 D W("</tr>")
 D W("</table>")
 D W("</div>")
 ;
 I $D(@$$^W4ORD@(ORD,"ISHUR")) D
 .W "<div style=""position:absolute;align:center;top:85%;left:35%"">",!
 .N A S A=$G(^("ISHUR"))
 .W "<span style=""text-align:center;color:red;font-size:"_$$^W3FSZ(14)_""" >"
 . N WHO,DAT,EMDA
 . S DAT=$P(A,"\",1)
 . S WHO=$P(A,"\",2)
 . S EMDA=$P(A,"\",3)
 . W $$^%W1DICT("AUTHORISEDBY",WHO_"<>"_DAT_"<>"_EMDA)
 .W "</span>",!
 .W "</div>",!
 ;
 I $$DEL^W4DEL(ORD) D
 .N A S A=$G(@$$^W4GL("W4LINK")@(ORD))
 .N WHO,WHO1 S WHO=$P(A,"~",5) Q:WHO=""
 .N DAT,TIME,EMDA S (DAT,TIME,EMDA)=""
 .I WHO["^" D
 ..S DTIME=$ZD($P(WHO,"^",2),"DD.MM.YY  24:60")
 ..S EMDA=$P(WHO,"^",3),WHO=$P(WHO,"^")
 . 
 .S WHO1="" I WHO S WHO1=$$^W4NAME(WHO)
 .W "<div style=""position:absolute;align:center;top:95%;left:35%"">",!
 .W "<span style=""text-align:center;color:red;font-size:"_$$^W3FSZ(14)_""" >"
 . W $$^%W1DICT("DELETEDBY",WHO1_"<>"_DTIME_"<>"_EMDA)
 .W "</span>",!
 .W "</div>",!
 ;
 Q
 ;
 ;
BEFOREDEL ;
 N A S A=$G(^("BEFOREDEL"))
 N TSHL,HNH,HNHP,DMSH
 D PRS^%L1FRM(A,"TSHL\HNH\HNHP\DMSH","\")
 D W("<div dir="""_$$^%W1DIR_""" style=""text-align:center;font-size:"_$$^W3FSZ(16)_";color:brown"">")
 N ST S ST=$$^%W1DICT("BEFOREDEL")_" : "
 S ST=ST_$$^%W1DICT("TOPAY")_" "_$J(TSHL,2,2)_$$NBSP^%L1FRM(5)
 S ST=ST_$$^%W1DICT("DISC")_" "_$J(HNH,2,2)_$$NBSP^%L1FRM(5)
 S ST=ST_$$^%W1DICT("DISCITTOT")_" "_$J(HNHP,2,2)_$$NBSP^%L1FRM(5)
 S ST=ST_$$^%W1DICT("DMSH")_" "_$J(DMSH,2,2)
 D W(ST)
 D W("</div>")
 Q
 ;
LNDN(STAM) ;
 D TMPS^W4MENU
 N K S K=+$G(@TMPS@(2,"LAST"))+1
 N I S I=+$G(@TMPS@(2,K)) I 'I Q 0
 I '$D(@$$^W4TMPORD@(I)) Q 0
 S @TMPS@(2,"LAST")=K
 Q 1
 ;
LNUP(STAM) ;
 D TMPS^W4MENU
 N K S K=+$G(@TMPS@(2,"LAST"))-1
 I K<1 Q 0
 S @TMPS@(2,"LAST")=K
 Q 1
 ;
PGDN(STAM) ;
 D TMPS^W4MENU
 N K S K=+$G(@TMPS@(2,"LAST"))+11
 N I S I=+$G(@TMPS@(2,K)) I 'I Q 0
 I '$D(@$$^W4TMPORD@(I)) Q 0
 S @TMPS@(2,"LAST")=K
 Q 1
 ;
PGUP(STAM) ;
 D TMPS^W4MENU
 N K S K=+$G(@TMPS@(2,"LAST"))-11
 I K<1 S K=1
 S @TMPS@(2,"LAST")=K
 Q 1
 ;
DOP(I) ;
 S DOP=""
 N SHOWST S SHOWST=$G(@$$^W4PRM@("SHOWST"))
 N ST S ST=$G(@$$^W4TMPORD@("ST",I))
 I 'SHOWST Q
 I SHOWST D
 .N CDOV S CDOV=$P(ST,"\") Q:'CDOV
 .S DOP=DOP_" <span style=""font-size:"_$$^W3FSZ(8)_";color:darkblue"">"
 .;S DOP=DOP_"<br>"
 .S DOP=DOP_$$H2U^%L1FRM($$SHORT^W4NAME(CDOV))_"</span>&nbsp;&nbsp;"
 Q
 ;
NOCOMMENT(STAM) ;
 I $G(%ARG("NOCMNT")) Q 1
 I $G(BO) Q 1
 N MYDVN S MYDVN=$$^W4MYDVN
 ;;I $$KUPA^W4PLUK(MYDVN) Q 1
 Q 0
 ;
 ;
INIT ;
 D ^%W1ARG
 D KILLUR^W4MENU(1)
 D KILL^%W1PRM("W4MENU")
 D KILL^%W1PRM("STOUTBIT")
 D TMPS^W4MENU K @TMPS@("UR")
 N ORD S ORD=$G(%ARG("ORD"))
 ;
 I $$STAGE^W4PRM D
 .I ORD'<1 D PUT^%W1PRM("STAGE",+$$STAGE^W4HZMST(ORD)) ; -- 11/06/26
 ;
 D PUT^%W1PRM("VIEW",+$G(%ARG("VIEW")))
 I $G(%ARG("REM")) D PUT^%W1PRM("REM",$G(%ARG("REM")))
 I $L($G(%ARG("DLVWEB"))) D PUT^%W1PRM("DLVWEB",$G(%ARG("DLVWEB"))) D ^W4BGBODY
 D KILL^%W1PRM("W4CP")
 ;
 I $G(%ARG("PWRLNK")) D
 .D PUT^%W1PRM("DLVCSR",1)
 .D PUT^%W1PRM("PWRLNK",1)
 .D ^W4BGBODY
 ;
 D INITORD(ORD)
 Q
 ;
 ;
INITORD(ORD) ;
 S ORD=$G(ORD)
 ;
 I ORD D
 .D PUT^%W1PRM("HZM",ORD)
 .D PUT^%W1PRM("NMB",$$NMB^W4HZMST(ORD))
 .K @$$^W4ORD@(ORD,"SHOWITRA")
 ;
 I ORD>0 D
 .D KILL^%W1PRM("PYTOT"),KILL^%W1PRM("HZMMAIN") 
 ;
 D:$G(%ARG("KILLHRF")) KILL^%W1PRM("HRF")
 ;
 D KILL3^W4MENU ; --- *** LEV 31/05/14
 D KILL^%W1PRM("CURDEP")
 D KILL^%W1PRM("SUBGR")
 ;
 D CLEARTMPS
 I $L($G(%ARG("WIN"))) D PUT^%W1PRM("WIN",%ARG("WIN"))
 Q
 ;
 ;
CLEARTMPS ;
 D TMPS^W4MENU
 N N S N="" F  S N=$O(@TMPS@(N)) Q:N=""  D
 .I N'="PG",N'="CURSUG",N'="STATUS",N'="SHULH" K @TMPS@(N)
 Q
 ;
QNPIZZA(QN) ;
 Q $$QNPZ^W4PIZZA(QN)
 ;
NOPCHBCD(STAM) ;
 I $G(%ARG("NOCD")) Q 1
 I $D(W4PCHBP)&$$NOPCHBCD^W4PRM Q 1
 Q 0
 ;
PARNOHN(HZM) ;
 Q $$^W4PNOHN(HZM)
 ;
BSLPAR(PAR) ;
 I $$BSL^W4PRM,PAR=$$PARBON^WBPRM!(PAR=$$PARNKD^WBPRM) Q 1
 Q 0
 ;
NOVWDEL(STAM) ; 
 ;;Q 0
 I $G(%ARG("NOVWDEL"))=0 Q 0
 I $G(%ARG("NOVWDEL"))=1 Q 1
 Q $$NOVWDEL^W4PRM
 ;
LMAM(STAM) ; 
 Q $G(%ARG("LMAM")) 
 ;
ZW(STAM) ; 
 Q "<span style=""color:red"">*</span>" 
 ;
DESC(PRT) ; 
 N DESC S DESC=""
 I $G(%ARG("DESCR")) D
 .S PRT=$TR(PRT,"*","")
 .S DESC=$$DESC^W4P(PRT) Q:'$L(DESC)
 .I DESC[" == " S DESC=$P(DESC," == ",$S($$^%W1LNG="H":2,1:1))
 .S DESC="<br><span style=""font-size:"_$$^W3FSZ(8)_";color:brown"">"_DESC_"</span>"
 Q DESC
 ;
SRCFN(STAM) ;  
 N SRCFN
 S SRCFN="w4ordvwfn.jsp?JB="_$G(JB)_"&ORD="_$G(%ARG("ORD"))
 S SRCFN=SRCFN_"&VIEW="_$G(%ARG("VIEW"))_"&KILLHRF="_$G(%ARG("KILLHRF"))
 S SRCFN=SRCFN_"&WIN="_$G(%ARG("WIN"))_"&HIST="_$G(%ARG("HIST"))
 S SRCFN=SRCFN_"&VT="_$G(%ARG("VT"))
 S SRCFN=SRCFN_"&OPNWND="_$G(%ARG("OPNWND"))
 S SRCFN=SRCFN_"&WHO="_$G(%ARG("WHO"))
 Q SRCFN
 ;
NOPRC(STAM) ; 
 I $G(%ARG("NOPRC")) Q 1 
 Q 0 
 ; 
PICIT(STAM) ; 
 I $G(%ARG("SHOWPIC")) Q 1
 Q 0 
 ;
SHOWPIC(CD) ; 
 N ST S ST=""
 I '$$PICEX(CD) Q ""
 S ST="<img src="""_$$PIC^W4P(CD)_""" width=""110"" height=""70"" />"
 Q ST  
 ;
TRCMNT(PR) ; 
 D W("<tr><td style=""background-color:yellow"">&nbsp;</td>")
  D CMTD(I)
 D W("</tr>")
 Q
 ;
NODISC(STAM) ;
 I '$D(W4PCHBP) Q 0
 N N,TMPORD S OK=1
 S TMPORD=$$^W4TMPORD
 S N="" F   S N=$O(@TMPORD@(N)) Q:N=""  I N D  Q:'OK
 .S HN=$$HNST^W3HZMST(JB,N)
 .I HN S OK=0
 Q OK
 ;
PICEX(NCD) ;
 N (JB,%ARG,%REM,NCD,PRE)
 S MSD=$$GETP^%W1PRM("MSD")
 S PATHL=$$WEBL^W3MAIN
 S PATHL=PATHL_MSD_"/itp/"
 S TYPE="jpg"
 S:'$D(PRE) PRE="pic"
 ;
 I NCD="" Q 0
 ;
 S NCD=$TR(NCD,"*","")
 S PICNAME=PRE_NCD_"."_TYPE
 S FLPICL=PATHL_PICNAME
 ;
 I $$EXIST^%L1ZOS(FLPICL) Q 1
 Q 0 
 ;
 ;
SMB(CD) ;
 S CD=$TR(CD," *","")
 N SP S SP="&nbsp;"
 I $G(CD)="" Q SP
 I '$$DELIS^W4PRM Q SP 
 ;
 S SMB=SP
 N KF S KF=$G(@$$^W4GL("W4KFM")@(CD)) I KF D 
 .I $D(W4PCHBP)&'$$SHOW^W4PCHBP!'$D(W4PCHBP) D
 ..S SMB="<span style=""font-size:"_$$^W3FSZ(7)_";color:grey""> [*"_KF_"]</span>"
 ;
 N KF2 S KF2=$G(@$$^W4GL("W4KFM2")@(CD)) I KF2 D 
 .I $D(W4PCHBP)&'$$SHOW^W4PCHBP!'$D(W4PCHBP) D
 ..S SMB="<span style=""font-size:"_$$^W3FSZ(7)_";color:green""> [*"_KF2_"]</span>"
 ;
 Q SMB 
 ;
 ;
ZICHLK(ORD) ; 
 I '$$PAPJ^W4PRM Q "" 
 N PAR S PAR=$P($G(@$$^W4ORD@(ORD,1)),"\")
 I PAR'=3950 Q ""
 N HZLAKNOM S HZLAKNOM=$$SPA^%L1FRM($$HRAED^W4HZMST(ORD))
 I 'HZLAKNOM Q ""
 N ZICORD S ZICORD=$G(@$$^W4GL("HZLINKM")@(HZLAKNOM))
 Q ZICORD 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
