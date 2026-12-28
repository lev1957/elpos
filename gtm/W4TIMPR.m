W4TIMPR ; [ 28.12.26 09:25 ] [ 18.06.25 14:58 ] [ 19.05.25 11:53 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) Q
 ;
 S MEDT=$$^%L1DC(%ARG("MEDAT"),3)
 S ADDT=$$^%L1DC(%ARG("ADDAT"),3)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  ;
  W "<table ""tbprot"" width=""60%"" border=""1"" cellspacing=""0"">",!
   D KOT
   D BODY
  W "</table>",!
 W "</div>",! 
 Q
 ; 
 ;
KOT ;
 W "<tr>"
  W "<th>"
    W $$^%W1DICT("CHANGETIME")
  W "</th>"
  ;
  W "<th>"
   W $$^%W1DICT("ORDER")
  W "</th>"
  ;
  W "<th>"
   W $$^%W1DICT("OLDTIME")
  W "</th>"
  ;
  W "<th>"
    W $$^%W1DICT("NEWTIME")
  W "</th>"
  ;
  W "<th>"
    W $$^%W1DICT("DONAME")
  W "</th>"
  ;
 W "</tr>",!
 Q
 ;
 ;
BODY ;
 S GL=$$^W4GL("W4TIMPR")
 ;
 F DT=MEDT:1:ADDT D
 .S TM="" F  S TM=$O(@GL@(DT,TM)) Q:TM=""  D
 ..S ST=$G(@GL@(DT,TM))
 ..D PRS^%L1FRM(ST,"ORD\DATOLD\TIMOLD\DATNEW\TIMNEW\WHO","\")
 ..W "<tr>"
 .. W "<td align=""center"" dir=""LTR"">"
 ..W $ZD(DT_","_TM,"DD.MM.YY 24:60")
 .. W "</td>"
 ..
 .. W "<td align=""center"" "_$$^W4TOUCH_"=""ShowOrder('"_ORD_"')"" ""style=""cursor:pointer"" >"
 ..  W ORD
 .. W "</td>"
 ..
 .. W "<td align=""center"" dir=""LTR"">"
 ..  W DATOLD_" "_TIMOLD
 .. W "</td>"
 ..
 .. W "<td align=""center"" dir=""LTR"" >"
 ..  W DATNEW_" "_TIMNEW
 .. W "</td>"
 ..
 .. W "<td>"
 ..  I WHO?5N S WHO=$$^W4NAME(WHO)
 ..  W $$NBSP^%L1FRM(3)_$$H2U^%L1FRM(WHO)_$$NBSP^%L1FRM(3)
 .. W "</td>"
 ..W "</tr>",! 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

