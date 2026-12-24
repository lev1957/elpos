W4REPEZM ; [ 14.11.22 13:00 ] [ 13.11.22 19:26 ] [ 30.08.21 09:44 ] 
 N (JB,%ARG,%REM,SGYOM)
 S SET=0
 S DAT1=$G(%ARG("MEDAT"))
 S DAT2=$G(%ARG("ADDAT"))
 ;
 S LNG=$$^%W1LNG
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
   W "</tr>",!
   ;
  S N1="" F  S N1=$O(@TMPML@(N1)) Q:N1=""  D
  .S A=$G(^(N1))
  .S QNML=$P(A,"\"),SUMML=$P(A,"\",2),PRCML=$P(A,"\",3)
  .Q:'QNML
  .
  .W "<tr>"
  . W "<td>"
  .  W N1
  . W "</td>" 
  .
  . W "<td>"
  .  W $$H2U^%L1FRM($G(@$$^W4GL("MLPAR")@(N1)))
  . W "</td>" 
  .
  . W "<td>"
  .  W $J(QNML,3,3)
  . W "</td>" 
  .
  . W "<td>"
  .  W $J(PRCML,2,2)
  . W "</td>" 
  .
  . W "<td>"
  .  W $J(SUMML,2,2)
  . W "</td>" 
  .W "</tr>",!
  ;
  W "<tr style=""background-color:yellow;font-weight:bold"">"
   W "<td>&nbsp;</td>"
   W "<td>&nbsp;</td>"
   W "<td>"_$J(SQN,3,3)_"</td>"
   W "<td>&nbsp;</td>"
   W "<td>"_$J(SSUM,2,2)_"</td>"
   ;
  W "</tr>",!
  ;
  W "</table>",!
 W "</div>",!
 ;
EREP ;
 D S1G
 K @VRM,@TMP,@TMPML,@S1G
 Q 
 ;
 ; 
COMP(DAT1,DAT2) ; 
 S (SQN,SSUM)=0
 S VRM=$$^W4MAIN("VRM") K @VRM
 D FRMVC^W4DP1
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S TMPML=$$^W4MAIN("TMPML") K @TMPML
 S TMPS111=$$^W4MAIN("TMPS111") K @TMPS111
 ;
 S GL=$$^W4GL("MLEZM")
 ;
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S IND=N I IND>100000000 D 
 ..S IND=N-100000000
 .S @TMP@(+IND)=$G(@TMP@(+IND))+$P(A,"*")_"\"_($P($G(@TMP@(+IND)),"\",2)+$P(A,"*",2))
 ;
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I N?1"K"1N.E D
 .S IND=$E(N,2,20)
 .S N1="" F  S N1=$O(@GL@(N,N1)) Q:N1=""  D
 ..S M=$G(^(N1))
 ..S A=$G(@TMPML@(N1))
 ..S T=$G(@TMP@(IND))
 ..;
 ..S QNSOLD=$P(T,"\")
 ..S SUMSOLD=$P(T,"\",2)
 ..
 ..S AHML=$P(M,"\",5)
 ..I AHML S QNML=QNSOLD*$P(M,"\",4)*(100/AHML)
 ..I 'AHML S QNML=QNSOLD*$P(M,"\",4)
 ..S PRCML=$P(M,"\",6)
 ..S SUMML=QNML*PRCML
 ..
 ..S A1=$G(@TMPML@(N1))+QNML_"\"_($P($G(@TMPML@(N1)),"\",2)+SUMML)_"\"_PRCML
 ..S @TMPML@(N1)=A1
 ..
 ..S SQN=SQN+QNML
 ..S SSUM=SSUM+SUMML
 Q
 ;
 ;
PCCSR(DAT1,DAT2) ;
 N N,N1,HD,TB1,TB2,TB3,TB4,TB5,ST,ST1,QN
 D ^W4MDPPC
 ;
 D COMP(DAT1,DAT2) 
 ;
 D HD
 D S1(HD)
 D S1("")
 ;
 S TB1=8
 S TB2=24
 S TB3=9
 S TB4=8
 S TB5=9
 ;
 D HDTB
 D S1("")
 ;
 N ST,ST1
 S N1="" F  S N1=$O(@TMPML@(N1)) Q:N1=""  D
 .S ST=$G(^(N1))
 .S QN=$P(ST,"\",1) Q:'QN
 .S ST1=$$HBR^%L1FRM(N1,TB1)
 .S ST1=$$HBR^%L1FRM($G(@$$^W4GL("MLPAR")@(N1)),TB2)_"   "_ST1
 .D S1(ST1)
 .
 .S ST1=$$HBR^%L1FRM($J(QN,3,3),TB3)
 .S ST1=$$HBR^%L1FRM($P(ST,"\",3),TB4)_"   "_ST1
 .S ST1=$$HBR^%L1FRM($J($P(ST,"\",2),2,2),TB5)_"   "_ST1
 .D S1(ST1)
 .
 .S ST1="" D S1(ST1)
 D S1($$KAV)
 S ST1=$J(SSUM,TB5,2)_"   "_$J("",TB4)_"   "_$J(SQN,TB3,3)
 D S1(ST1)
 ;
 ;
 D S1G
 S N="" F  S N=$O(@S1G@(N)) Q:N=""  D
 .N TXT S TXT=$G(^(N)) D S1^W4HZTH
 ;
 I $G(PRINT),'$D(SGYOM) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 I $G(PRINT),$D(SGYOM) D PROGON^W4CUT(PRINT,"")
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
 .S HD=$$TV^%W1DICT(LNG,"REPEZMHD1",$G(%ARG("MEDAT")))
 .S HD=$J(HD,33)
 ;
 I $G(%ARG("MEDAT"))'=$G(%ARG("ADDAT")) D
 .S HD=$$TV^%W1DICT(LNG,"REPEZMHD",$G(%ARG("MEDAT"))_"<>"_$G(%ARG("ADDAT")))
 Q
 ;
KAV() ;
 Q $TR($J("",38)," ","-")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
