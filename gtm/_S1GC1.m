%S1GC1 ;MAC1 --> MAC2; [ 30.08.14 09:09 ] [ 04/10/99 12:45 AM ] [ 09/18/94  9:49 AM ]
 M @MAC2=@MAC1
 I $D(%S1GC("R")) D
 .I $D(@MAC2)#2 S @MAC2=$P(@MAC2,%S1GC("R"))
 .N %MAC20 S %MAC20=$R I $E(%MAC20,$L(%MAC20))=")" S %MAC20=$E(%MAC20,1,$L(%MAC20)-1)
 .N %N S %N=MAC2 F  S %N=$Q(@%N) Q:%N=""  Q:$E(%N,1,$L(%MAC20))'=%MAC20  D
 ..I $D(@%N)#2 S @%N=$P(@%N,%S1GC("R"))
 K %S1GC Q
