%S1GLPC ;   [ 29.07.01 11:39 AM ] [ 06.07.01 11:10 AM ] [ 04/03/99  2:37 AM ]
 S $Y=0 K ^TEMPg($P)
 L ^s1glpc:1 E  U $P W !," ... BUSY ! " Q
 k ^s1glpc
 M ^s1glpc=@MAC
 O "s1glpc.m":(newversion) U "s1glpc.m" ZWR ^s1glpc
 C "s1glpc.m"
 k ^s1glpc L
 S %RNAME="s1glpc" D ^%L1RV
 Q
