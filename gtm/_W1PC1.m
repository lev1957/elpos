%W1PC1 ; [ 30.12.26 10:29 ] [ 17.12.26 01:47 ] [ 16.12.26 16:51 ] 
 N SHLN0 S SHLN0=0
 N ADD
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$$FL D NOSELECT^%W1JS
 D UFL
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 N GLPRM S GLPRM=$$^%W1GLPRM
 ;
 N DTPC1 S DTPC1=$G(@$$^%W1GLPRM@("VAL","METRH"))
 I 'DTPC1 S DTPC1=$G(@$$^%W1GLPRM@("VAL","MEDAT"))
 I 'DTPC1 S DTPC1=+$H
 N AHMAM
 S AHMAM=$$MAMD^W4L(DTPC1)
 S %ARG("AHMAM")=AHMAM
 ;
 S %REPN=$G(@$$^%W1GLPRM@("REPN")) I %REPN="" Q
 I '$$FL D
 .I $$GETP^%W1PRM("P1PCBACK")'="NOBACK" D DIVEXC(%REPN,"%W1PCEX")
 D UFL
 ;
 I %REPN="W4GAPNTD" D PROT
 ;
 W "<table width=""45%"" border=0 cellspacing=""0"" dir="""_$$^%W1DIR_""" >",!
 I $$^W4TABLET'=2 D TRISSUE
 W "<tr><td dir="""_$$^%W1DIR_""" style=""color:"_$$BGHD^W3CSS($$COLOR^W3PRM)_";font-size:"_$$^W3FSZ(18)_";text-align:center"">"
  W $$H2U^%L1FRM($$REPNAME^%W1PCS)
  I %REPN="DLVLK" D
 .S KINDDAT1=$$^%W1DICT($$HEADDAT^W4DLVLK)
 .S SHLN0=1
 .W "<br><span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"
 . W KINDDAT1
 .W "</span>"
 W "</td>",!
 W "</tr>",! 
 ;
 D GET^%W1PCIN(JB)
 ;
 ;;S ^AA("REPMAM","REPN")=$G(%REPN)
 ;;S ^AA("REPMAM","REPMAM")=$$REPMAM($G(%REPN))
 ;
 I $$REPMAM($G(%REPN)) D
 .W "<tr>"
 . W "<td >"
 . D TBMAM
 . W "</td>"
 .W "</tr>",! 
 .S SHLN0=SHLN0+1
 ;
 I $G(%REPN)="W4PRHL" D
 .N PRASR S PRASR=$$GETP^%W1PRM("PRASR")
 .
 .W "<tr>"
 . W "<td style=""text-align:center;font-weight:bold"">"
 .  W $$^%W1DICT($S(PRASR:"CREDITSALESONLY",1:"ALLSALES"))
 . W "</td>"
 .W "</tr>",! 
 ;
 I $G(%REPN)="W4DPMH" D
 .N PRTIP S PRTIP=+$$GETP^%W1PRM("W4DPNHTIP")
 .
 .W "<tr>"
 . W "<td style=""text-align:center;font-weight:bold"">"
 .  W $$^%W1DICT($S(PRTIP:"SHOWDMSHNTIPS",1:"NOSHOWDMSHNTIPS"))
 . W "</td>"
 .W "</tr>",! 
 ;
 I $$DATREP D
 .W "<tr>"
 .W "<td style=""text-align:center"">"
 . D SHOWDAYS
 .W "</td>",!
 .W "</tr>",!
 .W "<tr><td>&nbsp;</td></tr>",!
 .S SHLN0=SHLN0+2
 ;
 W "</table>",!
 ;
 ;
 N I,J,A,PRTOT,PRHEAD
 D GETPRM S RSIZE=42,SHLN1=$G(SHLN0),SHLN=0
 I $G(%REPN)="W4CLKT",$$DELIS^W4PRM S RSIZE=36
 N HGLOGO S HGLOGO=$G(@$$^W4PL@("LOGO","HEIGHT"))
 I HGLOGO>20,'$G(@$$^W4PRM@("NOPCLOGO")) S SHLN1=SHLN1+(HGLOGO\30)+5
 E  S SHLN1=SHLN1+8
 ;
 I $D(@$$^W4MAIN("TMPPROT"))>9 D
 .W "<table>",!
 .N N S N="" F  S N=$O(@$$^W4MAIN("TMPPROT")@(N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..W "<tr><td>"_$$H2U^%L1FRM(A)_"</td></tr>",!
 .W "</table>",!,"<br>",!
 ;
 ;---------------------- REPORT PARAMETERS ----------------
 W "<table width=""45%"" border=0 cellspacing=""0"" dir="""_$$^%W1DIR_""" >",!
  N IJK,%RNG,DL,TYP,MCOD
  D REPPRM
  ;
  F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK)  D SHOWRNG(COD) S MCOD(COD)=""
  ;
  F %I=1:1:$L(%FLDMIN,"*")  D
  .S COD=$P(%FLDMIN,"*",%I) Q:COD?.P  Q:$D(MCOD(COD))
  .D SHOWRNG(COD) S MCOD(COD)=""
  ;
  F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK)  D SHOWRNG(COD) S MCOD(COD)=""
  ;
 W "</table>",!
 W "<br />",!
 ;
 ;
 ;---------------- REPORT TABLE ---------------------
 D OPTBL(1)
 S FIRSTCOL=COL01+1
 ;
 ;--------------------- BODY ----------------
 N AO S AO="",PRHD2=0
 N A,I,J,OKEQ
 ;
 N GLPRM S GLPRM=$$^%W1GLPRM
 ;
 ;;N DTPC1 S DTPC1=$G(@$$^%W1GLPRM@("VAL","METRH"))
 ;;I 'DTPC1 S DTPC1=$G(@$$^%W1GLPRM@("VAL","MEDAT"))
 ;;I 'DTPC1 S DTPC1=+$H
 ;;N AHMAM
 ;;S AHMAM=$$MAMD^W4L(DTPC1)
 ;
 ;
 F I=1:1 Q:'$D(@GLPRM@("GLOUT",I))  D
 .S A=$G(^(I))
 .
 .I A?.P1"#"."#".P D NEWPAGE(I+1) Q
 .
 .I A?.P,A'?.P1"="."=".P,PRTOT S PRHEAD=1,PRTOT=0 D  Q
 ..K ADD ; --- 04.10.22
 ..D SHLN(0)
 ..W "<tr>",!
 ..F J=FIRSTCOL:1:$L(STO,"*") D
 ...W "<td>&nbsp;</td>",!
 ..W "</tr>",!
 .
 .I A?.P1"="."=".P S PRTOT=$S($G(PRTOT):2,1:1) Q
 .
 .I $G(%ARG("SIK")),'$G(PRTOT) Q
 .
 .I 'PRTOT,'PRHD2 D
 ..S OKEQ=1
 ..F J=1:1:COL01 I $P(A,"*",J)'=$P(AO,"*",J) S OKEQ=0 Q
 ..I 'OKEQ D HEAD2(I)
 .
 .S PRHD2=0
 .;
 .D SHLN(1)
 .W "<tr "
 .N FSZ S FSZ=$$FSZ(LENST)
 .;;I PRTOT=2!(PRTOT=1&'$G(%ARG("SIK"))) S FSZ=(FSZ+1)_"pt"
 .W " style=""font-size:"_FSZ
 .I '(I#2),'PRTOT W ";background-color:#eae0d3"
 .I PRTOT=2!(PRTOT=1&'$G(%ARG("SIK"))) D
 ..W ";font-weight:bold;background-color:lightyellow"
 .W """ "
 .W ">",!
 .S TD="<td"
 .I PRTOT S TD=TD_" style=""font-weight:bold;border-top-style:solid;border-top-width:1px"""
 .
 .W "<td style=""color:darkblue;font-size:"_$$^W3FSZ(7)_";font-weight:bold"" "
 .W ">&nbsp;"_SHLN_"</td>"
 .
 .F J=FIRSTCOL:1:$L(STO,"*") D
 ..W "  "_TD
 ..N FLD S FLD=$P(STO,"*",J)
 ..I $G(PRM(FLD,"DR"))?1N W " dir=""LTR"" align=""right"""
 ..I $G(PRM(FLD,"DR"))="" W " dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN
 ..
 ..D
 ...I $$ORD(FLD),%REPN="W4LKTN" D SNIFORD(A,8,10) Q
 ...
 ...I $$ORD(FLD),%REPN="W4MZB" D SNIFORD(A,2,4) Q
 ...
 ...I $$ORD(FLD),%REPN="W4SLNET" D SNIFORD(A,1,6) Q
 ...
 ...I $$ORD(FLD),%REPN="W4DPOS",$G(QUERY)["mikix`z itl" D SNIFORD(A,2,5) Q
 ...I $$ORD(FLD),%REPN="W4DPOS",$G(QUERY)["mitipq itl" D SNIFORD(A,1,5) Q
 ...
 ...I $$ORD(FLD),%REPN="HZHMM" W " onClick=""ShowCCOrder('"_$P(A,"*",J)_"',this)"" style=""cursor:pointer"" " Q
 ...I $$ORD(FLD),%REPN="W4NETZIC" D SNIFORD(A,2,4) Q
 ...I $$ORD(FLD),%REPN="W4DZC4WB" D SNIFORD(A,2,4) Q
 ...
 ...I $$ORD(FLD) W " onClick=""ShowOrder('"_$P(A,"*",J)_"',this)"" style=""cursor:pointer"" " Q
 ...
 ...I $$CUST(FLD) D  Q
 ....I $G(@GLPRM@("REPN"))="DLVLK" D  Q
 .....N MEDAT S MEDAT=$ZD($G(@GLPRM@("VAL","METRH")),"DD.MM.YY")
 .....N ADDAT S ADDAT=$ZD($G(@GLPRM@("VAL","ADTRH")),"DD.MM.YY")
 .....W " onClick=""ShowDlvCustReport('"_$P(A,"*",J)_"',this,'"_MEDAT_"','"_ADDAT_"')"" style=""cursor:pointer"" "
 ....W " onClick=""ShowCust('"_$P(A,"*",J)_"',this)"" style=""cursor:pointer"" "
 ...
 ...I $$INVOICE(FLD) D TRG^W4DHB($P(A,"*",J)) Q
 ...
 ...N REPNAME S REPNAME=$G(@GLPRM@("REPN"))
 ...I REPNAME="MLTNIN" D  Q
 ....I $G(PRM(FLD))'["hixt cew" Q
 ....N PAR S PAR=$P(A,"*",J)
 ....N MEDAT S MEDAT=$ZD($G(@GLPRM@("VAL","MEDAT")),"DD.MM.YY")
 ....N ADDAT S ADDAT=$ZD($G(@GLPRM@("VAL","ADDAT")),"DD.MM.YY")
 ....W " style=""cursor:pointer"" "
 ....W " onClick=""CurrentBorder(this);ShowItemReport('"_PAR_"','"_MEDAT_"','"_ADDAT_"','ifr')"""
 ...
 ...;;S ^AA("W1PC1","REPNAME",I,J)=REPNAME
 ...;;S ^AA("W1PC1",I,"A")=A
 ...;;S ^AA("W1PC1",I,J,"FLD")=FLD
 ...I $E(REPNAME,1,2)="ML"!($E(REPNAME,1,4)="W4ML")!(REPNAME="W4RMMLY"),FLD="PAR"!(FLD="PRT") D  Q
 ....N PAR S PAR=$P(A,"*",J)
 ....W " style=""cursor:pointer"" "
 ....W " onClick=""CurrentBorder(this);ShowMlyItemCard('"_PAR_"',this)"""
 ...
 ...I $$OVED(FLD) D
 ....I $G(@GLPRM@("REPN"))'="W4CLKT" Q
 ....N MEDAT S MEDAT=$G(@GLPRM@("REPN","MEDAT"))
 ....N ADDAT S ADDAT=$G(@GLPRM@("REPN","ADDAT"))
 ....N FLSLR S FLSLR=$G(@GLPRM@("REPN","FLSLR"))
 ....D DHOV^W4CLKT($P(A,"*",J),MEDAT,ADDAT,FLSLR) Q
 ...
 ...I %REPN="W4DCB",FLD="CB" D
 ....W " style=""cursor:pointer"" "
 ....W " onClick=""CurrentBorder(this);ShowReceipt('"_$P(A,"*",2)_"','"_$P(A,"*",5)_"','ifr')"""
 ...
 ...D
 ....N DLD,VL S VL=$P(A,"*",J)
 ....I VL?."+"."-".1N.N.".".N D
 .....S DLD=$G(PRM(FLD,"DLD"))
 .....I DLD,+VL=0 W " style=""color:grey"" "
 .....I VL<0 W " style=""color:red"" "
 ..
 ..N VL S VL=$P(A,"*",J)
 ..N VL0 S VL0=VL
 ..;
 ..I $$LMAM,'$$EILAT(A),$$RKVMAM(J) D
 ...S VL=$J(VL*100/(100+AHMAM),5,5)
 ..;
 ..I $$LMAM,$$EILAT(A),$$RKVMAM(J),'PRTOT D
 ...S ADD(J)=$G(ADD(J))+(VL0*AHMAM/(100+AHMAM))
 ..
 ..I $$LMAM,$$RKVMAM(J),PRTOT D
 ...S VL=VL+$G(ADD(J))
 ..
 ..W ">&nbsp;"_$$OUT(FLD,VL)_"&nbsp;</td>",!
 .W "</tr>",!
 .
 .S AO=A
 ;
 W "</table>",!
 D PGBREAK
 W "</div>",!
 Q
 ;
 ;
OUT(FLD,VL) ;
 I $G(FLD)="" Q "&nbsp;"
 N NM,DL,DLD,TP,I,J,OU
 ;;M ^AA("W1PC1-OUT","PRM")=PRM
 S NM=$G(PRM(FLD))
 S DL=$G(PRM(FLD,"DL"))
 S DLD=$G(PRM(FLD,"DLD"))
 S TP=$G(PRM(FLD,"TP"))
 ;
 I VL?1"-"."-".P Q "&nbsp;"
 ;
 I TP="D",$TR(VL,"./","")?4N.N Q $$^%L1DC(VL,1)_"<span dir="""_$$^%W1DIR_""" style=""color:black;font-size:"_$$^W3FSZ(7)_""">"_$$H2U^%L1FRM($$^%L1DC(VL,9))_"'</span>"
 ;
 I VL?."+"."-".1N.N.".".N D  Q OU
 .S OU=VL ;;S OU=$S(DLD:$J(VL,DL,DLD),1:$J(VL,DL,0))
 .I $G(DLD) S OU=$J(VL,DL,DLD)
 .I OU["." S OU=$$ZPT^%L1FRM(OU)
 .I $G(%REPN)="W4LEVD"!($G(%REPN)="W4LVDT"),NM["zery k""dq",VL,VL[".",'$$GETP^%W1PRM("DECHOUR") D
 ..N DR S DR=$P(VL,".",2) I $L(DR)=1 S DR=DR_"0"
 ..S OU=$P(VL,".")_":"_$TR($J(DR*.6,2,0)," ",0)
 .;;I DLD,+VL=0 S OU="<span style=""color:grey"">"_OU_"</span>"
 .;;I VL<0 S OU="<span style=""color:red"">"_OU_"</span>"
 ;
 I VL?1U.P.U Q VL
 ;;I $$PAPJ^W4PRM,%REPN["DPAY",VL["`""k" S VL="htib + `""k"
 Q $$H2U^%L1FRM(VL)
 ;
 ;
GETPRM ;--> STO,PRM
 K PRM S LENST=0
 D GET^%W1PCIN(JB)
 S STO=$G(@$$^%W1GLPRM@("COD"))
 ;W "STO="_STO_" L1PC(COD)="_$G(%L1PC("COD"))
 N FLD,I
 F I=1:1:$L(STO,"*") D
 .S FLD=$P(STO,"*",I) Q:FLD=""
 .N NM,DL,DLD,TP S NM=$$NM^%W1PCRKV(%REPN,FLD)
 .S DL=$$DL^%W1PCRKV(%REPN,FLD)
 .S DLD=$$DR^%W1PCRKV(%REPN,FLD)
 .S TP=$$TYP^%W1PCRKV(%REPN,FLD)
 .S PRM(FLD)=NM
 .S PRM(FLD,"DL")=DL
 .S PRM(FLD,"DLD")=DLD
 .S PRM(FLD,"TP")=TP
 .S PRM(FLD,"DR")=$P($P(TP,";",2),",",2)
 .S LENST=LENST+DL+1
 Q
 ;
NEWPAGE(I)
 S PRTOT=0,PRHEAD=0
 I '$D(@$$^%W1GLPRM@("GLOUT",I)) Q
 W "</table>",!
 D PGBREAK
 D OPTBL(I)
 Q
 ;
OPTBL(NEWLN) ;
 S COL0=$G(@$$^%W1GLPRM@("COL0"))
 S COL01=$G(@$$^%W1GLPRM@("COL01"))
 N ST S ST=$G(@$$^%W1GLPRM@("GLOUT",NEWLN)) ;;Q:ST=""
 ;
 I COL0 D HEAD1 ; --- HEADER 1
 ;
 ;
 S PRTOT=0,PRHEAD=0
 ;-------------------- TABLE GROUP HEADER --------------
 D HEADG
 ;
 Q
 ;
HEAD1 ;
 W "<table dir="""_$$^%W1DIR_""" rules=""rows"" cellpadding=""5"" style=""font-weight:bold"">"
 D SHLN(0)
 W "<tr align=""center"""
 W ">"
 N J F J=1:1:COL0 D
 .N FLD S FLD=$P(STO,"*",J)
 .W "<td>"_$$H2U^%L1FRM($G(PRM(FLD)))_"</td>"
 .W "<td>&nbsp;</td>"
 W "</tr>",!
 ;
 D SHLN(0)
 W "<tr align=""center"">"
 N J F J=1:1:COL0 D
 .W "<td>"_$$OUT($P(STO,"*",J),$P(ST,"*",J))_"</td>"
 .W "<td>&nbsp;</td>"
 W "</tr>",!
 W "</table>",!
 Q
 ;
HEAD2(NEWLN) ;
 N ST S ST=$G(@$$^%W1GLPRM@("GLOUT",NEWLN)) Q:ST=""
 I COL01>COL0 D
 .D SHLN(0)
 .W "<tr style=""text-align:center;font-weight:bold;color:darkgreen"" >"
 .W "<td colspan="""_($L(STO,"*")-COL01)_""">"
 . W "<table width=""100%"" >"
 . D SHLN(0) W "<tr>"
 . N WD S WD=20 I COL01>COL0 S WD=100/(COL01-COL0) I WD>33 S WD=33
 . N J F J=COL0+1:1:COL01 D
 .. N FLD S FLD=$P(STO,"*",J)
 .. W "<td style=""width:"_WD_"%;color:darkgreen;text-decoration:underline"">"
 ..  W "&nbsp;"_$$H2U^%L1FRM($G(PRM(FLD)))_" : "
 ..  W "<span style=""font-weight:bold;color:"_$$BGHD^W3CSS($$COLOR^W3PRM)_""">"_$$OUT(FLD,$P(ST,"*",J))_"</span>&nbsp;"
 .. W "</td>"
 . W "<td width="_(100-(WD*(COL01-COL0)))_"%>&nbsp;</td>"
 . W "</tr></table></td>"
 .W "</tr>",!
 Q
 ;
HEADG ;
 N J,FLD,WD
 N COLGR S COLGR=$L(STO,"*")-COL01
 I COLGR<7 S WD=COLGR*15_"%"
 E  S WD="100%"
 ;
 N SDL,FLDJ S SDL=0
 F J=COL01+1:1:$L(STO,"*") D
 .S FLDJ=$P(STO,"*",J)
 .S SDL=SDL+$G(PRM(FLDJ,"DL"))
 ;
 W "<table id=""tbrep"" border=0 width="""_WD_""" dir="""_$$^%W1DIR_""" cellspacing=""0"" rules=""none"" style=""table-layout:fixed;color:black"">",!
 D SHLN(0)
 W "<tr name=""trth"" style=""border-style:solid;border-width:1px"
 W ";font-size:"_$$FSZ(LENST,1)
 W """>",!
 N TH S TH="<th style=""border-bottom-style:solid;border-bottom-width:1px"
 W TH_";font-size:"_$$^W3FSZ(7)_";font-weight:bold"" width=""2%"">"_$$^%W1DICT("LINE")_"</th>"
 ;
 N WDJ
 F J=COL01+1:1:$L(STO,"*") D
 .S FLDJ=$P(STO,"*",J)
 .I FLDJ="" S FLD="&nbsp;"
 .E  S FLD=$$OUT(FLDJ,PRM(FLDJ))
 .S WDJ=0 I SDL S WDJ=$J($G(PRM(FLDJ,"DL"))/SDL*100,0,0)
 .I WDJ<5 S WDJ=5
 .W TH_";width:"_WDJ_"%"">"_FLD_"</th>",!
 W "</tr>",!
 Q
 ;
FSZ(LENST,PR) ;
 ;;N SZ S SZ=$S($G(LENST)>120:7,$G(LENST)>100:8,$G(LENST)>80:9,1:10)
 N SZ S SZ=$S($G(LENST)>120:9,$G(LENST)>100:10,1:11)
 I $$1024^W4WDSCR S SZ=SZ-1
 S SZ=SZ+$G(PR)
 Q $$^W3FSZ(SZ)
 ;
SHLN(PR) ;
 I SHLN1+1>RSIZE D
 .W "</table>",!
 .D PGBREAK
 .I '$$FL W "<br /><br />"
 .S SHLN1=2 D HEADG
 ;
 I $G(PR) S SHLN=SHLN+1
 S SHLN1=SHLN1+1
 Q
 ;
PGBREAK ;
 I $$FL W "<br>",! S SHLN1=0 Q
 W "<p style=""page-break-before:always"">",! S SHLN1=0
 Q
 ;
SHOWRNG(COD) ;
 I '$D(@$$^%W1GLREP@(0,COD)) Q
 N VLME,VLAD,NM,DL,TYP
 S DL=$$DL^%W1PCRKV(%REPN,COD)
 S TYP=$$TYP^%W1PCRKV(%REPN,COD)
 S VLME=$G(@("ME"_COD))
 S VLAD=$G(@("AD"_COD))
 I TYP="D",VLME?5N D
 .S VLME=$ZD(VLME,"DD.MM.YY"),VLAD=$ZD(VLAD,"DD.MM.YY")
 S NM=$$NM^%W1PCRKV(%REPN,COD)
 ;
 I VLME=""!(VLME?1"-9"."9"),VLAD?1"9"."9"!(VLAD="") Q
 D SHOWRNG1(NM,VLME,VLAD)
 Q
 ;
 ;
SHOWRNG1(NM,VLME,VLAD) ;
 D SHLN(0)
 W "<tr style=""font-weight:bold"">"
 W "  <td width=""30%"">"_$$H2U^%L1FRM(NM)_"</td>",!
 W "  <td width=""36%"">&nbsp;"_$$^%W1DICT("FROM")_"&nbsp;"_VLME_"</td>",!
 W "  <td width=""34%"">&nbsp;"_$$^%W1DICT("TO")_"&nbsp;"_VLAD_"</td>",!
 W "</tr>",!
 Q
 ;
REPPRM ;
 N MAS,ME,AD,NM,IJK,MCOD,COD,IJK
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) S MCOD(COD)=""
 F IJK=1:1:$L(%FLDMIN,"*") D
 .S COD=$P(%FLDMIN,"*",IJK) Q:COD?.P  S MCOD(COD)=""
 ;
 N N S N="" F  S N=$O(%REPN(N)) Q:N=""  D
 .S COD=$E(N,3,20) Q:COD=""  I $D(MCOD(COD)) Q
 .I $E(N,1,2)="ME" S MAS(COD,"ME")=$G(%REPN(N))
 .I $E(N,1,2)="AD" S MAS(COD,"AD")=$G(%REPN(N))
 ;
 S N="" F  S N=$O(MAS(N)) Q:N=""  D
 .S NM=$G(%REPN(N,"NM"))
 .S ME=MAS(N,"ME")
 .S AD=MAS(N,"AD")
 .D SHOWRNG1(NM,ME,AD)
 Q
 ;
SELSORT ;
 D GETPRM
 N CURSORT S CURSORT=+$G(@$$^%W1GLPRM@("CURSORT"))
 W "<select id=""sort"" onChange=""ChangeSort()"">",!
 N J,JJ S J=0
 W "<option value=""0"">"_$$^%W1DICT("BASICSORT")_"</option>",!
 F JJ=1:1:$L($G(%L1PC("FLD")),"*") D
 .I $P($G(%L1PC("FLD")),"*",JJ)?1"x"1N.N,$P($G(%L1PC("FLD0")),"*",JJ)'="-" D
 ..N FLD S FLD=$P(%L1PC("FLD"),"*",JJ)
 ..S J=J+1
 ..W "<option value="""_J_""""_$S(J=CURSORT:" selected=""selected"" ",1:"")_" >"_$$H2U^%L1FRM($$NM^%W1PCRKV(%REPN,FLD))_"</option>",!
 W "</select>",!
 Q
 ;
SORT(%SORT) ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D PUT^%W3DEB("%W1PC1-SORT","%SORT=%SORT")
 N GLTMP,GLCUR,GLBASE
 S GLTMP=$$BG^%W1GLPRM_"""GLTMP"")"
 S GLCUR=$$BG^%W1GLPRM_"""GLOUT"")"
 S GLBASE=$$BG^%W1GLPRM_"""GLBASE"")"
 S @$$^%W1GLPRM@("CURSORT")=%SORT
 ;
 I $P(%SORT,"~",3)?1N D PUT^%W1PRM("DECHOUR",$P(%SORT,"~",3))
 ;
 N AD S AD=$P(%SORT,"~",2)
 S AD=$S(AD:-1,1:1)
 S %SORT=+%SORT
 ;
 D GETPRM
 ;
 K @GLCUR
 ;
 I %SORT=0 Q:'$D(@GLBASE)  D  Q
 .M @GLCUR=@GLBASE
 ;
 N COL01 S COL01=$G(@$$^%W1GLPRM@("COL01"))
 ;
 N J F J=1:1:$L(STO,"*") Q:$P(STO,"*",J)?1"x"1N.N
 N COLRKV S COLRKV=J-1
 ;
 N I,I1,FL,A,IJ,IND
 S I=0,I1=0,FL=0
 ; -- FL - PR. PROST.STR
 K @GLTMP
F101 S I=I+1 I '$D(@GLBASE@(I)) D TMP2CUR(AD) Q
 S A=$G(@GLBASE@(I))
 I A="" S I1=I,FL=0 D TMP2CUR(AD),A2CUR(A) G F101
 ;
 I A?1"#"."#" S FL=0,I1=I D TMP2CUR(AD),A2CUR(A) G F101
 ;
 I A?1"="."="1"*".P D  S FL=1 G F101
 .D TMP2CUR(AD),A2CUR(A)
 .S I=I+1 S A=$G(@GLBASE@(I)) D A2CUR(A)
 ;
 I A?1"-"."-"1"*".P D TMP2CUR(AD),A2CUR(A) S FL=1 G F101
 ;
 I 'FL,$G(@GLBASE@(I-1))'?.P,$G(@GLBASE@(I))'?.P D
 .F IJ=COL01:-1:1 I $P(@GLBASE@(I),"*",IJ)'=$P($G(@GLBASE@(I-1)),"*",IJ) D TMP2CUR(AD) S I1=I-1 Q
 ;
 I 'FL D  G F101
 .S IND=$P(A,"*",COLRKV+%SORT)
 .I IND?.E1A.E D
 ..I $$^%W1DIR="RTL",$$HBR(IND) D  Q
 ...S IND=$$INV^%L1FRM(IND)
 ...S IND=$E(IND_$J("",12-$L(IND)),1,12)
 ..S IND=$$ENG^%L1FRM(IND,12)
 .I IND'?.E1A.E S IND=150000000000+$P(IND,".")
 .S IND="0"_$J(IND,12)_$J(I,5)
 .S @GLTMP@(IND)=A
 ;
 G F101
 ;
 ;
TMP2CUR(AD) N II,N
 S A=$G(@GLBASE@(I))
 S N=""
 ;
 F  S N=$O(@GLTMP@(N),AD) Q:N=""  D
 .S II=$$LASTIND+1
 .S @GLCUR@(II)=$G(@GLTMP@(N))
 ;
 K @GLTMP
 Q
 ;
 ;
A2CUR(A) ;
 S @GLCUR@($$LASTIND+1)=A
 Q
 ;
LASTIND(STAM) ;
 Q $O(@GLCUR@(99999999),-1)
 ;
HBR(STR) ;
 N OK S OK=0
 N J F J=1:1:$L(STR) I $$INVHB^%L1FRM($A(STR,J)) S OK=1 Q
 Q OK
 ;
 ;
DIVEXC(COD,PROG,BCK) ;
 W "<div id=""excel"" dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_">",!
 ;
 I $L($G(PROG)) D
 .D @("^"_PROG_"(COD,0)")
 .D @("^"_PROG_"(COD,1)")
 ;
 N FLCSV,FLTXT,DIR,FL
 S DIR=$$DIRWEB^%W1PCEX
 N IND S IND=COD_$$^W4MYDVN
 S FL=COD_$$^W4MYDVN_"_"_$O(@$$^W4MAIN("TMPCSV")@(IND,"csv",9999999),-1)
 S FLCSV=DIR_FL_".csv"
 S FLTXT=DIR_FL_".txt"
  ;
 W "<table width=""100%"" >"
  W "<tr>"
   W "<td>",!
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>"
   I $G(BCK) D
   .W "<td width=""78%"">&nbsp;</td>"
   .W "<td>" D BUT^W4BCK W "</td>"
   ;
   I $$GETP^%W1PRM("MANYREPS") D
   .W "<td>" 
   . D ^W4MNREP
   .W "</td>"
   .W "<td width=""12%"">&nbsp;</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 ;
 ;;W "<table width=""100%"" border=0 dir="""_$$^%W1DIR_""" >",!
 Q
 ;
ORD(FLD) ;
 I $$^W4LKH Q 0
 N NM I $G(PRM(FLD))="" Q 0
 S NM=$$SPA^%L1FRM(PRM(FLD))
 S NM=$$SP1^%L1FRM(NM)
 S NM=$TR(NM,"'.","")
 I NM="dpnfd"!(NM["pnfd qn")!(NM["pnfd 'qn")!(NM["pnfd xtqn") Q 1
 Q 0
 ;
CUST(FLD) ;
 N NM I $G(PRM(FLD))="" Q 0
 S NM=$$SPA^%L1FRM(PRM(FLD))
 S NM=$$SP1^%L1FRM(NM)
 S NM=$TR(NM,"'.","")
 I NM="gewl 'qn"!(NM="gewl qn")!(NM="gewl xtqn")!(NM="gewl cew") Q 1
 Q 0
 ;
INVOICE(FLD) ;
 N NM I $G(PRM(FLD))="" Q 0
 S NM=$$SPA^%L1FRM(PRM(FLD))
 S NM=$$SP1^%L1FRM(NM)
 S NM=$TR(NM,"'.","")
 I NM="zipeayg"!(NM="zipeayg qn") Q 1
 Q 0
 ;
OVED(FLD) ;
 N NM I $G(PRM(FLD))="" Q 0
 S NM=$$SPA^%L1FRM(PRM(FLD))
 S NM=$$SP1^%L1FRM(NM)
 S NM=$TR(NM,"'.","")
 I $TR(NM," ","")="caerqn" Q 1
 Q 0
 ;
MLPRT(FLD) ;
 N NM I $G(PRM(FLD))="" Q 0
 S NM=$$SPA^%L1FRM(PRM(FLD))
 S NM=$$SP1^%L1FRM(NM)
 S NM=$TR(NM,"'.","")
 I $TR(NM," ","")="hixt" Q 1
 Q 0
 ;
FL(STAM) ;
 Q +$L($G(%W1PC1("FL")))
 ;
UFL(STAM) ;
 I $$FL U %W1PC1("FL")
 Q 
 ;
TBMAM ; 
  ;;N OK S OK=0
  ;
  ;;I 'OK,$G(@$$^%W1GLPRM@("VAL","MEDAT")) S OK=1
  ;;I 'OK,$G(@$$^%W1GLPRM@("VAL","METRH")) S OK=1
  ;;Q:'OK
  D PUT^%W1PRM("PCLMAM",+$G(%ARG("LMAM")))
  W "<table dir="""_$$^%W1DIR_""" style=""width:100%;text-align:center"" >",!
  W "<tr>"
   W "<td width=""25%""></td>" 
   W "<td>"
    W $$^%W1DICT("AFTERTAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""mam"" "_$S('$$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('0')"" >"
   W "</td>"
   W "<td>"
    W $$^%W1DICT("BEFORETAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""mam"" "_$S($$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('1')"" >"
   W "</td>"
   W "<td width=""25%""></td>" 
  W "</tr>",!
  W "<tr>"
   W "<td colspan=""4"" style=""color:darkblue;font-size:"_$$^W3FSZ(10)_""">"
    W $$^%W1DICT("MUSTEQTAX")
   W "</td>"
  W "</tr>",! 
  W "</table>",!
 Q
 ;
LMAM() ; 
 Q $$GETP^%W1PRM("PCLMAM")
 ;
REPMAM(%REPN) ; 
 I $$^W4ELPOS,$$^W4DPNMAM Q 0
 N OK S OK=0 
 N A S A=$G(%L1PC("MAM"))
 N JJ F JJ=1:1:$L(A,"*") I $P(A,"*",JJ) S OK=1 Q
 Q OK 
 ;
RKVMAM(J) ;
 N JJ,K,OK S K=0,OK=0
 N STO S STO=$G(@$$^%W1GLPRM@("COD"))
 F JJ=1:1:J D  Q:OK
 .I $P(STO,"*",JJ)?1"x"1N.N,$P($G(%L1PC("FLD0")),"*",JJ)'="-" D
 ..S K=K+1 I K=J S OK=1
 Q +$P($G(%L1PC("MAM")),"*",K)
 ;
EILAT(A) ;
 I $G(%REPN)["W4GAP",$P(A,"*",2)["zli`"!($P(A,"*",3)["zli`") Q 1
 Q 0  
 ; 
DATREP(STAM) ;
 Q $$GETP^%W1PRM("REPDAYS")
 ; 
SHOWDAYS ;
 N DAYS S DAYS=$$GETP^%W1PRM("REPDAYS")
 N J F J=1:1:7 D
 .W $$^%W1DICT("DAY"_J)
 .W "<input type=""checkbox"" name=""days"" id=""day"_J_""" "
 .I $E(DAYS,J)'=0 W "checked=""checked"" "
 .W " disabled=""disabled"" "
 .W "/>"
 Q
 ;
TRISSUE ;
 W "<tr dir="""_$$^%W1DIR_""">"
  W "<td align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""" style=""color:black;font-size:"_$$^W3FSZ(10)_""">"
   W "<table width=""100%"" dir="""_$$^%W1DIR_""" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">"
    W "<tr>"
     W "<td>SessionID="_$G(JB)_"</td>"
      I $G(%ARG("SIK")) D
      .W "<td style=""width:55%;text-align:center;font-size:"_$$^W3FSZ(12)_";font-weight:bold;color:darkblue"">"_$$^%W1DICT("CONCENTRATEDREPORT")_"</td>",!
      I '$G(%ARG("SIK")) D
      .W "<td width=""35%"">&nbsp;</td>"
      ;
      W "<td >"
       W $$^%W1DICT("ISSUETIME")_" : "_$ZD($H,"DD.MM.YY  24:60")
      W "</td>"
    W "</tr>"
   W "</table>",!
  W "</td>"
  W "</tr>",!
 Q
 ;
SETDAYS ; 
 D KILL^%W1PRM("REPDAYS")
 N A S A=""
 N J F J=1:1:7 D
 .I $G(%ARG("day"_J))="on" S A=A_1 Q
 .S A=A_0
 I A="0000000" S A="" 
 D PUT^%W1PRM("REPDAYS",A) 
 Q 
 ;
SETSUGMSL ; 
 D KILL^%W1PRM("SUGMSL")
 N A S A=0
 M ^AA("W1PC1","ARG")=%ARG
 I $G(%ARG("SUGTAW"))="on" S A=A+1
 I $G(%ARG("SUGDLV"))="on" S A=A+2
 I $G(%ARG("SUGBID"))="on" S A=A+4
 I $G(%ARG("SUGCPN"))="on" S A=A+8
 D PUT^%W1PRM("SUGMSL",A) 
 Q 
SNIFORD(A,FLDSN,FLDORD) ;
 N ORD,SNIF,URL
 S SNIF=$P(A,"*",FLDSN) Q:'SNIF
 S ORD=$P(A,"*",FLDORD) Q:'ORD
 S URL=$$SITE^W3R(SNIF)
 I URL'[".",URL'["/" Q
 I $E(URL,$L(URL))'="/" S URL=URL_"/"
 W " onClick=""ShowSnifOrder('"_ORD_"','"_URL_"',this)"" style=""cursor:pointer"" " Q
 Q
 ;
PROT ; 
 Q
 N GL S GL=$$^W4MAIN("TMPPR")
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .W "<p>"_$$H2U^%L1FRM(A)_"</p>",!
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


