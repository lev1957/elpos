W4STOP1 ; [ 12.04.09 15:06 ] [ 29.12.06 11:24 ] [ 24.12.06 10:17 ]
 S @$$^W4GL("STLOOP")@("PC")=1 H 3
 N %NMF K @$$^W4GL("flag"),@$$^W4GL("flagio"),@$$^W4GL("STLOOP"),@$$^W4GL("FLAG"),@$$^W4GL("zms")
 S %NMF="l1ss"_$J
 I $$^%L1ZOS(2,%NMF)
 ZSY "ps -fC mumps > "_%NMF
 C %NMF O %NMF:(REWIND:READONLY)
 F  U %NMF R A Q:$ZEOF  D
 .S PID=$TR($E(A,10,14)," ","") Q:'PID  Q:PID=$J
 .I PID=$P($G(@$$^W4GL("VESoTCP")@(0,"In Use",9000)),";",3) Q
 .ZSY "kill "_PID
 C %NMF:(DELETE)
 H 1 Q
