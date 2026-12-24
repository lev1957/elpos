%L1T ; [ 19.05.09 13:42 ] [ 27.03.08 10:06 ] [ 04/26/94 10:15 AM ]
Z K
 K MM N %ECHO I '$D(%POSIC) D ^%L1C
 X %chista
 S MM(0)=" ze`lah  llegn "
 S MM(1)=" d ` i v i "
 S MM(2)="llegnl dlah xe`z"
 S MM(3)="ze`lah mr dcear"
 W %HBR
 S MAC="MM" D ^%L2MENU G:%I=1 END
 I %I=2 D ^%L1TABL G Z
 K %L1 S MAC="^TABLs",%L1("EU")=1
 S %L1("TXT")="S %L1NS(%I)=$P($G(^(%NXN)),""\"")_""  ""_$J(%NXN,8)"
 D ^%L1NU G:FLAG'="" Z
 S GLOB=INDEX D I^%L1TABL
 G Z
END Q
