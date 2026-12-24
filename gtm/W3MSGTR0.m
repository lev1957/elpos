W3MSGTRM ; [ 27.05.11 17:52 ] [ 03.07.10 04:48 ] [ 01.07.10 16:08 ]
 N (JB,CODE,%ARG) S ORD=JB
 I $D(@$$^W3ORD(JB)@(JB)) Q
 I '$G(CODE) S CODE=$$GET^%W1PRM("CODE")
 S MSD=$$GET^%W1PRM("MSD")
 I MSD="" Q
 I $$^W3UCI(MSD)="" Q
 ;;S $ZGBLDIR=$$^W3UCI(MSD)
 D HDMSD^W3ORDVW(MSD)
 D ^%L1WEBHD($$^W3MSDG(MSD),"T")
 ;
 D TERM^W3ORDVW
 ;
 W "<br><br>",!
 W "<table align=""center"" dir="""_$$^%W1DIR_""" id=""msgid"" cellpadding=""30"" border=""1"">",!
 W " <tr><td style=""background-color:white;text-align:center"">",!
 W " <p style=""color: red;font-size:"_$$^W3FSZ(24)_""">",$$^%W1DICT("THANKS"),!
 W " <br></p>",!
 w " <p>",!
 W " <span style=""font-size:"_$$^W3FSZ(20)_""">",$$^%W1DICT("YOURORDERNUMBER"),"</span>&nbsp;&nbsp;<span style=""color:brown;font-size:"_$$^W3FSZ(18)_""">",ORD,"</span><br>",!
 W " <br>",!
 W " <table dir="""_$$^%W1DIR_""" width=""100%""><tr>",!
 W " <tr>",!
 W "  <td style=""text-align:center""><span>",$$^%W1DICT("TOTAL"),"&nbsp;",$$^%W1DICT("NIS"),"&nbsp;<a style=""font-size:"_$$^W3FSZ_";color:brown"">",$J($$TSHL^W3HZMST(ORD,$$^W3ORD),2,2),"</a></span></td>",!
  N VT,CODTS S VT=""
  S CODTS=$$CODTS^W3HZMST(ORD,$$^W3ORD)
  S VT=$$^W3SHOWTS(CODTS)
  ;
  W " <td style=""text-align:center""><span>",$$^%W1DICT("KINDOFPAYMENT"),"&nbsp;<a style=""color:brown;font-size:"_$$^W3FSZ_""">",VT,"</a></span></td>",!
 W " </tr>",!
 W " <tr>",!
 W "  <td>&nbsp;</td>"
 W " </tr>",!
 W "<tr>",!
 W "  <td style=""text-align:center""><span>",$$^%W1DICT("PHONE"),"</span>&nbsp;<a style=""font-size:"_$$^W3FSZ_";color:brown;text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")_""" dir=""LTR"">",$$NMB^W3HZMST(ORD,$$^W3ORD),"</a></td>",!
 W "  <td style=""text-align:center""><span>",$$^%W1DICT("PELE"),"</span>&nbsp;<span style=""font-size:"_$$^W3FSZ_";color:brown;text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")_""" dir=""LTR"">",$$PELE^W3HZMST(ORD,$$^W3ORD),"</span></td>",!
 W " </tr>"
 W "</table>",!
 ;
 ;;I '$$SFC^W3CSS D
 .W " <br></p>",!
 .W " <br><p><span>",!
 W $$^%W1DICT("BEAVAILABLE"),!
 W "</span><br></p>",!
 W "<p style=""color:red"">"
 W $$^%W1DICT("SAVEYOURDETAILS"),!
 W "</p>",!
 W "</td></tr><table>",!
 W "</div>",!
 W "<br/><br/>",!
 ;
 W "<div align=""center"">",!
 W "<table><tr><td align=""center"">",!
 D ROUNDBUT^%W1JS("msgprint",$$^%W1DICT("PRINTMSG"),"Print()","color:green","wh,22")
 W "</td>",!
 ;
 W "<td>" D ROUNDBUT^%W1JS("feedback",$$^%W1DICT("WHATYOURMIND"),"FeedBack()","color:brown","wh,22")
 W "</td>",!
 I CODE["!" D
 .W "<td>" D ROUNDBUT^%W1JS("msgreg",$$^%W1DICT("REGISTRY"),"SaveProfile()","color:blue","wh,22") W "</td>"
 ;
 W "<td>"
 D ROUNDBUT^%W1JS("msgclose",$$^%W1DICT("CLOSE"),"Finish('"_CODE_"')","color:red","wh,22")
 W "</td>"
 W "</tr></table>",!
 W "</div>",!
 ;
 I $D(@$$^W3ORD(JB)@(JB)) S $P(@$$^W3ORD(JB)@(JB),"~",4)=$ZD($H,"DD.MM.YY  24:60")
 ;
 D ^W3FAXHTM(JB,MSD) ; D ^W3FAX
 ;
END K ^[$$^W3MAIN]TMPORD(JB),^[$$^W3MAIN]TMPTF($$^%W1JB) ;;,^[$$^W3MAIN]TMPPRM(JB)
 K @$$^W4PARCAT
 Q
