WDCUST ;  [ 15.09.26 13:03 ] [ 14.09.26 11:34 ] [ 07.09.26 10:06 ] 
 N (JB,%ARG,%REM)
 S FILE="/tmp/tmpcust"_+$H_"_"_$P($H,",",2)_"_"_JB
 O FILE:(NEWVERSION:REWIND:WRITE) 
 U FILE
 ;
 S GL=$$^W4GL("LKH")
 K GR
 ;
 D ^WDHD("customers-table")
 W """records"": [",!
 ;
 S N=999 F  S N=$O(@GL@(N)) Q:N=""  D
 .W "   {",!
 .W "     ""id"": """_N_""",",!
 .W "     ""customer_number"": """_N_""",",!
 .S NM=$$LKH^W4L(N)
 .W "     ""name"": """_$$HB(NM)_""",",!
 .S COMP=$$COMP^W4L(N)
 .W "     ""company_name"": """_$$HB(COMP)_""",",!
 .W "     ""contact_id"": """",",!
 .W "     ""contact_name"": """_$$HB($$CONTACTMAN^W4L(N))_""",",!
 .S TEL=$$TEL^W4L(N)
 .W "     ""phone"": """_TEL_""",",!
 .W "     ""mobile"": """_$$PELE^W4L(N)_""",",!
 .W "     ""email"": """_$$EMAIL^W4L(N)_""",",!
 .W "     ""customer_type"": {",!
 .W "        ""code"": """_$$SUGL^W4L(N)_""",",!
 .W "        ""name"": """_$$HB($$SUGL1^W4L(N))_"""",!
 .W "      }",! 
 .W "     ""customer_note"": """_$$HB($$CMNTIN^W4L(N))_""",",!
 .W "     ""active"": true,",!
 .W "     ""updated_at"": """_$$^WDTIME($H)_"""",!
 .W "     ""addresses"": [",!
 .D
 ..W "     {",!
 ..W "        ""id"": ""ADRESS-"_N_"-"_1_""",",!
 ..W "        ""city"": """_$$HB($$CITY^W4L(N))_""",",!
 ..S (STREET,BAIT0,DIRA0,KOMA0)=""
 ..D KTV(N)
 ..S HOME=$$BAIT^W4L(N) I 'HOME,BAIT0 S HOME=BAIT0
 ..S FLAT=$$DIRA^W4L(N) I 'FLAT,DIRA0 S FLAT=DIRA0
 ..S ENTRANCE=$$CNISA^W4L(N)
 ..S FLOOR=$$KOMA^W4L(N)
 ..W "        ""street"": """_$$HB(STREET)_""",",!
 ..W "        ""house_number"": """_$$HB(HOME)_""",",!
 ..W "        ""entrance"": """_$$HB(ENTRANCE)_""",",!
 ..W "        ""floor"": """_FLOOR_""",",!
 ..W "        ""apartment"": "_$S(FLAT:FLAT,1:"null")_",",!
 ..W "        ""latitude"": null,",!
 ..W "        ""longitude"": null,",!
 ..W "        ""note"":""MAIN ADDRESS""",!
 ..W "      }" W:$D(@GL@(N,"A"))>9 "," W !
 .S SH=1,N1="" F  S N1=$O(@GL@(N,"A",N1)) Q:N1=""  D
 ..S SH=SH+1
 ..W "     {",!
 ..W "        ""id"": ""ADRESS-"_N_"-"_SH_""",",!
 ..D PARSE^%L1FRM(N1,"CITY\STREET\HOME\FLAT\FLOOR\ENTRANCE","\")
 ..W "        ""city"": """_$$HB(CITY)_""",",!
 ..W "        ""street"": """_$$HB(STREET)_""",",!
 ..W "        ""house_number"": """_$$HB(HOME)_""",",!
 ..W "        ""entrance"": """_$$HB(ENTRANCE)_""",",!
 ..W "        ""floor"": """_FLOOR_""",",!
 ..W "        ""apartment"": "_$S(FLAT:FLAT,1:"null")_",",!
 ..W "        ""latitude"": null,",!
 ..W "        ""longitude"": null,",!
 ..W "        ""note"":""",!
 ..W "      }" W:$O(@GL@(N,"A",N1))'="" "," W !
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
 D ^WDKTV(KTV); --> STREET,IR0,BAIT0,DIRA0
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
