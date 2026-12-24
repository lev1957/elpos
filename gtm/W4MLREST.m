W4MLREST ; [ 19.12.19 10:46 ] [ 27.11.16 14:55 ] [ 13.10.16 03:46 ] 
 Q
 ;
FREEDOC ;-- TM LELO HSB ?
 N GLINP S GLINP=$$^W4GL("W4INP")
 N N,N1,OK,DT,VD,VD1 S N=""
 K @$$^W4GL("W4FREEDOC")
 S SPK=""  F  S SPK=$O(@GLINP@(SPK)) Q:SPK=""  D
 .F VD="ITM","ITZ" D
 ..F  S N=$O(@GLINP@(SPK,VD,N)) Q:N=""  D
 ...S DT=$$^%L1DC($P($G(^(N)),"\",4),3)
 ...S OK=0
 ...
 ...S N1="" F  S N1=$O(@GLINP@(SPK,"IHB",N1)) Q:N1=""  D  Q:OK
 ....S VD1=VD
 ....I $D(@GLINP@(SPK,"IHB",N1,VD,N)) S OK=N1
 ....I $D(@GLINP@(SPK,"IHB",N1,VD,-N)) S OK=N1,VD1="ITZ"
 ...
 ...I OK S @GLINP@(SPK,VD1,N,"IHB")=OK
 ...
 ...I VD="ITZ" D
 ....S N1="" F  S N1=$O(@GLINP@(SPK,"IHBZ",N1)) Q:N1=""  D  Q:OK
 .....I $D(@GLINP@(SPK,"IHBZ",N1,VD,N)) S OK=N1
 ....I OK S @GLINP@(SPK,VD,N,"IHBZ")=OK
 ...
 ...I 'OK S @$$^W4GL("W4FREEDOC")@(SPK,VD,N)=DT_"\"_$ZD($H,"DD.MM.YY  24:60")_"\R"
 Q
 ;
 ;
DIR ;
 N GLDIR S GLDIR=$$^W4INPDIR
 N GLDIRI S GLDIRI=$$I^W4INPDIR
 N GLINP S GLINP=$$^W4GL("W4INP")
 N N,VD,SPK,DT
 K @GLDIR,@GLDIRI
 S SPK=""  F  S SPK=$O(@GLINP@(SPK)) Q:SPK=""  D
 .S VD="" F  S VD=$O(@GLINP@(SPK,VD)) Q:VD=""  D
 ..S N="" F  S N=$O(@GLINP@(SPK,VD,N)) Q:N=""  D
 ...S DT=$$^%L1DC($P($G(^(N)),"\",4),3)
 ...D SET^W4INPDIR(DT,SPK,VD,N)
 Q
 ;
 ;
DIROU ;
 N N,N1,DTI,HD,DIR,DIRD
 S DIR=$$^W4GL("W4DIR")
 S DIRD=$$^W4GL("W4DIRD")
 K @DIR,@DIRD
 S N="" F  S N=$O(@$$^W4GL("W4DOC")@(N)) Q:N=""  D
 .N HD S HD=$G(^(N))
 .S DT=$$^%L1DC($P(HD,"\",4),3)
 .S DATI=$P(HD,"\",8)
 .S TIME=$P(DATI,"  ",2),DATI=$P(DATI,"  ")
 .S DTI=$$^%L1DC(DATI,3)
 .S N1=9999999 F  S N1=$O(@$$^W4GL("W4DOC")@(N,N1)) Q:N1=""  D
 ..I N1?1U.E D
 ...S ND=$G(^(N1)) Q:'ND
 ...S @DIR@(N1,ND)=N
 ...S @DIRD@(DT,N)=DTI_","_(TIME*3600+($P(TIME,":",2)*60))
 Q
 ;
 ;
MLY ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N VD,SPK,LKH,DT,N,GLML,GLMLY,GLSP,GLINP,HZM,DAT
 D DEFGLM^W4SETMLY
 N GLINP S GLINP=$$^W4GL("W4INP")
 K @GLML,@GLSP
 ;
 I '$D(W4RESTML) K @GLMLY
 ;
 I $G(DISP) W !,"^W4INP",!!
 S SPK=""  F  S SPK=$O(@GLINP@(SPK)) Q:SPK=""  D
 .I $G(DISP) W "SPK="_SPK,!
 .S VD="" F  S VD=$O(@GLINP@(SPK,VD)) Q:VD=""  I VD'="IHZ",VD'="IHBI" D
 ..S N="" F  S N=$O(@GLINP@(SPK,VD,N)) Q:N=""  D
 ...N A S A=$G(^(N))
 ...I VD="IHB",$D(^(N,"ITM")) Q
 ...S DT=$$^%L1DC($P(A,"\",4),3)
 ...D ^W4SETMLY(DT,VD,SPK,N)
 ;
 D DIR
 ;
 I $G(DISP) W !!,"^W4DOC",!!
 S N="" F  S N=$O(@$$^W4GL("W4DOC")@(N)) Q:N=""  D
 .N HD S HD=$G(^(N))
 .S DT=$$^%L1DC($P(HD,"\",4),3)
 .S VD="OUT",LKH=$P(HD,"\") Q:'$$^W4ISCDLK(LKH)
 .D ^W4SETMLY(DT,VD,LKH,N)
 ;
 I $G(DISP) W !!,"^P1HZ",!!
 N DAT,DTHZ
 S HZM="" F  S HZM=$O(@$$^W4GL("P1HZ")@(HZM)) Q:HZM=""  I HZM>0 D
 .I $G(DISP) I '(HZM#500) W HZM,!
 .S DAT=$$^%L1DC($$DATK^W4HZMST(HZM),2) Q:DAT=""
 .S DTHZ=$$^%L1DC(DAT,4) Q:'DTHZ
 .N W4MLREST S W4MLREST=""
 .D PLU1^W4HZMPC
 ;
 I $G(DISP) W !!,"^W4IDK",!!
 S N="" F  S N=$O(@$$^W4GL("W4IDK")@(N)) Q:N=""  D
 .N HD S HD=$G(^(N))
 .S DT=$$^%L1DC($P(HD,"\",4),3)
 .S VD="ITK",SPK=$P(HD,"\") S:SPK="" SPK=0
 .D ^W4SETMLY(DT,VD,SPK,N)
 ;
 D PUT^%W1PRM("MLMLREST",1)
 Q
 ;
MLJ(JB) ;
 D MLY
 Q
 ;
 ;
ML ; W4MLY --> W4ML,W4MLS,W4MLSP
 D PUT^%W1PRM("MLMLREST",0)
 N DT,PAR,SUG,ORG,VD,NOM,GLMLY,GLML,GLMLS,GLSP,A,J
 D DEFGLM^W4SETMLY
 K @GLML,@GLMLS,@GLSP
 ;
 S DT="" F  S DT=$O(@GLMLY@(DT)) Q:DT=""  D
 .S PAR="" F  S PAR=$O(@GLMLY@(DT,PAR)) Q:PAR=""  D
 ..S SUG="" F  S SUG=$O(@GLMLY@(DT,PAR,SUG)) Q:SUG=""  D
 ...S ORG="" F  S ORG=$O(@GLMLY@(DT,PAR,SUG,ORG)) Q:ORG=""  D
 ....S VD="" F  S VD=$O(@GLMLY@(DT,PAR,SUG,ORG,VD)) Q:VD=""  D
 .....S NOM="" F  S NOM=$O(@GLMLY@(DT,PAR,SUG,ORG,VD,NOM)) Q:NOM=""  D
 ......S QNM=+$G(^(NOM)),NR=$$NR^W4SETMLY(VD)
 ......D SETML^W4SETMLY(NR,DT,PAR,SUG,ORG,VD,NOM,QNM)
 ;
 D RESTMH
 ;
 D PUT^%W1PRM("MLMLREST",1)
 Q
 ;
 ;
RESTMH ;
 N GLSP S GLSP=$$^W4GL("W4MLSP")
 N ORG,PAR,DT,GLSPKMH
 S GLSPKMH=$$^W4GL("MLSPKMH")
 S ORG="" F  S ORG=$O(@GLSPKMH@(ORG)) Q:ORG=""  D
 .S PAR="" F  S PAR=$O(@GLSPKMH@(ORG,PAR)) Q:PAR=""  D
 ..S DT="" F  S DT=$O(@GLSPKMH@(ORG,PAR,DT)) Q:DT=""  D
 ...S VL=$G(^(DT))
 ...S $P(@GLSP@(ORG,"MH",PAR,DT),"\")=+VL
 ...S $P(@GLSP@(ORG,"MH",PAR,DT),"\",4)=$P(VL,"\",3)
 Q
 ;
KF(PAR,EM2)
 Q 1
 ;
INP(VDOC) ;
 I $E(VDOC)="I" Q 1
 Q 0
 
 
 
 
 
 
