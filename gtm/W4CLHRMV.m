W4CLHRMV(HR,FL) ; [ 21.08.20 14:11 ] [ 
 N J,J10,HR1,HR2,END,PR
 S END=0,PR=0,J10=1,J2=$L(HR)
 ;
 I HR'?.E1"<"1N.N1"y "1N.N.E Q HR
 ;
 F J=1:1:$L(HR) I $E(HR,J,255)?1"<"1N.N1"y "1N.N.E D  Q:END
 .S J10=J
 .F J1=J:1:$L(HR) D  Q:END
 ..I $E(HR,J1)=" " S PR=1 Q 
 ..I $E(HR,J1)'?1N,PR S J2=J1-1,END=1
 ;
 S HR2=$E(HR,J10,J2)
 S HR=$$RPL^%L1FRM(HR,HR2_";","")
 S HR=$$RPL^%L1FRM(HR,HR2,"")
 I '$G(FL) S HR=HR2_$S($E(HR)=";":"",1:";")_HR
 Q HR
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
