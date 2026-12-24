W4QUEPRN ; [ 15.08.23 10:06 ] [ 19.06.23 12:21 ] [ 27.04.23 19:16 ] 
 N (JB,%ARG,HZM) 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S GL=$$^W4GL("W4DLYPRN")
 S GL1=$$^W4GL("W4DLYPRA")
CYC ; 
 I $$^%L1FLAG($$^W4flag_"(""QUEPRN"")") Q  ;
 I $D(@$$^W4STLOOP@("PC")) K @$$^W4flag@("QUEPRN") Q  ; -- LEHAFSIK ; 
 S DT=+$H
 S SEC=$P($H,",",2)
 S TMNOW=DT_$TR($J(SEC,5)," ",0)
 ;
 S PER=200
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .N CONT S CONT=$G(^(N))
 .S DIF=$$DIF^%L1TIME(TMNOW,$E(N,1,10))
 .S JB1=$P(+$E(N,21,30),".")
 .S HZM=+$E(N,11,20)
 .;
 .I DIF>-1,DIF<PER D
 ..I $G(@$$^W4ORD@(HZM,"CLRSMB")) D
 ...D CLRSMBORD($$^W4ORD_"("_HZM_")")
 ...D CLRSMBORD($$^W4ORD_"("_HZM_",""PC1"")")
 ...K @$$^W4ORD@(HZM,"CLRSMB")
 ..;
 ..D TV^W4HZM(HZM,JB1_".1")
 ..M @GL1@(HZM,N)=@GL@(N)
 ..K @GL@(N)
 .I DIF>(PER-1) K @GL@(N)
 ;
 H 2 G CYC
 ;
 ; 
CLRSMBORD(GLORD) 
 N N1,N2,N3 
 N NRZ S NRZ=10 
 S N1="" F  S N1=$O(@GLORD@(N1)) Q:N1=""  I N1 D 
 .I $P(^(N1),"\",NRZ)["@@" S $P(^(N1),"\",NRZ)="" 
 .S N2="" F  S N2=$O(@GLORD@(N1,N2)) Q:N2=""  I N2 D 
 ..I $P(^(N2),"\",NRZ)["@@" S $P(^(N2),"\",NRZ)="" 
 ..S N3="" F  S N3=$O(@GLORD@(N1,N2,N3)) Q:N3=""  I N3 D 
 ...I $P(^(N3),"\",NRZ)["@@" S $P(^(N3),"\",NRZ)="" 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
