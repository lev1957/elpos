W4BDKCB ; [ 18.05.18 09:15 ] [ 17.05.18 21:37 ] [ 
 N (JB,%ARG,%REM)
 S KLCB=$$^W4GL("KLIN")_"(""CB"")"
 S BG=0
 S DTS=$$^%L1DC("310118",3)
 S NOM="" F  S NOM=$O(^TRANL(NOM)) Q:NOM=""  D  Q:BG
 .S N="" F  S N=$O(^TRANL(NOM,901,N)) Q:N=""  D  Q:BG
 ..S A=$G(^(N))
 ..I $P(A,"~",3)'<DTS S BG=NOM
 ;
 K ^NOSND
 S N="" F  S N=$O(@KLCB@(N)) Q:N=""  D
 .W N,!
 .S STRING=$G(^(N))
 .I $D(@$$^W4GL("KLF")@(STRING,"CBV")) D
 ..S N1="" F  S N1=$O(@$$^W4GL("KLF")@(STRING,"CBV",N1)) Q:N1=""  D
 ...S S21=$G(@$$^W4GL("KLF")@(STRING,"CBV",N1))
 ...S N2="" F  S N2=$O(@$$^W4GL("KLF")@(STRING,"CBV",N1,N2)) Q:N2=""  I N2 D
 ....I '$D(^(N2,"TRAN")) D
 .....S S21=$G(@$$^W4GL("KLF")@(STRING,"CBV",N1,N2))
 .....S CARD=$P(S21,"*",2)
 .....S SUM=$P(S21,"*",6)
 .....S NOM=$P($P(S21,"*",3),"-",3)
 .....S HD=$G(@$$^W4GL("KLF")@(STRING,"CB",N1))
 .....S DAT=$P(HD,"\",4)
 .....I '$$FIND(DAT,NOM,SUM,CARD) S ^NOSND(N1,N2)=SUM_"^"_DAT
 Q
 ;
FIND(DAT,NP,SUM,CARD) ;
 N (JB,BG,DAT,NP,SUM,CARD)
 N DTS S DTS=$$^%L1DC(DAT,4)
 N OK S OK=0
 S NOM=BG-1 F  S NOM=$O(^TRANL(NOM)) Q:NOM=""  D  Q:OK
 .S N="" F  S N=$O(^TRANL(NOM,901,N)) Q:N=""  D  Q:OK
 ..S A=$G(^(N))
 ..I $P(A,"~",3)<(DTS-3)!($P(A,"~",3)>(DTS+3)) Q
 ..I +$E(A,4,6)=+NP,+$E(A,13,19)=(SUM*100),A[CARD S OK=1
 Q OK
 ;
SEND ; 
 S N1="" F  S N1=$O(^NOSND(N1)) Q:N1=""  D
 .S N2="" F  S N2=$O(^NOSND(N1,N2)) Q:N2=""  D
 ..W "CB="_N1_"  N2="_N2_"  "_^(N2)
 ..S STRING=$G(^KLIN("CB",N1)) Q:STRING=""
 ..S S21=$G(^KLF(STRING,"CBV",N1,N2)) Q:S21=""
 ..S STRIN=$$^W4S212IN(S21)
 ..S %ARG("AUTHNO")=1
 ..S A=$$INOUT^W4PAYCA(STRIN)
 ..S ER=$P(A,"~"),STA=$P(A,"~",2),S21=""
 ..S SOUT=$P(A,"~",4),TRAN=$P(A,"~",5)
 ..W "  -- STA="_STA,!
 ..S $P(^NOSND(N1,N2),"^",3)=STA Q:STA
 ..S ST=$$^W4TRAN(SOUT,TRAN)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
