%L1REN ;  RENAME ROUTINES [ 28.04.00  5:25 PM ] [ 11/12/91 11:49 AM ]
 K ^UTILITY($J)
 D ^%RSEL
Z W !!,"FROM:" K CIST,%S D ^%ZMSL Q:%S=""  S %FROM=%S
 W !,"TO:" K %S D ^%ZMSL G:%S="" Z S %TO=%S
 W !!
 S N="" F  S N=$O(^UTILITY($J,N)) Q:N=""  S N1=$P(N,%FROM,1)_%TO_$P(N,%FROM,2,10) X "ZL @N ZS @N1" U 0 W N," -RENAME TO: ",N1,!
 Q
