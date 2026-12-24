B1DAT ; [ 26.05.15 10:44 ] [ 14.01.15 20:30 ] [ 06.01.15 12:32 ]
 Q
RSD(DAT) ;
 I DAT="" Q ""
 S DAT=$TR(DAT,"/",".")
 N GG S GG=$P(DAT,".",3)
 S DAT=$TR($J($P(DAT,"."),2)," ",0)_"."_$TR($J($P(DAT,".",2),2)," ",0)_"."_$S($L(GG)=2:$P(DAT,".",3),$L(GG)<2:"00",1:$E(GG,$L(GG)-1,$L(GG)))
 Q DAT
 ;
BSL(DAT) ;
 I DAT="" Q "00/00/0000"
 I DAT?6N S DAT=$E(DAT,1,2)_"."_$E(DAT,3,4)_"."_$E(DAT,5,6)
 S DAT=$TR(DAT,".","/")
 N GG S GG=$P(DAT,"/",3)
 S DAT=$TR($J($P(DAT,"/"),2)," ",0)_"/"_$TR($J($P(DAT,"/",2),2)," ",0)_"/"_$S($L(GG)=2:$S(GG<40:20,1:19)_$P(DAT,"/",3),1:GG)
 Q DAT
