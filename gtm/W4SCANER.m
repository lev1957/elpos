W4SCANER ; [ 30.01.20 13:16 ] [ 15.09.19 11:55 ] [ 12.09.19 22:06 ] 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" ",!
  I $$SUPER^W3PRM W " style=""background-image:url('"_$$PIC^W4MAIN_"');WIDTH:100%;HEIGHT:100%"" "
 W ">"
  S SZ=14,FSZ=26
  I '$$1024^W4WDSCR S SZ=18,FSZ=32 W "<br><br>",!
  ;
  W "<table border=""0"" style=""font-size:"_$$^W3FSZ(FSZ)_";width:60%;text-align:center"""">",!
   D SPACE
   ;
   W "<tr>"
    ;;W "<td>"_$$^%W1DICT("CODE")_"</td>",!
    W "<td>" ;; colspan=""3"">"
     W "<input type=""text"" style=""font-size:"_$$^W3FSZ(FSZ)_""" "
     W " onKeyDown=""parent.bot.OnKeyPress(event,this)"" "
     W " value="""" " ; --- *** LEV 31/05/16
     W "id=""sccd"" size=""14"" maxlength=""18"" >"
    W "</td>",!
   W "</tr>"
   ;
   D SPACE
   ;
   W "<tr>"
    ;;W "<td>"_$$^%W1DICT("MESSAGE")_"</td>",!
    W "<td>" ;;W "<td colspan=""4"" >"
     W "<input type=""text"" style=""font-size:"_$$^W3FSZ(FSZ)_";text-align:center"" "
     W " id=""scmsg"" readonly=""readonly"" "
     W " onFocus=""FocSelID('sccd')"" "
     W " size=""14"" maxlength=""14"" >"
    W "</td>",!
   W "</tr>"
   ;
   D SPACE
   ;
   S MAXL=14
   W "<tr>"
   S WDTB=62
   I $$1024^W4WDSCR S WDTB=90
    ;;W "<td>&nbsp;</td>"
    W "<td align=""center"">"
     W "<table width="""_WDTB_"%"">"
     D SUBMITKB^W4KB
     S %ARG("ZW")=1
     D NUMPAD^W4KB
    W "</table></td>"
   W "</tr>",!
   ;
  W "</table>",!
  ;
  ;
 W "</div>",!
 Q
 ;
SPACE W "<tr><td>&nbsp;</td></tr>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
