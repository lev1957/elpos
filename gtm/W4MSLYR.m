W4MSLYR(YEAR,MM1,MM2)  ; [ 18.08.25 15:07 ] [ 07.01.25 14:06 ] [ 11.04.24 05:24 ] 
 N (JB,%ARG,%REM,YEAR,MM1,MM2)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D GLTMP
 D GLTMP1
 S YY=YEAR
 S VRMG=$$^W4MAIN("VRMG") K @VRMG
 S %ARG("MSLYR")=1
 ;
 D PRESEK
 ;
 D TBMAM
 ;
 D SHOW("YEARMONTHDLVREPORT")
 ;
 ;;K @GLTMP,@GLTMP1
 Q
 ;
 ;
SHOW(KOT)
 N I,VL,AV
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"
   W $$^%W1DICT(KOT,YEAR_"<>"_MM1_"<>"_MM2)
  W "</span>",!
  ;
  D DIVEXC(KOT,MM1,MM2)
  ;
  W "<table style=""table-layout:fixed"" width=""100%"" border=""1"" cellspacing=""0"" cellpadding=""2"">",!
  W "<thead class=""hdfix"">",!
   W "<tr>"
    W "<th>"_$$^%W1DICT("EMPID")_"</th>"
    W "<th>"_$$^%W1DICT("EMPNAME")_"</th>"
    W "<th>"_$$^%W1DICT("TOTALORDQN")_"</th>"
    W "<th>"_$$^%W1DICT("TOTALORDSUM")_"</th>"
    W "<th>"_$$^%W1DICT("CANCELQN")_"</th>"
    W "<th>"_$$^%W1DICT("CANCELSUM")_"</th>"
    W "<th>"_$$^%W1DICT("CANCELBIDQN")_"</th>"
    W "<th>"_$$^%W1DICT("CANCELBIDSUM")_"</th>"
    W "<th>"_$$^%W1DICT("DISCOUNTS")_"</th>"
    W "<th>"_$$^%W1DICT("FROMSITEQN")_"</th>"
    W "<th>"_$$^%W1DICT("FROMSITESUM")_"</th>"
    W "<th>"_$$^%W1DICT("ORDPLACESUM")_"</th>"
    W "<th>"_$$^%W1DICT("NEWCUSTQN")_"</th>"
    W "<th>"_$$^%W1DICT("RPTCUSTQN")_"</th>"
    W "<th>"_$$^%W1DICT("ALLCUSTOMERS")_"</th>"
   W "</tr>",!
   W "</thead>",! 
   ;
   K SUM,SSUM
   F MM=+MM1:1:+MM2 D
   .W "<tr>",!
   .W " <td colspan=""15"" style=""text-align:center;background-color:yellow;font-weight:bold"">"
   . W $$^%W1DICT("MM"_MM)
   .W "</td>"
   .W "</tr>",!
   .
   .S MKBL="" F  S MKBL=$O(@GLTMP@(MM,MKBL)) Q:MKBL=""  D
   ..W "<tr>" 
   ..W $$TDL_MKBL_"</td>",!
   ..S MKBL1=$$^W4NAME(MKBL) 
   ..W "<td>"_$$H2U^%L1FRM(MKBL1)_"</td>"
   ..
   ..D TDQS(MM,MKBL,"ORD")
   ..
   ..D TDQS(MM,MKBL,"DEL")
   ..
   ..D TDQS(MM,MKBL,"DELBID")
   ..
   ..D SSUM(MM,MKBL,"DISC")
   ..
   ..D TDQS(MM,MKBL,"WEBORD")
   ..
   ..D
   ...N VL S VL=$G(@GLTMP@(MM,MKBL,"ORDSUM"))-$G(@GLTMP@(MM,MKBL,"WEBORDSUM"))
   ...W $$TDL_$$RKV(VL,MM)_"</td>",!
   ...S SUM(MM,"ORDPLACESUM")=$G(SUM(MM,"ORDSUM"))-$G(SUM(MM,"WEBORDSUM"))
   ...S SSUM("ORDPLACESUM")=$G(SSUM("ORDSUM"))-$G(SSUM("WEBORDSUM"))
   ..
   ..N NC,I S NC="",I=0 F  S NC=$O(@GLTMP@(MM,MKBL,"NEWCUST",NC)) Q:NC=""  S I=I+1
   ..N SNEW S SNEW=I
   ..S SUM(MM,"NEWCUST")=$G(SUM(MM,"NEWCUST"))+SNEW
   ..S SSUM("NEWCUST")=$G(SSUM("NEWCUST"))+SNEW
   ..S SUM(MM,"ALLCUST")=$G(SUM(MM,"ALLCUST"))+SNEW
   ..S SSUM("ALLCUST")=$G(SSUM("ALLCUST"))+SNEW
   ..W $$TDL_I_"</td>",!
   ..
   ..N RC,I S RC="",I=0 F  S RC=$O(@GLTMP@(MM,MKBL,"RPTCUST",RC)) Q:RC=""  S I=I+1
   ..N SRPT S SRPT=I
   ..S SUM(MM,"RPTCUST")=$G(SUM(MM,"RPTCUST"))+SRPT
   ..S SSUM("RPTCUST")=$G(SSUM("RPTCUST"))+SRPT
   ..S SUM(MM,"ALLCUST")=$G(SUM(MM,"ALLCUST"))+SRPT
   ..S SSUM("ALLCUST")=$G(SSUM("ALLCUST"))+SRPT
   ..
   ..W $$TDL_I_"</td>",!
   ..
   ..W $$TDL_(SNEW+SRPT)_"</td>",!
   ..
   ..W "</tr>",!
   .
   .W "<tr style=""background-color:lightyellow;font-weight:bold"" >"
   .F J=1,2 W "<td>&nbsp;</td>" 
   .F J="ORDQN","ORDSUM","DELQN","DELSUM","DELBIDQN","DELBIDSUM","DISCSUM","WEBORDQN","WEBORDSUM","ORDPLACESUM","NEWCUST","RPTCUST","ALLCUST" D  
   ..N VL S VL=$G(SUM(MM,J))
   ..I $E(J,$L(J)-2,$L(J))="SUM" S VL=$$RKV(VL,MM)
   ..I J["CUST" S VL=VL_" "_$$TOTLK(MM,J)
   ..W $$TDL_VL_"</td>"
   .W "</tr>",!
   ;
   W "<tr style=""background-color:yellow;font-weight:bold"" >"
   F J=1,2 W "<td>&nbsp;</td>" 
   F J="ORDQN","ORDSUM","DELQN","DELSUM","DELBIDQN","DELBIDSUM","DISCSUM","WEBORDQN","WEBORDSUM","ORDPLACESUM","NEWCUST","RPTCUST","ALLCUST" D  
   .N VL S VL=$G(SSUM(J))
   .I $E(J,$L(J)-2,$L(J))="SUM" S VL=$$RKV(VL,MM)
   .I J["CUST" S VL=VL_" "_$$TOTLKA(J) 
   .W $$TDL_VL_"</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
 ;
GLTMP ;
 S GLTMP=$$^W4MAIN("TMP")
 Q
 ;
GLTMP1 ;
 S GLTMP1=$$^W4MAIN("TMP1")
 Q
 ;
 ;
SUM(MM,MKBL,KIND,HZ) ;
 N A S A=$G(@$$^W4ORD@(HZ))
 N QN 
 N TS S TS=$P(A,"\",11)
 N QN S QN=$$^W4QNORD(HZ)
 S @GLTMP@(MM,MKBL,KIND_"QN")=$G(@GLTMP@(MM,MKBL,KIND_"QN"))+QN
 S @GLTMP@(MM,MKBL,KIND_"SUM")=$G(@GLTMP@(MM,MKBL,KIND_"SUM"))+TS
 S @GLTMP@(MM,MKBL,KIND_"SUM",HZ)=QN_"\"_TS
 Q
 ;
 ;
TOTLK(MM,KIND)
 N COLLK S COLLK=0
 N N S N="" F  S N=$O(@GLTMP1@(MM,KIND,N)) Q:N=""  S COLLK=COLLK+1
 Q "<span style=""color:grey"">[ "_COLLK_" ]</span>"
 ;
TOTLKA(KIND)
 N COLLK S COLLK=0
 N M S M="" F  S M=$O(@GLTMP1@(M)) Q:M=""  D
 .N L S L="" F  S L=$O(@GLTMP1@(M,KIND,L)) Q:L=""  D
 ..S COLLK=COLLK+1
 ;
 Q "<span style=""color:grey"">[ "_COLLK_" ]</span>"
 ;
 ;
PREP(JB,YEAR,MM1,MM2,MKRDAT) ;
 I YEAR?4N S YEAR=$E(YEAR,3,4)
 I '$G(MM1) S MM1="01"
 I '$G(MM2) S MM2="12"
 S MM1=$TR($J(MM1,2)," ",0)
 S MM2=$TR($J(MM2,2)," ",0)
 S DT1=$$^%L1DC("01"_MM1_YEAR,3)
 S LD=$$LMM^%L1DC(MM2_YEAR)
 S DT2=$$^%L1DC(LD_MM2_YEAR,3)
 ;
 D GLTMP K @GLTMP
 D GLTMP1 K @GLTMP1
 ;
 N GL S GL=$$^W4REF
 I $G(MKRDAT)=1 S GL=$$^W4GL("W4LINKD")
 I $G(MKRDAT)=2 S GL=$$^W4GL("W4ISH")
 ;;S ^AA("W4MSLYRPREP","MKRDAT")=MKRDAT
 ;;S ^AA("W4MSLYRPREP","GL")=GL
 ;
 F DT=DT1:1:DT2 D
 .S MM=+$ZD(DT,"MM")
 .N HZ
 .S HZ="" F  S HZ=$O(@GL@(DT,HZ)) Q:HZ=""  D
 ..;
 ..I $$HZM^W4MSD(HZ) Q
 ..I $$I^W4PIZUL(HZ) Q;-- 03-12/23
 ..
 ..I $$I^W4DEL(HZ) D  Q
 ...N A S A=$G(@$$^W4ORD@(HZ))
 ...N QN 
 ...N TS S TS=$P(A,"\",11)
 ...N QN S QN=1
 ...S MKBL=$$MKBL^W4HZMST(HZ) I MKBL="" S MKBL="00000"
 ...
 ...I '$$^W4HZMH(HZ),TS<0 D
 ....S @GLTMP@(MM,MKBL,"DELQN")=$G(@GLTMP@(MM,MKBL,"DELQN"))+QN
 ....S @GLTMP@(MM,MKBL,"DELSUM")=$G(@GLTMP@(MM,MKBL,"DELSUM"))-TS
 ....S @GLTMP@(MM,MKBL,"DELSUM",HZ)=QN_"\"_TS
 ...
 ...I $$^W4HZMH(HZ) D
 ....N TS1 S TS1=0
 ....N N S N="" F  S N=$O(@$$^W4ORD@(HZ,N)) Q:N=""  I N D
 .....N A S A=$G(^(N))
 .....I $P(A,"\",7)<0,$P(A,"\")'["%" S TS1=TS1+$P(A,"\",7)
 ....
 ....S @GLTMP@(MM,MKBL,"DELBIDQN")=$G(@GLTMP@(MM,MKBL,"DELBIDQN"))+QN
 ....S @GLTMP@(MM,MKBL,"DELBIDSUM")=$G(@GLTMP@(MM,MKBL,"DELBIDSUM"))-TS1
 ....S @GLTMP@(MM,MKBL,"DELBIDSUM",HZ)=QN_"\"_TS1
 ..
 ..
 ..I $$^W4HZMH(HZ) Q
 ..
 ..N SHNH S SHNH=$$SHNH^W4HZMST(HZ)
 ..I SHNH D
 ...S MKBL=$$MKBL^W4HZMST(HZ) I MKBL="" S MKBL="00000"
 ...S @GLTMP@(MM,MKBL,"DISCSUM")=$G(@GLTMP@(MM,MKBL,"DISCSUM"))+SHNH
 ...S @GLTMP@(MM,MKBL,"DISCSUM",HZ)=SHNH
 .. 
 ..D VIB(DT,HZ)
 ;
 D PUT^%W1PRM("W4MSLYR",1)
 ;
 ;;K @GLTMP
 Q
 ;
 ;
VIB(DT,HZ) ;
 N MM S MM=+$ZD(DT,"MM")
 N A,MKBL
 ;;S ^AA0(HZ)=""
 I $$DEL^W4DEL(HZ) Q
 I $$^W4HZMH(HZ) Q
 I $$I^W4PIZUL(HZ) Q
 ;
 ;;S ^AA1(HZ)=MM_"\"_DT
 ;
 S MKBL=$$MKBL^W4HZMST(HZ) I MKBL="" S MKBL="00000"
 ;
 D SUM(MM,MKBL,"ORD",HZ) ;
 D
 .N MKR1 S MKR1=$$MKRDLV1^W4HZMST(HZ)
 .I 'MKR1,$G(@$$^W4ORD@(HZ,"MKRDLV")) S MKR1=^("MKRDLV")
 .I MKR1=$$WEBMKR D SUM(MM,MKBL,"WEBORD",HZ) 
 ;
 D CUST(MKBL,HZ,DT,"NEW")
 D CUST(MKBL,HZ,DT,"RPT")
 Q
 ;
 ;
DIVEXC(KOT,MM1,MM2) ;
 Q:$$PRINT
 W "<div id=""excel"" dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_">",!
 ;
 D ^W4MSLYRX(KOT,MM1,MM2)
 ;
 N COD S COD="W4MSLYR"
 N FLCSV,FLTXT,DIR,FL
 S DIR=$$DIRWEB^%W1PCEX
 N IND S IND=COD_$$^W4MYDVN
 ;
 N IND1 S IND1=$O(@$$^W4MAIN("TMPCSV")@(IND,"csv",9999999),-1)
 ;
 S FL=COD_$$^W4MYDVN_"_"_IND1
 S FLCSV=DIR_FL_".csv"
 ;
 W "<table>"
  W "<tr>"
   W "<td>",!
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 ;
 Q
 ;
 ;
PRINT(STAM) ;
 Q $G(%ARG("PRINT"))
 ;
TDTOT ;
 W "<td style=""background-color:yellow;font-weight:bold;font-size:"_$$^W3FSZ(12)_""">"
 Q
 ;
FF ;
 I $$PRINT D
 .S %ARG("PRINT")=1
 .W "<p style=""page-break-before:always"">",!
 Q
 ;
PRESEK ;
 I $$PRINT W $$^W4PRESEK_"<hr>"
 Q
 ;
TBMAM ; 
 D TBMAM^W4YOM ; 
 Q
 ;
TDQS(MM,MKBL,KIND) ;
 N VL S VL=$G(@GLTMP@(MM,MKBL,KIND_"QN"))
 W $$TDL_VL_"</td>"
 ;
 S SUM(MM,KIND_"QN")=$G(SUM(MM,KIND_"QN"))+VL
 S SSUM(KIND_"QN")=$G(SSUM(KIND_"QN"))+VL
 ;
 D SSUM(MM,MKBL,KIND) 
 Q
 ;
 ;
SSUM(MM,MKBL,KIND)
 N VL
 S VL=$G(@GLTMP@(MM,MKBL,KIND_"SUM"))
 W $$TDL_$$RKV(VL,MM)_"</td>",!
 ;
 S SUM(MM,KIND_"SUM")=$G(SUM(MM,KIND_"SUM"))+VL
 S SSUM(KIND_"SUM")=$G(SSUM(KIND_"SUM"))+VL
 N AHMAM
 Q
 ;
 ;
RKV(VL,MM) ; 
 N AHMAM
 S MM=$TR($J(MM,2)," ",0)
 N YY S YY=YEAR I $L(YEAR)=4 S YY=$E(YEAR,3,4)
 N DD S DD=$$^%L1DC("01"_MM_YY,3)
 S AHMAM=$$MAMD^W4L(DD)
 I $$LMAM S VL=$J(VL*100/(100+AHMAM),2,2)
 Q VL 
 ;
LMAM(STAM) ; 
 Q $G(%ARG("LMAM")) 
 ;
CUST(MKBL,HZ,DT,PR) ; 
 N GL S GL=$$GL
 N DAT,DAT1,DAT2,DT1,DT2,MM
 S DAT=$ZD(DT,"DDMMYY")
 S MM=+$ZD(DT,"MM")
 S DAT1="01"_$E(DAT,3,6)
 S DT1=$$^%L1DC(DAT1,3)
 S DAT2=$$LMM^%L1DC(DT)_$E(DAT,5,6)
 S DT2=$$^%L1DC(DAT2,3)
 N CODE S CODE=$$NMB^W4HZMST(HZ)
 N OK S OK=0
 N GL S GL=$$^W4GL("W4LINKI")
 ;
 I $G(CODE) D
 .N MSD S MSD=$$GETP^%W1PRM("MSD") I 'MSD S MSD=1
 .N DTS S DTS=""
 .N HZ1 S HZ1=$O(@GL@(CODE,MSD,"")) Q:'HZ1
 .S DTS=$G(^(HZ1))
 .I $G(PR)="NEW",DTS'<DT1,DTS'>DT2 D
 ..S @GLTMP@(MM,MKBL,"NEWCUST",CODE)=""
 ..S @GLTMP@(MM,MKBL,"NEWCUST",CODE,HZ)=""
 ..S @GLTMP1@(MM,"NEWCUST",CODE)=""
 .
 .I $G(PR)="RPT",DTS<DT1,DTS>(DT1-364) D
 ..S @GLTMP@(MM,MKBL,"RPTCUST",CODE)=""
 ..S @GLTMP@(MM,MKBL,"RPTCUST",CODE,HZ)=""
 ..S @GLTMP1@(MM,"RPTCUST",CODE)=""
 .
 .S @GLTMP@(MM,MKBL,"ALLCUST",CODE)=""
 .S @GLTMP@(MM,MKBL,"ALLCUST",CODE,HZ)=""
 .S @GLTMP1@(MM,"ALLCUST",CODE)=""
 Q
 ; 
 ;
GL() ; 
 Q $$^W4GL("W4LINKD") 
 ;
EX(MM,CODE,KIND)
 Q 0
 N OK S OK=0
 N MKB S MKB="" F  S MKB=$O(@GLTMP@(MM,MKB)) Q:MKB=""  D
 .I $D(@GLTMP@(MM,MKB,KIND,CODE)) S OK=1
 Q OK
 ;
TDL() 
 Q "<td dir=""LTR"" align=""right"">"
 ;
WEBMKR() ; 
 Q 10 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
