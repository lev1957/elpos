W4MNSIS ; [ 14.11.24 19:53 ] [ 10.11.24 14:12 ] [ 18.07.15 07:00 ] 
 Q
 ;
GET ;
 N GLOB D GLOB^W4SPIDK K @GLOB
 N N,A,I S N="",I=0
 F  S N=$O(@$$GLOPT@("BO",N)) Q:N=""  D
 .S A=$G(^(N))
 .N NMIND S NMIND=$TR($P(A,";",2),"<>","")
 .X "I "_$P(A,";") Q:'$T
 .I N=0 S NMIND="BACKOFFICEPASSWORD"
 .N NAME S NAME=$$TV^%W1DICT($$^%W1LNG,NMIND)
 .S @GLOB@(N)=NAME
 .S $P(@GLOB@(N,1),"\",1)=$G(@$$^W4GL("W4OPT")@("BO",N,"PSWLVL"))
 ;
 I $$PAPJ^W4PRM D
 .S @GLOB@("LVLDEL")=$$TV^%W1DICT($$^%W1LNG,"DELETING")
 .S $P(@GLOB@("LVLDEL",1),"\")=$G(@$$^W4PRM@("BITLVL"),2)
 .S @GLOB@("LVLDPS")=$$TV^%W1DICT($$^%W1LNG,"DPSREPORT")
 .S $P(@GLOB@("LVLDPS",1),"\")=$G(@$$^W4PRM@("LVDMN"),3)
 Q
 ;
 ;
PUT ;
 N GLOB D GLOB^W4SPIDK
 N N,A
 N PSW0 S PSW0=$G(@GLOB@(0,1)) I 'PSW0 S PSW0=2
 ;
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S A=$G(^(N,1))
 .I N="LVLDEL" D  Q
 ..S @$$^W4PRM@("BITLVL")=$P(A,"\")
 .I N="LVLDPS" D  Q
 ..S @$$^W4PRM@("LVDMN")=$P(A,"\")
 .
 .I N K @$$GLOPT@("BO",N,"PSWLVL")
 .I A!'N S @$$GLOPT@("BO",N,"PSWLVL")=A
 ;
 K @$$^W4PRM@("BOPSW3")
 I $G(@$$GLOPT@("BO",0,"PSWLVL"))=3 S @$$^W4PRM@("BOPSW3")=1
 Q
 ;
 ;
GLOPT(STAM) ;
 Q $$^W4GL("W4OPT")
 
 
 
 
 
 
 
 
