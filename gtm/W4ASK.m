W4ASK(STAM) ; [ 22.01.25 11:25 ] [ 09.06.18 19:39 ] [ 20.08.16 15:32 ] 
 N GL D GL
 Q GL
 ;
KILL ;
 N GL D GL
 K @GL
 Q
 ;
NM(VP,VZ,NP) ;
 N GL D GL
 Q $P($G(@GL@(VP,VZ,NP)),";",1)
 ;
DL(VP,VZ,NP) ;
 N GL D GL
 N GLST S GLST=$G(@GL@(VP,VZ,NP))
 N DL S DL=$P(GLST,";",2)
 I $E(DL)="$" S @("DL="_DL)
 Q DL
 ;
DFLT(VP,VZ,NP) ;
 I '$G(NP) Q ""
 N GL,RES D GL
 N A S A=$P($G(@GL@(VP,VZ,NP)),";",3)
 I $E(A,1,2)="$$" X "S RES="_A Q RES
 I A?.P!(A?1N.N) Q A
 Q @A
 ;
OU(VP,VZ,NP) ;
 N GL D GL
 N A S A=$G(@GL@(VP,VZ,NP))
 I $P(A,";",4)="O" Q 1
 I $P(A,";",6)="" Q 0
 I $P(A,";",6)=0 Q 1
 I $P(A,";",6)?1N.N Q '$P(A,";",6)
 N W4ASKOU
 X "S W4ASKOU="_$P(A,";",6)
 Q 'W4ASKOU
 ;
GLOB(VP,VZ,NP) ;
 N GL D GL
 Q $P($G(@GL@(VP,VZ,NP)),";",7)
 ;
US(VP,VZ,NP,IND) ;
 N GLB
 S @("GLB="_$$GLOB(VP,VZ,NP))
 I GLB="" Q 1
 N VL S VL=$G(@GLB@(IND))
 D GL
 N OK S OK=1
 N USIND S USIND=$P($G(@GL@(VP,VZ,NP)),";",8) I USIND'?.P S OK=0 I @USIND S OK=1
 I 'OK Q 0
 N USVL S USVL=$P($G(@GL@(VP,VZ,NP)),";",9) I USVL'?.P S OK=0 I @USVL S OK=1
 Q OK
 ;
MENU(VP,VZ,NP) ;
 N GL D GL
 N A S A=$G(@GL@(VP,VZ,NP))
 I $E($P(A,";",4))="<" Q 1
 Q 0
 ;
MENURL(VP,VZ,NP) ;
 N GL D GL
 N A S A=$G(@GL@(VP,VZ,NP))
 I $E($P(A,";",4),2,5) Q $E($P(A,";",4),2,5)
 Q 100
 ;
PROG(VP,VZ,NP) ;
 N GL D GL
 Q $P($G(@GL@(VP,VZ,NP)),";",5)
 ;
FIRST(VP,VZ) ;
 N GL D GL
 N N S N="" F  S N=$O(@GL@(VP,VZ,N)) Q:N=""  S A=$G(^(N)) I '$$OU(VP,VZ,N) Q
 Q N
 ;
NEXT(VP,VZ,NP) ;
 N GL D GL
 N N S N=NP F  S N=$O(@GL@(VP,VZ,N)) Q:N=""  S A=$G(^(N)) I '$$OU(VP,VZ,N) Q
 Q N
 ;
PREV(VP,VZ,NP) ;
 N GL D GL
 N N S N=NP F  S N=$O(@GL@(VP,VZ,N),-1) Q:N=""  S A=$G(^(N)) I '$$OU(VP,VZ,N) Q
 Q N
 ;
CMD(VP,VZ,NP) ;
 N GL D GL
 Q $P($G(@GL@(VP,VZ,NP)),";",5)
 ;
GETID(VP,VZ,NP,NS) ;
 Q $$NM(VP,VZ,NP)_NS
 ;
GL S GL=$$^W4MAIN("TMPZ")
 Q
 ;
CREATE(VP,VZ,N) ;
 N GL,A,N1 D GL
 K @$$^W4MAIN("TMPZ")@(VP,VZ)
 D PUT^%W1PRM("NP",1)
 ;
 I $G(N)'="" D  Q
 .S N1="" F  S N1=$O(^[$$^W3MAIN]W4ASK(VP,VZ,N,N1)) Q:N1=""  D
 ..S A=$G(^(N1))
 ..S @$$^W4MAIN("TMPZ")@(VP,VZ,N1)=A
 ;
 S N="" F  S N=$O(^[$$^W3MAIN]W4ASK(VP,VZ,N)) Q:N=""  D
 .S A=$G(^(N))
 .S @$$^W4MAIN("TMPZ")@(VP,VZ,N)=A
 ;
 Q
 ;
 ;
WHERE(VT,VZ,NP) ;
 N GL D GL
 Q $P($G(@GL@(VT,VZ,NP)),";",3)
 ;
DELANS(STAM) ;
 N PRM S PRM=$$GETP^%W1PRM("DELITM") I PRM="" Q 1
 N NS S NS=$P(PRM,";",2) I 'NS Q 1
 N ST S ST=$G(@$$^W4TMPORD@(NS)) I ST="" Q 1
 N CD S CD=$$CDST^W3HZMST(JB,NS) I CD="" Q 1
 N UR S UR=$$LVST^W3HZMST(JB,NS) I UR Q 1
 N UR1 S UR1=$$LVST^W3HZMST(JB,NS+1) I 'UR1 Q 1
 I $D(@$$^W4GL("P1EZI")@(CD))<10 Q 1
 Q "<->"
 
 
 
 
 
