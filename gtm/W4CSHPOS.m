W4CSHPOS ; [ 07.03.22 17:51 ] [ 01.06.21 11:04 ] [ 13.08.20 06:34 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S CASH0=0
 S SOLD=0
 W "<div dir="""_$$^%W1DIR_""">",!
  S POS=$$MYDVN^W4CASHC
  I $G(%ARG("POS")) S POS=%ARG("POS")
  I '$G(%ARG("SEC")) D COMP(POS) G END
  ;
  I $G(%ARG("SEC")) D
  .N IND S IND=%ARG("SEC")
  .S DTC=$E(IND,1,5)
  .N GL
  .S GL=$$^W4GL("W4CSHPOS")
  .N A S A=$G(@GL@(POS,IND))
  .;
  .S SOLD=$P(A,"\",11)
  .S CASH0=$P(A,"\",12)
  .S HZ1=$P(A,"\",15) 
  .S HZ2=$P(A,"\",16) 
  .D VW(DTC,SOLD,CASH0,HZ1,HZ2)
  ; 
  S %ARG("CASH0")=CASH0
  S %ARG("SOLD")=SOLD
END ; 
 W "</div>",! 
 Q
 ;
 ;
COMP(POS) ;
 N DTC S DTC=$$^W4DZ
 N HZ,HZ1,HZ2 S HZ1=1
 N GL,TIME0
 S GL=$$^W4GL("W4CSHPOS")
 
 S TIME0=$O(@GL@(POS,""),-1)
 ;
 I TIME0="" D
 .S HZ1=$O(@$$^W4REF@(DTC,""))
 .S CASH0=0
 ;
 I TIME0'="" D
 .S CASH0=$P($G(@GL@(POS,TIME0)),"\",17)
 .S HZ1=$P($G(@GL@(POS,TIME0)),"\",16)
 .I HZ1 S HZ1=HZ1+1 Q
 .S HZ1=$O(@$$^W4REF@(DTC,.5))
 ;
 S HZ2=$O(@$$^W4REF@(DTC,""),-1)
 I HZ2<HZ1 S HZ2=HZ1
 ;
 N SMZ S SMZ=0
 F HZ=HZ1:1:HZ2 D
 .S CB=$G(@$$^W4ORD@(HZ,"CB")),MZ=$P(CB,"\",2)
 .S SMZ=SMZ+MZ
 .S CSR=$P(CB,"\",14)
 .S SMZ(+CSR)=$G(SMZ(+CSR))+MZ
 .S SMZ(+CSR,HZ)=MZ
 ;
 S SOLD=$G(SMZ(POS))
 D VW(DTC,SOLD,CASH0,HZ1,HZ2)
 S %ARG("CASH0")=CASH0
 S %ARG("SOLD")=SOLD
 Q
 ;
 ;
VW(DTC,SOLD,CASH0,HZ1,HZ2) ;
  W "<span style=""font-size:"_$$^W3FSZ(18)_""">"
  W $$^%W1DICT("CASHPOSREPORT",$ZD(DTC,"DD.MM.YY"))
 W "</span>",!
 W "<p style=""font-size:"_$$^W3FSZ(12)_""">"_$ZD($H,"DD.MM.YY 24:60")_"</p>"
 W "<br><br>"
 ;
 W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(14)_""" cellpadding=""10"">",!
  W "<tr>"
   W "<td>"_$$^%W1DICT("FROMORDER")_"</td>"
   W "<td id=""HZ1"" "_$$STYLE_" >"_HZ1_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"_$$^%W1DICT("UNTILORDER")_"</td>"
   W "<td id=""HZ2"" "_$$STYLE_">"_HZ2_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"_$$^%W1DICT("CASHBEFORE")_"</td>"
   W "<td id=""CASH0"" "_$$STYLE_">"_$J(CASH0,2,2)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"_$$^%W1DICT("CASHSOLD")_"</td>"
   W "<td id=""SOLD"" "_$$STYLE_">"_$J(SOLD,2,2)_"</td>"
  W "</tr>",!
  W "<tr>"
   W "<td>"_$$^%W1DICT("CASHTOTAL")_"</td>"
   W "<td id=""CSRTOTAL"" "_$$STYLE2^W4CASHC_" >"_$J(SOLD+CASH0,2,2)_"</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
IND(TM) ;
 Q +TM_$TR($J($P(TM,",",2),5)," ",0)
 ;
STYLE(STAM) ;
 Q " style=""color:green"" "
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
