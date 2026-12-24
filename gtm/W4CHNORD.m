W4CHNORD(HZ) ; [ 18.12.25 15:08 ] [ 
 N (JB,%ARG,HZ)
 S OK=0
 S TMPORDO=$$^W4MAIN("TMPORDO") K @TMPORDO
 S TMPORD=$$^W4TMPORD
 ;
 S OKORD=$$^W4GETHZ(HZ,TMPORDO)
 I 'OKORD G END
 ;
 S HDO=$G(@TMPORDO) 
 S HD=$G(@TMPORD)
 F I=1:1:7 I $P(HDO,"~",I)'=$P(HD,"~",I) S OK=1 Q
 I OK G END
 F I=8:1:11 I +$P(HDO,"~",I)'=+$P(HD,"~",I) S OK=1 Q
 I OK G END 
 ;
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D  Q:OK
 .S A=$G(^(N))
 .S B=$G(@TMPORDO@(N))
 .F I=1:1:3,7 I $P(A,"~",I)'=$P(B,"~",I) S OK=1 Q
 .F I=4,5 I +$P(A,"~",I)'=+$P(B,"~",I) S OK=1 Q
 ;
 I OK G END
 ;
 S N="" F  S N=$O(@TMPORDO@(N)) Q:N=""  I N D  Q:OK
 .S A=$G(^(N))
 .S B=$G(@TMPORD@(N))
 .F I=1:1:3,7 I $P(A,"~",I)'=$P(B,"~",I) S OK=1 Q
 .F I=4,5 I +$P(A,"~",I)'=+$P(B,"~",I) S OK=1 Q
 ;
END K @TMPORDO
 Q OK
 
 
 
