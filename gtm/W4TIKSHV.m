W4TIKSHV ; [ 08.05.25 05:49 ] [ 
 N (JB,%ARG)
 S N=""  F  S N=$O(^DUMP(N)) Q:N=""  D
 .S A=$G(^(N))
 .S DAT=$P(A,"|",7)
 .S TIM=$P(A,"|",6)
 .I '$P(A,"|",2),'$P(A,"|",3) Q
 .S TIM=TIM*3600+($P(TIM,":",2)*60)
 .S IND=$$^%L1DC(DAT,3)_$TR($J(TIM,5)," ",0)_1
 .;;I '$D(^DUMP1(IND)) W "ERR1: N="_N_" IND="_IND,! Q
 .;;I $G(^DUMP1(IND))'=N W "ERR2: N="_N_" IND="_IND_" N1="_$G(^DUMP1(IND)),!
 .I '$D(^DUMP1(IND)) S ^DUMP1(IND)=N Q
 .I $G(^DUMP1(IND))'=N S ^DUMP1(IND)=N
 ;
 ;
 S TRANL="^TRANL"
 S N="" F  S N=$O(^TRANL("ASM",N)) Q:N=""  D
 .S A=$G(^(N)) 
 .S ND=$P(A,"^")
 .S LI=$P(A,"^",2)
 .S DA=$G(^DUMP(ND)) Q:DA=""
 .S HOV=$P(DA,"|",3)
 .S ZIK=$P(DA,"|",2)
 .S DAT=$P(DA,"|",7)
 .S TIME=$P(DA,"|",6)
 .S ASM=$P(DA,"|",5)
 .I ('HOV&'ZIK)!'ASM Q
 .S TM=TIME*3600+($P(TIME,":",2)*60)
 .S HH=$$^%L1DC(DAT,3)_","_TM
 .S @TRANL@(LI)=HH_"^"_$G(HOV)_"^"_$G(HOVI)_"^"_$G(ZIK)_"^"_$G(ZIKI)
 .S $P(@TRANL@(LI),"^",10)=ASM
 .S $P(@TRANL@(LI),"^",11)=DAT_" "_TIME
 .S $P(@TRANL@(LI),"^",12)=$G(@$$^W4PRM@("ASH","MASOF"))
 .S $P(@TRANL@(LI),"^",15)=ND
 Q
 
