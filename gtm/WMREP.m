WMREP ; [ 10.10.15 12:12 ] [ 21.09.15 08:28 ] [ 20.09.15 18:59 ]
 N (JB,%ARG,%REM)
 D ^WMIN
 ;
 S RES=$$^WMTRANS("GRE",$$GRE^WMPREPSN)
 ;
 I $P(RES,"\")'=M1C("OK") G END
 D ^WMRCV2V("GRE")
 I $G(RCD) S RES=RCD_"\"_$$^WMGM(RCD,$$^WMERNM("GRE")) G END
 S TMPREP=$$^WMTMP
 K @TMPREP
 ;
 S K=0
 S N="" F  S N=$O(@$$^W4GL("WMGT")@("RCV",JB,"GRE","GRE",N)) Q:N=""  D
 .S A=$G(^(N)) Q:A=""
 .S CDREP=$P(A,M1P("RZV"),1) Q:CDREP=""
 .S NMREP=$$INVH^%L1FRM($P(A,M1P("RZV"),2))
 .S PRM=$P(A,M1P("RZV"),3)
 .S ZAPR=$$INVH^%L1FRM($P(A,M1P("RZV"),4))
 .S K=K+1
 .S @TMPREP@(K)=CDREP_"\"_NMREP
 .S @TMPREP@(K,"PRM")=PRM
 .S @TMPREP@(K,"ZAPR")=ZAPR
 ;
 W "<div align=""center"">",!
 w "<BR><BR>",!
 W "<table dir="""_$$^%W1DIR_""">",!
 F K=1:1 Q:'$D(@TMPREP@(K))  D
 .S A=$G(^(K))
 .S CDREP=$P(A,"\")
 .S NMREP=$P(A,"\",2)
 .
 .W "<tr class=""wmrep""><td "_$$^W4TOUCH_"=""ClickRep('"_K_"')"">"
 . W $$H2U^%L1FRM(NMREP)_"</td></tr>",!
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr><td>"
  D ^W4BTN("BACK","Back()","red")
 W "</td></tr>",!
 ;
 W "</table>",!
 W "</div>",!
END ;
 Q  ;
 ;
