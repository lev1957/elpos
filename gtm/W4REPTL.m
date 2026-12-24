W4REPTL ; [ 16.01.16 16:05 ] [ 15.01.16 17:02 ] [ 20.07.15 08:42 ]
 N (JB,%ARG,%REM)
 Q:$G(%ARG("SHOW"))=0
 D ^W4IN
 D ^%W1ARG
 ;
 D GET
 ;
 S %SCRN=$$SCRN
 ;
 S VD=$S(VD=1:"dxikn jix`z itl",1:"melyz jix`z itl")
 D PCPRM^W4DMANY(%SCRN)
 Q
 ;
 ;
GET ;
 N TMP S TMP=$$^W4MAIN("TMPREP")
 K @TMP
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
 .N LK S LK=$G(^(N)) Q:LK=""
 .S A=$G(@$$GLCB^W4CBGET(LK,N))
 .S FOR=$G(^(N,"FOR")) Q:FOR=""
 .S DATMH=""
 .N DATMH S DATMH=$$DAT^W4LCBCR(N) ; -- TAARIH AFAKAT TLUSH
 .N DTMH S DTMH=$$^%L1DC(DATMH,4)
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
 .S SSUMTL=SSUMTL+SUMTL
 .N DTTS S DTTS=$P(PAID,"\",3)
 .I VD=2,DTTS<$$^%L1DC(METRH,3)!(DTTS>$$^%L1DC(ADTRH,3)) Q
 .S DATTS="" I DTTS S DATTS=$$^%L1DC(DTTS,1)
 .S HZMTS=$P(PAID,"\",1)
 .S SUMTS=$J($P(PAID,"\",2),2,2)
 .S SSUMTS=SSUMTS+SUMTS
 .S I=I+1,@TMP@("G",I)=N_"\"_$$^%L1DC(DATMH,1)_"\"_LK_"\"_LK1_"\"_FOR_"\"_SUMTL_"\"_DATTS_"\"_HZMTS_"\"_SUMTS
 .
 .S N1="" F  S N1=$O(@$$GLCB^W4CBGET(LK,N)@("TLMN",N1)) Q:N1=""  D
 ..S B=$G(^(N1))
 ..S SUMTL1=$J($P(B,"\"),2,2)
 ..S DATMH1=$P(B,"\",2)
 ..S HZMTS1=$P(B,"\",4)
 ..S SUMTS1=$J($P(B,"\",5),2,2)
 ..S DATTS1=$P(B,"\",6)
 ..S I=I+1,@TMP@("G",I)=(N_"-"_N1)_"\"_$$^%L1DC(DATMH1,1)_"\"_LK_"\"_LK1_"\"_FOR_"\[ "_SUMTL1_" ]\"_DATTS1_"\"_HZMTS1_"\"_SUMTS1
 ;
 S N="" F  S N=$O(@$$^W4GL("W4TLMTN")@(N)) Q:N=""  D
 .S DTMH=$$DTMH^W4TLMTN(N)
 .S LK=$$PAYERTEL^W4TLMTN(N)
 .S LK1=$$PAYERNAME^W4TLMTN(N)
 .S RCP=$$RCP^W4TLMTN(N)
 .S SUMTL=$J($$SUM^W4TLMTN(N),2,2)
 .I $$ODEFFROM^W4TLMTN(N) S SUMTL="[ "_SUMTL_" ]"
 .S DATTS=$$^%L1DC($$DTTS^W4TLMTN(N))
 .S HZMTS=$$HZMPAID^W4TLMTN(N)
 .S SUMTS=$$PAID^W4TLMTN(N)
 .S I=I+1
 .S @TMP@("G",I)=N_"\"_$$^%L1DC(DTMH,1)_"\"_LK_"\"_LK1_"\"_RCP_"\"_SUMTL_"\"_DATTS_"\"_HZMTS_"\"_SUMTS
 Q
 ;
 ;
CHKPRM(STAM) ;
 Q $$DATRNG^W4REPSCR(METRH,ADTRH)
 ;
SCRN(STAM) ;
 Q "W4REPTL"
 ;
TR ;
 Q
 ;
TDCB ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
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
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N HZ S HZ=$P(A,"\",8) Q:'HZ
 W " style=""cursor:pointer;color:black"
 I A["--\--" W ";font-weight:bold;font-size:"_$$^W3FSZ(11)
 I A'["--\--" W ";font-size:"_$$^W3FSZ(11)
 W """"
 W " onClick=""ShowOrder('"_HZ_"','ifr')"""
 Q
 
 
 
 
