W4RESTTO(HZM,JB) ; [ 24.05.15 14:23 ] [ 17.04.15 11:46 ] [ 16.04.15 20:04 ]
 N (JB,%ARG,%REM,HZM) ;
 S TO0="^[$$^W3MAIN]TMPORD0(JB)"
 D TMPORD
 K @TO0
 I '$$^W4GETHZ(HZM,TO0) Q
 ;
 K M0,M,NOM
 S N=""
 S LASTI0=$$LASTI0^W3HZMST(JB,TO0)
 ;
 S N0="" F  S N0=$O(@TO0@(N0)) Q:N0=""  I N0 D
 .S A0=$G(^(N0))
 .I '$$LV0(A0) Q
 .S OK=0
 .
 .S N=$O(M(99999),-1)
 .F  S N=$O(@TMPORD@(N)) Q:N=""  I N D  Q:OK
 ..S A=$G(^(N)) I '$$LV0(A) Q
 ..I $$COMP(A0,A) S M0(N0)=N,M(N)=N0,OK=1
 ;
 ;
 S N0="" F  S N0=$O(@TO0@(N0)) Q:N0=""  I N0 D
 .S A0=$G(^(N0))
 .I '$$LV0(A0) Q
 .I $D(M0(N0)) Q
 .S END=0
 .
 .S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D  Q:END
 ..S A=$G(^(N)) I '$$LV0(A) Q
 ..I $G(M(N))'<N0 S END=1
 .;
 .I N="" S N=$O(@TMPORD@(99999),-1)+1
 .;
 .D ADD^%L1GSEQ(TMPORD,N,A0,1)
 .S @TMPORD@("RESTTO",N)=$H
 .S NN=N,END=0
 .
 .S N1=N0 F  S N1=$O(@TO0@(N1)) Q:N1=""  I N1 D  Q:END
 ..S A1=$G(^(N1)) I $$LV0(A1) S END=1 Q
 ..S NN=NN+1
 ..D ADD^%L1GSEQ(TMPORD,NN,A1,1)
 ..S @TMPORD@("RESTTO",NN)=$H
 ;
 K @TO0
 Q
 ;
 ;
LV0(A) ;
 I $P(A,"~")=0 Q 1
 Q 0
 ;
 ;
CLEAR ;
 D TMPORD
 N I,N,ER,A S ER=0
 M ^[$$^W3MAIN]TMPORDERR(HZM)=@TMPORD
 ;
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  S A=$G(^(N)) I N,$$LV0(A) D
 .I $P(A,"~",13)="HZ",'$D(M(N)) D
 ..I $D(@TMPORD@("ST",N)) Q
 ..I $D(@TMPORD@("BIT",N)) Q
 ..I $D(@TMPORD@("MRG",N)) Q
 ..I $D(@TMPORD@("MVTO",N)) Q
 ..K @TMPORD@(N) S ER=1
 ..N N1 S N1=N F  S N1=$O(@TMPORD@(N1)) Q:'N1  Q:$$LV0(^(N1))  K ^(N1)
 ;
 I 'ER K ^[$$^W3MAIN]TMPORDERR(HZM) Q
 ;
 N TMP S TMP="^[$$^W3MAIN]TMPORDT" K @TMP
 S N="",I=0 F  S N=$O(@TMPORD@(N)) Q:N=""  I N D
 .S I=I+1 S @TMP@(I)=@TMPORD@(N) K @TMPORD@(N)
 ;
 M @TMPORD=@TMP K @TMP
 Q
 ;
REPEAT(STAM) ;
 D TMPORD
 N OK S OK=0
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  S A=$G(^(N)) I N,$$LV0(A) D  Q:OK
 .S N1=N+2
 .F  S N1=$O(@TMPORD@(N1)) Q:N1=""  S A1=$G(^(N1)) I N1,$$LV0(A1) D  Q:OK
 ..Q:'$$COMP(A1,A)
 ..I '$$EQCHILD(N,N1) Q
 ..S NX0=$$NEXT0^W3HZMST(JB,N) Q:'NX0
 ..S NX1=$$NEXT0^W3HZMST(JB,N1) Q:'NX1
 ..S B=$G(@TMPORD@(NX0))
 ..S B1=$G(@TMPORD@(NX1))
 ..Q:'$$COMP(B1,B)
 ..I '$$EQCHILD(NX0,NX1) Q
 ..S NX01=$$NEXT0^W3HZMST(JB,NX0) Q:'NX01
 ..S NX11=$$NEXT0^W3HZMST(JB,NX1) Q:'NX11
 ..S C=$G(@TMPORD@(NX01))
 ..S C1=$G(@TMPORD@(NX11))
 ..Q:'$$COMP(C1,C)
 ..I '$$EQCHILD(NX01,NX11) Q
 ..S OK=1
 Q OK
 ;
TMPORD ;
 S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
 ;
EQCHILD(IND1,IND2) ;
 N IND,A,B S OK=1
 S IND=IND1,IND11=IND2
 F  S IND=$O(@TMPORD@(IND)) Q:IND=""  I IND S A=$G(^(IND)) Q:$$LV0(A)  I '$$CDA(A) D
EQCH1 .S IND11=$O(@TMPORD@(IND11)) I IND11="" S OK=0 Q
 .S B=$G(@TMPORD@(IND11)) I $$LV0(B) S OK=0 Q
 .I $$CDA(B) G EQCH1
 .I '$$COMP(A,B) S OK=0 Q
 Q OK
 ;
CDA(A) ;
 Q $$CDA^W3HZMST(A)
 ;
COMP(A,B) ;
 I $P(A,"~",1,5)=$P(B,"~",1,5) Q 1
 Q 0
