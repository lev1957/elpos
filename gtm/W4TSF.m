W4TSF(PAR) ; [ 20.07.23 14:18 ] [ 21.09.22 08:48 ] [ 29.03.22 11:00 ] 
 I $G(PAR)="" Q 0
 I $$DD^W4EZA(PAR)!$$DD^W4EZT(PAR) Q 0
 N OK
 I $$OLDMVC11^W4PRM,'$$^W4AIN,$$UR^W4MENU<3,$D(@$$^W4GL("W4MVC11")) S OK=$$BELONG11(PAR) I $L(OK),OK'["!" Q 1
 I $D(@$$^W4GL("P1EZI")@(PAR))=11,$P(^(PAR),"\",2)="-" Q .5
 I $D(@$$^W4GL("P1EZI")@(PAR))=11 Q 1
 I $D(@$$^W4GL("P1EZKI")@(+$$SUG^W4P(PAR)))=11,$P(@$$^W4GL("P1EZKI")@(+$$SUG^W4P(PAR)),"\",2)="-" Q .5
 I $D(@$$^W4GL("P1EZI")@(PAR))>9!($D(@$$^W4GL("P1EZKI")@(+$$SUG^W4P(PAR)))>9)!($D(@$$^W4GL("P1EZA")@(PAR))>9)!($D(@$$^W4GL("P1EZT")@(PAR))>9) Q 1
 Q 0
 ;
 ;
BELONG11(PAR,QN) ;
 N (JB,%ARG,PAR,QN)
 N NOQN S NOQN=0
 I '$G(QN) S QN=1,NOQN=1 ; -- BELONG11 BLI QN BODEK IM PARIT SHYAH LE MIVCA
 ;
 N OK S OK=""
 I $D(@$$^W4GL("W4MVC11"))<10 Q OK
 ;
 N GR,GRPAR,MHPAR,DAY1,DAY2,TIM1,TIM2,TIM11,TIM21,MIN,DZ,PR
 S GRPAR=$$SUG^W4P(PAR)
 S MHPAR=$$MH^W4P(PAR)
 S DZ=$$^W4DZ
 S DZ8=$$^%L1DC(DZ,8)
 ;
 S TMP11=$$^W4MAIN("TMP11") K @TMP11
 ;
 N N S N="" F  S N=$O(@$$^W4GL("W4MVC11")@(N)) Q:N=""  D
 .S NMVC=$G(^(N))
 .S ONLY11="" I NMVC["!" S ONLY11="!" ; -- B MATANA LATET RAK OTO PARIT
 .S A=$G(^(N,1))
 .S QNMVC=$P(A,"\",7) S:'QNMVC QNMVC=1
 .S @TMP11@(QNMVC,N)=A
 .S @TMP11@(QNMVC,N,"ONLY11")=ONLY11
 ;
 S NMB=$$NMB^W3HZMST(JB)
 ;
 S QNMVC="" F  S QNMVC=$O(@TMP11@(QNMVC),-1) Q:QNMVC=""  D  Q:$L(OK)
 .N N S N="" F  S N=$O(@TMP11@(QNMVC,N)) Q:N=""  D  Q:$L(OK)
 ..S PR=0,A=$G(^(N))
 ..S ONLY11=$G(@TMP11@(QNMVC,N,"ONLY11"))
 ..S DAY1=$P(A,"\",3)
 ..S DAY2=$P(A,"\",4)
 ..;
 ..S TIM1=$P(A,"\",5)
 ..S TIM2=$P(A,"\",6)
 ..S QNMVC=$P(A,"\",7) S:'QNMVC QNMVC=1
 ..;
 ..I 'NOQN,QN<QNMVC Q  ; -- 20/07/23 -- WAS QNMVC
 ..
 ..S MHMVC=$P(A,"\",8)
 ..S TIM11=TIM1*60+$P(TIM1,":",2)
 ..S TIM21=TIM2*60+$P(TIM2,":",2)
 ..I TIM21<TIM11 S TIM21=TIM11+(24*60),PR=1
 ..I 'TIM21,'TIM11 S TIM21=(24*60)
 ..;
 ..S MIN=$P($H,",",2)\60
 ..I $G(@$$^W4PRM@("OPNORD11")) D
 ...N HZM S HZM=$$GETP^%W1PRM("HZM") Q:HZM<1
 ...N DATCB S DATCB=$$DATCB^W4HZMST(HZM)
 ...N TIM S TIM=$P(DATCB,"  ",2)
 ...S MIN=TIM*60+$P(TIM,":",2)
 ..I MIN>TIM21 Q
 ..I MIN<(6*60),PR S MIN=MIN+(24*60)
 ..I MIN<TIM11 Q
 ..;
 ..I DZ8<DAY1!(DZ8>DAY2) Q
 ..;
 ..N THUM S THUM=$P(A,"\",9)
 ..I THUM=1,$G(NMB),$$^W4MSL(NMB) Q
 ..I THUM=2,$G(NMB),$$^W4MSD(NMB) Q
 ..I THUM=3,$G(NMB),'$$TAW^W4DLPK(NMB) Q
 ..;
 ..N SET S SET=$P(A,"\")
 ..I SET,$D(@$$^W4GL("P1SETM")@(SET,PAR)) S OK="S"_SET_ONLY11_";"_MHMVC_";"_QNMVC Q
 ..N GR S GR=$P(A,"\",2)
 ..I GR,GRPAR=GR S OK="G"_GRPAR_ONLY11_";"_MHMVC_";"_QNMVC Q
 .
 ;
 K @TMP11
 Q OK
 ;
 ;
MAX(PAR) 
 N MAX S MAX=0,EQA=0
 I $D(@$$^W4GL("P1EZI")@(PAR))=11 S MAX=$P(^(PAR),"\") G EMAX
 I $D(@$$^W4GL("P1EZKI")@(+$$SUG^W4P(PAR)))=11 S MAX=$P(@$$^W4GL("P1EZKI")@(+$$SUG^W4P(PAR)),"\",1) G EMAX
EMAX ;
 I MAX["^"!(MAX[">") S EQA=2
 I MAX["="!(MAX["!") S EQA=2
 Q MAX
 ;
TSF(CDT) ;
 I $D(@$$^W4GL("P1EZ")@(CDT))!$D(@$$^W4GL("P1EZRI")@(CDT))!$D(@$$^W4GL("P1EZK")@(CDT)) Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
