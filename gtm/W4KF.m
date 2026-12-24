W4KF(NUM,PR) ; [ 11.08.25 09:59 ] [ 30.03.25 15:13 ] [ 25.03.25 03:35 ] 
 I NUM["%" Q NUM
 I '$G(NUM) Q 0
 I $$^W4TABLET=2 Q NUM*$S($G(PR)["!":"1.6",1:2.4) ;;2.2
 I $$^W4TABLET=1 Q NUM ;;*1.1 ;;2.2
 I $$^W4SMALL Q NUM*1.6
 I +$G(PR)<2,$$1024^W4WDSCR Q NUM*.85
 I +$G(PR)=2,$$1024^W4WDSCR Q NUM*.7
 Q NUM
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
