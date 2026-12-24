WMREPVW ; [ 21.09.15 11:50 ] [ 20.09.15 21:36 ] [ 19.09.15 10:37 ]
 N (JB,%ARG,%REM)
 D ^%W1ARG
 S INDEX=$G(%ARG("INDEX")) Q:INDEX=""
 S TMPREP=$$^WMTMP
 S P1DZ=$$^W4DZ
 D ^WMIN
 S A=$G(@TMPREP@(INDEX))
 D PUT^%W3DEB("WMREP-CLICK","INDEX=INDEX&A=A")
 ;
 S CDREP=$P(A,"\")
 S PRM=$G(@TMPREP@(INDEX,"PRM"))
 S ZAPR=$G(@TMPREP@(INDEX,"ZAPR"))
 ;
 I '$G(%ARG("SHOW")) D  Q
 .W "<table dir="""_$$^%W1DIR_""" width=""90%"">",!
 . W "<tr>"
 .D
 ..I $E(PRM,3) D ZAPR
 ..I $E(PRM,1),$E(PRM,2) D RNG Q
 ..I $E(PRM) D DAT1 Q
 ..I $E(PRM,2) D DAT2 Q
 .W "<td width=""10%"">&nbsp;</td>",!
 .D BTN
 .W "</tr>",!
 ;
 W "<div id=""divbtn"" >",!
 D BACK ;
 W $$NBSP^%L1FRM(5)
 D ^W4BTN("PRINT","Print()","blue")
 W "</div>",!
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 S:$G(DAT1)="" DAT1="000000"
 S:$G(DAT2)="" DAT2="000000"
 S ST=$G(DAT1)_M1P("RZV")_$G(DAT2)_M1P("RZV")_$G(STR)
 D PUT^%W3DEB("WMREPVW","ST=ST")
 ;
 S RES=$$^WMTRANS("REP",$$REP^WMPREPSN(CDREP,ST))
 ;
 D PUT^%W3DEB("WMREPVW","RES=RES&RCD=RCD&RPT=RPT")
 I $P(RES,"\")'=M1C("OK") G ENC
 I $G(RCD) S RES=RCD_"\"_$$^WMGM(RCD,$G(ERR)) G ENC
 ;
 I $G(RPT)="" S RES="ERRCD\NOTREPORT" G ENC ; -- RPT - data of report
ZP ;
 D SHOW(RPT)
 ;
 W "<br>",!
 W "<div id=""divbtncsr"" >",!
  D ^W4BTN("CSRPRINT","CSRPrint('"_CDREP_"','"_ST_"')","blue")
 W "</div>",!
 ;
ENC ;
 I $P($G(RES),"\")'=0 D
 .W "<script>",!
 . W "WmMsg('"_RES_"')",!
 .W "</script>",!
 Q
 ;
 ;
SHOW(RPT) ;
 N A,N,I,M1REP,TMPPC,ST D ^%L1TS
 S M1REP=""
 D ^WMPC(RPT,0,1)
 ;
 S TMPPC=$$^WMTMPPC
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
 S N="",I=0 F  S N=$O(@TMPPC@(N)) Q:N=""  D
 .S A=$TR($G(^(N)),TSS,TS0)
 .S ST=$$H2U^%L1FRM($$INVH^%L1FRM(A))
 .I A["RPT" D  Q
 ..W "<tr><td style=""font-size:"_$$^W3FSZ(14)_""" >"
 ..W $P(ST,"=",2,200)
 ..W "</td></tr>"
 ..W "<tr><td>&nbsp;</td></tr>",!
 .
 .W "<tr><td>"_ST_"</td></tr>",!
 W "</table>",!
 Q
 ;
 ;
PC(PRM) ;
 D PUT^%W3DEB("WMREPVW-PC","PRM=PRM")
 N CDREP,ST,RES,ERR D ^WMIN
 S CDREP=$P(PRM,";")
 S ST=$P(PRM,";",2,200)
 ;
 S RES=$$^WMTRANS("REP",$$REP^WMPREPSN(CDREP,ST))
 ;
 I $P(RES,"\")'=M1C("OK") G ERPC
 I $G(RPT)="" S RES="ERRCD\NOTREPORT" G ERPC
 D PUT^%W3DEB("WMREPVW-PC","RPT=RPT")
 S M1REP=""
 ;
 D ^WMPC(RPT,1,1)
 ;
 D ^%L1TS
 D ^W4MDPPC I $G(PRINT)="" S RES="ERRCD\PRINTERNOTDEFINED" G ERPC
 S TMPPC=$$^WMTMPPC
 ;
 N IND,ST,N,A
 S N="" F  S N=$O(@TMPPC@(N)) Q:N=""  D
 .S A=$TR($G(^(N)),TSS,TS0)
 .S ST=$$INVH^%L1FRM(A)
 .I A["RPT" D
 ..S ST=$G(%MDP("B"))_$P(ST,"=",2,200)_$G(%MDP("N"))_$C(10)
 .
 .S IND=$O(@$$^W4PC@(PRINT,9999999),-1)+1
 .S @$$^W4PC@(PRINT,IND)=$TR($J(ST,39),TS0,TSS)
 ;
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
ERPC ;
 W "<script>",!
  W "WmMsg('"_RES_"')",!
 W "</script>",!
 Q
 ;
RNG ;
 D DAT1,DAT2
 Q
 ;
DAT1 ;
 W "<td dir=""LTR"">"
  S %W1DAT("NODAY")=""
  D ^%W1DAT("DAT1",$G(P1DZ))
  W "&nbsp;"_$$^%W1DICT("MEDATE")
 W "</td>"
 Q
 ;
DAT2 ;
 W "<td dir=""LTR"">"
  S %W1DAT("NODAY")=""
  D ^%W1DAT("DAT2",$G(P1DZ))
  W "&nbsp;"_$$^%W1DICT("ADDATE")
 W "</td>"
 Q
 ;
ZAPR ;
 W "<td>"
  W $$H2U^%L1FRM(ZAPR),"&nbsp;"
  W "<input type=""text"" id=""zapr"">"
 W "</td>"
 Q
 ;
BTN ;
 W "<td>"
  D ^W4BTN("SUBMIT","Submit()","green")
 W "</td>"
 ;
 D BACK
 Q
 ;
 ;
BACK ;
 W "<td>"
 D ^W4BTN("BACK","Back()","red")
 W "</td>"
 Q
