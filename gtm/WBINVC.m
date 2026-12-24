WBINVC(HZM) ; [ 29.04.16 13:02 ] [ 13.08.15 17:22 ] [ 05.08.15 14:41 ] 
 N (JB,%ARG,%REM,HZM)
 I '$G(HZM) Q "NOORD"
 I $$^W4ISORD(HZM),$$CLOSE^W4HZMST(HZM) Q ""
 S GLT=$$^W4TMPORD
 S GLORD=$$^W4ORD_"(HZM)"
 ;
 D CLR(GLT)
 D CLR(GLORD)
 ;
 D GETBNF^WBFUNC(HZM)
 ;
 I $G(BZLER) Q "ERR\"_BZLER_"\"_$G(BZLER1)
 S ERR=$$^WBERR I ERR Q $$VWERR^WBERR(ERR)
 ;
 S TMP=$$TMP^WBSTAT
 ;
 D ^WBCDATA(TMP)
 ;
 S RES=$$WR(GLT) I RES<1 Q RES
 S RES=$$WR(GLORD) I RES<1 Q RES
 Q 1
 ;
 ;
CLR(GL) ;
 I $$^WBISBON(HZM,GL) D ^WBCLRINV(HZM,GL,1)
 Q
 ;
 ;
WR(GL) ;
 N PRTMP S PRTMP=0 I GL=GLT S PRTMP=1
 M @GL@("BSL","INVPC")=@TMP
 ;
 S @GL@("BSL","ASM")=$$GETVL("ShellyInvoiceId")
 S @GL@("BSL","HNH")=$$GETVL("TotalRefund")
 S @GL@("BSL","NKD")=$$GETVL("CurrentCredits")
 ;
 S LAST=$O(@GL@(99999),-1)+1
 S PARBON=$$PARBON^WBPRM
 S PARNKD=$$PARNKD^WBPRM
 ;
 S HN=-$G(@GL@("BSL","HNH"))
 S RES=1
 ;
 I HN D
 .N STR,TSHL,RES,HR
 .S HR="""wi'bel"" qpfia ly zeahd"
 .
 .I PRTMP D  Q
 ..S STR="0~"_PARBON_"~"_$$SHEM^W4P(PARBON)_"~"_HN_"~1"
 ..S $P(STR,"~",12)="@@@+"
 ..S @GL@(LAST)=STR
 ..;D
 ...S LAST=LAST+1
 ...S STR="1~"_PARBON_"-C0~"_HR
 ...S $P(STR,"~",12)="@@@+"
 ...S @GL@(LAST)=STR
 ..S TSHL=+$$GETSUM^W3HZMST(JB)
 ..D PUT^W3HZMST(JB,"TSHL",TSHL)
 ..;
 ..;;S RES=$$^W4NEWHZ(JB,HZM,0)
 .
 .S STR=PARBON_"\\"_$$SHEM^W4P(PARBON)_"\"_$J(HN,2,2)_"\1\\"_$J(HN,2,2)
 .S $P(STR,"\",8)=HR
 .S $P(STR,"\",10)="@@@+"
 .S LAST=$O(@$$^W4ORD@(HZM,99999),-1)
 .S @$$^W4ORD@(HZM,LAST+1)=STR
 .S TSHL=$$TOTORD^W4HZMST(HZM)
 .D PUT^W4HZMST(HZM,"TSHL",TSHL)
 ;
 I RES<1 Q "ERRCD\ORDERSAVEERROR"
 ;
 Q 1
 ;
 ;
GETVL(EL) ;
 Q $$^WBGETVL(EL)
 
