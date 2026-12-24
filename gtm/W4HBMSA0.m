W4HBMSAU ; [ 15.05.24 13:16 ] [ 14.05.24 16:36 ] [ 
 Q
GETTOKEN(PRM) 
 N (JB,%ARG,%REM,PRM)
 S CL=$P(PRM,"&",1)
 S AUTH=$P(PRM,"&",2)
 S RDRURI="https://www.2order.org/mumps-examples/jsp/w4hbmastoken.jsp"
 ;
 S FILE=$ZDIR_"tmp"
 S CMD="curl -X POST -K "_FILE
 
 S CMD=CMD_"'https://openapi.taxes.gov.il/shaam/tsandbox/longtimetoken/oauth2/token' "
 S CMD=CMD_" -H 'Authorization: Basic "_CL_"'"
 S CMD=CMD_" -H 'Content-Type: application/x-www-form-urlencoded '"
 S CMD=CMD_" -d 'grant_type=authorization_code' "
 S CMD=CMD_" -d 'code="_AUTH_"'"
 S CMD=CMD_" -d 'redirect_uri="_RDRURI_"'"
 S CMD=CMD_" -d 'scope=scope'"
 ZSY CMD
 ;
 W $C(10,10)_"CMD="_CMD,!
 W $C(10,10)_"ZSY="_$ZSY,!
 Q $ZSY
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
