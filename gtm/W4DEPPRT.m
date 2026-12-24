W4DEPPRT(DEP,DT1,DT2) ; [ 19.07.18 20:07 ] [ 12.07.18 11:36 ] [ 11.07.18 16:18 ] 
 N (JB,%ARG,DEP,DT1,DT2)
 S DEP1="" I DEP S DEP1=$G(@$$^W4GL("DEP")@(DEP))
 I DEP1="" S DEP1=DEP
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 D CLOSE(1)
 S DAT1=$ZD(DT1,"DD.MM.YY")
 S DAT2=$ZD(DT2,"DD.MM.YY")
 ;
 W "<br>",!
  W "<span style=""font-size:"_$$^W3FSZ(14)_""">"
   W $$^%W1DICT("ITEMSDEPREPORT<>"_DEP1_"<>"_DAT1_"<>"_DAT2)
  W "</span>"
 W "<br><br>",!
 ;
 W "<table id=""TblPrt"" width=""80%"" border=""1"" cellspacing=""0"" celpadding=""5px"" >",!
 W "<tr>"
  I '$$RKZ W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th>"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th>"_$$^%W1DICT("QUANT")_"</th>"
  W "<th>"_$$^%W1DICT("SUM")_"</th>"
 W "</tr>",!
 ;
 S (SQN,SSUM)=0
 ;
 I '$$RKZ D
 .F DT=DT1:1:DT2 D
 ..S (SQND,SSUMD)=0
 ..S PRT="" F  S PRT=$O(@$$^W4MAIN("VRM")@(DT,"DEP",DEP,"PRT",PRT)) Q:PRT=""  D
 ...S A=$G(^(PRT))
 ...S QN=$P(A,"\"),SUM=$P(A,"\",2)
 ...S PRT1=$$H2U^%L1FRM($$SHEM^W4P(PRT))
 ...S SQN=SQN+QN,SSUM=SSUM+SUM
 ...S SQND=SQND+QN,SSUMD=SSUMD+SUM
 ...W "<tr style=""cursor:pointer"" onClick=""ShowPrt('"_DEP_"','"_PRT_"','"_DT1_"','"_DT2_"',this)"" >"
 ... W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>"
 ... W "<td>"_PRT_"</td>"
 ... W "<td>"_PRT1_"</td>"
 ... W "<td>"_QN_"</td>"
 ... W "<td>"_$J(SUM,2,2)_"</td>"
 ...W "</tr>",!
 ..
 ..I SQND!SSUMD D
 ...W "<tr style=""background-color:lightyellow;font-weight:bold;font-size:"_$$^W3FSZ(12)_""" >"
 ... W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>"
 ... W "<td colspan=""2"">&nbsp;</td>"
 ... W "<td>"_SQND_"</td>"
 ... W "<td>"_$J(SSUMD,2,2)_"</td>"
 ...W "</tr>",!
 .;
 .W "<tr style=""background-color:yellow;font-weight:bold;font-size:"_$$^W3FSZ(14)_""" >"
 . W "<td colspan=""3"">&nbsp;</td>"
 . W "<td>"_SQN_"</td>"
 . W "<td>"_$J(SSUM,2,2)_"</td>"
 .W "</tr>",!
 ;
 ;
 I $$RKZ D
 .N VRM1 S VRM1=$$^W4MAIN("VRM1") K @VRM1
 .F DT=DT1:1:DT2 D
 ..S PRT="" F  S PRT=$O(@$$^W4MAIN("VRM")@(DT,"DEP",DEP,"PRT",PRT)) Q:PRT=""  D
 ...S A=$G(^(PRT))
 ... S QN=$P(A,"\"),SUM=$P(A,"\",2)
 ... S $P(@VRM1@(DEP,PRT),"\",1)=PRT
 ... S $P(@VRM1@(DEP,PRT),"\",2)=$P($G(@VRM1@(DEP,PRT)),"\",2)+QN
 ... S $P(@VRM1@(DEP,PRT),"\",3)=$P($G(@VRM1@(DEP,PRT)),"\",3)+SUM
 ... S SQN=SQN+QN,SSUM=SSUM+SUM
 .
 .N VRM2 S VRM2=$$^W4MAIN("VRM2") K @VRM2
 .D SORT
 .;
 .S IND="" F  S IND=$O(@VRM2@(DEP,IND)) Q:IND=""  D
 ..S A=$G(^(IND))
 ..S PRT=$P(A,"\")
 ..W "<tr style=""cursor:pointer"" onClick=""ShowPrt('"_DEP_"','"_PRT_"','"_DT1_"','"_DT2_"',this)"" >"
 .. S QN=$P(A,"\",2),SUM=$P(A,"\",3)
 .. S PRT1=$$H2U^%L1FRM($$SHEM^W4P(PRT))
 .. W "<td>"_PRT_"</td>"
 .. W "<td>"_PRT1_"</td>"
 .. W "<td>"_QN_"</td>"
 .. W "<td>"_$J(SUM,2,2)_"</td>"
 ..W "</tr>",!
 .
 .W "<tr style=""background-color:yellow;font-size:"_$$^W3FSZ(14)_""" >"
 . W "<td colspan=""2"">&nbsp;</td>"
 . W "<td>"_SQN_"</td>"
 . W "<td>"_$J(SSUM,2,2)_"</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 ;
 W "<br>"
 ;;K @$$^W4MAIN("VRM1")
 ;;K @$$^W4MAIN("VRM2")
 D CLOSE(2)
 Q
 ;
CLOSE(N) ;
 W "<div id=""close"_N_""">",!
  D BUTS^W4PRTDEP
  W $$NBSP^%L1FRM(10) 
  I N=1 D SELSORT
 W "</div>",!
 Q
 ;
RKZ(STAM) ; 
 Q $G(%ARG("RKZ")) 
 ;
SELSORT ; 
 W "<select id=""sort"" onChange=""Sort()"" >",! 
  W "<option value=""1"" "_$$SEL(1)_""">"
   W $$H2U^%L1FRM("cew itl oein")
  W "</option>",!
  W "<option value=""2"" "_$$SEL(2)_" >"
   W $$H2U^%L1FRM("my itl oein")
  W "</option>",!
  W "<option value=""3"" "_$$SEL(3)_" >"
   W $$H2U^%L1FRM("zenk itl oein")
  W "</option>",!
  W "<option value=""4"" "_$$SEL(4)_" >"
   W $$H2U^%L1FRM("mekq itl oein")
  W "</option>",!
 W "</select>",!
 Q
 ;
IND(A,SORT) ; 
 N IND
 I SORT<2 D
 .S IND=$P(A,"\") S:IND="" IND=0
 ;
 I SORT=2 D
 .N PRT,PRT1 S PRT=$P(A,"\"),PRT1=""
 .I PRT S PRT1=$$SPA^%L1FRM($$SHEM^W4P(PRT))
 .S IND=$$ENG^%L1FRM($$INV^%L1FRM(PRT1),10)_$J(PRT,10)
 ;
 I SORT=3 D
 .S IND=$J($P(A,"\",2),10)_$J(PRT,10)
 ;
 I SORT=4 D
 .S IND=$J($P(A,"\",3)*100,10)_$J(PRT,10)
 ;
 Q IND
 ;
 ;
SORT ; 
 N PRT,A
 S PRT="" F  S PRT=$O(@$$^W4MAIN("VRM1")@(DEP,PRT)) Q:PRT=""  D
 .S A=$G(^(PRT))
 .S IND=$$IND(A,+$G(%ARG("SORT")))
 .S @VRM2@(DEP,IND)=A
 Q
 ;
SEL(IND) ; 
 N SORT S SORT=+$G(%ARG("SORT")) 
 I SORT=0 S SORT=1
 I SORT=IND Q " selected=""selected"" "
 Q "" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
