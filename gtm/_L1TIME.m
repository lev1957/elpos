%L1TIME ; TIME            [ 14.09.25 14:23 ] [ 10.09.25 15:13 ] [ 27.10.24 16:29 ] 
 N %HH,%MM,%SS
 S %MOUSE=$$INIT^%L2MOUSE K %screen S %BEG=1 K %L1NMB("ALB")
 S %TO="",%L1TIME="",%L1TIME1="",%L1TM=""
 S:'$D(%XX) %XX=$X-5 S:%XX<0 %XX=0 S %XX1=%XX
 S:'$D(%YY) %YY=$Y S:%XX>72 %XX=72 S:%YY>23 %YY=23
 S %S="" I $D(%L1TS),%L1TS'="" D
 .I %L1TS'[":",$L(%L1TS)=4 S %L1TS=$E(%L1TS,1,2)_":"_$E(%L1TS,3,4)
 .I %L1TS'[":",$L(%L1TS)<3 S %L1TS=%L1TS_":00"
 .I %L1TS>24 S $P(%L1TS,":")=%L1TS#24
 .S:%L1TS[":"&($L($P(%L1TS,":"))<2) $P(%L1TS,":")=0_$P(%L1TS,":")
 .S %S=$TR(%L1TS,":","") K %L1TS
 D PD I $D(%L1GET) G END
VTT X %POSIC
 D VV G:%S="" END
 ;I %S'?4N&(%TO="END") S %S="",%L1TIME="",%L1TIME1="" D PD G END
 S %HH=$E(%S,1,2),%MM=$E(%S,3,4)
 S:%MM="" %MM="00"
 I %MM>60!(%MM'?2N) W *7 H 1 G %L1TIME
 S %HH=$TR($J(%HH,2)," ",0)
 I %HH>24!(%HH'?2N) W *7 H 1 G %L1TIME
 S %L1TIME=(%HH*3600)+(%MM*60)
 S %L1TIME1=%HH_":"_%MM
 K %HH,%MM,%SS D PD G END
 ;-
END X %XCL I $D(%ECHO) U $P:(ECHO:WRAP:WIDTH=80)
 I $$HZGTOUCH^%L2MOUSE,$D(screen)!$D(^P1VIDEO($$POS^%L2MOUSE)),$D(%L1NMB("X0")),$D(%L1NMB("Y0")) X %chista D PUT^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2)
 K %L1TM Q
VV D VV^%L1DAT
 Q
PD ;
 X %POSIC
 W %ENG,%CLI,$J($E(%S,1,2),2) X %XCL W ":"
 W %ENG,%CLI,$J($E(%S,3,4),2) X %XCL ;W ":"
 ;W %ENG,%CLI,$J($E(%S,5,6),2)
 Q
T(%TT) ;
 I %TT?2N1":"2N Q %TT
 ;;I %TT?6N.N S %TT=$E(%TT,6,10)
 I %TT?5N1","1N.N S %TT=$P(%TT,",",2)
 I %TT<0 S %TT=0 ;-%TT
 Q $TR($J(%TT\3600,2)," ",0)_":"_$TR($J(%TT#3600\60,2)," ",0)
 ;
TDEC(%SHAA) Q %SHAA+$J($P(%SHAA,":",2)/60,2,2)
 ;
TS(%SHAA) ;
 N %MIN S %MIN=$P(%SHAA,":",2)
 I %SHAA>24 S %SHAA=%SHAA#24
 I $L(%MIN) Q $TR($J($P(%SHAA,":"),2)," ",0)_":"_$TR($J(%MIN,2)," ",0)
 Q $TR($J($P(%SHAA,"."),2)," ",0)_":"_$TR($J("."_$P(%SHAA,".",2)*60\1,2)," ",0)
 ;
DIF(T1,T2,SEC,DR) ;
 N (T1,T2,SEC)
 S T1=$$T2S(T1)
 S T2=$$T2S(T2)
 S DIF=T1-T2
 I $G(SEC) Q DIF
 I $G(DR) Q $J(DIF/60,DR,DR)
 Q DIF\60
 ;
 ;
T2S(T) ;
 S T=$$SPA^%L1FRM(T)
 I T?1N1":"2N!(T?2N1":"2N) D  Q T
 .S T=T*3600+($P(T,":",2)*60)
 ;
 I T["."!(T["/")!(T[" "),T[":" D  Q T
 .S T=$$SP1^%L1FRM(T) 
 .N DT,SHAA S DT=$$^%L1DC($P(T," "),3)
 .S SHAA=$P(T," ",2)
 .S T=DT*24*3600+(SHAA*3600+($P(SHAA,":",2)*60))
 ;
 I T["," S T=+T*24*3600+$P(T,",",2) Q T
 ;
 I T?6N.N S T=$E(T,1,5)*24*3600+$TR($E(T,6,10)," ",0) Q T
 ;
 Q T
 ;
 ;
PLUS(T,SEC,PR) ;
 I SEC[":" S SEC=SEC*3600+($P(SEC,":",2)*60)
 S T=$$T2S(T)+SEC
 ;
 N SEC1 S SEC1=T#(24*3600)
 N TH S TH=T\(24*3600)_","_SEC1
 I $G(PR)=":" Q $ZD(TH,"DD.MM.YY 24:60")
 Q TH
 ;
 ;
TMIN(MIN) ; 
 N CL,DR
 S CL=$P(MIN,".") 
 S DR=$P(MIN,".",2) 
 S DR=$E(DR*100,1,2)
 S DR=DR*60\100
 Q CL_":"_DR
 
 
 
 
 
 
 
 
 
 
 
 
 
 
