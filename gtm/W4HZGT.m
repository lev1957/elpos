W4HZGT(HZM) ; GET HAZMANA (P1HZ --> THZ($P))                 [ 09.02.21 11:20 ] [ 14.09.18 17:39 ] [ 15.04.18 10:54 ] 
GET Q:'HZM
 N I,L,MAC1,MAC2,%FNAME
 K @$$^W4MAIN("THZ"),@$$^W4MAIN("THZ1") S %FNAME="HZM"
 S MAC1=$$^W4ORD_"(HZM)",MAC2=$$^W4THZ D ^%S1GC1
 ;
 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .K @$$^W4THZ@(I)
 .S MAC1=$$^W4ORD_"(HZM,I)",MAC2=$$BG^W4THZ1_"I)" D ^%S1GC1
 ;
 I '$D(HZSCR) D ^W4IN
 ;
 ;;D ^W4SETHN1(HZM)
 ;
 D GA^W4SCREF(HZSCR,$$^W4ORD_"(HZM)")
 S SHUL1=SHUL+ODEF+ODEFTL
 ;
 S OTL="" I 'ODEF,ODEFTL S ODEF=ODEFTL,OTL="yelz"
 S NMB1=$$^W4NMTB(NMB)
 ;
 ;;I $G(@$$^W4PRM@("HNH")) S HNHAH=""
 I 'HNHAH,HNH S HNHAH=""
 ;
 I $$^W4MSL(NMB) D
 .S MSD=$P($G(@$$^W4ORD@(HZM,"HR2")),"\\",3)
 .I $$^W4CLOSE(HZM) S CODTS=""
 .S MSD1="" I MSD S MSD1=$G(@$$^W4GL("P1MSD")@(MSD))
 .S CODTS1="" I CODTS S CODTS1=$G(@$$^W4GL("P1CODTS")@(CODTS))
 .S AZOR=$$AZOR^W4HZMST(HZM)
 .F L="IR","MIKUD","PELE" D
 ..X "S "_L_"=$$"_L_"^W4HZMST(HZM)"
 ..I $G(@L)="" X "S "_L_"=$$"_L_"^W4L(NMB)"
 .
 .D HRL,KHZ
 ;
 S TM=$G(@$$^W4ORD@(HZM,"ETTM"))
 S PSL1="" I $G(PSL) S PSL1=$G(@$$^W4GL("P1SL")@(PSL))
 S ARZ1="" I $G(ARZ) S ARZ1=$G(@$$^W4GL("P1ARZ")@(ARZ))
 S HOVA=$$ITRA^W4L(NMB)
 I $G(NMB),$D(@$$^W4GL("P1EZL")@(NMB)),$G(@$$^W4PRM@("LIMIT")) D
 .S HOVA=$G(@$$^W4GL("P1LIM")@(NMB,$E($$^%L1DC(P1DZ,2),1,4)))
 ;
 S ITRA=TSHL+$G(TIP)-$G(SHUL)-$G(SHULA)
 I ITRA>.1!(ITRA<-.1),$$^W4CLOSE(HZM),$$^%L1DC(DATK,3)=P1DZ D
 .S @$$^W4ORD@(HZM,"S")=($G(@$$^W4ORD@(HZM,"S"))#2)
 ;
 S HSB2=$G(@$$^W4ORD@(HZM,"ETHB2"))
 ;
 S:'$D(HNH2) HNH2=0
 ;
 I $D(@$$^W4ORD@(HZM,"CB","ASR",1)),'$D(@$$^W4ORD@(HZM,"CB","ASR",2)) D
 .S LKHN=$P(^(1),"*")
 ;
 S LKHN1="" I $$^W4ISCDLK(LKHN) S LKHN1=$$LKH^W4L(LKHN)
 S MKBL1="" D
 .I $L($G(@$$^W4ORD@(HZM,"MKBN"))) S MKBL1=$G(^("MKBN")) Q
 .I $G(MKBL) S MKBL1=$G(@$$^W4GL("NAME")@(MKBL,1))
 ;
 I '$$^W4MSL(NMB) D
 .I $G(@$$^W4PRM@("HNH")) D GA^W4SCREF("P1HNHES",$$^W4ORD_"(HZM,""HNH"")")
 .S ZMANI=$$^%L1TM(LASTU) I ZMANI=" 0:00" S ZMANI=""
 .S MLZR1=MKBL1,MLZR=MKBL
 .S MSOAD="" I '$$^W4MSL($G(NMB)),$G(SOAD)>0,$G(TSHL)>0 S MSOAD=$J(TSHL/SOAD,2,2)
 ;
 I $D(@$$^W4ORD@(HZM,"DMSAH")) S VVDMSAH=""
 Q
 ;
 ;
HRL ;
 S HRL=""
 I NMB D
 .N %SCRN,%L1SCREF S %SCRN="LKHP"
 .S %L1SCREF("N")=3
 .S %L1SCREF("S")=$G(@$$^W4GL("LKH")@(NMB,2))
 .D ^W4SCREF
 ;
 I $G(IHZM)="l" S HRL="! dpnfd lawl `l" Q
 I $G(ICH)="l" S HRL="! wiy lawl `l" Q
 I $G(ICR)="l" S HRL="! dtwdl xey` oi`" Q
 Q
 ;
KHZ Q:'$G(NMB)  Q:'$$^W4MSL(NMB)
 N N,I S N="",I=0 F  S N=$O(@$$^W4GL("P1HL")@(NMB,N)) Q:N=""   D
 .I N'>HZM!(HZM=$$NEW^W4KLNEW) S I=I+1
 S KHZ=I+$G(@$$^W4GL("P1CHZM")@(NMB))
 Q
 
 
 
 
 
 
 
 
