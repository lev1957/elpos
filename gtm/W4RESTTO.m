W4RESTTO(HZM,JB) ; [ 29.12.21 08:17 ] [ 18.03.19 14:19 ] [ 04.05.16 08:44 ] 
 N (JB,%ARG,%REM,HZM) ;
 S TO0="^[$$^W3MAIN]TMPORD0(JB)"
 D TMPORD
 K @TO0
 ;
 S K=0
 F I=1:1 Q:'$D(@$$^W4GL("P1HZ0")@(I))  D
 .S A=$G(^(I))
 .S PAR=$P(A,"\")
 .I $$BSL^W4PRM,PAR=$$PAR^WBPRM!(PAR=$$PARBON^WBPRM)!(PAR=$$PARNKD^WBPRM) Q
 .S K=K+1
 ;
 S LI0=K
 S LI=$O(@$$^W4ORD@(HZM,99999),-1)
 I LI<(LI0-2) D
 .M @$$^W4GL("P1HZER")@(HZM)=@$$^W4ORD@(HZM)
 .S @$$^W4GL("P1HZER")@(HZM,"RESTTO")=$ZD($H,"DD.MM.YY  24:60")
 .M @$$^W4ORD@(HZM)=@$$^W4GL("P1HZ0")@(HZM)
 .K @$$^W4ORD@(HZM,"S")
 ;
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
 ..I '$$WAS(A) Q
 ..I $$COMP(A0,A) D
 ...S M0(N0)=N,M(N)=N0,OK=1
 ;
 D CLEAR
 ;
 N TON S TON="^[$$^W3MAIN]TMPORDN" K @TON
 ;
 S LIN=0
 S N0="" F  S N0=$O(@TO0@(N0)) Q:N0=""  I N0 D
 .S A0=$G(^(N0))
 .I '$$LV0(A0) Q
 .
 .I $D(M0(N0)) D  Q
 ..S LIN=LIN+1
 ..M @TON@(LIN)=@TMPORD@(M0(N0))
 ..D ^W4SRVTO(TMPORD,M0(N0),TON,LIN)
 ..N N1 S N1=M0(N0) F  S N1=$O(@TMPORD@(N1)) Q:N1=""  Q:$$LV0($G(^(N1)))  I N1 D
 ...S LIN=LIN+1
 ...M @TON@(LIN)=@TMPORD@(N1)
 ...D ^W4SRVTO(TMPORD,N1,TON,LIN)
 .
 .S LIN=LIN+1
 .M @TON@(LIN)=@TO0@(N0)
 .D ^W4SRVTO(TO0,N0,TON,LIN)
 .
 .N N1 S N1=N0 F  S N1=$O(@TO0@(N1)) Q:N1=""  Q:$$LV0($G(^(N1)))  I N1 D
 ..S LIN=LIN+1
 ..M @TON@(LIN)=@TO0@(N1)
 ..D ^W4SRVTO(TO0,N1,TON,LIN)
 ;
 N LIN S LIN=$O(@TON@(99999),-1)
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  S A=$G(^(N)) I N,$$LV0(A),'$$WAS(A) D
 .S LIN=LIN+1
 .S @TON@(LIN)=$G(@TMPORD@(N))
 .D ^W4SRVTO(TMPORD,N,TON,LIN)
 .N N1 S N1=N F  S N1=$O(@TMPORD@(N1)) Q:N1=""  Q:$$LV0($G(^(N1)))  I N1 D
 ..S LIN=LIN+1
 ..S @TON@(LIN)=$G(@TMPORD@(N1))
 ..D ^W4SRVTO(TMPORD,N1,TON,LIN)
 .
 ;
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  D
 .I N K ^(N) Q
 .F II="BIT","MRG","ST","HNHP","MVFROM","MVTO","HNH","TOAI","TS","FROM" D
 ..I N=II K ^(N)
 ;
 S N="" F  S N=$O(@TON@(N)) Q:N=""  M @TMPORD@(N)=@TON@(N)
 K @TO0,@TON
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
 .I $$WAS(A),'$D(M(N)) D
 ..I $D(@TMPORD@("BIT",N)) D CLRHZ(N) Q
 ..I $D(@TMPORD@("MRG",N)) D CLRHZ(N) Q
 ..I $D(@TMPORD@("MVTO",N)) D CLRHZ(N) Q
 ..K @TMPORD@(N) S ER=1
 ..N N1 S N1=N F  S N1=$O(@TMPORD@(N1)) Q:'N1  Q:$$LV0(^(N1))  K ^(N1)
 ;
 I 'ER K ^[$$^W3MAIN]TMPORDERR(HZM)
 Q
 ;
CLRHZ(N) ;
 S $P(@TMPORD@(N),"~",13)=""
 Q
 ;
SEDER ;
 N TMP S TMP="^[$$^W3MAIN]TMPORDT" K @TMP
 S N="",I=0 F  S N=$O(@TMPORD@(N)) Q:N=""  I N D
 .S I=I+1 S @TMP@(I)=$G(@TMPORD@(N)) K @TMPORD@(N)
 ;
 M @TMPORD=@TMP K @TMP
 Q
 ;
REPEAT(STAM) ;
 Q 0
 ;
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
 N CDA S CDA=$$CD^W3HZMST(A)
 N CDB S CDB=$$CD^W3HZMST(B)
 I $$LV0(A),$$LV0(B),CDB,CDB=$G(@$$^W4PRM@("TOAICD")),$G(N),$P($G(@TMPORD@("TOAI",N)),"~")=CDA Q 1
 I $P(A,"~",1,5)=$P(B,"~",1,5) Q 1
 Q 0
 ;
WAS(A) ;
 I $P(A,"~",13)="HZ" Q 1
 Q 0
 
 
 
 
 
