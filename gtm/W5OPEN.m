W5OPEN ; [ 11.10.26 02:35 ] [ 19.05.26 16:04 ] [ 28.06.11 16:00 ] 
 I '$$^W4SIMUL D
 .S ^DLVCNT=$G(^DLVCNT)+1
 .I $G(%REM) S ^DLVCNT("ADDR",%REM)=$G(^DLVCNT("ADDR",%REM))+1
 .I $G(%ARG("MSD")) S ^DLVCNT("MSD",%ARG("MSD"))=$G(^DLVCNT("MSD",%ARG("MSD")))
 ;
 W "<div align=""center"" valign=""center"" dir="""_$$^%W1DIR_""">",!
  ;
  W "<table class=""tbround"" id=""tbopn"" align=""center"" width=""90%"" style=""position:absolute;top:8%;left:5%"" >",!
   D LINE
   ;
   W "<tr>"
    W "<td id=""congr"" >"
     W $$H2U^%L1FRM("`ad jexa"),!
    W "</td>",!
   W "</tr>",!
   ;
   ;;D LINE
   ;
   W "<tr>"
    W "<td id=""site"" >",!
     W $$H2U^%L1FRM("-l"),!
    ;;W "<a href=""http://www.dlv.co.il"" style=""font-size:"_$$^W3FSZ_""">",!
    W "<span id=""dlv"">",!
     W "dlv.co.il",!
    W "</span>",!
    ;;W "</a>",!
    W "</td>",!
   W "</tr>",!
   ;
   ;;D LINE
   ;
   W "<tr>"
   W " <td id=""develop"" >"
    W $$H2U^%L1FRM("gzety , xz`"),!
    W "<span id=""spec"">"_$$H2U^%L1FRM("cgeina")_"</span>",!
   W " </td>",!
   W "</tr>",!
   ;
   W "<tr>"
    W "<td id=""tomobile"">"
     W $$H2U^%L1FRM("miixlleq mixiyknn lke` zepnfdl"),!
    W "</td>",!
   W "</tr>",!
   ;
   W "<tr>"
    W "<td id=""comp"" >"
     W $$H2U^%L1FRM("dxag ici lr"),!
    W "</td>",!
   W "</tr>",!
   ;
   W "<tr>"
    W "<td id=""lev"" >"
     W "<a href="""_$$SITE^W3MAIN_""" target=""_blank"" >",!
      W $$H2U^%L1FRM("oiil oe` al"),"<br>"
      W $$SITE^W3MAIN
     W "</a>",!
    W "</td>",!
   W "</tr>",!
   ;
   D LINE
   ;
   W "<tr>"
    W "<td id=""rests"" >"
     W $$H2U^%L1FRM("l`xyia zeaeh ikd zecrqn jzexiyl"),!
    W "</td>",!
   W "</tr>",!
   ;
   W "<tr>"
    W "<td>"
     W $$H2U^%L1FRM("ugl dpnfdl"),!
    W "</td>",!
   W "</tr>",!
   ;
   W "<tr>"
    W "<td>"
     W "<input type=""button"" value="""_$$^%W1DICT("HERE")_""" onClick=""ToRests()"" style=""color:green""/>",!
   W "</td>",!
  W "</tr>",!
  D LINE
 W "</table>",!
 W "</div>",!
 Q
 ;
LINE ;
 W "<tr><td></td></tr>",!
 Q
 
 
