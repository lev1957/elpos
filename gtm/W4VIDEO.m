W4VIDEO(HZM,TXT,MC) ; [ 23.11.08 14:23 ] [ 15.11.08 13:47 ] [
 N $ZT
 I '$D(TSS) D ^%L1TS
 S TXT=$$CLST^%L1FRM(TXT,"","")
 S TXT=$$CL1^%L1LPT(TXT)
 ;
 I MC=1 S TXT=$P(TXT,"\",1,3)_"\"_$$D2W^%L1PCEX($P(TXT,"\",4))_"\"_$P(TXT,"\",5,8)_"\"_$$D2W^%L1PCEX($P(TXT,"\",9))
 I MC=4 S TXT=$P(TXT,"\",1,2)_"\"_$$D2W^%L1PCEX($P(TXT,"\",3))_"\"_$P(TXT,"\",5,8)
 I MC=5 S TXT=$P(TXT,"\",1,6)_"\"_$$D2W^%L1PCEX($P(TXT,"\",7))_"\"_$P(TXT,"\",8,20)
 I MC=9 S TXT=$P(TXT,"\",1)_"\"_$$D2W^%L1PCEX($P(TXT,"\",2))_"\"_$P(TXT,"\",3,20)
 ;
 N ST S ST=$$^W4MYDVN_"~"_$H_"~"_$G(HZM)_"~"_MC_"~"_TXT
 S @$$^W4MAIN("pcv2")@($O(@$$^W4MAIN("pcv2")@(999999),-1)+1)=ST
 Q
