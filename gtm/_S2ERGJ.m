%S2ERGJ ; [ 05.01.08 10:54 ] [
 R !!,"DAYS :",DAYS
 S FL="ls"_$J
 ZSY "ls -l "_^[$$^W3MAIN]W3MAIN("WEBL")_" *.jsp > "_FL
 O FL:(REWIND)
 F  U FL R A Q:$ZEOF  D
 .S A=$$SPA^%L1FRM(A)
 .S A=$$SP1^%L1FRM(A)
 .S DAT=$P(A," ",6),PROG=$P(A," ",8)
 .S DT=$P(DAT,"-",3)_"/"_$P(DAT,"-",2)_"/"_$E(DAT,3,4)
 .S DT=$$^%L1DC(DT,3)
 .I DT<($H-DAYS) Q
 .U 0 W $$^%L1DC(DT,1)," ",PROG,!
 C FL
 Q
