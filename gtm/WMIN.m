WMIN ; [ 23.08.15 08:48 ] [ 17.04.08 14:39 ] [ 10.04.08 10:50 ]
 N CD,I,T
 K M1C
 F I=1:1 S T=$T(LIST+I) Q:T=""  Q:T["Q  ;"  S CD=$P(T,";",2) I CD'="" S M1C(CD)=$P(T,";",3)
 K M1P
 S M1P("RZ")=$C(28)
 S M1P("RZV")="|"
 S M1P("RZR")=";"
 S M1P("SOH")=$C(1)
 S M1P("ENC")=0
 S M1P("STX")=$C(2)
 S M1P("ETX")=$C(3)
 S M1P("EOT")=$C(4)
 Q
LIST ;
 ;OK;0;
 ;NOCON;4;
 Q  ;
