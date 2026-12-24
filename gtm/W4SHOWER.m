W4SHOWER(VT,NOM) ; [ 26.08.11 12:07 ] [ 25.08.11 12:42 ] [ 21.08.11 19:35 ]
 N (JB,%ARG,%REM,VT,NOM)
 N HZM S HZM=$$GET^%W1PRM("HZM") Q:'HZM
 I VT=4,$$IFVC^WV(HZM,NOM) S VT=8
 I VT=8 D VC
 ;
 W "<br>",!
 W "<div id=""divbut"" align=""center"">",!
  W "   <input type=""button"" class=""btn"" style=""color:red"" value="""_$$^%W1DICT("CLOSE")_""" "_$$^W4TOUCH_"=""Close()"">"
 W "</div>",!
 .
 Q
 ;
 ;
GET(VP,RKV) ;
 Q $$GET^W4TMPANS(VP,RKV)
 ;
 ;
VC ;-------------- VALIOCARD ---------------
 ;
 W "<br>",!
 W "<table width=""90%"" dir="""_$$^%W1DIR_""">",!
  F I=1:1:12 Q:$$GET("VCARD","MES"_I)["VC.V1.END"  D
  .W "<tr>",!
  . W "<td>"_$$SHOW($$GET("VCARD","MES"_I),"H")_"</td>"
  .W "</tr>",!
 W "</table>",!
 Q
 ;
SHOW(VL,PR) ;
 N COLOR S COLOR="brown"
 I $G(PR)="N" S VL=$J(VL,2,2)
 I $G(PR)="H" S VL=$$H2U^%L1FRM(VL)
 I VL<0 S COLOR="red"
 Q "<span style=""color:"_COLOR_";font-weight:bold"">"_VL_"</span>"
