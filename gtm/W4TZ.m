W4TZ(TZ) ; CHECK NUMBER TZ ; SHEER ; 07/07/93 [ 08.05.24 06:29 ] [ 04.03.24 19:19 ] [ 23.11.23 10:13 ] 
   ; INPUT -- TZ,  OUTPUT -- S=1 IF TZ ORIGINAL, S=0 IF TZ -- FALSE
   I $D(W4TZNO) Q 1
   ;;I $G(@$$^W4PRM@("TZNO")) Q 1  ;  --------------- 08/05/24
   ;
   I $L(TZ)'=9 S TZ=$TR($J(TZ,9)," ",0)
   N S,I,S2 S S=0
   F I=1:2:8 S S=S+$E(TZ,I)
   F I=2:2:8 S S2=$E(TZ,I)*2,S=S+$E(S2)+$E(S2,2)
   S S=S+$E(TZ,9)#10=0
   Q S
 
 
 
 
 
 
 
 
