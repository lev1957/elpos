WDCNC(HZ) ;  [ 06.10.26 13:40 ] [ 15.09.26 12:48 ] [ 
 N (JB,%ARG,%REM,HZ)
 S LB=$O(@$$^W4ORD@(HZ,"BIT",99999),-1)
 I 'LB Q
 S FILE="/tmp/tmpcnc"_+$H_"_"_$P($H,",",2)_"_"_HZ
 O FILE:(NEWVERSION:REWIND:WRITE) 
 U FILE
 ;
 D ^WDHD("order-canceled")
 W """records"": [",!
 ;
 D
 .W "   {",!
 .W "     ""event_id"": """_HZ_""",",!
 .W "     ""order_number"": """_HZ_""",",!
 .W "     ""fulfilment_type"": ""delivery"",",!
 .W "     ""status"": {",!
 .W "       ""code"": ""CANCELLED"",",!
 .W "       ""name"": """_$$HB("dlhea")_"""",!
 .W "      },",!
 .
 .W "     ""order_source"": {",!
 .W "       ""code"": ""PHONE"",",!
 .W "       ""name"": """_$$HB("oetlh")_"""",!
 .W "      },",!
 .
 .S MKBL=$$MKBL^W4HZMST(HZ) 
 .S MKBL1=$$^W4NAME(MKBL)
 .W "     ""order_owner"": {",!
 .W "       ""id"": """_MKBL_""",",!
 .W "       ""name"": """_$$HB("MKBL1")_"""",!
 .W "      },",!
 .
 .S DATCB=$$DATCB^W4HZMST(HZ)
 .S TMCB=$$TM^WDDAT($P(DATCB,"  "),$P(DATCB,"  ",2))
 .W "      ""received_at"": """_TMCB_""",",!
 .W "      ""created_at"": """_TMCB_""",",!
 .W "      ""updated_at"": """_$$^WDTIME($$LASTUPD^W4HZMST(HZ))_""",",!
 .W "      ""ready_for_dispatch"": false,",!
 .W "      ""ready_at"": null,",!
 .
 .S CUST=$$LKHN^W4HZMST(HZ)
 .S NAME=$$NAME^W4HZMST(HZ)
 .W "     ""customer"": {",!
 .W "       ""id"": """_CUST_""",",!
 .W "       ""customer_number"": """_CUST_""",",!
 .W "       ""name"": """_$$HB(NAME)_""",",!
 .W "       ""company_name"": """_$$HB($$COMP^W4HZMST(HZ))_""",",!
 .W "       ""contact_id"": """_$$TEL^W4L(CUST)_""",",!; --- ?????
 .W "       ""contact_name"": """_$$CONTACTMAN^W4L(CUST)_""",",!; --- ?????
 .W "       ""phone"": """_$$TELB^W4HZMST(HZ)_""",",!; --- ?????
 .W "       ""mobile"": """_$$PELE^W4HZMST(HZ)_"""",!; --- ?????
 .W "      },",!
 .
 .W "  ""delivery:"": {",! 
 .W "     ""delivery_date"": """_$$DAT^WDDAT($$TRH^W4HZMST(HZ))_""",",!  
 .W "     ""timezone"": ""Asia/Jerusalem"",",!  
 .S SHAA=$$SHAA^W4HZMST(HZ)  
 .S ADSHAA=$$ADSHAA^W4HZMST(HZ)
 .I ADSHAA="" S ADSHAA=SHAA
 .W "  ""window"":{",!
 .W "        ""start"": "_SHAA_""",",! 
 .W "        ""end"": "_ADSHAA_"""",!      
 .W " },",!
 .
 .W "   ""address"": {",!
 .W "   ""id"": """",",! ; -- ???????   
 .
 .S (IR0,BAIT0,DIRA0)=""
 .D ^WDKTV($$KTV^W4HZMST(HZ))
 .S CITY=$$IR^W4HZMST(HZ)
 .I CITY="",$L(IR0) S CITY=IR0
 .W "   ""city"": """_$$HB(CITY)_""",",!
 .W "   ""street"": """_$$HB(STREET)_""",",!
 .S HOME=$$BAIT^W4HZMST(HZ)
 .I 'HOME,$L(BAIT0) S HOME=BAIT0
 .W "   ""house_number"": """_$$HB(HOME)_""",",!
 .S ENTRANCE=$$CNISA^W4HZMST(HZ)
 .W "   ""entrance"": """_$$HB(ENTRANCE)_""",",!
 .S FLOOR=$$KOMA^W4HZMST(HZ) 
 .W "   ""floor"": """_$$HB(FLOOR)_""",",!
 .S FLAT=$$DIRA^W4HZMST(HZ)
 .I FLAT="",$L(DIRA0) S FLAT=DIRA0
 .W "    ""apartment"": """_FLAT_""",",! 
 .W "    ""latitude"": null,",!
 .W "    ""longitude"": null,",!
 .W "    ""note"" : "_$$HB($$CMNT^W4HZMST(HZ))_"""",!
 .W "    },",! 
 .
 .W "  ""access_notes"": null",!
 .W "   }",! 
 .
 .W " ""load"": {",!
 .W "   ""line_count"": "_$$LINES^W4HZMST(HZ)_","
 .W "   ""total_units"": "_$$TOTQN^W4HZMST(HZ)_","
 .W "   ""tray_count"": "_$$TOTQN^W4HZMST(HZ,"",1)
 .W "  }",!
 .
 .S PSL=$$PSL^W4HZMST(HZ)
 .S PSL=$S(+PSL'>0:"null",1:""""_PSL_"""")
 .S CAR=$$REHEV^W4HZMST(HZ)
 .S CAR=$TR(CAR,"-","")
 .S CAR=$S(CAR="":"null",1:""""_CAR_"""")
 .
 .W " ""dispath"": {",!
 .W "   ""courier_id"" : "_PSL_",",!
 .W "   ""vehicle_id"" : "_CAR_",",!
 .W "   ""departed_at"" : null",!
 .W "  }",!
 .
 .W " ""cancellation"" {",!   
 .W "   ""cancellation_at"": """_$$^WDTIME($$DELTIME^W4HZMST(HZ))_""",",!
 .W "   ""reason_code"": """_$$SIBA^W4HZMST(HZ,LB)_""",",!
 .W "   ""reason_text"": """_$$HB($$SIBA1^W4HZMST(HZ,LB))_"""",!
 .W "  },",!
 .
 .W " ""notes"": """",",! 
 .
 .W " ""lines"": [",!   
 .S N1="" F  S N1=$O(@$$^W4ORD@(HZ,N1)) Q:N1=""  I N1 D
 ..N A S A=$G(^(N1))
 ..N PAR,NMP,MHP,QNP,TSF,SUM,HR
 ..D PRS^%L1FRM(A,"PAR\\NMP\MHP\QNP\TSF\SUM\HR","\")
 ..W "   {",!
 ..W "    ""line_id"": """_N1_""",",! 
 ..W "    ""line_number"": """_N1_""",",! 
 ..W "    ""sku"": """_PAR_""",",! 
 ..W "    ""name"": """_$$HB(NMP)_""",",! 
 ..W "    ""unit_price"": "_$J(MHP,2,2)_",",! 
 ..W "    ""quantity"": "_QNP_",",! 
 ..S EM="dcigi"
 ..I $$SUG1^W4P(PAR)["ybn" S EM="ybn"
 ..W "    ""unit_of_measure"": """_$$HB(EM)_""",",! 
 ..W "    ""note"": """_$$HB(HR)_""",",! 
 ..W "   }" W:$O(@$$^W4ORD@(HZ,N1)) "," W !
 .W "  ]",!
 .W "}",!
 ;
 W "  ]",!
 W " }",!
 C FILE
 ;
 D ^WDCURL(FILE)
 Q
 ;
 ;
HB(TX) ;
 Q $$^WDHB(TX)
 ;
KTV(LK) ;
 N KTV S KTV=$$KTV^W4L(LK)
 I KTV?.E1",".A.P.A S IR0=$P(KTV,",",2),KTV=$P(KTV,",")
 I KTV'?.E1N.E D  Q
 .S STREET=KTV
 ;
 N J F J=1:1 Q:$E(KTV,J)?1N
 S STREET=$E(KTV,1,J-1)
 N ADR S ADR=$E(KTV,J,$L(KTV))
 I ADR'["/" S BAIT0=ADR 
 E  S BAIT0=$P(ADR,"/"),DIRA0=$P(ADR,"/",2)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
