W4REPRVH ; [ 21.11.22 11:44 ] [ 20.11.22 19:01 ] [ 14.11.22 13:00 ] 
 N (JB,%ARG,%REM,SGYOM)
 S SET=0
 S DAT1=$G(%ARG("MEDAT"))
 S DAT2=$G(%ARG("ADDAT"))
 ;
 S LNG=$$^%W1LNG
 S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 D COMP(DAT1,DAT2)
 ;
 I $G(%ARG("PCCSR")) D PCCSR(DAT1,DAT2) G EREP
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  D HD
  S HD=$$H2U^%L1FRM(HD)_"<br><br>"
  W "<span style=""font-size:"_$$^W3FSZ(14)_""" >"_HD_"</span>",!
   
  W "<table id=""Tbl"" width=""70%"" cellpadding=""3"">",!
   W "<tr>"
    W "<th>"
      W $$^%W1DICT("CODE")
    W "</th>"
    W "<th width=""40%"">"
      W $$^%W1DICT("NAME")
    W "</th>"
    W "<th width=""15%"">"
      W $$^%W1DICT("QUANT")
    W "</th>"
    W "<th width=""15%"">"
      W $$^%W1DICT("PRICE")
    W "</th>"
    W "<th width=""15%"">"
      W $$^%W1DICT("TOTAL")
    W "</th>"
    W "<th width=""15%"">"
      W $$^%W1DICT("ALUT")
    W "</th>"
    W "<th width=""15%"">"
      W $$^%W1DICT("PROFIT")
    W "</th>"
   W "</tr>",!
   ;
  S (SQN,SSUM,SCOST)=0
  S N1="" F  S N1=$O(@TMP@(N1)) Q:N1=""  D
  .S A=$G(^(N1))
  .S QN=$P(A,"\"),SUM=$P(A,"\",2),COST=$P(A,"\",3)
  .Q:'QN
  . 
  .S PRC=$$MH^W4P(N1)
  .S SQN=SQN+QN,SSUM=SSUM+SUM,SCOST=SCOST+COST
  .
  .W "<tr>"
  . W "<td>"
  .  W N1
  . W "</td>" 
  .
  . W "<td>"
  .  W $$H2U^%L1FRM($$SHEM^W4P(N1))
  . W "</td>" 
  .
  . W "<td>"
  .  W $J(QN,3,3)
  . W "</td>" 
  .
  . W "<td>"
  .  W $J(PRC,2,2)
  . W "</td>" 
  .
  . W "<td>"
  .  W $J(SUM,2,2)
  . W "</td>" 
  .
  . W "<td>"
  .  W $J(COST,2,2)
  . W "</td>" 
  .
  . W "<td>"
  .  N RZN S RZN="&nbsp;" 
  .  I COST S RZN=$J(SUM-COST,2,2)
  .  W RZN
  . W "</td>" 
  .W "</tr>",!
  ;
  W "<tr style=""background-color:yellow;font-weight:bold"">"
   W "<td>&nbsp;</td>"
   W "<td>&nbsp;</td>"
   W "<td>"_$J(SQN,3,3)_"</td>"
   W "<td>&nbsp;</td>"
   W "<td>"_$J(SSUM,2,2)_"</td>"
   W "<td>"_$J(SCOST,2,2)_"</td>"
   S RZN="&nbsp;"
   I SCOST S RZN=$J(SSUM-SCOST,2,2)_"</td>"
   W "<td>"_RZN_"</td>"
   ;
  W "</tr>",!
  ;
  W "</table>",!
 W "</div>",!
EREP ;
 D S1G
 K @TMP,@S1G
 Q 
 ;
 ; 
COMP(DAT1,DAT2) ; 
 N (JB,%ARG,DAT1,DAT2,SQN,SSUM,SCOST,SET)
 S VRM=$$^W4MAIN("VRM") K @VRM
 D FRMVC^W4DP1
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S TMPS111=$$^W4MAIN("TMPS111") K @TMPS111
 ;
 S GL=$$^W4GL("MLEZM")
 ;
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S IND=N I IND>100000000 D 
 ..S IND=N-100000000
 .S IND=+IND
 .S @TMP@(IND)=$G(@TMP@(IND))+$P(A,"*")_"\"_($P($G(@TMP@(IND)),"\",2)+$P(A,"*",2))
 ;
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I N?1"K"1N.E D
 .S IND=$E(N,2,20),SUMML=0
 .S T=$G(@TMP@(IND))
 .
 .S SUMML=$$COST(IND)*+T
 .I +T S $P(@TMP@(IND),"\",3)=SUMML
 ;
 K @VRM
 Q
 ;
 ;
PCCSR(DAT1,DAT2) ;
 N N,N1,HD,TB1,TB2,TB3,TB4,TB5,ST,ST1,QN,SUM,COST,PRC
 D ^W4MDPPC
 ;
 S (SQN,SSUM,SCOST)=0
 D COMP(DAT1,DAT2) 
 ;
 D HD
 D S1(HD)
 D S1("")
 ;
 S TB1=8
 S TB2=24
 S TB3=8
 S TB4=7
 S TB5=8
 S TB6=8
 ;
 D HDTB
 D S1("")
 ;
 N ST,ST1
 S N1="" F  S N1=$O(@TMP@(N1)) Q:N1=""  D
 .S ST=$G(^(N1))
 .S QN=$P(ST,"\",1) Q:'QN
 .S SUM=$J($P(ST,"\",2),2,2)
 .S PRC=$J($$MH^W4P(N1),2,2)
 .S COST=$J($P(ST,"\",3),2,2)
 .S SQN=SQN+QN
 .S SSUM=SSUM+SUM
 .S SCOST=SCOST+COST
 .
 .S ST1=$$HBR^%L1FRM(N1,TB1)
 .S ST1=$$HBR^%L1FRM($$SHEM^W4P(N1),TB2)_"   "_ST1
 .;
 .D S1(ST1)
 .
 .S ST1=$$HBR^%L1FRM($J(QN,3,3),TB3)
 .S ST1=$$HBR^%L1FRM(PRC,TB4)_"   "_ST1
 .S ST1=$$HBR^%L1FRM($J(SUM,2,2),TB5)_"   "_ST1
 .S ST1=$$HBR^%L1FRM($J(COST,2,2),TB6)_"   "_ST1
 .;
 .D S1(ST1)
 .
 .S ST1="" D S1(ST1)
 ;
 D S1($$KAV)
 S ST1=$J(SCOST,TB6,2)_"   "_$J(SSUM,TB5,2)_"   "_$J("",TB4)_"   "_$J(SQN,TB3,3)
 D S1(ST1)
 ;
 ;
 D S1G
 ;
 S N="" F  S N=$O(@S1G@(N)) Q:N=""  D
 .N TXT S TXT=$G(^(N)) D S1^W4HZTH
 ;
 I $G(PRINT) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ; 
 ;
HDTB ; 
 D S1($$KAV)
 S HDTB=$$RKV($$TV^%W1DICT(LNG,"CODE"),TB1)
 S HDTB=$$RKV($$TV^%W1DICT(LNG,"NAME"),TB2)_" | "_HDTB
 D S1(HDTB)
 D S1($$KAV)
 S HDTB=$$RKV($$TV^%W1DICT(LNG,"QUANT"),TB3)
 S HDTB=$$RKV($$TV^%W1DICT(LNG,"PRICE"),TB4)_" | "_HDTB
 S HDTB=$$RKV($$TV^%W1DICT(LNG,"TOTAL"),TB5)_" | "_HDTB
 S HDTB=$$RKV($$TV^%W1DICT(LNG,"ALUT"),TB6)_" | "_HDTB
 D S1(HDTB)
 D S1($$KAV)
 Q 
 ;
RKV(TX,LN) ; 
 Q $$CENTR^%L1FRM(TX,LN) 
 ; 
S1(TX) ; 
 D S1G
 N SH S SH=$O(@S1G@(99999),-1)+1
 S @S1G@(SH)=TX 
 Q
 ;
S1G() 
 S S1G=$$^W4MAIN("TMPS111")
 Q
 ;
HD ;
 I $G(%ARG("MEDAT"))=$G(%ARG("ADDAT")) D
 .S HD=$$TV^%W1DICT(LNG,"REPRVHHD1",$G(%ARG("MEDAT")))
 .S HD=$J(HD,33)
 ;
 I $G(%ARG("MEDAT"))'=$G(%ARG("ADDAT")) D
 .S HD=$$TV^%W1DICT(LNG,"REPRVHHD",$G(%ARG("MEDAT"))_"<>"_$G(%ARG("ADDAT")))
 Q
 ;
KAV() ;
 Q $TR($J("",38)," ","-")
 ;
 ;
COST(IND) ;
 N N,N1,M,AHML,QNML,PRCML,SUMML
 ;
 S SUMML=0
 S N="K"_IND
 S N1="" F  S N1=$O(@GL@(N,N1)) Q:N1=""  D
 .S M=$G(^(N1))
 .;
 .S AHML=$P(M,"\",5)
 .I AHML S QNML=$P(M,"\",4)*(100/AHML)
 .I 'AHML S QNML=$P(M,"\",4)
 .S PRCML=$P(M,"\",6)
 .S SUMML=SUMML+(QNML*PRCML)
 ;
 Q SUMML
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
