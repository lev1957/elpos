W4MHRB ; [ 12.11.24 18:49 ] [ 18.02.13 13:50 ] [ 22.01.13 14:11 ] [
 I $G(@$$^W4GL("W4MHRB")) Q
 N FD D ^W4IN
 S FD=$O(@$$^W4GL("P1H")@(""))
 F DT=FD:1:P1DZ D
 .S DAT=$ZD(DT,"YYMMDD")
 .S PAR="" F  S PAR=$O(@$$^W4GL("PLUTOT")@(DAT,MRK,PAR)) Q:PAR=""  D
 ..;;I PAR'?1N.N.".".N D  Q
 ...K @$$^W4GL("PLUTOT")@(DAT,MRK,PAR)
 ...K @$$^W4GL("PLUTOT")@($E(DAT,1,4),MRK,PAR)
 ..S $P(@$$^W4GL("PLUTOT")@(DAT,MRK,PAR),"*",5,6)="*"
 ..S $P(@$$^W4GL("PLUTOT")@($E(DAT,1,4),MRK,PAR),"*",5,6)="*"
 ;
 F DT=FD:1:P1DZ D
 .S DAT=$ZD(DT,"YYMMDD")
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  D
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,N)) Q:N=""  D
 ...S STH=$G(^(N))
 ...S PAR=$P(STH,"\") Q:'$$ISNUM^%L1FRM(PAR)
 ...S PAR=$$SPA^%L1FRM(PAR)
 ...Q:$E(PAR)="-"
 ...Q:$E(PAR)=":"
 ...S COL=$P(STH,"\",5) Q:COL'<0
 ...S MIN=$$EX2KITCH^W4HZMST(HZ,N)
 ...D SETPLUTOT(DAT,PAR,COL)
 ...D SETPLUTOT($E(DAT,1,4),PAR,COL)
 ...S N1="" F  S N1=$O(@$$^W4ORD@(HZ,N,N1)) Q:N1=""  D
 ....S STH1=$G(^(N1))
 ....S COL1=$P(STH1,"\",3)
 ....I COL1["*" S COL1=$P(COL1,"*")*$P(COL1,"*",2)
 ....I COL1>0 S COL1=-COL1
 ....S PAR1=$P(N1,"-") Q:'$$ISNUM^%L1FRM(PAR1)
 ....D SETPLUTOT(DAT,PAR1,COL1)
 ....D SETPLUTOT($E(DAT,1,4),PAR1,COL1)
 ....S N2="" F  S N2=$O(@$$^W4ORD@(HZ,N,N1,N2)) Q:N2=""  D
 .....S STH2=$G(^(N1))
 .....S COL2=$P(STH2,"\",3)
 .....I COL2["*" S COL2=$P(COL2,"*")*$P(COL2,"*",2)
 .....I COL2>0 S COL2=-COL2
 .....S PAR2=$P(STH2,"\")
 .....I PAR2="" S PAR2=$P(STH2,"\",4) Q:'$$ISNUM^%L1FRM(PAR2)
 .....D SETPLUTOT(DAT,PAR2,COL2)
 .....D SETPLUTOT($E(DAT,1,4),PAR2,COL2)
 ;
 S @$$^W4GL("W4MHRB")=$H
 Q
 ;
WRBIT(COL) ;
 I COL<0 D
 .I $G(MIN) S $P(ST,"*",5)=$P(ST,"*",5)+COL
 .I '$G(MIN) S $P(ST,"*",6)=$P(ST,"*",6)+COL
 Q
 ;
SETPLUTOT(DAT,PAR,COL)
 N ST
 L +@$$^W4GL("PLUTOT")@(DAT,MRK,PAR):1
 S ST=$G(@$$^W4GL("PLUTOT")@(DAT,MRK,PAR)) I ST?.P Q
 D WRBIT(COL)
 S @$$^W4GL("PLUTOT")@(DAT,MRK,PAR)=ST
 L -@$$^W4GL("PLUTOT")@(DAT,MRK,PAR)
 Q
 ;
REST ;
 N FD,DT,HZM,DAT D ^W4IN
 S FD=$O(@$$^W4GL("P1H")@(""))
 F DT=FD:1:P1DZ D
 .S DAT=$ZD(DT,"YYMMDD")
 .S HZM="" F  S HZM=$O(@$$^W4GL("P1H")@(DT,HZM)) Q:HZM=""  D
 ..N DTHZ S DTHZ=DT
 ..D PLU1^W4HZMPC
 
 
 
