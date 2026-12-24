W4AIDF(PRM) ; [ 22.06.18 06:34 ] [ 11.01.17 05:20 ] [ 22.11.16 11:59 ] 
 N (JB,%ARG,PRM)
 S QN0=$P(PRM,";") S:'QN0 QN0=1
 S PAR0=$P(PRM,";",2) Q:PAR0=""
 N LAST,TMPORD,I S TMPORD=$$^W4TMPORD
 ;
 S SHEM=$$SHEM^W4P(PAR0)
 S NMB=$$NMB^W3HZMST(JB)
 S MH0=$$MH^W4P(PAR0)
 S STPAR0="0~"_PAR0_"~"_SHEM_"~"_MH0_"~"_QN0
 ;
 N GLQNDF S GLQNDF=$$^W4GL("QNDEF")
 S P1SETA=$$^W4GL("P1SETA")
 S LAST=$O(@TMPORD@(999999),-1)
 S I=LAST+1
 ;
 S @TMPORD@(I)=STPAR0
 ;
 N REF S REF=$$REF^W4EZAT(PAR0)
 ;
 N MVRM,N,NP,NS
 N SET S SET="" F  S SET=$O(@REF@(SET)) Q:SET=""  D
 .S NS=$E(SET,2,10) Q:'NS
 .S N="" F  S N=$O(@P1SETA@(NS,N)) Q:N=""  D
 ..S NP=$G(^(N))
 ..S QNDEF=$G(@GLQNDF@(PAR0,N)) Q:'QNDEF
 ..S MVRM(NS,NP)=N_";"_QNDEF
 .
 .S NP="" F  S NP=$O(MVRM(NS,NP)) Q:NP=""  D
 ..I '$D(MSET(NS)) D
 ...S I=I+1
 ...S NMSET=$P($G(@P1SETA@(NS)),"\")
 ...S @TMPORD@(I)="1~"_SET_"~"_NMSET_"~"
 ...S MSET(NS)=""
 ..S I=I+1
 ..S N=$P($G(MVRM(NS,NP)),";") Q:'N
 ..S QNDEF=$P($G(MVRM(NS,NP)),";",2)
 ..S MHT=$G(@$$^W4GL("MHT")@(PAR0,N))
 ..S @TMPORD@(I)="1~"_N_"~"_$$SHEM^W4P(N)_"~"_$J(MHT,2,2)
 ..S @TMPORD@(I)=@TMPORD@(I)_"~"_(QN0_"*"_QNDEF)
 ;
 D KILL^%W1PRM("STPAR0")
 Q (LAST+1)
 
 
 
 
 
 
 
 
 
 
 
 
 
