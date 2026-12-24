WVCYCN(STAM) ; [ 14.08.11 08:05 ] [ 25.05.09 13:57 ] [
 I '$D(@$$^W4GL("WVCYCN")) S @$$^W4GL("^WVCYCN")=4
 S @$$^W4GL("WVCYCN")=$G(@$$^W4GL("WVCYCN"))+1
 I @$$^W4GL("WVCYCN")>250 S @$$^W4GL("WVCYCN")=5
 Q "&CyclicNum="_@$$^W4GL("WVCYCN")
