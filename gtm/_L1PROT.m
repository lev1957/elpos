%L1PROT ; [ 03/15/92  4:34 PM ]
 N  D ^%L1C D ^%RSEL
 S N="",STOP=0 F  S N=$O(^UTILITY($J,N)) Q:N=""  Q:STOP  D
 .K %Q S %Q("B")="" S %Q("Z")="SOURCE TEXT OF ROUTINE "_N_"  ... DELETE" D ^%S1ASK S:YES="^"!(YES=".") STOP=1 Q:'(+YES)
 .X "ZL @N ZS @N:1"
M D ^%RSEL S N="",STOP=0 F  S N=$O(^UTILITY($J,N)) Q:N=""  X "ZL @N ZS @N:1"
