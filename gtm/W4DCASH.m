W4DCASH ; [ 11.01.22 05:58 ] [ 08.10.21 07:30 ] [ 06.01.21 14:02 ] 
 ;--- INPUT - DAT1,DAT2
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S NOMDOC=$G(%ARG("NOMDOC"))
 ;
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) D ASK Q
 ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 ;
 D DIVBUT
 ;
 D VRM,KLF
 D FRM
 D PC
 ;;K @VRM
 Q
 ;
 ;
ASK ;
 W "<div id=""divask"" align=""center"" dir="""_$$^%W1DIR_""">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td width=""10%"">&nbsp;"
   W "</td>"
   ;
   W " <td dir=""LTR"">"
    D ^%W1DAT("MEDAT","","<b>&nbsp;"_$$^%W1DICT("FROMDATE")_"&nbsp;</b>")
   W "</td>"
   W " <td dir=""LTR"">"
    S %W1DAT("=")="" 
    D ^%W1DAT("ADDAT","","<b>&nbsp;"_$$^%W1DICT("TODATE")_"&nbsp;</b>")
   W "</td>"
   W "<td width=""2%"">&nbsp;</td>",!
   W " <td>"
    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
VRM S VRM=$$^W4MAIN("VRM")
 Q
KLF S KLF=$$^W4GL("KLF")
 Q
 ;
 ;
FRM ;
 K SUMCA
 K @VRM N LKH,NOM,HZ,HZCB
 S LKH="" F  S LKH=$O(@KLF@(LKH)) Q:LKH=""  D FRMLKH(LKH)
 S NOM="" F  S NOM=$O(@$$^W4GL("W4TSHL")@(NOM)) Q:NOM=""  D FRMTSH(NOM)
 ;
 N DT F DT=MEDT-300:1:ADDT D
 .S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..S HZCB=$G(@$$^W4ORD@(HZ,"CB"))
 ..S MZ=$P(HZCB,"\",2)
 ..S LK=$$LKHN^W4HZMST(HZ)
 ..I LK="" S LK="CSR"
 ..I MZ,DT'<MEDT,DT'>ADDT S @VRM@(DT,3,LK,HZ,1,"MZ")=MZ
 ..
 ..N NN S NN="" F  S NN=$O(@$$^W4ORD@(HZ,"CB","CH",NN)) Q:NN=""  I NN D
 ...S A=$G(^(NN))
 ...N SUM,DAT S SUM=$P(A,"*"),CHK=$P(A,"*",2) S:CHK="" CHK=0
 ...S DAT=$P(A,"*",6)
 ...N DT1 S DT1=$$^%L1DC(DAT,3) I DT1<MEDT!(DT1>ADDT) Q
 ...S @VRM@(DT1,3,LK,HZ,2,CHK)=SUM
 ..
 ..S NN="" F  S NN=$O(@$$^W4ORD@(HZ,"CB","V",NN)) Q:NN=""  I NN D
 ...S A=$G(^(NN))
 ...D FRMCARD(A,3,LK,HZ)
 Q
 ;
 ;
FRMLKH(LKH) ;
 N (JB,%ARG,LKH,MEDT,ADDT,SUMCA)
 D KLF,VRM
 S NOM="" F  S NOM=$O(@KLF@(LKH,"CB",NOM)) Q:NOM=""  D
 .S HD=$G(^(NOM))
 .S MZ=$P(HD,"\",2)
 .S DAT=$P(HD,"\",4)
 .
 .I MZ D
 ..S DT=$$^%L1DC(DAT,4)
 ..I DT<MEDT!(DT>ADDT) Q
 ..S @VRM@(DT,1,LKH,NOM,1,"MZ")=MZ
 .
 .S NP="" F  S NP=$O(@KLF@(LKH,"CB",NOM,NP)) Q:NP=""  I NP?1N.N D
 ..S A=$G(^(NP))
 ..;;W $R," ",A,!
 ..S SUM=$J($$SUM(A),2,2)
 ..S DT=$$DT(A)
 ..I DT<MEDT!(DT>ADDT) Q
 ..S CHK=$$CHK(A) I CHK?1N.N S CHK=+CHK
 ..S @VRM@(DT,1,LKH,NOM,2,CHK)=SUM
 .
 .I $D(@KLF@(LKH,"CBV",NOM)) D
 ..N N1 S N1="" F  S N1=$O(@KLF@(LKH,"CBV",NOM,N1)) Q:N1=""  D
 ...N A S A=$G(^(N1))
 ...D FRMCARD(A,1,LKH,NOM,DAT)
 Q
 ;
 ;
FRMTSH(NOM) ;
 N (JB,%ARG,NOM,MEDT,ADDT,SUMCA)
 D VRM
 S SPK=$$SPK^W4PY(NOM) Q:'SPK
 N N,ST,DAT,DT,SUM
 S N="" F  S N=$O(@$$^W4GL("W4TSHL")@(NOM,"C",N)) Q:N=""  I N?."-"1N.N D
 .S ST=$G(^(N))
 .S DAT=$$DATPR^W4PY(NOM,N)
 .S DT=$$^%L1DC(DAT,3)
 .I DT<MEDT!(DT>ADDT) Q
 .S SUM=$$NETTO^W4PY(NOM,N)
 .I $$MZ^W4PY(NOM) S @VRM@(DT,2,SPK,NOM,1,"MZ")=SUM
 .S SUGT=$$SUGT^W4PY(NOM)+1 Q:SUGT=1
 .S CHK=$$CHECK^W4PY(NOM,N) S:CHK="" CHK=0
 .S @VRM@(DT,2,SPK,NOM,SUGT,CHK)=SUM
 Q
 ;
 ;
FRMCARD(A,VD,LKH,NOM,DAT)
 N (JB,%ARG,A,VD,LKH,NOM,DAT,MEDT,ADDT,VRM,SUMCA)
 ;
 D ^W4GTVCH(A,"V")
 ;
 I $G(DAT) S DT=$$^%L1DC(DAT,4)
 ;
 I '$G(DAT) D
 .S DT=+$P(A,"*",29)
 .S DAT=$ZD(DT,"YYMMDD")
 ;
 S SUGCA=$P(VTS,"$V",2)
 ;
 S DAT1=$$^%L1DC(DAT,1)
 S DD=$E(DAT,5,6)
 S MM=$E(DAT,3,4)
 S YY=$E(DAT,1,2)
 ;
 I DD<16 D
 .S DD1="02" I $G(@$$^W4PRM@("CATS",+SUGCA,1)) S DD1=$$DOP^%L1FRM(^(1))
 I DD>15 D
 .S DD1=$S(SUGCA=3:15,1:"08")
 .I $G(@$$^W4PRM@("CATS",+SUGCA,2)) S DD1=$$DOP^%L1FRM(^(2))
 ;
 S MM1=$S(MM=12:1,1:MM+1),MM1=$TR($J(MM1,2)," ",0)
 S YY1=$S(MM=12:YY+1,1:YY),YY1=$TR($J(YY1,2)," ",0)
 ;
 S DT=$$^%L1DC(DD1_MM1_YY1,3)
 S CARD="..."_$E(NCA,$L(NCA)-3,$L(NCA))
 S SUGT1="3-"_SUGCA
 ;
 I 'PN,DT'<MEDT,DT'>ADDT D
 .S @VRM@(DT,VD,LKH,NOM,SUGT1,CARD)=CAV D SUMCA(SUGCA,CAV,VD) Q
 ;
 F I=1:1:PN+1 D
 .S MM1=$S(MM+I<13:$TR($J(MM+I,2)," ",0),1:$TR($J(MM+I-.1#12+.1,2)," ",0))
 .S YY1=$S(MM+I<13:YY,MM+I<25:YY+1,MM+I<37:YY+2,1:YY+3)
 .S DT=$$^%L1DC(DD1_MM1_YY1,3)
 .I DT<MEDT!(DT>ADDT) Q
 .S SUGT1="3-"_SUGCA_"-"_I_"-"_(PN+1)
 .S CAV=$S(I=1:$J(P1*.01,2,2),1:$J(PC*.01,2,2))
 .S @VRM@(DT,VD,LKH,NOM,SUGT1,CARD)=CAV D SUMCA(SUGCA,CAV,VD)
 Q
 ;
 ;
SUM(A)
 Q $P(A,"\")
 ;
DT(A)
 Q $$^%L1DC($P(A,"\",7),3)
 ;
CHK(A)
 Q $P(A,"\",6)
 ;
 ;
PC ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 S IL=0,PG=1,RSIZE=33,SHLN=3,SSHLN=0
 S (SPROF,SRATE,PROFIT)=0
 ;
 D KOT
 ;
 S SSUM=0 K SUMVT
 S DT="" F  S DT=$O(@VRM@(DT)) Q:DT=""  D
 .W "<tr>",!
 .W " <td colspan=""7"" style=""text-align:center;color:darkgreen;font-weight:bold"" >",!
 .W $$^%W1DICT("DATEPRAON")_" "_$ZD(DT,"DD.MM.YY"),!
 .W " </td>",!
 .W "</tr>",!
 .S VTN="" F  S VTN=$O(@VRM@(DT,VTN)) Q:VTN=""  D
 ..S ORG="" F  S ORG=$O(@VRM@(DT,VTN,ORG)) Q:ORG=""  D
 ...S NOM="" F  S NOM=$O(@VRM@(DT,VTN,ORG,NOM)) Q:NOM=""  D
 ....S SUGT="" F  S SUGT=$O(@VRM@(DT,VTN,ORG,NOM,SUGT)) Q:SUGT=""  D
 .....S CHK="" F  S CHK=$O(@VRM@(DT,VTN,ORG,NOM,SUGT,CHK)) Q:CHK=""  D
 ......S SUM=$G(^(CHK))
 ......I +SUGT'=3 S SUMVT(+SUGT,SUGT)=$G(SUMVT(+SUGT,SUGT))+SUM
 ......S SHLN=SHLN+1
 ......I SHLN>RSIZE D PAGEBREAK
 ......
 ......W "<tr style=""cursor:pointer"
 ...... I $G(NOMDOC),NOM=NOMDOC W ";background-color:lightgreen"
 ...... I VTN=1 W ";color:black"
 ...... I VTN=2 W ";color:darkred"
 ...... I VTN=3 W ";color:darkblue"
 ...... W """"
 ...... W " onClick=""OnClickTr(this,'"_SHLN_"','"_VTN_"','"_ORG_"','"_NOM_"')"" "
 ......W ">"
 ...... W "<td dir="""_$$^%W1DIR_""" "
 ...... W ">"
 ......D
 .......I +SUGT=3 D  Q
 ........W $$H2U^%L1FRM($$V^W3SHOWTS($P(SUGT,"-",2)))
 ........I $P(SUGT,"-",4)>1 D
 .........W " [ "_+$P(SUGT,"-",3)_" "_$$^%W1DICT("FROM")_" "_+$P(SUGT,"-",4)_" ] "
 .......
 .......W $$^W3SHOWTS(SUGT,1)_" "
 ......
 ...... W " "_$$^%W1DICT($S(VTN=1!(VTN=3):"FROMCUSTOM",1:"TOSUPPL"))
 ...... W "</td>",!
 ......
 ......I VTN=1!(VTN=3) W " <td>&nbsp;"_ORG_" "_$$H2U^%L1FRM($$LKH^W4L(ORG))_"&nbsp;</td>"
 ......I VTN=2 W " <td>&nbsp;"_ORG_" "_$$H2U^%L1FRM($$NAME^W4SPK(ORG))_"&nbsp;</td>"
 ......
 ......W " <td "
 ...... ;;I SHLN=$$GET^%W1PRM("CASHCUR") W " style=""border:solid 2px brown"" "
 ......W ">&nbsp;"_NOM_"&nbsp;</td>"
 ......
 ......W " <td>&nbsp;"_$S(CHK="MZ":$$^%W1DICT("CASH"),CHK="BANK":$$^%W1DICT("MVBANK"),1:CHK)_"&nbsp;</td>"
 ......
 ......I VTN=1!(VTN=3) D
 .......D RKV(SUM,"darkblue")
 .......W "<td>&nbsp;</td>",!
 .......S SPROF=SPROF+SUM,PROFIT=PROFIT+SUM
 ......
 ......I VTN=2 D
 .......W "<td>&nbsp;</td>",!
 .......D RKV(SUM,"darkred")
 .......S SRATE=SRATE+SUM,PROFIT=PROFIT-SUM
 ......
 ......D RKV(PROFIT)
 .
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"" >"
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>"_$$^%W1DICT("TOTAL")_"</td>",!
 D RKV(SPROF,"darkblue",1)
 D RKV(SRATE,"darkred",1)
 D RKV(PROFIT,"darkgreen",1)
 W "</tr>",!
 ;
 D PCSUMCA
 D PCSUMVT
 ;
 W "</table>",!
 ;
 I 'SHLN D
 .W "<script>",!
 .W " MsgA('NODATA!')"
 .W "</script>",!
 ;
 W "</div>",!
 Q
 ;
 ;
PAGEBREAK ;
 W "</table>",!
 W "<p style=""page-break-before:always"">",!
 S PG=PG+1
 D KOT
 S SHLN=0
 Q
 ;
 ;
KOT ;
 W "<table dir="""_$$^%W1DIR_""" width=""60%"" style=""font-size:"_$$^W3FSZ(12)_";color:black"" >"
 W " <tr>"
 W "  <td>&nbsp;</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>"_$$^%W1DICT("PAGE")_" : <span "_$$HDSTYLE_">"_PG_"</span></td>",!
 W " </tr>",!
 W " <tr>"
 W "  <td>"_$$^%W1DICT("MEDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_MEDAT_"</td>",!
 W "  <td>"_$$^%W1DICT("ADDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_ADDAT_"</td>",!
 W "  <td>&nbsp;</td>",!
 W " </tr>",!
 W "</table>",!
 ;
 W "<br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""90%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 W "  <th>"_$$^%W1DICT("PAYMENTKIND")_"</th>"
 W "  <th>"_$$^%W1DICT("CUSTSUPPLNAME")_"</th>"
 W "  <th>"_$$^%W1DICT("DOCNUMBER")_"</th>"
 W "  <th>"_$$^%W1DICT("NCHECKCRCARD")_"</th>"
 W "  <th>"_$$^%W1DICT("PROFITSUM")_"</th>"
 W "  <th>"_$$^%W1DICT("RATESUM")_"</th>"
 W "  <th>"_$$^%W1DICT("PROFIT")_"</th>"
 W " </tr>",!
 Q
 ;
RKV(RKV,COLOR,IT) ;
 I $G(COLOR)="" S COLOR="black"
 I 'RKV S RKV=""
 I RKV S RKV=$J(RKV,2,2)
 S STYLE=" style=""color:"_COLOR
 I RKV<0 S STYLE=" style=""color:red"
 I $G(IT) S STYLE=STYLE_";font-weight:bold"
 S STYLE=STYLE_""""
 W "<td dir=""LTR"" "_$$^%W1ALIGN_" "_STYLE_" >&nbsp;"_RKV_"&nbsp;</td>"
 Q
 ;
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
 ;
DIVBUT ;
 W "<div id=""divbut"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
    W "<input type=""text"" id=""NOMDOC"" size=""10"" value="""_NOMDOC_""" onClick=""this.select()"" />"
    W $$NBSP^%L1FRM(2)
    W "<input type=""button"" value="""_$$^%W1DICT("SEARCH")_"""  onClick=""Search()"" />" 
   W "</td>"
   W "<td width=""40%"">&nbsp;</td>"
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SUMCA(VC,CAV,IND) ; 
 S VC=+$G(VC) 
 S SUMCA(VC,IND)=$G(SUMCA(VC,IND))+CAV
 Q 
 ;
PCSUMCA ;
 K SSUMCA
 S N="" F  S N=$O(SUMCA(N)) Q:N=""  D
 .W "<tr style=""background-color:lightblue;font-weight:bold"" >"
 .W " <td>&nbsp;</td>",!
 .W " <td>&nbsp;</td>",!
 .W " <td>&nbsp;</td>",!
 .W " <td>"_$$^%W1DICT("TOTAL")_" "_$$H2U^%L1FRM($$V^W3SHOWTS(N))_"</td>",!
 .N IN,OU S IN=$G(SUMCA(N,1))+$G(SUMCA(N,3))
 .S SSUMCA(1)=$G(SSUMCA(1))+$G(SUMCA(N,1))
 .S SSUMCA(2)=$G(SSUMCA(2))+$G(SUMCA(N,2))
 .S SSUMCA(3)=$G(SSUMCA(3))+$G(SUMCA(N,3))
 .S OU=$G(SUMCA(N,2))
 .D RKV(IN,"darkblue",1)
 .D RKV(OU,"darkred",1)
 .D RKV(IN-OU,"darkgreen",1)
 .W "</tr>",!
 ;
 W "<tr style=""background-color:lightyellow;font-weight:bold"" >"
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>"_$$^%W1DICT("TOTAL")_" "_$$^%W1DICT("CA")_"</td>",!
 ;
 N IN,OU
 S IN=$G(SSUMCA(1))+$G(SSUMCA(3))
 S OU=$G(SSUMCA(2))
 D RKV(IN,"darkblue",1)
 D RKV(OU,"darkred",1)
 D RKV(IN-OU,"darkgreen",1)
 W "</tr>",!
 Q
 ;
PCSUMVT ;
 S N="" F  S N=$O(SUMVT(N)) Q:N=""  I N'=4 D
 .W "<tr style=""background-color:lightblue;font-weight:bold"" >"
 .W " <td>&nbsp;</td>",!
 .W " <td>&nbsp;</td>",!
 .W " <td>&nbsp;</td>",!
 .W " <td>"_$$^%W1DICT("TOTAL")_" "_$$H2U^%L1FRM($$^W3SHOWTS(N))_"</td>",!
 .N IN,OU S IN=$G(SUMVT(N,1))+$G(SUMVT(N,3))
 .S OU=$G(SUMVT(N,2))
 .D RKV(IN,"darkblue",1)
 .D RKV(OU,"darkred",1)
 .D RKV(IN-OU,"darkgreen",1)
 .W "</tr>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
