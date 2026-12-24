WQREST(REST) ; [ 12.10.21 10:30 ] [ 04.10.21 11:11 ] [ 08.04.21 09:47 ] 
 N (JB,%ARG,%REM,REST)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 S URL="https://sendimanapi.com/rest/createRest"
 S HD="'Content-Type: application/json'"
 ;
 S PRM="-d '[{"
 S PRM=PRM_"  ""branch"": """_$G(@$$^W4PRM@("SNDY","BRANCH"))_"""," ; -- 04/10/21
 S PRM=PRM_"  ""rest_name"": """_$$NMRES(REST)_""","
 S PRM=PRM_"  ""mail"": """_REST_""","
 S PRM=PRM_"  ""phone"": """_$$PHONE(REST)_""","
 S PRM=PRM_"  ""city"": """_$$CITY(REST)_""","
 S PRM=PRM_"  ""street"": """_$$STREET(REST)_""","
 S PRM=PRM_"  ""street_number"": """_$$HOME(REST)_""","
 I $$LAT(REST),$$LONG(REST) D
 .S PRM=PRM_"  ""latitude"": """_$$LAT(REST)_""","
 .S PRM=PRM_"  ""longitude"": """_$$LONG(REST)_""","
 S PRM=PRM_"  ""rest_logo_link"": """","
 S PRM=PRM_"  ""tracker_sms"": ""0"","
 S PRM=PRM_"  ""feedback_sms"": ""0"" "
 S PRM=PRM_" }]'"
 ;
 D SEND^WQDLV("REST-"_REST,URL,HD,PRM)
 Q
 ;
 ;
NMRES(REST) ;
 Q $$HB($$MSD^W3R(REST))
 ;
MAIL(REST) ;
 Q $$EMAIL^W3R(REST)
 ;
PHONE(REST) ;
 N PHONE S PHONE=$$TEL^W3R(REST)
 I PHONE="" S PHONE="0000000"
 Q PHONE
 ;
CITY(REST) ;
 Q $$HB($$IR^W3R(REST))
 ;
STREET(REST) ;
 Q $$HB($$KTV^W3R(REST)) ;
 ;
HOME(REST) ;
 N HOME S HOME=$$BAIT^W3R(REST)
 I HOME="" S HOME=0
 Q HOME
 ;
LAT(REST) ;
 Q $P($$COORD^W3R(REST),",")
 ;
LONG(REST) ;
 Q $P($$COORD^W3R(REST),",",2)
 ;
HB(RKV) ;
 Q $$^%L1CNV(RKV)
 ;
INIT ;
 N GL D GL^W3R
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D WQREST(N) H 1 U 0 W N,!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
