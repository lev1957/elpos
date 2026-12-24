W4DPARMM ; [ 10.10.14 18:29 ] [
 N (JB,%ARG)
 ;
 D INIT
 D FRM
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_" >",!
 W "<span style=""font-size:"_$$^W3FSZ(14)_""">"
  W $$^%W1DICT("MONTHITEMREPORT",MM1_"<>"_YY1)
 W "</span>",!
 ;
 W "<br><br>",!
 S FIX=" style=""position:fixed;left:200px"" "
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" "
 W " class=""table-wrapper"" "
 W "cellspacing=""0"" cellpadding=""1"" >",!
 W " <tr>"
  W " <th>"_$$^%W1DICT("LINE")_"</th>",!
  W " <th>"_$$^%W1DICT("ITEMNUMBER")_"</th>",!
  W " <th>"_$$^%W1DICT("ITEMNAME")_"</th>",!
  F DT=DT1:1:DT2 D
  .W "<th>"_$ZD(DT,"DD.MM.YY")_"</th>",!
 W " </tr>",!
 ;
 K SS
 S PAR="" F K=1:1 S PAR=$O(@VRM@(PAR)) Q:PAR=""  D
 .W "<tr>"
 .W " <td style=""background-color:lightgrey;font-size:"_$$^W3FSZ(8)_""">"_K_"</td>"
 .W " <td>"_PAR_"</td>"
 .S PAR1=$$SHEM^W4P(PAR)
 .W " <td>"_$$H2U^%L1FRM(PAR1)_"</td>"
 .F DT=DT1:1:DT2 D
 ..S VL=$S(PRSUM:$G(@VRM@(PAR,DT,"SUM")),1:$G(@VRM@(PAR,DT,"QN")))
 ..D RKV(VL)
 ..S SS(DT)=$G(SS(DT))+VL
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"" >"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  F DT=DT1:1:DT2 D
  .S VL=$G(SS(DT))
  .D RKV(VL)
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 K @VRM
 Q
 ;
 ;
YY ;
 W $$^%W1DICT("CHOICEYEAR")_"&nbsp;"
 W "<select id=""yyyy"">",!
 N I F I=2011:1:2025 D
 .W "<option "
 .I I=$ZD($H,"YEAR") W "selected=""selected"" "
 .W ">"_I_"</option>",!
 W "</select>",!
 Q
 ;
MM ;
 W $$^%W1DICT("CHOICEMONTH")_"&nbsp;"
 W "<select id=""mm"">",!
 N I F I=1:1:12 D
 .W "<option value="""_I_""" "
 .I I=$ZD($H,"MM") W "selected=""selected"" "
 .W ">"_$$^%W1DICT("MM"_I)_"</option>",!
 W "</select>",!
 Q
 ;
RKV(VL) ;
 S VL=$G(VL)
 I VL,$G(PRSUM) S VL=$J(VL,2,2)
 I 'VL S VL="-"
 W " <td "
 I VL="-" W " align=""center"" "
 I VL<0 W " style=""color:red"" "
 W ">"_VL_"</td>"
 Q
 ;
INIT ;
 S YYYYMM=$G(%ARG("YYYYMM"))
 S MM=$E(YYYYMM,5,6)
 S MM1=$$TV^%W1DICT($$^%W1LNG,"MM"_+MM)
 S YY1=$E(YYYYMM,1,4)
 S YY=$E(YY1,3,4)
 S PRSUM=$G(%ARG("PRSUM"))
 S MM=$TR($J(MM,2)," ",0)
 S DT1=$$^%L1DC("01"_MM_YY,3)
 S DT2=$$LM^%L1DC(DT1)
 ;
 S PLUTOT=$$^W4GL("PLUTOT")
 S VRM=$$^W4MAIN("VRM") K @VRM
 D MRK^W4IN
 Q
 ;
FRM ;
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .S PAR="" F  S PAR=$O(@PLUTOT@(DAT,MRK,PAR)) Q:PAR=""  I PAR?1N.N.".".N D
 ..S A=$G(@PLUTOT@(DAT,MRK,PAR))
 ..S @VRM@(PAR,DT,"QN")=$G(@VRM@(PAR,DT,"QN"))+$P(A,"*")
 ..S @VRM@(PAR,DT,"SUM")=$G(@VRM@(PAR,DT,"SUM"))+$P(A,"*",2)-$P(A,"*",4)
 Q
 ;
 ;
