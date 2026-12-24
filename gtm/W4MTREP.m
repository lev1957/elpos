W4MTREP ; [ 30.08.21 09:44 ] [ 07.02.21 15:15 ] [ 27.11.19 03:28 ] 
 N (JB,%ARG,%REM)
 S SET=9
 S DAT1=$G(%ARG("MEDAT"))
 S DAT2=$G(%ARG("ADDAT"))
 S VRM=$$^W4MAIN("VRM") K @VRM
 D FRMVC^W4DP1
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S GL=$$^W4GL("W4SETMT")
 ;
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S IND=N I IND>100000000 D 
 ..S IND=N-100000000
 .S @TMP@(+IND)=$G(@TMP@(+IND))+A
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<table id=""Tbl"" width=""70%"" cellpadding=""3"">",!
   W "<tr>"
    W "<th>"
      W $$^%W1DICT("CODE")
    W "</th>"
    W "<th width=""40%"">"
      W $$^%W1DICT("NAME")
    W "</th>"
    W "<th width=""15%"">"
      W $$^%W1DICT("QNMEAT")
    W "</th>"
    W "<th width=""15%"">"
      W $$^%W1DICT("QNSOLD")
    W "</th>"
    W "<th width=""15%"">"
      W $$^%W1DICT("QNMTSOLD")
    W "</th>"
   W "</tr>",!
   ;
  S (SQN,SQNM)=0
  ;
  S N="" F  S N=$O(@GL@(N)) Q:N=""  D
  .S QNMT=$G(@GL@(N))*.001 Q:'QNMT
  .;;Q:'$G(@TMP@(N))
  .;
  .W "<tr>"
  . W "<td>"
  .  W N
  . W "</td>" 
  .
  . W "<td>"
  .  W $$H2U^%L1FRM($$SHEM^W4P(N))
  . W "</td>" 
  .
  . W "<td>"
  .  W $J(QNMT,3,3)
  . W "</td>" 
  .
  .  S QN=+$G(@TMP@(N))
  .  S SQN=SQN+QN
  . W "<td>"
  .  W QN
  . W "</td>" 
  .
  . W "<td>"
  .  S QNMTSOLD=QN*QNMT
  .  W $J(QNMTSOLD,3,3)
  .  S SQNM=SQNM+QNMTSOLD 
  . W "</td>" 
  .W "</tr>"
  ;
  W "<tr style=""background-color:yellow;font-weight:bold"">"
   W "<td>&nbsp;</td>"
   W "<td>&nbsp;</td>"
   W "<td>&nbsp;</td>"
   W "<td>"_SQN_"</td>"
   W "<td>"_$J(SQNM,3,3)_"</td>"
  W "</tr>",!
  ;
  W "</table>",!
 W "</div>",!
 ;
 W "<script>",!
   S HD=$$^%W1DICT("MTREPHD",$G(%ARG("MEDAT"))_"<>"_$G(%ARG("ADDAT")))_"<br><br>"
   S HD="<span style=""font-size:"_$$^W3FSZ(14)_""" >"_HD_"</span>"
   W "GetId(""hd"").innerHTML='"_HD_"'"
 W "</script>",!
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
