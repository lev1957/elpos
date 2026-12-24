WDPLAN(DT) ; [ 14.09.26 11:38 ] [ 07.09.26 13:14 ] [ 
 N (JB,%ARG,%REM,DT)
 S FILE="/tmp/tmpplan"_+$H_"_"_$P($H,",",2)_"_"_JB
 O FILE:(NEWVERSION:REWIND:WRITE) 
 U FILE
 ;
 S GL=$$^W4GL("W4SLPLAN")
 D GLPLAN^W4SLPLAN
 ;
 D ^WDHD("dispath-plans-table")
 W """records"": [",!
 ;
 S N="" F  S N=$O(@GL@(DT,N)) Q:N=""  D
 .W "   {",!
 .W "     ""id"": """_N_""",",!
 .W "     ""plan_date"": """_$$^WDDAT(DT)_""",",!
 .W "     ""order_id"": ""PLAN-ORDER-"_N_""",",!
 .W "     ""order_number"": """_N_""",",!
 .W "     ""customer_name"": """_$$HB($$NAME^W4HZMST(N))_""",",!
 .W "     ""address_id"": ""ADDRESS-"_N_""",",!
 .S DLVDT=$$^%L1DC($$TRH^W4HZMST(N),3)
 .W "     ""delivery_date"": """_$$^WDDAT(DLVDT)_""",",!
 .W "     ""delivery_window"": {",!
 .S SHAA=$$SHAA^W4HZMST(N)
 .S ADSHAA=$$ADSHAA^W4HZMST(N)
 .I ADSHAA="" S ADSHAA=SHAA
 .W "       ""start"": """_SHAA_""",",!
 .W "       ""end"": """_ADSHAA_"""",!
 .W "     },",!                      
 .W "     ""item_count"": "_$$TOTQN^W4HZMST(N)_",",!
 .S TRAY=0
 .W "     ""tray_count"": "_TRAY_",",!
 .N SLTIME S SLTIME=$P($G(@GL@(DT,N)),"\",4) 
 .W "     ""courier_sequence_time"": "_SLTIME_",",!
 .S TIMELFN=$P($$LIFNEY^W4SLPLAN(SHAA,ADSHAA,N),"-")
 .W "     ""recommended_departure_at"": "_$$TM^WDDAT(DLVDT,TIMELFN),!
 .W "     ""note"": """_$$HR^W4SLPLAN(N)_""",",!
 .N SL S SL=$P($G(@GLPLAN@(N)),"\")
 .S SL1=$G(@$$^W4GL("P1SL"))
 .W "     ""courier_id"": """_SL_""",",! 
 .W "     ""vehicle_id"": """",",!
 .W "     ""round_number"": 1",!
 .W "     ""route_number"": 1",!
 .W "     ""readiness_status"": {",!
 .W "        ""code"": ""NOT READY"",",!
 .W "        ""name"": """_$$HB("dpken `l")_"""",!
 .W "      }",! 
 .W "     ""dispatch_status"": {",!
 .W "        ""code"": ""PLANNED"",",!
 .W "        ""name"": """_$$HB("opkezn")_"""",!
 .W "      }",! 
 .
 .W "     ""updated_at"": """_$$^WDTIME($H)_"""",!
 .W "      }" W !
 .I $O(@GL@(DT,N)) W ","
 W "  ]",!
 W " }",!
 C FILE
 ;
 D ^WDCURL(FILE)
 Q
 ;
 ;
HB(TX) ;
 Q $$D2U^%L1CNV(TX)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
