W3LKHSRV ; [ 25.02.20 05:05 ] [ 05.09.19 15:50 ] [ 24.03.19 18:46 ] 
 N (JB,%ARG)
 D KILL^%W3DEB("W3LKHSRV")
 D PUT^%W3DEB("W3LKHSRV","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 S SRCH=$$CNWEB^%L1FRM($G(%ARG("SRCH")))
 S SRCH=$$SPA^%L1FRM(SRCH)
 S SRCH=$$INVH^%L1FRM(SRCH)
 D PUT^%W3DEB("W3LKHSRV","SRCH=SRCH")
 ;
 W "<div align=""center"" >",!
 W "<table id=""TblLkh"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""90%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""6%"">"_$$^%W1DICT("ORDINALNUMBER")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("CREDITPERMISSION")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("DELIVERYFREE")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("HBMAIL")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 N N,NN,I
 D GL,GLL,LKH
 ;
 N I S I=0
 K @GLL
 ;
 ;;I $$NOSRCH,'$$CHKDLVFR,'$$CHKCREDIT G ET
 ;
 I $TR(SRCH,"-","")?1N.N D STR($TR(SRCH,"-","")) G ET
 ;
 S NN="999",I=0 F  S NN=$O(@LKH@(NN)) Q:NN=""  D STR(NN)
 ;
ET W "</table>",!
 I 'I,$$CHKDLVFR!$$CHKCREDIT D
 .W "<script>"
 .W " MsgA('NODATA!')"
 .W "</script>",!
 W "</div>",!
 Q
 ;
STR(NLK) ;
 I $$CHKDLVFR,'$$DLVFREE(NLK) Q
 I $$CHKCREDIT,'$$ISCR^W3L(NLK) Q
 I $$HBMAIL,'$$IFHBMAIL^W4L(NLK) Q
 ;
 I $$NOSRCH,'$$DLVFREE(NLK),'$$ISCR^W3L(NLK),'$$IFHBMAIL^W4L(NLK) Q
 I $TR(SRCH,"-","")'?1N.N,'$$SRCH^W3HZPRTN($$INV^%L1FRM(SRCH),$$LKH^W3L(NLK)) Q
 I $TR(SRCH,"-","")?1N.N,'$$D^W3L(NLK) Q
STR1 W "<tr id=""tr"_NLK_""""
 W " >" S I=I+1
 ;
 I $$ISCR^W4L(NLK) S $P(@GL@(NLK),";")=1
 I $$DLVFREE(NLK) S $P(@GL@(NLK),";",2)=1
 I $$IFHBMAIL(NLK) S $P(@GL@(NLK),";",3)=1
 ;
 W "<td align=""center"" style=""font-size:"_$$^W3FSZ(12)_";color:white;background-color:gray"" >&nbsp;"_I_"&nbsp;</td>"
 ;
 W "<td id=""cd"_NLK_""">&nbsp;"_NLK_"&nbsp;</td>"
 ;
 W "<td align="""_$S($$^%W1DIR="LTR":"left",1:"right")_""">&nbsp;"_$$H2U^%L1FRM($$LKH^W3L(NLK))_"&nbsp;</td>"
 ;
 W "<td align=""center"">"
  W "<input id=""cred"_NLK_""" type=""checkbox"" "_$S($$ISCR^W3L(NLK):"checked=""checked""",1:"")_" onClick=""ClickCredPerm('"_NLK_"')""/></td>",!
 W "<td align=""center""><input id=""dlv"_NLK_""" type=""checkbox"" "_$S($$DLVFREE(NLK):" checked=""checked""",1:"")_" onClick=""ClickDlvFree('"_NLK_"')""/></td>",!
 W "<td align=""center""><input id=""hbmail"_NLK_""" type=""checkbox"" "_$S($$IFHBMAIL(NLK):" checked=""checked""",1:"")_" onClick=""ClickHbMail('"_NLK_"')""/></td>",!
 W "<td align=""center""><input id=""cng"_NLK_""" type=""checkbox"" disabled=""disabled"" ></td>",!
 W "</tr>",!
 Q
 ;
SAVEND ;
 N N,A,GL S N="" D GL
 F  S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(^(N)) Q:A=""
 .I '$G(@GL@(N,"CHN")) Q
 .D PUT^W4L(N,$P(A,";"),"ISCR")
 .D PUT^W4L(N,$P(A,";",3),"IFHBMAIL")
 .I $P(A,";",2) S @$$^W4GL("P1LKDM")@(N)=$P(A,";",2) Q
 .I '$P(A,";",2) K @$$^W4GL("P1LKDM")@(N)
 K @GL
 Q
 ;
GL S GL="^[$$^W3MAIN]TMP(JB)"
 Q
GLL S GLL="^[$$^W3MAIN]TMPLKH(JB)"
 Q
LKH N GL D GL^W3L S LKH=GL
 Q
 ;
SETDLVFREE(PRM) ;
 N LKH,VL,GL D GL
 S LKH=$P(PRM,";"),VL=$P(PRM,";",2)
 ;;N ISCR S ISCR=$P($G(@GL@(LKH)),";")
 ;;I ISCR="" S ISCR=$$ISCR^W3L(LKH)
 S $P(@GL@(LKH),";",2)=VL
 S @GL@(LKH,"CHN")=1
 Q
 ;
SETCREDIT(PRM) ;
 N LKH,VL,GL D GL
 S LKH=$P(PRM,";"),VL=$P(PRM,";",2)
 ;;N NODLV S NODLV=$P($G(@GL@(LKH)),";",2)
 ;;I NODLV="" S NODLV='$$DLVFREE(LKH)
 S $P(@GL@(LKH),";",1)=VL
 S @GL@(LKH,"CHN")=1
 Q
 ;
SETHBMAIL(PRM) ;
 N LKH,VL,GL D GL
 S LKH=$P(PRM,";"),VL=$P(PRM,";",2)
 ;;N ISCR S ISCR=$P($G(@GL@(LKH)),";")
 ;;I ISCR="" S ISCR=$$ISCR^W3L(LKH)
 S $P(@GL@(LKH),";",3)=VL
 S @GL@(LKH,"CHN")=1
 Q
 ;
DLVFREE(NLK) ;
 I $D(@$$^W4GL("P1LKDM")@(NLK)) Q 1
 Q 0
IFHBMAIL(NLK) ;
 I $$IFHBMAIL^W4L(NLK) Q 1
 Q 0
CHKDLVFR(STAM) ;
 I $G(%ARG("DLVFREE")) Q 1
 Q 0
CHKCREDIT(STAM) ;
 I $G(%ARG("CREDIT")) Q 1
 Q 0
HBMAIL(STAM) ;
 I $G(%ARG("HBMAIL")) Q 1
 Q 0
NOSRCH(STAM) ;
 I $G(SRCH)?.P,$G(SRCH)'?1"`" Q 1
 Q 0
 ;
TOPHD(STAM) ; 
 I $$1024^W4WDSCR Q 40
 Q 28 
 
 
 
 
 
 
 
