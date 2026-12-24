%L1VIDEO(PRT) ; [ 09.08.04 09:31 ] [ 05.08.04 09:51 ] [ 02.05.04 22:46 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,PRT) D ^%L1C
 S II0=0
CYC F II=1:1 S CRD=$G(^P1VIDEO(PRT)) Q:$D(^STLOOP("VIDEO"))  D  H .01 I $L(CRD) D VIZ
 .I '(II#50) D
 ..S H=$P($H,",",2)
 ..S TIM=$TR($J(H\3600,2)," ",0)_":"_$TR($J(H\60#60,2)," ",0)_":"_$TR($J(H#60,2)," ",0)
 ..S %SAY="  "_TIM_" ++10,35,EE,I,R" X %XMSG
 ..S ^P1VIDEO(PRT,"TIME")=$H
 ..S ^P1VIDEO(PRT,"$J")=$J
 I $D(^STLOOP("VIDEO")) D
 .H 3 K ^STLOOP("VIDEO")
 .zsy "killall mumps"
 Q
VIZ ;
 I $P(CRD,",")="G" D  S ^P1VIDEO(PRT)="EG" Q
 .S X=$P(CRD,",",2)
 .S Y=$P(CRD,",",3)
 .S COL=$P(CRD,",",4)
 .S ROW=$P(CRD,",",5)
 .S MODE=$P(CRD,",",6)
 .S BUF=$P(CRD,",",7)
 .D GET^%VIDEO(BUF,X,Y,COL,ROW,MODE)
 ;
 I $P(CRD,",")="P" D  S ^P1VIDEO(PRT)="EP" Q
 .S X=$P(CRD,",",2)
 .S Y=$P(CRD,",",3)
 .S COL=$P(CRD,",",4)
 .S ROW=$P(CRD,",",5)
 .S MODE=$P(CRD,",",6)
 .S BUF=$P(CRD,",",7)
 .D PUT^%VIDEO(BUF,X,Y,COL,ROW,MODE)
 .;;K @BUF
 Q
