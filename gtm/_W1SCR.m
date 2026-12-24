%W1SCR ; [ 12.02.26 11:09 ] [ 08.02.26 09:54 ] [ 02.02.26 12:27 ] 
 N (JB,%ARG,%REM)
 K @$$^W4MAIN("W1SCR")
 D ^%W1ARG
 ;
 W "<style>",!
 W "#TblBut tr button { font-size:inherit;}",!
 W "</style>",! 
 ;
 W "<div dir=""LTR"" align=""center"">",!
 W "<table id=""TblBut"">",!
  W "<tr style=""font-size:"_$$^W3FSZ(12)_""">",!
   W "<td><button onClick=""CreateScr()"">Create Screen</button></td>"
   W "<td><button onClick=""EditPPrm()"">Edit P-Parameters</button></td>"
   W "<td><button onClick=""EditGPrm()"">Edit G-Parameters</button></td>"
   W "<td><button onClick=""CreatePrintForm()"">Create Print Form</button></td>"
  W "</tr>",!
 W "</table>",! 
 ;
 I $L($G(%ARG("SCR"))) D
 .S SCR=$$SCR(%ARG("SCR"))
 .D PUT^%W1PRM("SCR",SCR)
 .
 .I $G(%ARG("OPT"))=1 D ED(SCR) Q
 ;
 W "</div>",!
 Q
 ;
 ;
ED(SCR) ;
 D PREP(SCR)
 D VRM
 S A=""
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  I N D
 .S X=$G(^(N))
 .S A=A_X_$C(10)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 N GLED S GLED=""
 D CHN^%W1EDIT
 ;
 W "<textarea cols=""80"" rows=""24"" style=""line-height:18px"" id=""scr"" name=""TXTSCR"" >",!
  W A,!
 W "</textarea>",!
 W "<p></p>",!
 W "</div>",!
 ;
DIVBTN ;
 D DIVBTN^%W1EDIT
 Q
 ;
 ;
PREP(SCR) ;
 N %PR,%MAC1,%MAC2,%ORD,FLAG,%PR,VRM
 N MAC S MAC=$$^W4GL("SCR")_"("""_SCR_""")"
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 N I F I=1:1 Q:'$D(@MAC@(I))  D
 .S @VRM@(I)=$$H2U^%L1FRM($G(@MAC@(I)))
 Q
 ;
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
 ;
SCR(SCR)
 S SCR=$$RPL^%L1FRM(SCR,"$28","(")
 S SCR=$$RPL^%L1FRM(SCR,"$29",")")
 S SCR=$$RPL^%L1FRM(SCR,"$22","""")
 S SCR=$$RPL^%L1FRM(SCR,"$2B","+")
 S SCR=$$RPL^%L1FRM(SCR,"0g","")
 Q SCR
 ;
 ;
GETSCR(STAM)
 N A
 S A=$$GETP^%W1PRM("SCR")
 Q A
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
