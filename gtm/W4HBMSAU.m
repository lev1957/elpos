W4HBMSAU ; [ 03.11.26 12:00 ] [ 02.11.26 14:11 ] [ 11.10.26 02:33 ] 
 Q
 ;
GETTOKEN(PRM) 
 N (JB,%ARG,%REM,PRM)
 S CL64=$$CL64^W4HBMAS
 S AUTH=PRM
 S RDRURI=$$SITE^W3MAIN_"/mumps-examples/jsp/w4hbmastoken.jsp"
 ;;S RDRURI="https://oauth.pstmn.io/v1/callback"
 ;
 S FILE=$ZDIR_"1/tmp/tmphbmsau"_$TR($H,",","_")_"_"_$J
 C FILE:(DELETE)
 O FILE:(REWIND:NEWVERSION)
 U FILE
  W " -X POST",!
  W " -H 'Authorization: Basic "_CL64_"'",!
  W " -H 'Content-Type: application/x-www-form-urlencoded'",!
  W " -d 'grant_type=authorization_code' ",!
  W " -d 'code="_AUTH_"'",!
  W " -d 'redirect_uri="_RDRURI_"'",!
  ;;W " -d 'scope=scope'",!
  W " -d 'scope=invoices_scope'",!
 C FILE
 S CMD="curl -s -m 45 'https://openapi.taxes.gov.il/shaam/tsandbox/longtimetoken/oauth2/token' -K '"_FILE_"'"
 ZSY CMD
 ;
 W $C(10,10)_"CMD="_CMD,!
 W $C(10,10)_"ZSY="_$ZSY,!
 Q $ZSY
 ;
 ;
REFRESH ;
 N (JB,%ARG,%REM,PRM)
 S CL=$$CLID^W4HBMAS
 S CLPSW=$$CLPSW^W4HBMAS
 ;;S CL64=$$CL64^W4HBMAS
 S REFRESH=$$REFRESH^W4HBMAS
 ;
 S FILE=$ZDIR_"1/tmp/tmphbmsrfr"_$TR($H,",","_")_"_"_$J
 S FILEOU=FILE_".out"
 C FILE:(DELETE)
 ;
 S CMD="curl -m 45 -vvv  -L  https://openapi.taxes.gov.il/shaam/production/longtimetoken/oauth2/token"
 O FILE:(REWIND:NEWVERSION)
 U FILE
  W CMD
  W " -H 'Content-Type:application/x-www-form-urlencoded'"
  W " -d 'client_id="_CL_"'"
  ;;W " -d 'scope=scope'"
  W " -d 'scope=invoices_scope'"
  W " -d 'refresh_token="_REFRESH_"'"
  W " -d 'grant_type=refresh_token'"
  W " -d 'client_secret="_CLPSW_"'"
 C FILE
 S CMD="/bin/sh "_FILE_" >"_FILEOU
 ZSY CMD
 ;
 O FILE:(REWIND:READONLY)
 U FILE F  R ST Q:$ZEOF  D PROTRKV^W4HBMAS(ST)
 C FILE
 ;
 S DZ=$$^W4DZ
 D PROT^W4HBMAS(CMD,$ZSY)
 ;
 S FUNC="GETTOKEN"
 ;
 D READRESP^W4HBMAS(FILEOU) 
 ;;W $C(10,10)_"CMD="_CMD,!
 ;;W $C(10,10)_"ZSY="_$ZSY,!
 ;
 Q
 ;
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


