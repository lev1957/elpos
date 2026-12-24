W4COMP ; [ 29.12.21 07:18 ] [ 14.06.16 07:09 ] [ 19.11.08 08:42 ] 
 N (JB,%REM,HZM)
IRN S N="" F  S N=$O(@$$^W4THZ1@(N)) Q:N=""  S A=$G(^(N)) I A'["\@@" D
 .F J=4,6,7 S $P(@$$^W4THZ1@(N),"\",J)=$J($P(A,"\",J),2,2)
 .S N1="" F  S N1=$O(@$$^W4THZ1@(N,N1)) Q:N1=""  D
 ..I N1'["A-" S $P(^(N1),"\",2)=$J($P(^(N1),"\",2),2,2)
 ;
 S GLI=$$BG^W4THZ1_"I)"
 S GLJ=$$BG^W4THZ1_"J)"
 S I="" F  S I=$O(@GLI) Q:I=""  I I?1N.N D
 .S AA=$G(^(I))
 .Q:$P(AA,"\",$L(AA,"\"))["@@"
 .Q:$$^W4AHP(AA)
 .
 .S ST=$P(AA,"\",1,4)_$P(AA,"\",8)
 .S OK=0
 .K MT,MTT
 .
 .S N="" F  S N=$O(@GLI@(N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S $P(A,"\",$S(N["A-":2,1:3))=$J($P(A,"\",$S(N["A-":2,1:3)),2,2)
 ..S MT(N_"\"_A)=""
 ..S N1="" F  S N1=$O(@GLI@(N,N1)) Q:N1=""  D
 ...S A1=$G(^(N1))
 ...S $P(A1,"\",3)=$J($P(A1,"\",3),2,2)
 ...S MTT(N_"\"_N1_"\"_A1)=""
 .
 .S J=I F  S J=$O(@GLJ) Q:J=""  I J?1N.N D
 ..S AA1=$G(^(J))
 ..Q:$P(AA1,"\",$L(AA1,"\"))["@@"
 ..Q:$$^W4AHP(AA1)
 ..K MT1,MTT1
 ..S ST1=$P(AA1,"\",1,4)_$P(AA1,"\",8)
 ..S KF=1 I $P(AA1,"\",5) S KF=$J($P(AA,"\",5)/$P(AA1,"\",5),3,3)
 ..I ST1'=ST Q
 ..
 ..S N="" F  S N=$O(@GLJ@(N)) Q:N=""  D
 ...S A=$G(^(N))
 ...S IND1=N_"\"_A
 ...S PS=4 I N["A-" S PS=3
 ...S $P(IND1,"\",PS)=$J($P(IND1,"\",PS)*KF,2,2)
 ...S MT1(IND1)=""
 ...
 ...S N1="" F  S N1=$O(@GLJ@(N,N1)) Q:N1=""  D
 ....S A1=$G(^(N1))
 ....S IND2=N_"\"_N1_"\"_A1,PS=5
 ....S $P(IND2,"\",PS)=$J($P(IND2,"\",PS)*KF,2,2)
 ....S MTT1(IND2)=""
 ..
 ..S OK1=1
 ..S NN="" F  S NN=$O(MT(NN))  Q:NN=""  I '$D(MT1(NN)) S OK1=0 Q
 ..Q:'OK1  S OK2=1
 ..S NN="" F  S NN=$O(MTT(NN))  Q:NN=""  I '$D(MTT1(NN)) S OK2=0 Q
 ..Q:'OK2
 ..S OK1=1
 ..S NN="" F  S NN=$O(MT1(NN))  Q:NN=""  I '$D(MT(NN)) S OK1=0 Q
 ..Q:'OK1  S OK2=1
 ..S NN="" F  S NN=$O(MTT1(NN))  Q:NN=""  I '$D(MTT(NN)) S OK2=0 Q
 ..Q:'OK2
 ..I $$^W4AHP($G(@$$^W4THZ1@(I+1)))!$$^W4AHP($G(@$$^W4THZ1@(J+1))),$$AH^W4AHP($G(@$$^W4THZ1@(I+1)))'=$$AH^W4AHP($G(@$$^W4THZ1@(J+1))) Q
 ..; -------------------  SAME  -------------------
 ..F JJ=5,6,7 D
 ...S $P(@GLI,"\",JJ)=$P($G(@GLI),"\",JJ)+$P($G(@GLJ),"\",JJ)
 ..S N="" F  S N=$O(@GLI@(N)) Q:N=""  D
 ...S PQ=3 I N["A-" S PQ=2
 ...S $P(@GLI@(N),"\",PQ)=$P($G(@GLI@(N)),"\",PQ)+$P($G(@GLJ@(N)),"\",PQ)
 ...S PQ1=3
 ...S N1="" F  S N1=$O(@GLI@(N,N1)) Q:N1=""  I $P(^(N1),"\") D
 ....S $P(@GLI@(N,N1),"\",PQ1)=$P($G(@GLI@(N,N1)),"\",PQ1)+$P($G(@GLJ@(N,N1)),"\",PQ1)
 ..K @$$^W4THZ1@(J)
 ;
 K @$$^W4MAIN("THZ2") S I=0
 S N="" F  S N=$O(@$$^W4THZ1@(N)) Q:N=""  I N?1N.N D
 .S I=I+1 M @$$^W4MAIN("THZ2")@(I)=@$$^W4THZ1@(N) K @$$^W4THZ1@(N)
 M @$$^W4THZ1=@$$^W4MAIN("THZ2") K @$$^W4MAIN("THZ2")
 ;
 D COMP3
 ;
 I $G(@$$^W4PRM@("HZRKZ"))=2 S OK=0 D  D COMP3 ; IHUD AI
 .N GLI,GLJ
 .S GLI=$$BG^W4THZ1_"I)"
 .S GLJ=$$BG^W4THZ1_"J)"
 .S I="" F  S I=$O(@GLI) Q:I=""  I I?1N.N D
 ..S AA=$G(^(I))
 ..Q:$P(AA,"\",$L(AA,"\"))["@@"
 ..Q:$$^W4AHP(AA)
 ..N PAR S PAR=$P(AA,"\") Q:PAR?.P
 ..I '$D(@$$^W4GL("P1EZT")@(PAR)),'$D(@$$^W4GL("P1EZA")@(PAR)) Q
 ..
 ..S ST=$P(AA,"\",1,4)_$P(AA,"\",8)
 ..
 ..S J=I F  S J=$O(@GLJ) Q:J=""  I J?1N.N D
 ...S AA1=$G(^(J))
 ...Q:$P(AA1,"\",$L(AA1,"\"))["@@"
 ...Q:$$^W4AHP(AA1)
 ...S ST1=$P(AA1,"\",1,4)_$P(AA1,"\",8)
 ...I ST1'=ST Q
 ...
 ...F JJ=5,6,7 D
 ....S $P(@GLI,"\",JJ)=$P($G(@GLI),"\",JJ)+$P($G(@GLJ),"\",JJ)
 ...S OK=1
 ...S N1="" F  S N1=$O(@GLJ@(N1)) Q:N1=""  D
 ....I '$D(@GLI@(N1)) M @GLI@(N1)=@GLJ@(N1) Q
 ....S POSC=$S(N1["A-":2,1:3),POSH=POSC+1
 ....
 ....I $D(@GLI@(N1))<10,$D(@GLJ@(N1))<10 D  Q
 .....N A,B S A=$G(@GLI@(N1)),B=$G(@GLJ@(N1))
 .....
 .....I $P(A,"\")_$P(A,"\",4)=($P(B,"\")_$P(B,"\",4)) D  Q
 ......S $P(@GLI@(N1),"\",POSC)=$P(@GLI@(N1),"\",POSC)+$P(@GLJ@(N1),"\",POSC)
 .....
 .....S $P(@GLI@(N1),"\",POSC)=$P(@GLI@(N1),"\",POSC)+$P(@GLJ@(N1),"\",POSC)
 .....S @GLI@(N1,1)=N1_"\"_$P(A,"\")_"\"_$P(A,"\",POSC)_"\\\"_$P(A,"\",POSH)
 .....S @GLI@(N1,2)=N1_"\"_$P(B,"\")_"\"_$P(B,"\",POSC)_"\\\"_$P(B,"\",POSH)
 .....S $P(@GLI@(N1),"\",POSH)="<F9> - hxtl"
 ....
 ....I $D(@GLI@(N1))<10,$D(@GLJ@(N1))>9 D  Q
 .....S $P(@GLI@(N1),"\",POSC)=$P(@GLI@(N1),"\",POSC)+$P(@GLJ@(N1),"\",POSC)
 .....S @GLI@(N1,1)=N1_"\"_$P(A,"\")_"\"_$P(A,"\",POSC)_"\\\"_$P(A,"\",POSH)
 .....F II=1:1 Q:'$D(@GLJ@(N1,II))  D
 ......S @GLI@(N1,II+1)=$G(@GLJ@(N1,II))
 .....S $P(@GLI@(N1),"\",POSH)="<F9> - hxtl"
 ....
 ....I $D(@GLI@(N1))>9,$D(@GLJ@(N1))<10 D  Q
 .....S $P(@GLI@(N1),"\",POSC)=$P(@GLI@(N1),"\",POSC)+$P(@GLJ@(N1),"\",POSC)
 .....N LAST S LAST=$O(@GLI@(N1,9999),-1)+1
 .....S @GLI@(N1,LAST)=N1_"\"_$P(B,"\")_"\"_$P(B,"\",POSC)_"\\\"_$P(B,"\",POSH)
 ....
 ....I $D(@GLI@(N1))>9,$D(@GLJ@(N1))>9 D  Q
 .....S $P(@GLI@(N1),"\",POSC)=$P(@GLI@(N1),"\",POSC)+$P(@GLJ@(N1),"\",POSC)
 .....N LAST S LAST=$O(@GLI@(N1,9999),-1)+1
 .....F II=1:1 Q:'$D(@GLJ@(N1,II))  D
 ......S @GLI@(N1,II+LAST-1)=$G(@GLJ@(N1,II))
 ...K @GLJ
 Q
COMP3 ;
 N I,II,N,N1,N2,A,B
 S I="" F  S I=$O(@$$^W4THZ1@(I)) Q:I=""  D
 .S N="" F  S N=$O(@$$^W4THZ1@(I,N)) Q:N=""  D
 ..S N1="" F  S N1=$O(@$$^W4THZ1@(I,N,N1)) Q:N1=""  S A=$G(^(N1)) I $P(A,"\"),A'["\@@" D
 ...S N2=N1 F  S N2=$O(@$$^W4THZ1@(I,N,N2)) Q:N2=""  S B=$G(^(N2)) D
 ....I B=A D
 .....S $P(@$$^W4THZ1@(I,N,N1),"\",3)=$P(A,"\",3)+$P(B,"\",3)
 .....K @$$^W4THZ1@(I,N,N2)
 ;
 K @$$^W4MAIN("THZ2")
 S II=0,I2=0
 S I="" F  S I=$O(@$$^W4THZ1@(I)) Q:I=""  D
 .S I2=I2+1
 .S @$$^W4MAIN("THZ2")@(I2)=$G(@$$^W4THZ1@(I))
 .S N="" F  S N=$O(@$$^W4THZ1@(I,N)) Q:N=""  D
 ..S @$$^W4MAIN("THZ2")@(I2,N)=$G(@$$^W4THZ1@(I,N))
 ..S N1="" F  S N1=$O(@$$^W4THZ1@(I,N,N1)) Q:N1=""  D
 ...S II=II+1,@$$^W4MAIN("THZ2")@(I2,N,II)=$G(@$$^W4THZ1@(I,N,N1))
 ;
 K @$$^W4THZ1 M @$$^W4THZ1=@$$^W4MAIN("THZ2")
 K @$$^W4MAIN("THZ2")
 Q
 
 
 
 
 
