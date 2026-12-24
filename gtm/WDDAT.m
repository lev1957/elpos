WDDAT(DT) ; [ 15.09.26 11:12 ] [ 14.09.26 11:37 ] [ 07.09.26 12:55 ] 
 Q $ZD(DT,"YYYY-MM-YY")
 ;
TIME(H)
 N DT,SEC
 S DT=$P(H,",")
 S SEC=$P(H,",",2)
 Q $$WDDAT(DT)_"T"_$$T^%L1TIME(SEC)_":00+3:00"
 ;
TM(DAT,SHAA)
 N DT S DT=$$^%L1DC(DAT,3)
 Q $$WDDAT(DT)_"T"_SHAA_":00+3:00"
 ;
DAT(DAT) ;
 N DT S DT=$$^%L1DC(DAT,3)
 Q $ZD(DT,"YYYY-MM-DD")
 
