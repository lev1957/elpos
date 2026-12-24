W4CLRMN(ST) ; [ 12.03.17 15:57 ] [ 06.03.16 17:53 ] [ 
 I ST["-I-" Q $$RPL^%L1FRM(ST,"-I-","")
 I ST["-II-" Q $$RPL^%L1FRM(ST,"-II-","")
 I ST["-III-" Q $$RPL^%L1FRM(ST,"-III-","")
 I ST["-IV-" Q $$RPL^%L1FRM(ST,"-IV-","")
 I ST["-V-" Q $$RPL^%L1FRM(ST,"-V-","")
 I ST["-VI-" Q $$RPL^%L1FRM(ST,"-VI-","")
 I ST["-VII-" Q $$RPL^%L1FRM(ST,"-VII-","")
 I ST["-VIII-" Q $$RPL^%L1FRM(ST,"-VIII-","")
 I ST["-IX-" Q $$RPL^%L1FRM(ST,"-IX-","")
 I ST["-X-" Q $$RPL^%L1FRM(ST,"-X-","")
 I ST["-XI-" Q $$RPL^%L1FRM(ST,"-XI-","")
 I ST["-XII-" Q $$RPL^%L1FRM(ST,"-XII-","")
 Q ST
 ;
CLR(ST) ;
 S ST=$$W4CLRMN(ST)
 S ST=$$RPL^%L1FRM(ST,"[dqtcd `ll]","")
 S ST=$$RPL^%L1FRM(ST,"[ dqtcd `ll ]","")
 Q ST
 
