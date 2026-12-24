W5MSGTRM ; [ 28.09.18 17:41 ] [ 04.06.11 08:17 ] [ 31.05.11 14:49 ] 
 N (JB,CODE,%ARG) S ORD=JB
 ;
 ;;I $D(@$$^W3ORD@(JB)) Q
 ;
 I '$G(CODE) S CODE=$$GET^%W1PRM("CODE")
 S MSD=$$GET^%W1PRM("MSD")
 I MSD="" Q
 I $$^W3UCI(MSD)="" Q
 ;
 S WDTB="90%"
 ;
 D TERM^W3ORDVW
 ;
 ;
 N VT,CODTS S VT=""
 S CODTS=$$CODTS^W3HZMST(ORD,$$^W3ORD)
 S VT=$$^W3SHOWTS(CODTS)
 ;
 D HDMSD^W5ORDVW(MSD)
 W "<br>",!
 W "<table align=""center"" class=""tbround"" width=""90%"" "
  W "dir="""_$$^%W1DIR_""" id=""msgid"" cellpadding="""_$S($$^W4SIMUL:15,1:30)_""" >",!
 W " <tr><td></td></tr>",!
 W " <tr>"
 W "  <td style=""background-color:white;text-align:center"">",!
 W "   <p style=""color: red;font-size:"_$$^W3FSZ(22)_""">",$$^%W1DICT("THANKS"),"</p>",!
 W "   <p>",!
 W "   <span style=""font-size:"_$$^W3FSZ(20)_""">"
        W $$^%W1DICT("YOURORDERNUMBER")
 W "   </span>&nbsp;&nbsp;"
 W "   <span style=""color:brown;font-size:"_$$^W3FSZ(18)_""">"
         W ORD
 W "   </span><br>",!
 ;
 W "   <table dir="""_$$^%W1DIR_""" width=""100%""><tr>",!
 W "    <tr>",!
 W "     <td style=""text-align:center"" colspan=""2"" >"
  W "     <span>",$$^%W1DICT("PAID"),"&nbsp;"
  W "      <a style=""font-size:"_$$^W3FSZ_";color:brown"">"
            W $J($$TSHL^W3HZMST(ORD,$$^W3ORD),2,2)
  W "            </a>"
         W $$^%W1DICT("NIS"),"&nbsp;"
   W "     <a style=""color:brown;font-size:"_$$^W3FSZ_""">",VT,"</a>"
   W "     </span>"
 W "     </td>",!
 W "    </tr>",!
 ;
 W "    <tr>",!
 W "     <td>&nbsp;</td>"
 W "    </tr>",!
 ;
 W "    <tr>",!
 W "      <td style=""text-align:center"">"
  W "       <span>",$$^%W1DICT("TEL"),"</span>&nbsp;"
  W "         <a style=""font-size:"_$$^W3FSZ_";color:brown;text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")_""" dir=""LTR"">"
               W $$NMB^W3HZMST(ORD,$$^W3ORD)
  W "         </a>"
 W "      </td>",!
 W "      <td style=""text-align:center"">"
  W "       <span>",$$^%W1DICT("PELE"),"</span>"
  W "        &nbsp;<span style=""font-size:"_$$^W3FSZ_";color:brown;text-align:"_$S($$^%W1DIR="RTL":"right",1:"left")_""" dir=""LTR"">"
             W $$PELE^W3HZMST(ORD,$$^W3ORD)
  W "       </span>"
  W "     </td>",!
 W "    </tr>"
 W "   </table>",!
 ;
 ;;W "   <br>"
     ;  W $$^%W1DICT("BEAVAILABLE"),! ; HEBREW --- MIS HAZMANA LMAAKAV ...
     ;  W "</span><br></p>",!
     ;
       W "<p style=""color:red"">"
         W $$^%W1DICT("SAVEYOURDETAILS"),! ; HEBREW -- BE AVAILABLE ...
       W "</p>",!
   W "</td>"
 W " </tr>",!
 ;
 W " <tr><td></td></tr>",!
 W "<table>",!
 W "</div>",!
 ;
 W "<br/><br/>",!
 ;
 W "<div align=""center"">",!
 ;
 W "<table dir="""_$$^%W1DIR_""">"
 W " <tr>"
 ;;W "<td>"
 ;; W "<input type=""button"" id=""feedback"" "
 ;; W "value="""_$$^%W1DICT("WHATYOURMIND")_""" onClick=""FeedBack()"" "
 ;; W "style=""color:brown"" />"
 ;;W "</td>",!
 ;
 D
 .W " <td><input type=""button"" id=""msgreg"" "
 .I CODE["!" W "  value="""_$$^%W1DICT("REGISTRY")_""" onClick=""SaveProfile('"_CODE_"')"" "
 .I CODE'["!" W "  value="""_$$^%W1DICT("UPDATEPROFILE")_""" onClick=""SaveProfile('"_CODE_"')"" "
 .W "  style=""color:blue"" />"
 .W " </td>"
 .W "<td>&nbsp;</td>"
 ;
 I '$$GETP^%W1PRM("ONEMSD") D
 .W "  <td>",!
 .W "   <input type=""button"" id=""msgclose"" "
 .W "    value="""_$$^%W1DICT("FINISH")_""""
 .W "    onClick=""Finish('"_CODE_"')"" "
 .W "    style=""color:red"" />"
 .W "  </td>"
 ;
 W " </tr>"
 W "</table>",!
 W "</div>",!
 ;
 I $D(@$$^W3ORD@(JB)) S $P(@$$^W3ORD@(JB),"~",4)=$ZD($H,"DD.MM.YY  24:60")
 ;
 D ^W3FAXHTM(JB,MSD)
 ;
END K ^[$$^W3MAIN]TMPORD(JB),^[$$^W3MAIN]TMPTF($$^%W1JB) ;;,^[$$^W3MAIN]TMPPRM(JB)
 K @$$^W4PARCAT
 Q
 
 
