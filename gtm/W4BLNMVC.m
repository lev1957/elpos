W4BLNMVC(CD,QN) ; [ 16.06.21 19:38 ] [ 31.08.18 13:05 ] [ 22.07.15 13:59 ] 
 N (JB,%ARG,%REM,CD,QN)
 I $G(CD)="" Q ""
 I $L($$BELONG11^W4TSF(CD,$G(QN))) Q 11
 ;
 S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("W4MVCAH")@(N)) Q:N=""  D  Q:$G(OK)
 .S A=$G(^(N,1))
 .S SET=$P(A,"\") Q:'SET
 .I $D(@$$^W4GL("P1SETM")@(SET,CD)) S OK="1A"
 ;
 I OK Q OK
 ;
 N N S N="" F  S N=$O(@$$^W4GL("W4MVC1")@(N)) Q:N=""  D  Q:$G(OK)
 .S A=$G(^(N,1))
 .S SET=$P(A,"\") Q:'SET
 .I $D(@$$^W4GL("P1SETM")@(SET,CD)) S OK="1"
 ;
 Q OK
 ;
 ;
SMB(PAR) ;
 I $G(PAR)="" Q ""
 N SMB S SMB=""
 I $L(PAR),$D(@$$^W4GL("PRTBH")@(PAR)) S SMB="*"
 I $L(PAR),$$NOKFLMVC^W4PRM,$$W4BLNMVC(PAR) S SMB="*"
 Q SMB
 
 
 
