W4PAYBT ; [ 06.11.26 14:45 ] [ 24.06.25 13:31 ] [ 25.01.24 09:38 ] 
 N (JB,%REM,%ARG)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N HZM,ITRA
 I $G(%ARG("SHOW"))=0 Q
 S HZM=$$GETP^%W1PRM("HZM")
 N FSZ S FSZ=22
 W "<div align=""center"">",!
 W "<table border=""0"" dir="""_$$^%W1DIR_""" class=""hdord"" "
   W "style=""font-size:"_$$^W3FSZ(FSZ)
   W """"
 W ">",!
  W "<tr>"
    I '$$^W4ASHRAM D
    .W "<td>"_$$^%W1DICT("TOPAYMENT")_" : </td>" D TDRKV W $J($$TSHL^W4HZMST(HZM),2,2)_"</td>"
    ;
    D SPACE
    ;
    S SHULHZ=$$SSHUL^W4HZMST(HZM)+$$SHULA^W4HZMST(HZM)+$$ODEF^W4HZMST(HZM)
    D TSHL(HZM)
    S TSHL=$$TSHL^W4HZMST(HZM)
    S ITRA=$$ITRA^W4HZMST(HZM)
    ;
    W "<td>"_$$^%W1DICT("PAID")_" : "
     S CODTS=$$CODTS^W4HZMST(HZM)
     I 'SHULHZ,ITRA,CODTS D
     .W "<span style=""font-size:"_$$^W3FSZ(10)_""" >"
     .W " [ "_$$^%W1DICT($$PAYMKIND(CODTS))_" ] </span>"
    W "</td>"
    ;
    D TDRKV
     W $J(SHULHZ,2,2)
    W "</td>"
    ;
    D SPACE
    ;
    I ITRA,'$$^W4ASHRAM D
    .W "<td>"_$$^%W1DICT("REMAIND")_" : </td>"
    .D TDRKV D
    ..W $J(ITRA,2,2)
    .W "</td>"
    .D SPACE
    ;
    S ODEF=$$SODEF^W4HZMST(HZM)
    I ODEF,'$$^W4ASHRAM D
    .W "<td>"_$$^%W1DICT("ODEF")_" : </td>" D TDRKV W $J(ODEF,2,2)_"</td>"
    .I '$$^W4CLOSE(HZM) D PUT^W4HZMST(HZM,"ODEF",ODEF)
    .D SPACE
    ;
    S TIP=$$STIP^W4HZMST(HZM)
    I TIP,'$$^W4ASHRAM D
    .W "<td>"_$$^%W1DICT("TIP")_" : </td>" D TDRKV W $J(TIP,2,2)_"</td>"
    .D SPACE
    ;
    I $$FAST^W4MTAW($$NMB^W4HZMST(HZM)),'$$^W4ASHRAM D
    .W "<td>"
    . W $$^%W1DICT("ITEMS")_" : "
    .W "</td>"
    .D TDRKV
    .  W $$TOTQN^W4HZMST(HZM)
    .W "</td>",!
    ; 
    I $$HSBNPAY^W4PRM&'($$SSHUL^W4HZMST(HZM)+$$SHULA^W4HZMST(HZM)) D
    .W "<td>"
    . W "<button style=""font-size:"_$$^W3FSZ(14)_""" onClick=""PrintBill('"_HZM_"','0')"">"
    .  W $$^%W1DICT("PRINTBILL")
    . W "</button>" 
    .W "</td>"
    W "</tr>",!
    ;
    I $G(HZM),'$$SUPER^W3PRM D
    .S LASTPAY=$P($G(@$$^W4ORD@(HZM,"CB")),"\",7)
    .I LASTPAY D
    ..W "<tr>" 
    .. W "<td colspan=""9"" style=""font-size:"_$$^W3FSZ(11)_";text-align:center"" >"
    ..  W " "_$$^%W1DICT("LASTPAY",$ZD(LASTPAY,"DD.MM.YY  24:60"))_" "
    .. W "</td>"
    ..W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
TDRKV W "<td class=""hdordrkv"" dir=""LTR"" style=""font-size:"_$$^W3FSZ(FSZ)_""">"
 Q
 ;
SPACE W "<td>&nbsp;&nbsp;&nbsp;</td>"
 Q
 ;
TSHL(ORD) ;
 N TSHL,TSHL1 S TSHL=$$TSHL^W4HZMST(ORD)
 D ^W4OPNORD(ORD)
 I '$$^W4CLOSE(ORD) D
 .S TSHL1=$$TOTORD^W4HZMST(ORD)
 .N TSHLO S TSHLO=TSHL1
 .S TSHL1=$$IGUL^W4IGUL(TSHL1)
 .N HNH2 S HNH2=TSHLO-TSHL1
 .I +TSHL'=+TSHL1,HNH2<1,HNH2>-1 D
 ..S TSHL=TSHL1 D PUT^W4HZMST(ORD,"TSHL",$J(TSHL1,2,2))
 ..D PUT^W4HZMST(ORD,"HNH2",$J(HNH2,2,2))
 Q
 ;
PAYMKIND(VT) ;
 I VT="1" Q "WILLPAYCASH"
 I VT="2" Q "WILLPAYCHECK"
 I VT="3" Q "WILLPAYCA"
 I VT="4" Q "WILLPAYASR"
 Q ""
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

