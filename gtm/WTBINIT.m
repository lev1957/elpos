WTBINIT ; [ 16.04.14 18:57 ] [ 24.09.13 12:07 ] [ 27.11.11 17:55 ]
GET ;
 S RESTID=$G(@$$^W4PRM@("10BIS","RESTID"))
 S USER=$$FUNC^%UCASE($G(@$$^W4PRM@("10BIS","USER")))
 S PSW=$$FUNC^%UCASE($G(@$$^W4PRM@("10BIS","PSW")))
 S LKH=$G(@$$^W4PRM@("10BIS"))
 Q
 ;
PUT(PRM) ;
 D PUT^%W3DEB("WTBINIT","PRM=PRM")
 D ^%W1GETPR(PRM)
 ;
 S RES="OK"
 I LKH'="",RESTID="",PSW="",USER="" D  Q RES  ; -- 10BIS YADANI
 .K @$$^W4PRM@("10BIS")
 .S @$$^W4PRM@("10BIS")=LKH
 ;
 F I="RESTID","PSW","USER","LKH" D  Q:RES'="OK"
 .I I="RESTID"!(I="LKH"),$G(@I)'?1N.N S RES=I Q
 .I $G(@I)="" S RES=I
 ;
 I RES'="OK" Q "ER:"_RES
 ;
 S @$$^W4PRM@("10BIS","RESTID")=RESTID
 S USER=$$FUNC^%LCASE(USER)
 S @$$^W4PRM@("10BIS","USER")=USER
 S PSW=$$FUNC^%LCASE(PSW)
 S @$$^W4PRM@("10BIS","PSW")=PSW
 S @$$^W4PRM@("10BIS")=LKH
 ;
 D WFL(USER,PSW)
 ;
END Q RES
 ;
 ;
WFL(USER,PSW)
 N FL
 S USER=$$SPA^%L1FRM(USER)
 S PSW=$$SPA^%L1FRM(PSW)
 I '$L(USER)!'$L(PSW) Q
 S FL=$$AUTHFL^WTBPRM
 C FL:(DELETE) O FL:(REWIND:WRITE:NEWVERSION)
 U FL
 W "<?xml version=""1.0"" encoding=""UTF-8""?>",!
 W "<Authentication xmlns=""http://www.tenbis.co.il/REST"">",!
 W "       <Password>"_PSW_"</Password>",!
 W "       <UserName>"_USER_"</UserName>",!
 W "</Authentication>",!
 C FL
 Q
