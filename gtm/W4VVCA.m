W4VVCA(JB,SUM) ; [ 11.08.26 13:44 ] [ 10.08.26 17:07 ] [ 09.08.26 19:47 ] 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D ^%W1HD("INPUTCRCARDREMOTE")
 ;
 N H2 S H2=+$G(%ARG("H2"))
 I H2,$D(@$$^W4GL("W4VVCA")@(JB,+SUM,H2)) D WASINUSE W "</div>" Q
 I $P($H,",",2)-H2>300 D WASINUSE Q
 ;
 W "<p style=""font-size:"_$$^W3FSZ(14)_";color:red"">",! 
  W $$^%W1DICT("ASTERISKFIELDSMUST")
 W "</p>",!
 ;
 W "<p style=""font-size:"_$$^W3FSZ(18)_""">",! 
  W $$^%W1DICT("TOPAY")_" : "_$J(SUM,2,2)
 W "</p>",!
 ;
 W "<table>",!
  W "<tr>"
   W "<td>"_$$ZW_$$^%W1DICT("CREDITCARDNUMBER")_"</td>"
   W "<td><input type=""text"" size=""20"" id=""crcard"" /></td>"
  W "</tr>",! 
  ;
  ;;W "<tr>"
  ;; W "<td>"_$$ZW_$$^%W1DICT("FIRSTPAYMENT")_"</td>"
  ;; W "<td><input type=""text"" size=""7"" id=""p1"" value="""_$J(SUM,2,2)_""" /></td>"
  ;;W "</tr>",!
  ;
  ;;W "<tr>"
  ;; W "<td>"_$$^%W1DICT("PAYMENTSNUMBERWITHOUTFIRST")_"</td>"
  ;; W "<td><input type=""text"" size=""7"" id=""pn"" /></td>"
  ;;W "</tr>",!
  ;
  ;;W "<tr>"
  ;; W "<td>"_$$^%W1DICT("NEXTPAYMENTS")_"</td>"
  ;; W "<td><input type=""text"" size=""7"" id=""pc"" /></td>"
  ;;W "</tr>",!
  ;
  W "<tr>"
   W "<td>"_$$ZW_$$^%W1DICT("MMYY")_"</td>"
   W "<td><input type=""text"" size=""4"" id=""mmyy"" /></td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"_$$ZW_$$^%W1DICT("BACKDIGITS")_"</td>"
   W "<td><input type=""text"" size=""3"" id=""cvv"" /></td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"_$$ZW_$$^%W1DICT("IDNUMBER")_"</td>"
   W "<td><input type=""text"" size=""9"" id=""tz"" /></td>"
  W "</tr>",!
  ;
 W "</table>",!
 ; 
 W "<p>&nbsp;</p>",!
 ;
 D ^W4SBM
 ;
 W "</div>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 I $$GETP^%W1PRM("CAREMOTE")=-1 Q "TOOLATE"
 ;
 D PRS^%L1FRM(PRM,"CRCARD;P1;PC;PN;MMYY;CVV;TZ;SUM;H2",";")
 I MMYY'?4N Q "EXPDATEWRONG~mmyy"
 N MM,YY
 S MM=$E(MMYY,1,2)
 S YY=$E(MMYY,3,4)
 I MM>12 Q "EXPDATEWRONG~mmyy"
 I (YY_MM)<$ZD($H,"YYMM") Q "EXPDATEWRONG~mmyy"
 ;
 I CVV'?3N Q "CVVWRONG~cvv"
 I '$$^W4TZ(TZ) Q "IDWRONG~tz"
 ;
 ;;I PN=1,'PC S PN=0
 ;;I PC!PN,$J(P1+(PC*PN),2,2)'=$J(SUM,2,2) Q "PAYMENTSTOTALISWRONG~p1"
 ;;;
 ;;I 'PC,'PN S P1=""
 S SUM=$J(SUM,2,2)
 D PUT^W4TMPPAY(3,"SUM",SUM)
 D PUT^W4TMPPAY(3,"TOPAY",SUM)
 ;
 D PUT^W4TMPPAY(3,"SI",1)
 D PUT^W4TMPPAY(3,"SA",1)
 I PN,PC D PUT^W4TMPPAY(3,"SA",8)
 ;
 N I F I="CRCARD","P1","PC","PN","MM","YY","CVV","IDNUMBER" D
 .N I1 S I1=I
 .I I="CRCARD" S I1="CREDITCARDNUMBER"
 .D PUT^W4TMPPAY(3,I1,$G(@I))
 ;
 D PUT^%W1PRM("CAREMOTE",1)
 S @$$^W4GL("W4VVCA")@(JB,+SUM,+H2)=$H
 Q 1
 ;
 ;
WASINUSE ;
 W "<br><br><br><span style=""font-size:"_$$^W3FSZ(18)_""">"_$$^%W1DICT("THISLINKWASINUSE")_"<span>",!
 Q
 ;
ZW() ;
 Q "<span style=""font-size:"_$$^W3FSZ(16)_";color:red"">*</span>"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
