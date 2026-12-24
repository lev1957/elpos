W4DPARMM ; [ 25.10.26 17:48 ] [ 12.11.24 18:42 ] [ 18.02.22 11:17 ] 
 N (JB,%ARG)
 ;
 D INIT
 D FRM
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 W "<span style=""font-size:"_$$^W3FSZ(14)_""">"
  W $$^%W1DICT("MONTHITEMREPORT",MM1_"<>"_YY1)
 W "</span>",!
 ;
 W "<br><br>",!
  W "<table id=""TblPrm"" >"
   W "<tr>"
    W "<td>"
    W $$^%W1DICT("GROUP")
     S GRSEL=$G(%ARG("GROUP"))
     I 'GRSEL S GRSEL="ALL"
     W "<select id=""group"" onChange=""ChangeGroup"">",!
       I '$$^W4MUCHIT D
       .W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
       D ^W4SHOWKV("A","VWKV^W3PRTIDK(""A"")")
     W "</select>",!
    W "</td>"
    ;
    W "<td>&nbsp;</td>"
    ;
    W "<td>"
     W $$^%W1DICT("PERQN")_" <input type=""radio"" name=""kind"" "
    W $S('PRSUM:" checked=""checked"" ",1:"")_" id=""perqn"" onClick=""ChangeKind()"" />"
    W "</td>"
    ;
    W "<td>"
     W $$^%W1DICT("PERSUM")_" <input type=""radio"" name=""kind"" "
     W $S(PRSUM:" checked=""checked"" ",1:"")_" id=""persum"" onClick=""ChangeKind()"" />"
    W "</td>"
    ;
    F J=1:1:7 D
    .W "<td>"
    . W $$^%W1DICT("DAY"_J)_" "
    . W "<input type=""checkbox"" name=""days"" "
    . D
    . .I $G(%ARG("DAYS"))="" W " checked=""checked"" " Q
    . .I $E($G(%ARG("DAYS")),J) W " checked=""checked"" " Q
    . W "id=""day"_J_""">",!
    .W "</td>",!
    ;
   W "<td>&nbsp;</td>",!
   ;
   D SELDAY("FROM","meday")
   D SELDAY("TO","adday")
   ;
   W " <td align=""center"" id=""tdshow"">",!
         D ROUNDBUT^%W1JS("show",$$^%W1DICT("SHOW"),"ChangeKind()","color:green","wh,22")
   W " </td>",!
   ;
   W " <td align=""center"" id=""tdprint"">",!
         D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:blue","wh,22")
   W " </td>",!
   ;
   W " <td align=""center"" id=""tdback"">",!
         D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
   W " </td>",!
  W "</tr>",!
 W "</table>",!
 ;
 W "<br>",!
  D DIVEXC^%W1PC1("W4DPARMM")
 ;;W "<br>",!
 ;
 S PG=0
 D KOT
 ;
 K SS S RZ=35
 S PAR="" F  S PAR=$O(@VRM@(PAR)) Q:PAR=""  D
 .I $G(%ARG("GROUP")),$$SUG^W4P(PAR)'=$G(%ARG("GROUP")) Q
 .S K=K+1 I K>RZ D KOT
 .S EX=""
 .W "<tr onClick=""CurrentLine(this,'"_PAR_"','"_DT1_"','"_DT2_"')"" "
 . W " style="""
 . W "cursor:pointer;"
 . I K#2 W "background-color:E5FFEE"
 . I '(K#2) W "background-color:white"
 . W """"
 .W ">"
 .W " <td style=""background-color:lightgrey;font-size:"_$$^W3FSZ(7)_""">"_K_"</td>"
 .S EX=EX_$$EXC(K)
 .W " <td>"_PAR_"</td>"
 .S EX=EX_$$EXC(PAR)
 .S PAR1=$$H2U^%L1FRM($$SHEM^W4P(PAR))
 .S EX=EX_$$EXC($$SHEM^W4P(PAR))
 .I PAR1="" S PAR1="&nbsp;"
 .W " <td>"_PAR1_"</td>"
 .S SG=0
 .;
 .F DT=DT1:1:DT2 D
 ..I '$$CONDT(DT) Q
 ..S VL=$S(PRSUM:$G(@VRM@(PAR,DT,"SUM")),1:$G(@VRM@(PAR,DT,"QN")))
 ..D RKV(VL)
 ..S SS(DT)=$G(SS(DT))+VL
 ..S SG=SG+VL
 .I PRSUM S SG=$J(SG,2,2)
 .D RKV(SG,1)
 .W "</tr>",!
 .D WEX(EX)
 ;
 S EX=""
 W "<tr style=""background-color:yellow;font-weight:bold"" >"
  W "<td>&nbsp;</td>"
  S EX=EX_$$EXC("")
  W "<td>&nbsp;</td>"
  S EX=EX_$$EXC("")
  W "<td>&nbsp;</td>"
  S EX=EX_$$EXC("")
  S SG=0
  F DT=DT1:1:DT2 D
  .I '$$CONDT(DT) Q
  .S VL=$G(SS(DT))
  .D RKV(VL)
  .S SG=SG+VL
  I PRSUM S SG=$J(SG,2,2)
  D RKV(SG,1)
 W "</tr>",!
 D WEX(EX)
 ;
 W "</table>",!
 W "</div>",!
 C FLCSV
 ;
 Q
 ;
 ;
YY ;
 W $$^%W1DICT("CHOICEYEAR")_"&nbsp;"
 W "<select id=""yyyy"">",!
 N I F I=2011:1:$ZD($H,"YYYY") D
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
 .I I=+$ZD($H,"MM") W "selected=""selected"" "
 .W ">"_$$^%W1DICT("MM"_I)_"</option>",!
 W "</select>",!
 Q
 ;
RKV(VL,PRTOT) ;
 S VL=$G(VL)
 I VL,$G(PRSUM) S VL=$J(VL,2,2)
 I 'VL S VL="&nbsp;"
 W " <td "
 W " style="""
 I VL="-" W "text-align:center"
 I VL<0 W "color:red"
 I $G(PRTOT) W ";background-color:yellow;font-weight:bold"
 W """"
 W ">"_VL_"</td>"
 I $D(EX) S EX=EX_$$EXC(+VL)
 Q
 ;
INIT ;
 S YYYYMM=$G(%ARG("YYYYMM"))
 S MM=$E(YYYYMM,5,6)
 S MM1=$$TV^%W1DICT($$^%W1LNG,"MM"_+MM)
 S YY1=$E(YYYYMM,1,4)
 S YY=$E(YY1,3,4)
 S MM=$TR($J(MM,2)," ",0)
 S DT1=$$^%L1DC("01"_MM_YY,3)
 S DT2=$$LM^%L1DC(DT1)
 ;
 I $G(%ARG("MEDAY")) S DT1=$$^%L1DC($TR($J(%ARG("MEDAY"),2)," ",0)_MM_YY,3)
 I $G(%ARG("ADDAY")) S DT2=$$^%L1DC($TR($J(%ARG("ADDAY"),2)," ",0)_MM_YY,3)
 ;
 S PRSUM=$G(%ARG("PRSUM"))
 ;
 S PLUTOT=$$^W4GL("PLUTOT")
 S VRM=$$^W4MAIN("VRM") K @VRM
 D MRK^W4IN
 D OPEXC("W4DPARMM","csv")
 Q
 ;
FRM ;
 F DT=DT1:1:DT2 D
 .I '$$CONDT(DT) Q
 .S DAT=$ZD(DT,"YYMMDD")
 .S PAR="" F  S PAR=$O(@PLUTOT@(DAT,MRK,PAR)) Q:PAR=""  I $$ISNUM^%L1FRM(PAR) D
 ..S A=$G(@PLUTOT@(DAT,MRK,PAR))
 ..S @VRM@(PAR,DT,"QN")=$G(@VRM@(PAR,DT,"QN"))+$P(A,"*")
 ..S @VRM@(PAR,DT,"SUM")=$G(@VRM@(PAR,DT,"SUM"))+$P(A,"*",2)-$P(A,"*",4)
 Q
 ;
 ;
CONDT(DT) ;
 N NDT
 I $G(%ARG("MEDAY")),$ZD(DT,"DD")<$G(%ARG("MEDAY")) Q 0
 I $G(%ARG("ADDAY")),$ZD(DT,"DD")>$G(%ARG("ADDAY")) Q 0
 S NDT=$$^%L1DC(DT,8)
 I $G(%ARG("DAYS"))="" Q 1
 I $E(%ARG("DAYS"),NDT) Q 1
 Q 0
 ;
SELDAY(RKV,ID)
 N DT1,DT2,MEDAY,ADDAY
 S DT1=$$^%L1DC("01"_MM_YY,3)
 S DT2=$$LM^%L1DC(DT1)
 S MEDAY=1
 I $G(%ARG("MEDAY")) S MEDAY=%ARG("MEDAY")
 S ADDAY=+$ZD(DT2,"DD")
 I $G(%ARG("ADDAY")) S ADDAY=%ARG("ADDAY")
 ;
 W "<td>"_$$^%W1DICT(RKV)_" "
  W "<select id="""_ID_""">"
   N K,DT S K=0
   F DT=DT1:1:DT2 D
   .S K=K+1
   .W "<option value="""_K_""" "
   . I RKV="FROM",+$ZD(DT,"DD")=MEDAY W " selected=""selected"" "
   . I RKV="TO",+$ZD(DT,"DD")=ADDAY W " selected=""selected"" "
   . W "> "_$ZD(DT,"DD.MM.YY")_" '"_$$H2U^%L1FRM($$^%L1DC(DT,9))
   .W "</option>",!
   W "</select>",!
  W "</td>"
  Q
  ;
  ;
OPEXC(COD,FMT) ;
 S FL=$$FL^%W1FREPX(COD,FMT)
 S FLCSV=FL_"."_FMT1
 N A,B,I,J,RZD
 S ^LEVDEB("FLCSV")=FLCSV
 O FLCSV:(REWIND:NEWVERSION:WRITE:SYSTEM="rwx":GROUP="rx":WORLD="rx")
 Q
 ;
EXC(VL) ;
 Q $$RKV^%W1PCEX(VL)
 ;
WEX(TX) ;
 U FLCSV W TX,! U 0
 Q
 ;
KOT ;
 I PG D
 .W "</table>",!
 .D PGBREAK
 ;
 S HD="" S PG=PG+1
 W "<p align=""left"">",!
 W " "_$$^%W1DICT("PAGE")_" "_PG_" "
 W "</p>",!
 S K=0
 W "<table dir="""_$$^%W1DIR_""" border=""1"" "
 W "cellspacing=""0"" cellpadding=""1"" >",!
 W " <tr>"
  W " <th>"_$$^%W1DICT("LINE")_"</th>",!
  S HD=HD_$$EXC($$TV^%W1DICT($$^%W1LNG,"LINE"))
  W " <th>"_$$^%W1DICT("ITEMNUMBER")_"</th>",!
  S HD=HD_$$EXC($$TV^%W1DICT($$^%W1LNG,"ITEMNUMBER"))
  W " <th width=""150px"">"_$$^%W1DICT("ITEMNAME")_"</th>",!
  S HD=HD_$$EXC($$TV^%W1DICT($$^%W1LNG,"ITEMNAME"))
  ;
  F DT=DT1:1:DT2 D
  .I '$$CONDT(DT) Q
  .W "<th>"_$ZD(DT,"DD.MM.YY")_" "_$$H2U^%L1FRM($$^%L1DC(DT,9))_"</th>",!
  .S HD=HD_$$EXC($ZD(DT,"DD.MM.YY")_" "_$$^%L1DC(DT,9))
  ;
  W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
  S HD=HD_$$EXC($TR($$TV^%W1DICT($$^%W1LNG,"TOTAL"),"""",""))
 W " </tr>",!
 ;
 D WEX(HD)
 Q
 ;
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


