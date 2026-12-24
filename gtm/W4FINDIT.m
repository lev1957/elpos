W4FINDIT(FIND) ; [ 12.11.24 18:42 ] [ 04.09.14 12:18 ] [ 27.10.09 18:18 ] 
 N (JB,FIND,%ARG,%REM)
 S FIND=$G(FIND)
 D PUT^%W3DEB("W4FINDIT","FIND=FIND")
 ;;I FIND="" Q
 S GL=$$^W4GL("PAR")
 ;
 K ^[$$^W3MAIN]TMPST(JB)
 I FIND'="" D
 .S FIND=$$SPA^%L1FRM($$CLEAR^%L1FRM(FIND))
 .S FIND=$$INVH^%L1FRM(FIND)
 ;
 S PAR=""
 I FIND="" D  G VIEW
 .F  S PAR=$O(@GL@(PAR)) Q:PAR=""  D ADDTBL(PAR)
 ;
 I $$ISNUM^%L1FRM(FIND) D ADDTBL(FIND) ;; G VIEW
 ;
 F  S PAR=$O(@GL@(PAR)) Q:PAR=""  I (" "_$$SHEM^W4P(PAR)_" ")[(FIND_" ")  D ADDTBL(PAR)
 ;
VIEW ;
 D CLOSE^W4FIND
 W "<table dir="""_$$^%W1DIR_""" id=""TblStr"" width=""100%"" >",!
 S PAR="" F  S PAR=$O(^[$$^W3MAIN]TMPST(JB,PAR))  Q:PAR=""  D
 .W "  <tr><td id=""tdid"_PAR_""" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" ><a href=""#"" onClick=""ClickItem("_PAR_")"" >"_PAR_" &nbsp; "_$$H2U^%L1FRM($$SHEM^W4P(PAR))_"</a></td></tr>",!
 W "</table>",!
 ;
 ;;D CLOSE^W4FIND
 Q
ADDTBL(PAR) ;
 S ^[$$^W3MAIN]TMPST(JB,PAR)=""
 Q
 
