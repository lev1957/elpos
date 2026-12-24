%W1CLRCLH ; [ 01.02.08 15:25 ] [
 R !!,"DAYS : ",DAYS Q:DAYS=""
 S N="" F  S N=$O(^CacheTempJSP(N)) Q:N=""  D
 .S DT=$E(N,1,5)
 .I DT<($H-DAYS) K ^CacheTempJSP(N)
 Q
