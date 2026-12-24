%L1RDEL ; [ 31.12.16 19:49 ] [ 
 N
 D ^%RSEL Q:'$D(%ZR)
 R !!,"Are You sure to delete ( Y/N ) ?",YES
 I YES'="Y",YES'="y" W " -- Deleting cancelled" Q
 W !
 S N="" F  S N=$O(%ZR(N)) Q:N=""  D
 .S N1=N I $E(N)="%" S N1="_"_$E(N,2,10)
 .S DIR=%ZR(N)
 .I $E(DIR,$L(DIR)-1,$L(DIR))="//" S DIR=$E(DIR,1,$L(DIR)-1)
 .I $E(DIR,$L(DIR))'="/" S DIR=DIR_"/"
 .ZSY "rm "_DIR_N1_".m"
 .ZSY "rm "_DIR_N1_".o"
 Q
 
 
 
 
 
