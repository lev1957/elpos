W4LEVSUG ; [ 11.10.26 16:27 ] [ 17.11.11 13:23 ] [ 06.11.09 12:05 ] 
SUG(STRING) I $G(STRING)="" Q ""
 Q $P($G(@$$^W4GNAME@(STRING)),"\")
 ;
SUG1(STRING) I $G(STRING)="" Q ""
 N SUG S SUG=$$SUG(STRING) I SUG="" Q ""
 Q $G(@$$^W4GL("LEVKVZ")@(SUG))
 ;
SUGMS(STRING) ;
 I $D(@$$^W4GNAME@(STRING))'=11 Q ""
 N MS S MS=$P($G(@$$^W4GNAME@(STRING)),"\",2)
 I MS=1 S MS=2
 I MS Q MS
 I $G(@$$^W4GNAME@(STRING,10)),'$G(@$$^W4GNAME@(STRING,11)) D  Q MS  ;-- OKLAD
 .S MS=5 S $P(@$$^W4GNAME@(STRING),"\",2)=MS
 ;
 I $G(@$$^W4GNAME@(STRING,10)),$G(@$$^W4GNAME@(STRING,11)) D  Q MS  ;-- HODSHI - JAMIM
 .S MS=4 S $P(@$$^W4GNAME@(STRING),"\",2)=MS
 ;
 I $G(@$$^W4GL("LEV")@("SLRY"))=2,$G(@$$^W4GNAME@(STRING,7)) D  Q MS ;-- BASIS+SHAOT
 .S MS=2 S $P(@$$^W4GNAME@(STRING),"\",2)=MS
 ;
 I $G(@$$^W4GNAME@(STRING,7)) D  Q MS  ;-- MISHMEROT
 .S MS=3 S $P(@$$^W4GNAME@(STRING),"\",2)=MS
 ;
 S MS=1 S $P(@$$^W4GNAME@(STRING),"\",2)=MS Q MS  ;-- SHAOT
 Q
 ;
SUGMS1(STRING) ;
 N SUGMS S SUGMS=$$SUGMS(STRING) Q:'SUGMS ""
 I SUGMS=1 Q "dcear zery itl"
 I SUGMS=2 Q "zetqep + qiqa zery itl"
 I SUGMS=3 Q "zexnyn itl"
 I SUGMS=4 Q "mini itl"
 I SUGMS=5 Q "iyceg dxyn"
 
