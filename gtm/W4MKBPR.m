W4MKBPR ; [ 04.08.25 12:28 ] [ 18.06.25 14:58 ] [ 19.05.25 11:53 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) Q
 ;
 S MEDT=$$^%L1DC(%ARG("MEDAT"),3)
 S ADDT=$$^%L1DC(%ARG("ADDAT"),3)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  ;
  W "<table id=""tbprot"" DIR="""_$$^%W1DIR_""" width=""60%"" border=""1"" cellspacing=""0"">",!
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
   W $$^%W1DICT("OLDRCVR")
  W "</th>"
  ;
  W "<th>"
    W $$^%W1DICT("NEWRCVR")
  W "</th>"
  ;
  W "<th>"
    W $$^%W1DICT("FROMPOS")
  W "</th>"
  ;
 W "</tr>",!
 Q
 ;
 ;
BODY ;
 S GL=$$^W4GL("W4MKBPR")
 ;
 F DT=MEDT:1:ADDT D
 .S TM="" F  S TM=$O(@GL@(DT,TM)) Q:TM=""  D
 ..S ST=$G(@GL@(DT,TM))
 ..D PRS^%L1FRM(ST,"ORD\OLD\MKBL\FROMPOS","\")
 ..W "<tr>"
 .. W "<td align=""center"" dir=""LTR"">"
 ..W $ZD(DT_","_TM,"DD.MM.YY 24:60")
 .. W "</td>"
 ..
 .. W "<td align=""center"">"
 ..  W ORD
 .. W "</td>"
 ..
 .. W "<td align=""center"" >"
 ..  W OLD_" "_$$H2U^%L1FRM($$^W4NAME(OLD))
 .. W "</td>"
 ..
 .. W "<td align=""center"" >"
 ..  W MKBL_" "_$$H2U^%L1FRM($$^W4NAME(MKBL))
 .. W "</td>"
 ..
 .. W "<td align=""center"" >"
 ..  W FROMPOS 
 .. W "</td>"
 ..W "</tr>",! 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
