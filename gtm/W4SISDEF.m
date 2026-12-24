W4SISDEF ; [ 22.01.23 17:45 ] [ 23.11.22 14:59 ] [ 27.10.15 12:32 ] 
SAVE(PRM) ;
 D PUT^%W3DEB("W4SISDEF","PRM=PRM")
 D ^%W1GETPR(PRM)
 ;
 I '$$PSWDRG^W4PRM D
 .S @$$^W4PRM@("PSW")=$G(PSW)
 .S @$$^W4PRM@("PSW2")=$G(PSW2)
 .S @$$^W4PRM@("PSW3")=$G(PSW3)
 .S @$$^W4PRM@("PSW4")=$G(PSW4)
 .S @$$^W4PRM@("PSWCA")=$G(PSWCA)
 .S @$$^W4PRM@("TIKYAD")=$G(TIKYAD)
 ;
 I $G(@$$^W4PRM@("PSW"))="" S @$$^W4PRM@("PSW")=99999
 I $$PSWDRG^W4PRM D
 .I $G(@$$^W4PRM@("PSW2"))="" S @$$^W4PRM@("PSW2")=1009
 .I $G(@$$^W4PRM@("PSW3"))="" S @$$^W4PRM@("PSW3")=1099
 .I $G(@$$^W4PRM@("PSW4"))="" S @$$^W4PRM@("PSW4")=1999
 ;
 S @$$^W4PRM@("PSWBIT")=$G(PSWBIT)
 ;;S @$$^W4PRM@("PSWDELPY")=$G(PSWDELPY)
 S @$$^W4PRM@("PSWHNH")=$S($G(PSWHNH):PSWHNH,1:"-")
 S @$$^W4PRM@("PSWHV")=$G(PSWHV)
 S @$$^W4PRM@("SISPTM")=$G(SISPTM)
 Q
 
 
 
 
 
