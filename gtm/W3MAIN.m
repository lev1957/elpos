W3MAIN(STAM) ; [ 14.10.26 10:02 ] [ 11.10.26 02:16 ] [ 03.07.26 03:06 ] 
 I $L($G(^UCI("MGG"))) Q ^UCI("MGG")
 Q $$MSM_"mumps.gld"
 ;
WEBL(STAM) ;
 N MAIN S MAIN=$$^W3MAIN
 N WEBL S WEBL=^[MAIN]W3MAIN("WEBL")
 I $E(WEBL,$L(WEBL))'="/" S WEBL=WEBL_"/"
 Q WEBL
 ;
WEB(STAM) ;
 I $G(STAM)'=1 Q "./"  ; -- 13/08/24
 N MAIN S MAIN=$$^W3MAIN
 N WEB S WEB=^[MAIN]W3MAIN("WEB")
 I $E(WEB,$L(WEB))'="/" S WEB=WEB_"/"
 Q WEB
 ;
SITE()
 N SITE S SITE=$$WEB
 I SITE["http" S SITE=$P(SITE,"/",1,3)
 I SITE'["2order" S SITE="2order.elpos.co.il"
 Q SITE
 ;
MSM(STAM) ;
 I $P($ZDIR,"/",1,3)="/opt/appsrv" Q "/opt/appsrv/envs/corp/app/mumps/"
 Q $P($ZDIR,"/",1,3)_"/app/mumps/"
 
 
 
 
 
 
 
 
 
 
 

