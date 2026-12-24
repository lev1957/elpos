W4DATL(COD) ; [ 24.02.25 15:22 ] [ 27.03.16 22:16 ] [ 20.09.15 11:41 ] 
 S COD=$$DOP^W4NAME(COD)
 N DTL,END S DTL="",END=0
 N L F L=$H+10:-1:$H-3000 S DTL=$ZD(L,"YYMMDD") D  Q:END
 .I $D(@$$^W4GL("FILE")@(COD,DTL)) D
 ..N N S N="" F  S N=$O(@$$^W4GL("FILE")@(COD,DTL,N)) Q:N=""  D  Q:END
 ...I N,$G(^(N))="I"!($G(^(N))="O") S END=1
 I L<50001 Q ""
 Q DTL
 ;
TML(COD) ;
 N DTL S DTL=$$W4DATL(COD) I DTL="" Q ""
 N TM S TM="" F  S TM=$O(@$$^W4GL("FILE")@(COD,DTL,TM),-1) Q:TM=""  Q:$G(^(TM))="I"!($G(^(TM))="O")
 Q TM
 ;
CIO(COD) ;
 N DTL,TML
 S DTL=$$W4DATL(COD) I DTL="" Q ""
 S TML=$$TML(COD) I TML="" Q ""
 Q $G(@$$^W4GL("FILE")@(COD,DTL,TML))
 ;
TIKCIO(COD) ;
 N CIO S CIO=$$CIO(COD)
 S @$$^W4GL("FILE")@(COD,"CIO")=CIO
 I $$TEAV^W4PRM D
 .N KVZ,SL,RES
 .S KVZ=$$KVZ^W4LEVPR(COD) Q:'KVZ
 .S SL=$$SLKV^W4LEVPR($G(KVZ)) Q:'SL
 .S RES=$$SNDCLK2TV^W4CLKVW(COD,CIO)
 Q
 ;
ALLCIO ;
 S N="" F  S N=$O(@$$^W4GL("FILE")@(N)) Q:N=""  D TIKCIO(N)
 Q
 
 
 
 
 
 
