W3DEL(PAR) ; [ 03.06.14 10:25 ] [ 08.05.09 18:22 ] [ 09.04.09 17:28 ]
  N N
  S N="" F  S N=$O(@$$^W4GL("P1SETA")@(N)) Q:N=""  D
  .K @$$^W4GL("P1SETA")@(N,PAR)
  K @$$^W4GL("P1SETAI")@(PAR)
  ;
  S N="" F  S N=$O(@$$^W4GL("P1SETP")@(N)) Q:N=""  D
  .K @$$^W4GL("P1SETP")@(N,PAR)
  K @$$^W4GL("P1SETPI")@(PAR)
  ;
  S N="" F  S N=$O(@$$^W4GL("P1EZI")@(N)) Q:N=""  K @$$^W4GL("P1EZI")@(N,PAR)
  ;
  K @$$^W4GL("P1EZ")@(PAR) ;;,@$$^W4GL("P1EZK")@(PAR)
  ;
  S N="" F  S N=$O(@$$^W4GL("P1EZR")@(N)) Q:N=""  K @$$^W4GL("P1EZR")@(N,PAR)
  ;
  K @$$^W4GL("P1EZRI")@(PAR)
  ;
  S N="" F  S N=$O(@$$^W4GL("P1SETM")@(N)) Q:N=""  K @$$^W4GL("P1SETM")@(N,PAR)
  S N="" F  S N=$O(@$$^W4GL("PARLKH")@(N)) Q:N=""  K @$$^W4GL("PARLKH")@(N,PAR)
  S N="" F  S N=$O(@$$^W4GL("PARSLK")@(N)) Q:N=""  K @$$^W4GL("PARSLK")@(N,PAR)
  S N="" F  S N=$O(@$$^W4GL("PARSHA")@(N)) Q:N=""  K @$$^W4GL("PARSHA")@(N,PAR)
  ;
  K @$$^W4GL("P1EZP")@(PAR)
  ;
  S N="" F  S N=$O(@$$^W4GL("P1SET")@(N)) Q:N=""  K @$$^W4GL("P1SET")@(N,PAR)
  ;
  K @$$^W4GL("P1EZA")@(PAR)
  K @$$^W4GL("P1EZT")@(PAR)
  K @$$^W4GL("P1EZI")@(PAR)
  K @$$^W4GL("P1EZR")@(PAR)
  K @$$^W4GL("P1EZH")@(PAR)
  ;
  K @$$^W4GL("L1TIP")@("MTK",PAR)
  ;
  S @$$^W4GL("PARPROT")@(+$H,$$IND($H))=PAR_"\-\"_$G(MNL)_"\"_$G(@$$^W4GL("PAR")@(PAR))
  S @$$^W4GL("PARPROT1")@(PAR,+$H_$TR($J($P($H,",",2),5)," ",0))=PAR_"\-\"_$G(MNL)_"\"_$G(@$$^W4GL("PAR")@(PAR))
  ;
  N N,N1,I S N="" F  S N=$O(@$$^W4GL("P1TFRA")@(N)) Q:N=""  D
  .S N1="" F  S N1=$O(@$$^W4GL("P1TFRA")@(N,N1)) Q:N1=""  D
  ..S N2="",I=0 F  S N2=$O(@$$^W4GL("P1TFRA")@(N,N1,N2)) Q:N2=""  D
  ...S I=I+1 I $P($G(^(N2)),"\")=PAR D
  ....D DEL^%L1GSEQ($$^W4GL("P1TFRA")_"(N,N1)",I)
  ;
  K @$$^W4GL("P1TFRI")@(PAR)
  ;
  N STRING,FILE S FILE=$$^W4GL("PAR"),RZD="**",STRING=PAR
  D KF^%L1SCSV K @$$^W4GL("PAR")@(PAR)
  ;
  Q
  ;
  ;
IND(H) ;
  N I,TM,HHH S HHH=+H
  S TM=$TR($J($P(H,",",2),5)," ",0)
  F I=1:1 S IND=TM_$TR($J(I,5)," ",0) Q:'$D(^PARPROT(HHH,IND))
  Q IND
