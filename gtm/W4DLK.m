W4DLK(DT1,DT2,DISP) ;-- DOCH LAKOHOT [ 18.06.20 10:46 ] [ 16.06.20 10:03 ] [ 
 N (JB,%REM,%ARG,DT1,DT2,DISP,NOBACKBUT)
 I $G(DISP)="" S DISP=1
 K @$$^W4MAIN("TMPS111")
 D ^W4IN,^W4MDPPC,^%L1TS
 ;
 I $TR(DT1,"./","")?6N S DAT1=DT1,DT1=$$^%L1DC(DT1,3)
 I $TR(DT2,"./","")?6N S DAT2=DT2,DT2=$$^%L1DC(DT2,3)
 I $P(DT1,",")?5N S DAT1=$ZD(DT1,"DD.MM.YY")
 I $P(DT2,",")?5N S DAT2=$ZD(DT2,"DD.MM.YY")
 ;
 S SM=1
 S TXT="" D S1 S TXT="" D S1
 I DAT1=DAT2 S P1TOT=DAT1_" jix`zl zegewl g""ec"
 I DAT1'=DAT2 S P1TOT=DAT1_" - "_DAT2_" dtewza zegewl g""ec"
 S TXTL=$L(P1TOT)
 S TXT=$J("",3)_P1TOT D S1
 S TXT=$J("",3)_$TR($J("",TXTL)," ","-") D S1
 D ASR(DT1,DT2) ;
 I $G(DISP) D VIEW^W4TELREP
 Q
 ;
 ;
ASR(DT1,DT2) ;
 N (JB,%REM,%ARG,DT1,DT2,DISP)
 S TMPL=$$^W4MAIN("TMPL") K @TMPL
 F DT=DT1:1:DT2 D
 .S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"CB","ASR")) D
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","ASR",N)) Q:N=""  I N D
 ...S A=$G(^(N))
 ...S LK=$P(A,"*"),SUM=$P(A,"*",4)
 ...S LKR=LK
 ...I $G(@$$^W4GL("P1EZL")@(LK)) S LKR=^(LK)
 ...S @TMPL@(LKR)=$G(@TMPL@(LKR))+SUM
 ;
 N LKH,SUMC,TXT S LKH=""
 N SSUM S SSUM=0
 F  S LKH=$O(@TMPL@(LKH)) Q:LKH=""  S SUMC=$G(^(LKH)) D
 .N LKH1
 .I $$HB S LKH1=$$HBR^%L1FRM($G(@$$^W4GL("LKH")@(LKH)),16)
 .I '$$HB S LKH1=$$ENG^%L1FRM($G(@$$^W4GL("LKH")@(LKH)),16)
 .S SSUM=SSUM+SUMC
 .I $$HB S TXT=$J(SUMC,8,2)_" : "_LKH1_$J(LKH,11) D S1
 .I '$$HB S TXT=$J(LKH,11)_LKH1_" : "_$J(SUMC,8,2) D S1
 .
 ;
 S TXT=$TR($J("",35)," ","-") D S1
 ;
 I $$HB S TXT=$J(SSUM,8,2)_$J("k""dq",27) D S1
 I '$$HB S TXT="TOTAL :"_$J($J(SSUM,8,2),27) D S1
 ;
 K @TMPL
 Q
 ;
 ;
S1 D ^W4PCST(TXT,DISP)
 Q
 ;
HB(STAM) ; 
 Q $$^%W1HB 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
