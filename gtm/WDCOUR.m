WDCOUR ; [ 14.09.26 11:32 ] [ 07.09.26 10:06 ] [ 04.09.26 10:12 ] 
 N (JB,%ARG,%REM)
 S FILE="/tmp/tmpcour"_+$H_"_"_$P($H,",",2)_"_"_JB
 O FILE:(NEWVERSION:REWIND:WRITE) 
 U FILE
 ;
 K GR
 S OKEMP=0
 S GL=$$^W4GL("P1SL")
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:OKEMP
 .S A1=$G(@GL@(N,1))
 .S EMP=$P(A1,"\") Q:'EMP
 .S EMP=$$DOP^%L1FRM(EMP,5)
 .I $D(@$$^W4GL("NAME")@(EMP))'=11 Q
 .S NM=$$^W4NAME(EMP) Q:NM?.P
 .S OKEMP=1
 ;
 D ^WDHD("couriers-table")
 W """records"": [",!
 N GL S GL=$$^W4GL("P1SL")
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .W "   {",!
 .W "     ""record_type"": ""courier"",",!
 .W "     ""id"": """_N_""",",!
 .W "     ""courier_number"": """_N_""",",!
 .S NM=$G(@GL@(N))
 .S TEL0=""
 .I NM?1N.N1" "." "1A.E D
 ..S TEL0=$P(NM," ")
 ..S NM=$P(NM," ",2,20)
 .S A1=$G(@GL@(N,1))
 .S EMP=$P(A1,"\")
 .S TEL=$P(A1,"\",2)
 .I 'TEL S TEL=TEL0
 .W "     ""name"": """_$$HB(NM)_""",",!
 .W "     ""phone"": """_TEL_""",",!
 .W "     ""employee_id"": """_EMP_""",",!
 .W "     ""courier_type"": ""internal"",",!
 .W "     ""active"": true,",!
 .W "     ""updated_at"": """_$$^WDTIME($H)_"""",!
 .W "   },",!
 ;
 S NOZPT=0
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S A1=$G(@GL@(N,1))
 .S EMP=$P(A1,"\") I EMP="" S EMP=N
 .N NEMP S NEMP=$O(@GL@(N)) I NEMP="" S NOZPT=1
 .S EMP=$$DOP^%L1FRM(EMP,5)
 .I $D(@$$^W4GL("NAME")@(EMP))'=11 Q
 .S NM=$$^W4NAME(EMP) Q:NM?.P
 .W "   {",!
 .W "     ""record_type"": ""employee"",",!
 .W "     ""id"": """_EMP_""",",!
 .W "     ""employee_number"": """_EMP_""",",!
 .W "     ""name"": """_$$HB(NM)_""",",!
 .S (GREMP,GREMP1)=""
 .S GREMP=$$KVZ^W4LEVPR(EMP)
 .S GREMP1=$$KVZ1^W4LEVPR(EMP)
 .I GREMP S GR(GREMP)=GREMP1 
 .W "     ""employee_group"": {",!
 .W "      ""code"": """_GREMP_""",",!
 .W "      ""name"": """_$$HB(GREMP1)_"""",!
 .W "     },",!
 .S TFK=$$GET1^W4LEVPR(EMP,"TFK")
 .W "     ""role"": """_$$HB(TFK)_""",",!
 .S TEL=$$GET1^W4LEVPR(EMP,"TEL")
 .W "     ""phone"": """_TEL_""",",!
 .W "     ""linked_courier_id"": """_N_""",",!
 .W "     ""active"": true,",!
 .W "     ""updated_at"": """_$$^WDTIME($H)_"""",!
 .W "   },",!
 ;
 S N="" F  S N=$O(GR(N)) Q:N=""  D
 .W "    ""record_type"": ""employee_group"",",!
 .W "    ""code"": """_N_""",",!
 .W "    ""name"": """_$$HB(GR(N))_""",",!
 .W "     ""active"": true,",!
 .W "     ""updated_at"": """_$$^WDTIME($H)_"""",!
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
