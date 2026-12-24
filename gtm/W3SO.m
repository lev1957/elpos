W3SO ; [ 29.04.15 09:35 ] [ 02.08.13 13:14 ] [ 25.06.13 03:40 ]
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
 I $D(^[$$^W3MAIN]SOGP($H-7)) K ^[$$^W3MAIN]SOGP($H-7)
 H .1 G BG
 Q
