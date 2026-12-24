W4LKHZ ;             [ 14.11.22 12:54 ] [ 29.12.21 08:06 ] [ 16.06.20 09:52 ] 
 N (JB,%REM,%ARG,DOCH,DISP,P1X,DOCH,MEK)
 D ^W4IN,^W4MDPPC,^%L1TS
 K @$$^W4MAIN("TEMP")@("L")
 S SM=0,NZ=$G(@$$^W4GL("Z"))+1
 S TXT="" D S1 S TXT="" D S1
 I $$HB S TXT=$$^%L1DC(P1DZ,1)_"  - l illk zegewl g""ec"
 I '$$HB S TXT=$$PCTX("REPORTZCUST","S")_" "_$$^%L1DC(P1DZ,1)
 S TXTL=$L(TXT)
 S TXT=$J("",3)_TXT D S1
 ;;S TXT=$J("",3)_$TR($J("",TXTL)," ","-") D S1
 S TXT=$TR($J("",35)," ","-") D S1
 D ASR
 I $L($G(PRINT)) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
 ;
ASR ;
 N LKH,SUMC,TXT S LKH=""
 N SSUM S SSUM=0
 F  S LKH=$O(@$$^W4MAIN("P1LKHZ")@(LKH)) Q:LKH=""  S SUMC=$G(^(LKH)) D
 .N LKH1
 .I $$HB S LKH1=$$HBR^%L1FRM($G(@$$^W4GL("LKH")@(LKH)),16)
 .I '$$HB S LKH1=$$ENG^%L1FRM($G(@$$^W4GL("LKH")@(LKH)),16)
 .S SSUM=SSUM+SUMC
 .I $$HB S TXT=$J(SUMC,8,2)_" : "_LKH1_$J(LKH,11) D S1
 .I '$$HB S TXT=$J(LKH,11)_LKH1_" : "_$J(SUMC,8,2) D S1
 .
 .I $D(@$$^W4MAIN("P1LKHZ")@(LKH))>9 D
 ..S TL="" F  S TL=$O(@$$^W4MAIN("P1LKHZ")@(LKH,TL)) Q:TL=""  D  S TXT="" D S1
 ...N A S A=$G(^(TL))
 ...I A D
 ....I $$HB S TXT=" g""y "_$J(TL,2)_" ly miyelz "_$J(A,3) D S1
 ....I '$$HB S TXT=$J(A,3)_" "_$$PCTX("COUPONOF","S")_" : "_$J(TL,2)_" NIS" D S1
 .
 .I $D(@$$^W4MAIN("P1LKHZ")@(LKH))<10,$$TLUSH^W4L(LKH) D  S TXT="" D S1
 ..S TL=$$TLUSH^W4L(LKH),KMTL=$J(SUMC/TL,0,0)
 ..I $$HB S TXT=" g""y "_$J(TL,2)_" ly miyelz "_$J(KMTL,3)_" (?)" D S1
 ..I '$$HB S TXT="(?) "_$J(KMTL,3)_" "_$$PCTX("COUPONOF","S")_" "_$J(TL,2)_" NIS" D S1
 ;
 S TXT=$TR($J("",35)," ","-") D S1
 ;
 I $$HB S TXT=$J(SSUM,8,2)_" : "_$J("k""dq",27) D S1
 I '$$HB S TXT="TOTAL :"_$J($J(SSUM,8,2),27) D S1
 ;
 K @$$^W4MAIN("P1LKHZ")
 Q
 ;
 ;
S1 S SM1=1 D ^W4PCST(TXT,DISP)
 Q
 ;
SUM ;
 K @$$^W4MAIN("TEMP")@("L")
 N LKH,SUMC,TXT,I,J S LKH="",I=0
 F  S LKH=$O(@$$^W4MAIN("P1LKHZ")@(LKH)) Q:LKH=""  S SUMC=^(LKH) D
 .N A S A=$G(^(LKH)) S J=0
 .S I=I+1
 .N LKH1 S LKH1=$G(@$$^W4GL("LKH")@(LKH))
 .S @$$^W4MAIN("TEMP")@("L",I)=LKH_"\"_LKH1_"\"_SUMC_"\"
 .
 .I $D(@$$^W4MAIN("P1LKHZ")@(LKH))>9 S TL="" D
 ..F  S TL=$O(@$$^W4MAIN("P1LKHZ")@(LKH,TL)) Q:TL=""  D  S TXT="" D S1
 ...I $G(^(TL)) S J=J+1 S:J>1 I=I+1 D
 ....S $P(@$$^W4MAIN("TEMP")@("L",I),"\",4)=TL
 ....S $P(@$$^W4MAIN("TEMP")@("L",I),"\",5)=$G(@$$^W4MAIN("P1LKHZ")@(LKH,TL))
 ;
 K @$$^W4MAIN("P1LKHZ")
 Q
 ;
PCTX(KEY,L,PRM) ; 
 Q $$^W4PCTX(KEY,$G(L),$G(PRM)) 
 ;
HB(STAM) ; 
 Q $$^%W1HB 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
