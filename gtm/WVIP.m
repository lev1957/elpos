WVIP(STAM) ; [ 19.08.11 10:45 ] [ 18.08.11 13:54 ] [ 14.08.11 09:45 ]
 N (JB,%ARG,%REM)
 S POSID=$G(@$$^WVG@("POSID")) I POSID?.P Q "NOK;NOPOSID"
 S POSPW=$G(@$$^WVG@("POSPW")) I POSPW?.P Q "NOK;NOPOSPW"
 S CPW=$G(@$$^WVG@("CPW")) I CPW?.P Q "NOK;NOCPW"
 ;
 N V1IP S V1IP="https://www.valuecard.co.il/App/Interface/Valuecard/rsd.aspx"
 S V1IP=V1IP_"?Ver=2&POSId="_POSID_"&POSPW="_POSPW
 S V1IP=V1IP_"&CashierPW="_CPW_"&SN=123456&SPId=19" ; 19 -  RSD
 Q V1IP
