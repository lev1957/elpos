W3LKHATF ; [ 06.03.08 14:36 ] [ 31.01.08 11:39 ] [ 07.01.08 12:41 ]
 N I,N,GL S GL="^LKHA"
 F I=1:1:999 K @GL@(I)
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S TELB=$TR($$TELB^W3L(N,GL),"-","")
 .S TELA=$TR($$TELA^W3L(N,GL),"-","")
 .S PELE=$TR($$PELE^W3L(N,GL),"-","")
 .I $L(TELB)>6 S ^LKHAT(TELB)=N
 .I $L(TELA)>6 S ^LKHAT(TELA)=N
 .I $L(PELE)>6 S ^LKHAT(PELE)=N
 .I $$IR^W3L(N,GL)["`""z" S $P(@GL@(N,1),"*",13)="aia` lz"
 .I $$IR^W3L(N,GL)["b""x" S $P(@GL@(N,1),"*",13)="ob znx"
 .I $$IR^W3L(N,GL)["mizrab" S $P(@GL@(N,1),"*",13)="mizrab"
 .I $$IR^W3L(N,GL)["dilvxd" S $P(@GL@(N,1),"*",13)="dilvxd"
 .I $$IR^W3L(N,GL)["eti" S $P(@GL@(N,1),"*",13)="eti"
 .I $$IR^W3L(N,GL)["wxa ipa" S $P(@GL@(N,1),"*",13)="wxa ipa"
 Q
