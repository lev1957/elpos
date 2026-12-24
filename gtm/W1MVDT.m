W1MVDT(DATO,DATN) ;  [ 18.11.26 07:44 ] [ 
 S DTO=$$^%L1DC(DATO,3)
 S DTN=$$^%L1DC(DATN,3)
 S DAT2N=$ZD(DTN,"YYMMDD")
 S DAT2O=$ZD(DTO,"YYMMDD")
 ;
 M ^P1H(DTN)=^P1H(DTO) K ^P1H(DTO)
 S N="" F  S N=$O(^P1HI(N)) Q:N=""  D
 .M ^P1HI(N,DTN)=^P1HI(N,DTO) K ^P1HI(N,DTO)
 .
 .M ^Z(DTN)=^Z(DTO) K ^Z(DTO)
 .M ^Z1(DAT2N)=^Z1(DAT2O) K ^Z1(DATO)
 .M ^TOT(DAT2N)=^TOT(DAT2O) K ^TOT(DAT2O)
 .M ^PLUTOT(DAT2N)=^PLUTOT(DAT2O) K ^PLUTOT(DAT2O)
 ;
 S N1="" F  S N1=$O(^KLIN("DT",N1)) Q:N1=""  D
 .S DT="" M ^KLIN("DT",N1,DTN)=^KLIN("DT",N1,DTO) K ^KLIN("DT",N1,DTO)
 ;
 S N="" F  S N=$O(^DUMP(N)) Q:N=""  D
 .I $$^%L1DC($P(^(N),"|",7),3)=DTO S $P(^DUMP(N),"|",7)=$ZD(DTN,"DD/MM/YYYY")
 ;
 S N="" F  S N=$O(^DUMP1(N)) Q:N=""  I $E(N,1,5)=DTO  D
 .S ^DUMP1(DTN_$E(N,6,30))=^DUMP1(N)
 .K ^DUMP1(N)
 ;
 S N="" F  S N=$O(^P1HL(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1HL(N,N1)) Q:N1=""  I ^(N1)=DTO S ^(N1)=DTN
 ;
 S N="" F  S N=$O(^P1HL1(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1HL1(N,N1)) Q:N1=""  I ^(N1)=DTO S ^(N1)=DTN
 ;
 S N="" F  S N=$O(^P1HL2(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1HL2(N,N1)) Q:N1=""  I ^(N1)=DTO S ^(N1)=DTN
 ;
 S N="" F  S N=$O(^P1HL3(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1HL3(N,N1)) Q:N1=""  I ^(N1)=DTO S ^(N1)=DTN
 ;
 S N="" F  S N=$O(^P1LHB(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1LHB(N,N1)) Q:N1=""  I $P(^(N1),"\",7)=DTO S $P(^(N1),"\",7)=DTN
 ;
 S N="" F  S N=$O(^TIPMZ(N)) Q:N=""  D
 .N IND S IND=DTN_"^"_$P(N,"^",2,10)
 .I $P(N,"^")=DTO M ^TIPMZ(IND)=^TIPMZ(N) K ^TIPMZ(N)
 ;
 M ^P1HBI(DTN)=^P1HBI(DTO) K ^P1HBI(DTO)
 S N="" F  S N=$O(^P1HB(N)) Q:N=""  D
 .I $P($G(^(N)),"\",2)=DTO S $P(^(N),"\",2)=DTN
 ;
 M ^P1HB2I(DTN)=^P1HB2I(DTO) K ^P1HB2I(DTO)
 S N="" F  S N=$O(^P1HB2(N)) Q:N=""  D
 .I $P($G(^(N)),"\",2)=DTO S $P(^(N),"\",2)=DTN
 ;
 M ^P1HB5I(DTN)=^P1HB5I(DTO) K ^P1HB5I(DTO)
 M ^P1TMI(DTN)=^P1TMI(DTO) K ^P1TMI(DTO)
 ;
 ;
 S N="" F  S N=$O(^KLF(N)) Q:N=""  D
 .S KPMH=0,KPMZ=0
 .S N1="" F  S N1=$O(^KLF(N,N1)) Q:N1=""  D
 ..S N2="" F  S N2=$O(^KLF(N,N1,N2)) Q:N2=""  D
 ...I N1="CB"!(N1="H") D
 ....S A=$G(^(N2))
 ....I $$^%L1DC($P(A,"\",4),4)=DTO S $P(^KLF(N,N1,N2),"\",4)=DAT2N
 ...I N1="KP" D
 ....I $$^%L1DC($E(N2,1,6),4)=DTO D
 .....S ^KLF(N,N1,DAT2N_$E(N2,7,20))=^KLF(N,N1,N2) K ^KLF(N,N1,N2)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

