W3SOFUNC ; [ 26.02.14 14:01 ] [ 19.07.13 09:43 ] [ 20.06.13 15:48 ]
 ;
GETMENU(RESTID) ;
 D HEADER
 S STRIN="{""type"":""get_organization_full"", ""organizationId"":"""_RESTID_""",""fields"":[""menu""]}"
 D FOOTER(STRIN,FLIN)
 D ^W3SOCON("GETMENU",FLIN)
 Q
 ;
GETORDS(RESTID)
 D HEADER
 I RESTID=0 S RESTID=$$GRSTL^W3SOFUNC,AUTH="spice|general@rsd.co.il|H9zb4f3"
 E  S AUTH=$$AUTH(RESTID)
 S STRIN="{""type"":""query_orders"",""accessToken"":"""_AUTH_""", ""restaurantIds"":["""_RESTID_"""], ""status"":""new"", ""restaurantView"":true}"
 D FOOTER(STRIN,FLIN)
 D ^W3SOCON("GETORDS",FLIN)
 Q
 ;
CHORDSTA(RESTID,ORD,STAT,ERDESC) ;
 N AUTH,STRIN
 D HEADER
 S AUTH=$$AUTH(RESTID)
 ;;S STRIN="{""type"":""set_order_status"", ""accessToken"":"""_AUTH_""", ""orderId"":"""_ORD_""", ""status"":"""_STAT_"""}"
 S STRIN="{""type"":""set_order_status"", ""accessToken"":"""_AUTH_""", ""orderId"":"""_ORD_""", ""status"":"""_STAT_""",""comment"":"""_ERDESC_"""}"
 D FOOTER(STRIN,FLIN)
 D ^W3SOCON("CHORDSTA",FLIN)
 Q
 ;
HEADER ; --> FLIN,BID,FS : O FLIN U FLIN
 ;
 S BID=$$RESTID^W3SOPRM
 ;
 ;
 S FS="&" ;- FIELD SEPARATOR
 ;
 S FLIN=$$FLIN^W3SOPRM
 C FLIN:DELETE
 O FLIN:(WRITE:NEWVERSION:REWIND)
 U FLIN
 Q
 ;
 ;
GRSTL(STAM) ;
 S REST="",RESTL=""
 F  S REST=$O(^W3SO(REST)) Q:REST=""  D
 .S RESTL=RESTL_""""_REST_""""_","
 Q $E(RESTL,2,$L(RESTL)-2)
 ;
FOOTER(STRIN,FLIN) ;
 W STRIN,!
 C FLIN
 ;;U 0 W STRIN,! H 4
 Q
 ;
 ;
AUTH(RESTID) ;
 Q $G(^[$$^W3MAIN]W3SO(RESTID))
