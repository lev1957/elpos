W4DMANA(SH,TMPORD) ; [ 01.07.24 15:13 ] [ 30.06.24 12:43 ] [ 02.02.16 19:26 ] 
 N A,A0,I,J,N,CD,CD0,MANA,NSET
 I $G(TMPORD)="" S TMPORD=$$^W4TMPORD
 ;
 F I=SH:-1:1 Q:$$LVST^W3HZMST(JB,I)=0
 S A0=$G(@TMPORD@(I))
 ;
 I $$^W4AIN S A0=$$GET^%W1PRM("STPAR0")
 ;
 I $$LV(A0)'=0 Q ""
 ;
 S CD0=$$CD(A0) I 'CD0 Q ""
 ;
 S CD=""
 ;;F I=SH:-1:1 Q:$$LVST^W3HZMST(JB,I)=0  S A=$G(^(I)),CD=$$CD(A) Q:$$CDA(CD)
 F I=SH:-1:1 S A=$G(@TMPORD@(I)) Q:$$LVST^W3HZMST(JB,I)=0&'$$^W4AIN  S CD=$$CD(A) Q:$$CDA(CD)
 ;
 I '$$CDA(CD) Q ""
 ;
 S NSET=$E(CD,2,10)
 D PUT^%W3DEB("W4HZTSF-SETMANA","CD0=CD0&NSET=NSET")
 S N=""
 S MANA=+$G(@$$^W4GL("P1EZA")@(CD0,"A"_NSET))
 ;
 I 'MANA D
 .S MANA=$G(@$$^W4GL("P1EZT")@(CD0,"A"_NSET)) ;;I 'MANA S MANA=0 Q
 .I MANA S MANA="" Q  ; -- 01.07.24
 .I $$NOROMA^W4PRM,MANA'["T" S MANA=MANA_"T"
 ;
 Q MANA
 ;
CD(A) Q $P(A,"~",2)
LV(A) Q $P(A,"~",1)
CDA(CD) ;
 I $E(CD)="A" Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
