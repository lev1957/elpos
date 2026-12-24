W4SNIFIM ; [ 30.06.25 12:19 ] [ 31.10.17 08:11 ] [ 29.10.17 07:58 ] 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<br>",!
 W "<span style=""color:red;font-size:"_$$^W3FSZ(16)_""" >",!
  W $$^%W1DICT("CHOICEBRANCH")
 W "</span><br><br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"" width=""90%"" "
 W "align=""center"" style=""font-size:"_$$^W3FSZ(16)_""">",!
 ;
 N A,N S N="" F  S N=$O(@$$^W4GL("W4DLVWEB")@(N)) Q:N=""  D
 .W "<tr style=""height:40px"" onClick=""Send('"_N_"')"">"
 . S A=$G(^(N))
 . W "<td align=""center"" style=""background-color:white;border:ridge 3px white;cursor:pointer"">"
 .  W $$H2U^%L1FRM(A)
 . W "</td>"
 .W "</tr>",!
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr><td align=""center"">" D ^W4BCK W "</td></tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SEND(SNIF) ;
 N (JB,%ARG,SNIF)
 S HZM=$$GETP^%W1PRM("HZM") I 'HZM Q "ER:-1:ORDERNUMBERISWRONG"
 S MSDTO=SNIF
 K ^[$$^W3MAIN]HZ2WEB(MSDTO,HZM)
 M ^[$$^W3MAIN]HZ2WEB(MSDTO,HZM)=@$$^W4ORD@(HZM)
 K ^[$$^W3MAIN]HZ2WEB(MSDTO,HZM,"ST")
 S ASM=$$HZMLAK^W4HZMST(HZM)
 S:$E(ASM)="W" ASM=+$E(ASM,2,20)
 S ^[$$^W3MAIN]HZ2WEB(MSDTO,HZM,"WEB")=ASM_";;;"_HZM
 S ^[$$^W3MAIN]HZ2WEB(MSDTO,HZM,"MSDTO")=SNIF
 ;;S ^[$$^W3MAIN]P1WEB(MSDTO,"HZ2WEB","GLOB")="^HZ2WEB"
 ;;S ^[$$^W3MAIN]P1WEB(MSDTO,"HZ2WEB","FL")="HZ2WEB_"_MSDTO_"-"_HZM
 ;
 D PUT^W4TMPANS("DEL","EXIT2KITCHEN?",0)
 D PUT^W4TMPANS("DEL","CAUSEDEL","0::"_SNIF_" sipql dxard")
 D PUT^W4TMPANS("DEL","WHOSUBMIT",$$DOP^W4NAME($G(@$$^W4PRM@("PSW1"))))
 ;
 S CLOSED=$$CLOSE^W4HZMST(HZM)
 I CLOSED S RES=$$TV^W4HZBIT(0)
 I 'CLOSED S RES=$$TV^W4HZDEL
 Q RES
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
