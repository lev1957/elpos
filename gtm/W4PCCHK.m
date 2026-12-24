W4PCCHK ;    [ 25.01.21 14:36 ] [ 18.01.21 18:21 ] [ 11.01.21 14:27 ] 
 ;;G TV ;***
 N (JB,%ARG,%REM)
 D ^W4PCCHK1
 Q
 ;
 S PRM=$$PRINTCHK^W4SPPY($G(%ARG("NOM")))
 S %ARG("PRM")=PRM
 I PRM=""!(PRM="<PUSTO>") Q
 ;
 S PRATIM=""
 D PRS^%L1FRM(PRM,"NTS^NCH^SUM^NIKUJ1^NETTO^CHK^PRAON^NIKUJ^TO","^")
TV ;;S SUM=1234.25 ; ***
 ;;S TO=1000 ; ***
 ;;S PRATIM="dwica mzq df" ; ***
 ;;S NIKUJ=2 ; ***
 ;;S PRAON="09/12/19" ; ***
 ;;S NTS=1 ; ***
 ;;S NCH=12345 ; ***
 ;
 D PGBREAK
 ;
 F J="SUM","TO","PRATIM","PRAON","NIKUJ" S @J=$G(@J)
 ;(SUM,TO,PRATIM,PRAON,NIKUJ) ;
 ;
 I TO=""!('SUM)!('PRAON) Q
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""position:absolute;top:0;left:0;width:100%"" >",!
 ;
 I $G(@$$^W4PRM@("PCCHKDN")) D
 .W "<br><br>",!
 ;
 ;;W "<div dir="""_$$^%W1DIR_""" align=""center"" width=""100%""  >",!
 D BR
 D KOT
 F I=1:1:6 D BR
 D TOHEN
 F I=1:1:5 D BR
 D KOT
 F I=1:1:6 D BR
 D TOHEN
 F I=1:1:8 D BR
 D CHECK
 W "</div>",!
 ;
 D PGBREAK
 ;
 S @$$^W4GL("W4TSHL")@(NTS,"C",NCH,"PC")=$H
 S NOMCHK=$P($G(@$$^W4GL("W4TSHL")@(NTS,"C",NCH)),"\",4)
 S @$$^W4GL("W4TSHL")=NOMCHK
 Q
 ;
KOT ;
 D OPTBL
  W "<tr>"
   W "<td width=""50%"" align=""right"">"
    D PCSPK(TO)
   W "</td>"
   W "<td width=""17%"">&nbsp;</td>"
   W "<td>"
    W $G(PRAON)
   W "</td>"
  W "</tr>",!
 W "</table>",! 
 Q
 ;
TOHEN ;
 D OPTBL
  W "<tr>"
   W "<td width=""10%"">&nbsp;</td>"
   W "<td width=""49%"">"
     W $$H2U^%L1FRM($G(PRATIM))
   W "</td>"
   W "<td>"
     W $J(SUM,2,2)
   W "</td>"
  W "</tr>",!
  F I=1:1:3 D TRSP
  ; 
  D TRHG
   D TDSP
   D TDSP
   W "<td>"
    W $J(SUM,2,2)
   W "</td>"
  W "</tr>",!
  ;
  S NIKUJ1=$J(SUM*NIKUJ*.01,2,2)
  D TRHG
   D TDSP
   W "<td "_$$INV^%W1ALIGN_">"_$$NBSP(10)_NIKUJ_$$NBSP(10)_"</td>"
   W "<td>"
    W $J(NIKUJ1,2,2)
   W "</td>"
  W "</tr>",!
  ;
  S SUM1=$J(SUM*(100-NIKUJ)*.01,2,2)
  D TRHG
   D TDSP
   D TDSP
   W "<td>"
    W $J(SUM1,2,2)
   W "</td>"
  W "</tr>",!
 W "</table>",! 
 Q
 ;
 ;
CHECK ;
 D OPTBL
 W "<tr>" 
  W "<td width=""26%"">&nbsp;</td>"
  W "<td>"
   D PCSPK(TO)
  W "</td>"
 W "</tr>",!
 ;
 D TRHG
  W "<td width=""18%"">"
   W $J(SUM1,2,2)
  W "</td>"
  W "<td>"
   D
    .W $$H2U^%L1FRM($$^%L1N2W($P(SUM1,".")))_$$NBSP(2)_$$H2U^%L1FRM("g""y")_$$NBSP(2)
    .I $P(SUM1,".",2) W $E($P(SUM1,".",2)_"0",1,2)_$$NBSP(2)_$$HB("'b`") Q
    .W $$HB("cala")
  W "</td>"
 W "</tr>",!
 ;
 D TRSP
 ;; D TRSP ; ***
 ;
 W "<tr>"
  W "<td colspan=""2"">"
   W "<table width=""100%"">"
    W "<tr>"
     W "<td width=""40%"">&nbsp;</td>"
     W "<td align=""right"">"_$G(PRAON)_"</td>"
     D TDSP
    W "</tr>",!
   W "</table>",!
  W "</td>",!
 W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
PCSPK(TO) ;
 I $G(TO)="" Q
 S TXT=$G(@$$^W4GL("W4SPK")@(TO))
 W $$H2U^%L1FRM(TXT)
 Q
 ;
OPTBL ;
 W "<table dir="""_$$^%W1DIR_""" align=""center"" width=""90%"" border=""0"">",!
 Q
 ;
BR W "<br>",! 
 Q
 ;
TRHG ;
 W "<tr height=""31px"">"
 Q
 ;
TDSP ;
 W "<td>&nbsp;</td>"
 Q
 ;
TRSP ;
 W "<tr>" D TDSP W "</tr>",!
 Q
 ;
HB(TX) ;
 Q $$H2U^%L1FRM($G(TX))
 ;
NBSP(COL) ;
 Q $$NBSP^%L1FRM(COL)
 ;
NEXTCHK(NOM) ;
 Q $$PRINTCHK^W4SPPY($G(NOM))
 ;
PGBREAK ; 
 W "<p style=""page-break-before:always"">",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
