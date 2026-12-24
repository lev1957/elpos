W4ORDVHD ; [ 28.09.17 15:51 ] [ 03.08.17 13:31 ] [ 28.04.16 11:42 ] 
  N (JB,%ARG,%REM)
  S ORD=$G(%ARG("ORD")) Q:'ORD
  S W4ORDVHD=""
  D HEAD^W4PAYHD(ORD)
  Q:$$^W4MSL($$NMB^W4HZMST(ORD))
  ;
  N MZMNM S MZMNM=$$MZMNM^W4HZMST(ORD)
  N LL S LL=$$LL^W4HZMST(ORD)
  ;
  I $$^W4TABLET G ENDT
  ;
  W "<tr>"
   I LL!(MZMNM'="") D
   .W "<td>"_$$^%W1DICT("KINDOFORDER")_"</td>"
   .W "<td>"_$S(LL=1:$$SHOWRKV($$^%W1DICT("STAY")),LL=2:$$^%W1DICT("TAKE"),1:"&nbsp;")_"</td>"
   .W "<td>"_$$^%W1DICT("MAZMIN")_"</td>"
   .W "<td>"_$$SHOWRKV($$H2U^%L1FRM(MZMNM))_"</td>"
   ;
   I 'LL&(MZMNM="") W "<td colspan=""4"">&nbsp;</td>"
   ;
   W "<td>"_$$^%W1DICT("ACCOUNT")_"</td><td>"_$$SHOWRKV($$HESH^W4HZMST(ORD),"H")_"</td>",!
   ;;W "<td>&nbsp;</td><td>&nbsp;</td>",!
   N HB S HB=$$NCAB^W4HZMST(ORD) S:'HB HB=""
   W "<td>"_$$^%W1DICT("INVOICE")_"&nbsp;</td><td>"_$$SHOWRKV(HB)_"</td>",!
   W "<td colspan=""2"">"_$$^%W1DICT("CREDITACCOUNT")_"&nbsp;"_$$SHOWRKV($TR($$HSB2^W4HZMST(ORD),","," "))_"</td>",!
  W "</tr>",!
ENDT ;
 W "</table>",!
 Q
 ;
SHOWRKV(RKV,PRM) ;
 N OU
 I $G(RKV)'="" S OU=$S($G(PRM)="H":$$H2U^%L1FRM(RKV),1:RKV)
 I $G(RKV)="" S OU="&nbsp;"
 Q "<span class=""hdordrkv"" "_$S($G(PRM)="E":" dir=""LTR""",1:"")_">"_OU_"</span>"
 ;
GETHZ(PRM) ;
 S NMB=$$NMB^W4HZMST(ORD)
 S MLZR=$$MKBL^W4HZMST(ORD)
 ;
 S SOAD=$$SOAD^W4HZMST(ORD)
 S LKHN=$$LKHN^W4HZMST(ORD)
 S DATK=$$DATK^W4HZMST(ORD)
 S ZMANK=$$DATCB^W4HZMST(ORD)
 ;
 S MLZR1="" I MLZR S MLZR1=$$^W4NAME(MLZR) D PUT^W4TMPORD("MLZR",MLZR)
 S LKHN1="" I LKHN S LKHN1=$$LKH^W4L(LKHN)
 Q
 
 
 
 
 
