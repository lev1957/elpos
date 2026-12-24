W3MSGTRM ; [ 06.10.18 13:14 ] [ 16.09.17 08:08 ] [ 03.09.17 10:30 ] 
 N (JB,CODE,%ARG) S ORD=JB
 ;
 I '$G(CODE) S CODE=$$GET^%W1PRM("CODE")
 S MSD=$$GET^%W1PRM("MSD")
 ;;W "MSD="_MSD,! ; ***
 I MSD="" Q
 S UCI=$$^W3UCI(MSD)
 ;;W "UCI="_UCI,! ; ***
 I UCI="" Q
 ;
 D HDMSD^W3ORDVW(MSD)
 D ^%L1WEBHD($$^W3MSDG(MSD),"T")
 ;
 I '$D(@$$^W3ORD(JB)@(JB)) D
 .D TERM^W3ORDVW
 ;
 ;;W "NEW="_$G(@$$^W3ORD(JB)@(JB,"NEW")),! ; ***
 ;
 I $D(@$$^W3ORD(JB)@(JB)),'$D(@$$^W3ORD(JB)@(JB,"NEW")) Q
 K @$$^W3ORD(JB)@(JB,"NEW")
 K @$$^W3TMPORD@(JB)
 ;
 N VT,CODTS S VT=""
 S CODTS=$$CODTS^W3HZMST(ORD,$$^W3ORD)
 S VT=$$^W3SHOWTS(CODTS)
 ;
 W "<br><br>",!
 W "<table width=""30%"" align=""center"" dir="""_$$^%W1DIR_""" id=""msgid"" cellpadding=""30"" border=""1"" style=""background-color:white"">",!
 W " <tr>"
 W "  <td align=""center"">",!
 I '$$CALLCENTER D
 .W "   <p style=""color: red;font-size:"_$$^W3FSZ(24)_""">",$$^%W1DICT("THANKS"),"</p>",!
 W "   <p>",!
 W "   <span style=""font-size:"_$$^W3FSZ(20)_""">"
        W $$^%W1DICT("YOURORDERNUMBER")
 W "   </span>&nbsp;&nbsp;"
 W "   <span style=""color:brown;font-size:"_$$^W3FSZ(18)_""">"
         W ORD
 W "   </span><br>",!
 W "   <br>",!
 ;
  W "   <table border=""0"" dir="""_$$^%W1DIR_""" width=""100%""><tr>",!
  W "    <tr>",!
  W "     <td>"
   N UE S UE=$$H2U^%L1FRM($$MTB^W3CNTRY($$COUNTRY^W3R(MSD)))
   W "     <span>",$$^%W1DICT("TOTAL"),"&nbsp;",UE
   W "      &nbsp;"
            W $$RKV($J($$TSHL^W3HZMST(ORD,$$^W3ORD),2,2))
   W "     </span>"
  W "     </td>",!
  ;
  W "     <td style=""text-align:center"">"
    W "     <span>",$$^%W1DICT("KINDOFPAYMENT"),"&nbsp;"
              W $$RKV(VT)
    W "     </span>"
  W "     </td>",!
  W "    </tr>",!
  ;
  W "    <tr>",!
  W "     <td>&nbsp;</td>"
  W "    </tr>",!
  ;
  W "<tr><td colspan=""2"">"
   W $$^%W1DICT("CUSTOMER")_$$NBSP^%L1FRM(4)_$$RKV($$H2U^%L1FRM($$NAME^W3HZMST(ORD,$$^W3ORD)))
  W "</tr>",!
  W "<tr><td>&nbsp;</td></tr>",!
  ;
  W "<tr><td colspan=""2"">"
   W $$^%W1DICT("ADDRESS")_" "_$$RKV($$H2U^%L1FRM($$KTV^W3HZMST(ORD,$$^W3ORD)))
  W "</tr>",!
  ;
  W "<tr><td>&nbsp;</td></tr>",!
  ;
  W "    <tr>",!
  W "      <td>"
   W "       <span>",$$^%W1DICT("PHONE"),"</span>"_$$NBSP^%L1FRM(3)
   W $$RKV($$NMB^W3HZMST(ORD,$$^W3ORD))
   W "         </a>"
  W "      </td>",!
  W "      <td style=""text-align:center"">"
   W "       <span>",$$^%W1DICT("PELE"),"</span>&nbsp;"
              W $$RKV($$PELE^W3HZMST(ORD,$$^W3ORD))
   W "       </span>"
  W "     </td>",!
  W "    </tr>"
  ;
  W "</table>",!
  ;
 I '$$CALLCENTER D
 .W "<br><span style=""color:darkgreen"">"
 . W $$^%W1DICT("BEAVAILABLE"),!
 .W "<br></span></p>",!
 .W "<p style=""color:red"">"
 . W $$^%W1DICT("SAVEYOURDETAILS"),!
 .W "</p>",!
 ;
 W "</td></tr></table>",!
 ;
 I $$CALLCENTER D
 .W "<br><br>",!
 .W "<span style=""color:green;font-size:"_$$^W3FSZ_""" >"
 .  N MRK,MRKN S MRKN="",MRK=$$MSD^W3HZMST(ORD)
 .  I MRK S MRKN=$$MSDN^W3R(MRK)
 .  W $$^%W1DICT("ORDERSENDED2BRANCH",MRK_"<>"_MRKN)
 .W "</span>",!
 W "</div>",!
 W "<br/><br/>",!
 ;
 ;
 W "<div align=""center"">",!
 W " <table><tr>"
  I '$$CALLCENTER D
  .W "<td align=""center"">",!
  . D ROUNDBUT^%W1JS("msgprint",$$^%W1DICT("PRINTMSG"),"Print()","color:green","wh,22")
  .W " </td>",!
  .;
  .W "  <td>" D ROUNDBUT^%W1JS("feedback",$$^%W1DICT("WHATYOURMIND"),"FeedBack()","color:brown","wh,22")
  .W "  </td>",!
  .I CODE["!" D
  ..W " <td>" D ROUNDBUT^%W1JS("msgreg",$$^%W1DICT("REGISTRY"),"SaveProfile()","color:blue","wh,22") W "</td>"
 ;
 W " <td>"
  D ROUNDBUT^%W1JS("msgclose",$$^%W1DICT("CLOSE"),"Finish('"_CODE_"')","color:red","wh,22")
 W " </td>"
 W "</tr></table>",!
 W "</div>",!
 ;
 I $D(@$$^W3ORD(JB)@(JB)) S $P(@$$^W3ORD(JB)@(JB),"~",4)=$ZD($H,"DD.MM.YY  24:60")
 ;
 D ^W3FAXHTM(JB,MSD) ;
 ;
END K ^[$$^W3MAIN]TMPORD(JB),^[$$^W3MAIN]TMPTF($$^%W1JB) ;;,^[$$^W3MAIN]TMPPRM(JB)
 K @$$^W4PARCAT
 Q
 ;
CALLCENTER(STAM) ;
 Q $$DLVWEB^W4DLVCSR
 ;
RKV(TX) ;
 Q "<a style=""font-size:"_$$^W3FSZ_";color:brown"">"_TX_"</a>"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
