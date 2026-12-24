W3SO ; [ 04.07.13 04:42 ] [ 11.05.13 19:26 ] [ 18.02.13 13:15 ]
 ;;--------------------------------------------------------------
 ;; ^W3SO("fresh-kitchen")=spice|fresh-kitchen@rsd.co.il|GSsfHqN
 ;; ^W3SOR2M("fresh-kitchen")=10040
 ;;--------------------------------------------------------------
 N (%ARG,%REM)
 N $ZT S $ZT="G SVER^%L1X"
 S RESTID=""
BG S RESTID=$O(^[$$^W3MAIN]W3SO(RESTID)) I RESTID="" H  ;10 G BG
 ;S RESTID="""_RESTID_"""
 D ^W3SORD(RESTID)
 H 10 K ^[$$^W3MAIN]SOGP($H-5) G BG
 Q
