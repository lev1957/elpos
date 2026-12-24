W4REPTL1 ; [ 06.04.23 18:45 ] [ 02.03.22 16:57 ] [ 12.09.21 13:17 ] 
 N (JB,%ARG,%REM)
 Q:$G(%ARG("SHOW"))=0
 D ^W4IN
 D ^%W1ARG
 D GET
 ;
 S %SCRN="W4REPTL1"
 S S4B=""
 D PC^W4DMANY
 Q
 ;
 ;
GET ;
 K @$$TMP
 ;
 K @$$^W4MAIN("TMPREPB")
 ;
 N I,N,DATMH,HZMMH,TL,SUMTL,DATTS,HZMTS,SUMTS,A,FOR,PAID
 ;
 S I=0,(SSUMTL,SSUMTS)=0
 S MEDT=$$^%L1DC(METRH,3)
 S ADDT=$$^%L1DC(ADTRH,3)
 ;
 S N="" F  S N=$O(@$$^W4GL("KLIN")@("CB",N)) Q:N=""  D
 .I $G(METL),N<METL Q 
 .I $G(ADTL),N>ADTL Q 
 .N LK S LK=$G(^(N)) Q:LK=""
 .S A=$G(@$$GLCB^W4CBGET(LK,N))
 .S FOR=$G(^(N,"FOR")) Q:FOR=""
 .S DATMH=""
 .N DATMH S DATMH=$$DAT^W4LCBCR(N) ; -- TAARIH AFAKAT TLUSH
 .N DTMH S DTMH="" I DATMH S DTMH=$$^%L1DC(DATMH,4)
 .I VD=1,DTMH<MEDT!(DTMH>ADDT) Q
 .S SUMTL=$$TOT^W4LCBCR(N)
 .S PAID=""
 .
 .I $D(@$$GLCB^W4CBGET(LK,N)@("PAID"))=1 D
 ..S PAID=$G(^("PAID"))
 ..S HZMTS=$P(PAID,"\",1)
 ..S SUMTS=$P(PAID,"\",2)
 ..
 .I $D(@$$GLCB^W4CBGET(LK,N)@("PAID"))>9 D
 ..S PAID=$G(@$$GLCB^W4CBGET(LK,N)@("PAID",1))
 ..S HZMTS=$P(PAID,"\",1)
 ..S SUMTS=$P(PAID,"\",2)
 .
 .S LK1=$G(@$$GLCB^W4CBGET(LK,N)@("LKHNAME"))
 .N DTTS S DTTS=$P(PAID,"\",3)
 .I VD=2,DTTS<MEDT!(DTTS>ADDT) Q
 .S DATTS="" I DTTS S DATTS=$$^%L1DC(DTTS,1)
 .S HZMTS=$P(PAID,"\",1)
 .S SUMTS=$J($P(PAID,"\",2),2,2)
 .S SSUMTS=SSUMTS+SUMTS
 .S SSUMTL=SSUMTL+SUMTL
 .S I=I+1,@$$TMP@(I)=N_"\\"_$$^%L1DC(DATMH,1)_"\"_LK_"\"_LK1_"\"_FOR_"\"_SUMTL_"\"_HZMTS_"\"_DATTS_"\"_SUMTS
 .
 .S N1="" F  S N1=$O(@$$GLCB^W4CBGET(LK,N)@("TLMN",N1)) Q:N1=""  D
 ..S B=$G(^(N1))
 ..I $G(METL),N1<METL Q 
 ..I $G(ADTL),N1>ADTL Q 
 ..S SUMTL1=$J($P(B,"\"),2,2)
 ..S DATMH1=$P(B,"\",2)
 ..S DTMH1="" I DATMH1 S DTMH1=$$^%L1DC(DATMH1,3)
 ..I VD=1,DTMH1<MEDT!(DTMH1>ADDT) Q
 ..S HZMTS1=$P(B,"\",4)
 ..S SUMTS1=$J($P(B,"\",5),2,2)
 ..S SSUMTS=SSUMTS+SUMTS1
 ..S DATTS1=$P(B,"\",6)
 ..S DTTS1="" I DATTS1 S DTTS1=$$^%L1DC(DATTS1,3)
 ..I VD=2,DTTS1<MEDT!(DTTS1>ADDT) Q
 ..S I=I+1,@$$TMP@(I)=(N_"-"_N1)_"\\"_$$^%L1DC(DATMH1,1)_"\"_LK_"\"_LK1_"\"_FOR_"\[ "_SUMTL1_" ]\"_HZMTS1_"\"_DATTS1_"\"_SUMTS1_"\"_N_$S(N1>1:"-"_(N1-1),1:"")
 ;
 D CRTMPTLM(VD,MEDT,ADDT)
 ;
 S SQN=I
 ;
 S SUM4B=$$BG^W4MAIN("S4B")_"99999)"
 S @SUM4B=$$H2U^%L1FRM(SQN_" : miyelz k""dq")_"\\\\\\"_$J(SSUMTL,2,2)_"\\\"_$J(SSUMTS,2,2)_"\"
 Q
 ;
 ;
CHKPRM(STAM) ;
 Q $$DATRNG^W4REPSCR(METRH,ADTRH)
 ;
TR ;
 Q
 ;
TDCB ;
 N A S A=$G(@$$TMP@(BG))
 N CB S CB=$P(A,"\") Q:'CB
 N LK S LK=$G(@$$^W4GL("KLIN")@("CB",CB)) Q:LK=""
 W " style=""cursor:pointer;color:black"
 I A["--\--" W ";font-weight:bold;font-size:"_$$^W3FSZ(11)
 I A'["--\--" W ";font-size:"_$$^W3FSZ(11)
 W """"
 W " onClick=""ShowReceipt('"_CB_"','"_LK_"','ifr')"""
 Q
 ;
TDHZ ;
 N A S A=$G(@$$TMP@(BG))
 N HZ S HZ=$P(A,"\",8) Q:'HZ
 W " style=""cursor:pointer;color:black"
 I A["--\--" W ";font-weight:bold;font-size:"_$$^W3FSZ(11)
 I A'["--\--" W ";font-size:"_$$^W3FSZ(11)
 W """"
 W " onClick=""ShowOrder('"_HZ_"','ifr')"""
 Q
 ;
TMP(STAM) ;
 Q $$^W4MAIN("S4B")
 ;
 ;
CRTMPTLM(VD,MEDT,ADDT)
 N (JB,%ARG,%REM,VD,MEDT,ADDT,METL,ADTL,I,SSUMTL,SSUMTS,NOTLMTS)
 S N="" F  S N=$O(@$$^W4GL("W4TLMTN")@(N)) Q:N=""  D
 .I $G(METL),N<METL Q 
 .I $G(ADTL),N>ADTL Q 
 .S DTMH=$$DTMH^W4TLMTN(N)
 .I VD=1,N>0,DTMH<MEDT!(DTMH>ADDT) Q  ; -- LEFI TAARIH REHISHA
 .S HZMKN=$$HZM^W4TLMTN(N)
 .S LK=$$PAYERTEL^W4TLMTN(N)
 .S LK1=$$PAYERNAME^W4TLMTN(N)
 .S RCP=$$RCP^W4TLMTN(N)
 .S ODEFFROM=$$ODEFFROM^W4TLMTN(N)
 .S SUMTL=$J($$SUM^W4TLMTN(N),2,2)
 .I ODEFFROM S SUMTL="[ "_SUMTL_" ]"
 .S DTTS=$$DTTS^W4TLMTN(N)
 .I VD=2,DTTS<MEDT!(DTTS>ADDT) Q  ; -- LEFI TAARIH MIMUSH
 .I VD=1,N<0,DTTS<MEDT!(DTTS>ADDT) Q  ; -- LEFI TAARIH REHISHA
 .S SSUMTL=$G(SSUMTL)+SUMTL
 .S DATTS=""
 .I DTTS S DATTS=$$^%L1DC(DTTS,1)
 .S HZMTS=$$HZMPAID^W4TLMTN(N)
 .S SUMTS=$$PAID^W4TLMTN(N)
 .I DTTS!SUMTS!'$$SUM^W4TLMTN(N),$D(NOTLMTS) Q
 .S SSUMTS=$G(SSUMTS)+SUMTS
 .S I=$G(I)+1
 .N DATMH S DATMH="" I DTMH S DATMH=$$^%L1DC(DTMH,1)
 .S @$$TMP@(I)=$TR(N,"-","")_"\"_HZMKN_"\"_DATMH_"\"_LK_"\"_LK1_"\"_RCP_"\"_SUMTL_"\"_HZMTS_"\"_DATTS_"\"_SUMTS_"\"_ODEFFROM
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
