W4MGRCHC ; [ 30.03.17 08:50 ] [ 14.02.17 09:25 ] [ 25.08.15 16:23 ] 
 N (JB,%ARG,%REM)
 D SETMLZR^W4HZGSH
 ;
 D KILL^%W1PRM("CLSDLV")
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 F I=1:1:3 W "<br />",!
 W " <table width=""80%"" style=""background-color:white;color:black"" border=""1"" >",!
 W "  <tr><td align=""center"" valign=""center"">",!
 W "<br />",!
 S KOT=$$^%W1DICT("CHOICEOPTION")
 S KOT=$$KOTTIME^W4HZGMLZ(KOT)
 ;;D KOT^W4SHEET(.KOT)
 F I=1:1:3 W "<br />",!
 ;;W "<span style=""color:darkred;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(16)_""">"_$$^%W1DICT("CHOICEOPTION")_"</span>",!
 W "<br />",!
 W "<br />",!
 W " <table width=""60%"" class=""mgrchc"" border=""1"" onMouseOver=""this.style.cursor='pointer'"">",!
 ;
 W "  <tr>",!
 I $$MSD^W4DLVCSR D REST
 I $$DLVONLY D CLOSEDAY
 W "   <td "_$$^W4TOUCH_"=""Dlv()"" width=""50%"" >"_$$^%W1DICT("DELIVERY")_"</td>",!
 W "  </tr>",!
 ;
 W "  <tr>",!
 I $$MSD^W4DLVCSR D CLOSEDAY
 I $$DLVONLY D SHVA
 W "   <td "_$$^W4TOUCH_"=""CloseCourier()"">"_$$^%W1DICT("CLOSECOURIERS")_"</td>",!
 W "  </tr>",!
 ;
 W "  <tr>",!
 W "   <td "_$$^W4TOUCH_"=""FindOrder()"">"_$$^%W1DICT("FINDORDER")_"</td>",!
 W "   <td "_$$^W4TOUCH_"=""Misc()"">"_$$^%W1DICT("MISC")_"</td>",!
 W "  </tr>",!
 ;
 W "</table>",!
 W "<br />",!
 W "<br />",!
 D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red;font-size:"_$$^W3FSZ(16),"wh29,29")
 F I=1:1:4 W "<br />",!
 W "  </td></tr>",!
 W "</table>",!
 W "</div>",!
 Q
REST ;
 W "   <td "_$$^W4TOUCH_"=""Rest()"">"_$$^%W1DICT("RESTAURANT")_"</td>",!
 Q
CLOSEDAY ;
 W "   <td "_$$^W4TOUCH_"=""CloseDay()"" style=""background-color:red;color:white"">"_$$^%W1DICT("DAYCLOSING")_"</td>",!
 Q
 ;
SHVA ;
 W "   <td "_$$^W4TOUCH_"=""Send2Shva()"">"_$$^%W1DICT("SEND2SHVA")_"</td>",!
 Q
 ;
DLVONLY(STAM) ;
 I $$^W4DLVCSR=1,'$$MSD^W4DLVCSR Q 1
 Q 0
 
 
 
