W3PRTHRV ; [ 29.03.17 05:50 ] [ 16.03.15 11:20 ] [ 15.03.15 11:15 ] [
 N (JB,%ARG,%REM)
 W "<div dir="""_$$^%W1DIR_""" >",!
 W "<br><br>"
 I $G(%ARG("PRM"))="NEW" D  G END
 .W "&nbsp;&nbsp;<span style=""font-weight:bold"">"
 . W $$^%W1DICT("NEWMENUNAME")
 .W "</span>",!
 .W "&nbsp;&nbsp;"
 .W "<input id=""newmenu"" type=""text"" size=""16"">",!
 .W "&nbsp;&nbsp;"
 .D SBM^W4DIVBUT("")
 .W "&nbsp;&nbsp;"
 .D BACK^W4DIVBUT("")
 ;
 I $G(%ARG("PRM"))="CHN" D  G END
 .W "&nbsp;&nbsp;<span style=""font-weight:bold"">"
 . W $$^%W1DICT("CHANGEMENUNAME")
 .W "</span>",!
 .W "&nbsp;&nbsp;"
 .N VL S VL=$G(@$$TFRG^W3PRTHR@($$EDITMENU^W3PRTHR))
 .W "<input id=""chnmenu"" type=""text"" size=""16"" value="""_$$H2U^%L1FRM(VL)_""">",!
 .W "&nbsp;&nbsp;"
 .D SBM^W4DIVBUT("")
 .W "&nbsp;&nbsp;"
 .D BACK^W4DIVBUT("")
 ;
 W "</div>",!
END Q
 
 
