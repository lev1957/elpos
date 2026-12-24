WQLOOP(JB) ; [ 06.11.23 20:16 ] [ 05.11.23 06:22 ] [ 23.03.21 13:50 ] 
 N $ZT S $ZT="k @$$^W4flag@(""WQ"") S $ZT="""",zr=$R ZG "_$ZL_":SVER^%L1X"
 S MYDVN=$$^W4MYDVN
 ;
CYC
 I $D(@$$^W4STLOOP@("PC")) K @$$^W4flag@("WQ") Q  ; -- LEHAFSIK
 ;
 I $G(@$$^W4flag@("WQ")),$G(@$$^W4flag@("WQ"))'=MYDVN Q
 S @$$^W4flag@("WQ")=MYDVN
 ; 
 S @$$^W4GL("WQLOOP")=$H
 D DET^WQDLV H 10
 G CYC
 
 
 
 
 
 
 
 
 
 
