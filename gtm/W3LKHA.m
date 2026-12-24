W3LKHA ; [ 29.12.21 12:31 ] [ 06.03.08 14:23 ] [ 31.01.08 11:39 ] 
 I $ZG["/mumps.gld" W "IT'S MUMPS",! Q
 N I,N,GL S GL="^LKHA"
 F I=1:1:999 K @GL@(I)
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .;;I $D(^[$$^W3MAIN]LKH(N)) K @GL@(N)
 .S TELB=$TR($$TELB^W3L(N,GL),"-","")
 .S TELA=$TR($$TELA^W3L(N,GL),"-","")
 .S PELE=$TR($$PELE^W3L(N,GL),"-","")
 .I $L(TELB)>6 S ^LKHAT(TELB)=N
 .I $L(TELA)>6 S ^LKHAT(TELA)=N
 .I $L(PELE)>6 S ^LKHAT(PELE)=N
 Q
 
