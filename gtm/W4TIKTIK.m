W4TIKTIK ; [ 29.06.25 15:21 ] [ 
 S N="" F  S N=$O(^W4ML(N)) Q:N=""  D
 .D PREP(N)
 Q
 ;
 ;
PREP(N) ;
 N (JB,N)
 S A=$G(^W4ML(N))
 S IT=$P(A,"*",4)-$P(A,"*",2)
 S REF0="^W4ML("""_N_""""
 S REF=REF0_")"
 S END=0,OU=0
 ;
 S IT1=0
 S REF0=$NAME(@REF)
 S REF0=$E(REF0,1,$L(REF0)-1)
 ;
 F  S REF=$Q(@REF) Q:REF'[REF0  D
 .I REF["ITK",REF'[",660" D
 ..S IT1=0
 ..S A=$G(@REF)
 ..S ND=$QS(REF,$QL(REF)) Q:ND=""
 ..S J="" F  S J=$O(^W4IDK(ND,J)) Q:J=""  I J D
 ...S ST=$G(^(J)) Q:$P(ST,"\")'=N
 ...S IT1=IT1+$P(ST,"\",5)
 .
 .I REF["ORD" D
 ..S ORD=$QS(REF,$QL(REF)) Q:ORD=""
 ..S J="" F  S J=$O(^P1HZ(ORD,J)) Q:J=""  I J D
 ...S ST=$G(^(J))
 ...I $P(ST,"\")=N S IT1=IT1-$P(ST,"\",5)
 .
 .I REF["OUT" D
 ..S TM=$QS(REF,$QL(REF)) Q:TM=""
 ..S J="" F  S J=$O(^W4DOC(TM,J)) Q:J=""  I J D
 ...S ST=$G(^(J))
 ...I $P(ST,"\")=N S IT1=IT1-$P(ST,"\",4)
 ;
 W "IT="_IT_"  IT1="_IT1,!
 ;
 S NDL=660 ;$O(^W4IDK(999999),-1)
 S LAST=$O(^W4IDK(NDL,99999),-1)+1
 S ST=N
 S $P(ST,"\",2)=$G(^MLPAR(N))
 S $P(ST,"\",4)=IT
 S $P(ST,"\",5)=IT1
 S ^W4IDK(NDL,LAST)=ST
 S ^W4ML(N,$H-1,"I",0,"ITK",NDL)=""
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
