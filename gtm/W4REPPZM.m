W4REPPZM ; [ 07.01.21 12:16 ] [ 10.02.19 11:45 ] [ 25.10.17 12:12 ] 
 N (JB,%ARG,%REM)
 Q:$G(%ARG("SHOW"))=0
 D ^W4IN
 D ^%W1ARG
 D GET
 ;
 S %SCRN="W4REPPZM"
 S S4B=""
 D PC^W4DMANY
 Q
 ;
 ;
GET ;
 K @$$TMP
 D GLDEF
 ;
 K @$$^W4MAIN("TMPREPB")
 ;
 N I,N,DATMH,HZMMH,TL,SUMTL,DATTS,HZMTS,SUMTS,A,FOR,PAID
 ;
 S I=0,(SSUMPZM,SSUMTS)=0
 S MEDT=$$^%L1DC(METRH,3)
 S ADDT=$$^%L1DC(ADTRH,3)
 ;
 S VRM=$$^W4MAIN("VRM")
 K @VRM
 ;
 S N="" F  S N=$O(@GLPZM@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLPZM@(N,N1)) Q:N1=""  D
 ..S A=$G(^(N1))
 ..S DT=$S(VD=1:$$DTMH(A),1:$$DTTS(A))
 ..S DT=$TR($J(DT,5)," ",0)
 ..S @VRM@(DT_N1)=A ; -- N1 - AZMANA
 ;
 S K="" F  S K=$O(@VRM@(K)) Q:K=""  D
 .S A=$G(^(K))
 .S DTMH=$$DTMH(A)
 .S N=$E(K,6,255) Q:N=""
 .;
 .I VD=1,DTMH<MEDT!(DTMH>ADDT) Q
 .S HZKN=N
 .S CONT=$TR($G(@GLORD@(N,"PIZUIM")),"_",$C(10)) Q:CONT=""&(VD=1)
 .S DATMH=$ZD(DTMH,"DD.MM.YY")
 .S MZMN=$$GETRKV(N,"MAZMIN")
 .S DTTS=$$DTTS(A)
 .;
 .I VD=2,DTTS<MEDT!(DTTS>ADDT) Q
 .S DATTS="" I DTTS S DATTS=$ZD(DTTS,"DD.MM.YY")
 .;
 .S HZTS=$$HZTS(A)
 .S PELE=$$GETRKV(N,"PELE")
 .S CMPN=$$GETRKV(N,"COMP")
 .S CAUSE=$$GETRKV(N,"COMPENSREASON")
 .S AD=$$GETRKV(N,"COMPENSUPTO")
 .S CONT=$TR($G(@GLORD@(N,"PIZUIM")),"_",$C(10))
 .S I=I+1
 .S @$$TMP@(I)=HZKN_"\"_DATMH_"\"_MZMN_"\"_PELE_"\"_CMPN_"\"_CAUSE_"\"_CONT_"\"_AD_"\"_HZTS_"\"_DATTS
 ;
 S SQN=I
 S SUM4B=$$BG^W4MAIN("S4B")_"99999)"
 S @SUM4B=$$TV^%W1DICT($$^%W1LNG,"TOTAL")_"\"_SQN
 Q
 ;
 ;
CHKPRM(STAM) ;
 Q $$DATRNG^W4REPSCR(METRH,ADTRH)
 ;
TR ;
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
DTMH(A) ; 
 Q +$P(A,"\") 
 ;
HZTS(A) ; 
 Q $P(A,"\",3)
 ;
DTTS(A) ; 
 N DTTS S DTTS=""
 N HZTS S HZTS=$$HZTS(A) 
 ;
 I HZTS D
 .I $$DLVWEB S DTTS=$$^%L1DC($P($$DATCB^W3HZMST(HZTS,$$^W3ORD)," "),3) Q
 .S DTTS=$$^%L1DC($$DATK^W4HZMST(HZTS),3)
 Q DTTS 
 ;
 ;
GLDEF ; 
 S GLORD=$$^W4ORD 
 I $$DLVWEB S GLORD=$$^W3ORD
 S GLPZM=$$^W4GL("W4PIZUIM") 
 I $$DLVWEB S GLPZM=$$^W4GL("W3PIZUIM") 
 Q 
 ;
DLVWEB(STAM) ;
 Q $$DLVWEB^W4DLVCSR 
 ;
GETRKV(ORD,RKV) ; 
 N A
 I RKV="MAZMIN",$$DLVWEB S RKV="MZMNM"
 I '$$DLVWEB X "S A=$$"_RKV_"^W4HZMST("_ORD_")"
 I $$DLVWEB D
 .X "S A=$$"_RKV_"^W3HZMST("_ORD_","""_$$^W3ORD_""")"
 .I RKV="MZMNM",A="" S A=$$NAME^W3HZMST(ORD,$$^W3ORD)
 Q A 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
