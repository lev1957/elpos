W4PRMTV ; [ 14.01.25 13:27 ] [ 29.09.24 13:54 ] [ 20.10.23 12:18 ] 
GET ;
 N I,VL
 S TV=$G(@$$^W4PRM@("TEAV"))
 F I="TOKEN","CONNECT","URL","URLUPD","URLCOUR","URLCLK" D
 .S @I=$G(@$$^W4PRM@("TEAV",I))
 .S VL=@I
 .I $$PAPJ^W4PRM,VL="" D
 ..I I="TOKEN" S VL="684972C0-459F-E0FF-D482-065A50F52E66"
 ..I I="URL" S VL="https://damka.beteabon.co.il/api/v1/webhook.php"
 ..I I="URLUPD" S VL="https://damka.beteabon.co.il/api/v1/order.php"
 ..I I="URLCOUR" S VL="https://damka.beteabon.co.il/api/v1/couriers/create.php"
 ..I I="URLCLK" S VL="https://damka.beteabon.co.il/api/v1/couriers/clock.php"
 Q
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 S RES=1
 K @$$^W4PRM@("TEAV")
 S @$$^W4PRM@("TEAV")=TV
 F I="TOKEN","CONNECT","URL","URLUPD","URLCOUR","URLCLK" D
 .N VL S VL=$G(@I)
 .S @$$^W4PRM@("TEAV",I)=$G(@I)
 Q RES
 ;
 ;
 
 
 
 
 
 
 
 
 
 
 
 
