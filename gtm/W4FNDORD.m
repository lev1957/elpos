W4FNDORD ; [ 23.01.17 15:11 ] [ 15.07.16 12:53 ] [ 31.08.10 15:51 ] 
 N (JB,%ARG,%REM)
 D VW("FNDORD") Q
 Q
 ;
VW(VP) ;
 W "<div align=""center"" >",!
 ;
 N VZ S VZ=$G(%ARG("VZ"),"SUM")
  ;
 I $$LASTSTAGE^W4SCASK()'?.P D  ; -- SHOW PREVIOUS ANSWERS
   .D CRTMPSHOW
   .Q:'$D(@$$^W4MAIN("TMPSHOW"))
   .N NP,K S NP="" F K=1:1 S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""
   .N WD S WD=12*K S:WD>90 WD=90
   .S WD=WD_"%"
   .W "<br />",!
   .W "<table dir="""_$$^%W1DIR()_""" width="""_WD_""" border=""1"" cellspacing=""0"">",!
   .W "<tr>",!
   .N NP S NP="" F  S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""  D
   ..S A=$G(^(NP))
   ..S NM=$P(A,";")
   ..D TH W $$^%W1DICT(NM)_"</th>",!
   .W "</tr>",!
   .W "<tr>",!
   .N NP S NP="" F  S NP=$O(@$$^W4MAIN("TMPSHOW")@(NP)) Q:NP=""  D
   ..S A=$G(^(NP))
   ..S VL=$P(A,";",2)
   ..
   ..W "<td "_$$STYLEBOLD_" "
   ..W $$DIR(VL)
   ..W " >"_$$RKV(VL)_"</td>",!
   .W "</tr>",!
   .W "</table>",!
   .W "<br />",!
  ;
  D  ;
  .I '$L($G(%ARG("VZ"))) Q
  .
  .D VWTBL(VP,%ARG("VZ"),"W4ASK","W4TMPANS")
  .
  .Q:'$G(%ARG("END"))  Q:$G(%ARG("VZ"))'="SUM"
  .W "<br /><br />",!
  ;
END W "</div>",!
  Q
  ;
  ;
CRTMPSHOW ;
 N N,VZ,A,VL,NM,CD
 S VZ="SHOWTMP"
 K @$$^W4MAIN("TMPSHOW")
 S N="" F  S N=$O(^[$$^W3MAIN]W4ASK(VP,VZ,N)) Q:N=""  D
 .S A=$G(^(N))
 .S CD=$P(A,";") Q:CD=""
 .I '$D(@$$^W4TMPANS@(VP,CD)) Q
 .N OK S OK=1
 .I $L($G(%ARG("VZ"))) D
 ..N N1 S N1="" F  S N1=$O(@$$^W4ASK@(VP,%ARG("VZ"),N1)) Q:N1=""  D  Q:'OK
 ...I $P($G(^(N1)),";")=CD S OK=0
 .Q:'OK
 .S VL=$$GET^W4TMPANS(VP,CD)
 .I VL["::" S VL=$$^%W1DICT($P(VL,"::",2))
 .S @$$^W4MAIN("TMPSHOW")@(N)=$P(A,";")_";"_VL
 Q
 ;
 ;
VWTBL(VP,VZ,GLZ,GLTMP)
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" cellpadding=""10""><tr>",!
 ;
 N J S J=0
 N GL D @("GL^"_GLZ) ; GL=TMPZ
 N NP S NP="" F  S NP=$O(@GL@(VP,VZ,NP)) Q:NP=""  D
 .S J=J+1
 .N CD X "S CD=$$NM^"_GLZ_"(VP,VZ,NP)"
 .I CD="" D TH W "&nbsp;" W "</th>",! Q
 .D TH W $$^%W1DICT(CD)_"</th>",!
 N MAXJ S MAXJ=J
 W "</tr>",!
 ;
 W "<tr>" S NS=1
 S NP="" F  S NP=$O(@GL@(VP,VZ,NP)) Q:NP=""  D
 .N NM,VL
 .X "S CD=$$NM^"_GLZ_"(VP,VZ,NP)"
 .X "S VL=$$GET^"_GLTMP_"(VP,CD)"
 .I VL["::" S VL=$$^%W1DICT($P(VL,"::",2))
 .W "<td id="""_CD_NS_""" style=""font-size:"_$$^W3FSZ(12)_";text-align:center;font-weight:bold;"_$$FONTFM^W3CSS_""""
 .W $$DIR(VL)
 .W """>"
 .W $$RKV(VL)_"</td>"
 W "</tr>",!
 W "</table>",!
 Q
 ;
TH W "<th class=""sheetgroups"" style=""font-size:"_$$^W3FSZ(12)_""""
   W ">"
 Q
 ;
STYLEBOLD(STAM) ;
 Q "style=""text-align:center;font-weight:bold;"_$$FONTFM^W3CSS_""""
 ;
RKV(VL) ;
 I VL="" Q "&nbsp;"
 Q $$H2U^%L1FRM(VL)
 ;
ORDNMB ;
 Q:'$L(VL)
 ;;D NOZERO
 Q
 ;
FROMTABLE ;
 Q:'$L(VL)
 D NOZERO
 Q
 ;
UNTILTABLE ;
 Q:'$L(VL)
 D NOZERO
 I VL<$$GET^W4TMPANS(VP,"FROMTABLE") D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="TABLERANGEWRONG"
 Q
 ;
FROMDATE ;
 Q:'$L(VL)
 D VLDAT Q:$G(%SC("ER"))
 Q
 ;
UNTILDATE ;
 Q:'$L(VL)
 D NOZERO Q:$G(%SC("ER"))
 D VLDAT Q:$G(%SC("ER"))
 I $$^%L1DC(VL,3)<$$^%L1DC($$GET^W4TMPANS(VP,"MEDATE"),3) D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="DATETOOSMALL"
 Q
 ;
FROMSUM ;
 Q:'$L(VL)
 D VLDNMB Q:$G(%SC("ER"))
 Q
 ;
UNTILSUM ;
 Q:'$L(VL)
 D VLDNMB
 I VL<$$GET^W4TMPANS(VP,"FROMTABLE") D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="SUMTOOSMALL"
 Q
 ;
VLDAT ;
 I VL'?6N D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="NDIGITSONLY;6"
 I $E(VL,1,2)<1!($E(1,2)>31)!($E(VL,3,4)<1)!($E(VL,3,4)>12) D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="DATENOTVALID"
 Q
 ;
CRCARD ;
 Q:'$L(VL)
 D VLDNMB
 Q
 ;
NOZERO ;
 D VLDNMB Q:$D(%SC("ER"))
 I 'VL D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="NOZERO"
 Q
 ;
VLDNMB ;
 I VL'?."-"1N.N.".".N D  Q
 .S %SC("ER")=1
 .S %SC("ER","MSG")="NUMBERONLY"
 Q
 ;
DIR(VL)
 I $TR(VL,".-","")?1N.N Q " dir=""LTR"" "
 Q ""
 
 
