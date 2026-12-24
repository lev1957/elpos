W3TR2S(UCI) ;                  [ 25.03.11 19:34 ] [ 20.03.11 20:44 ] [ 30.01.11 19:20 ]
 N MRK,GL,GLO
 ;
 S MRK="" F  S MRK=$O(^[UCI]p1sendw(MRK)) Q:MRK=""  D
 .S GL="" F  S GL=$O(^[UCI]p1sendw(MRK,GL)) Q:GL=""  D
 ..S GLO="^["""_UCI_"""]"_GL
 ..D
 ...I GL="P1AZR" D AZR(MRK) Q
 ...I GL="P1AZS" D AZS(MRK) Q
 ...K @GLO
 ...M @GLO=^[UCI]p1sendw(MRK,GL)
 ..
 ..K ^[UCI]p1sendwa(+$H_$P($H,",",2),MRK,GL)
 ..M ^[UCI]p1sendwa(+$H_$P($H,",",2),MRK,GL)=^[UCI]p1sendw(MRK,GL)
 ..K ^[UCI]p1sendw(MRK,GL)
 ;
END Q
 ;
AZR(MRK) ;
 K ^[UCI]W3AZR("IS")
 M ^[UCI]W3AZR("IS")=^[UCI]p1sendw(MRK,"P1AZR")
 Q
 ;
AZS(MRK) ;
 K ^[UCI]W3AZS("IS")
 M ^[UCI]W3AZS("IS")=^[UCI]p1sendw(MRK,"P1AZS")
 Q
 ;
