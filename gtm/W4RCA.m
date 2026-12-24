W4RCA(HZM,IND) ; [ 25.06.22 11:41 ] [ 24.06.22 06:28 ] [ 14.05.22 15:31 ] 
 ; -- TASHLUM B K-A LE HAZMANA ( LE KABALA - W4PAYCBA )
 ; ------------------------------------------------------
 N (HZM,IND,JB,%ARG,%REM)
 S JB=1
 S ST=^P1HZ(HZM,"CB","V",IND)
 S SUMCA=$P(ST,"*",7)
 S PAY=SUMCA*100
 S UID=$G(^P1HZ(HZM,"EMV",IND,"OUT","UID"))
 I UID="" Q "UIDNOTFOUND"
 S FLOU=$$GETFLOU(HZM,UID)
 I FLOU="" Q "FLOUNOTFOUND" 
 ;
 S STRIN=""
 S STPRM=""
 S $E(STOUT,61,62)="01"
 S $E(STOUT,63)=1
 S $E(STOUT,36,43)=$$TR(PAY,8)
 S $E(STOUT,52,59)="00000000"
 S $E(STOUT,78,85)="00000000"
 S $E(STOUT,86,93)="00000000"
 S $E(STOUT,94,95)="00"
 ;
 D ^W4IN
 D GLORD
 S %REM=$$GET^%W1PRM("REM")
 ;
 S VIZ=""
 ;
TV ;
 S VUID=$G(^P1HZ(HZM,"EMV",IND,"OUT","VUID"))
 I VUID="" Q "VUIDNOTFOUND"
 ;
 S INDL0=$G(@$$^W4GL("TRANL"))
 S INDL=$O(@$$^W4GL("TRANL")@(999999),-1)
 S:INDL<1 INDL=1
 I INDL<INDL0 S INDL=INDL0
 ;
 S GL=$$^W4GL("TRANL")_"("_INDL_",901)"
 S ID=$O(@GL@(99999),-1)+1
 S ID=$TR($J(INDL,5)," ",0)_$TR($J(ID,5)," ",0)
 ;
 S A=$$OU^W4EMV3(FLOU)
 ;
 S ^LV("W4PAYCA-INOUT")=A
 S ER=$P(A,"~"),STA=$P(A,"~",2),S21=""
 S SOUT=$P(A,"~",4),TRAN=$P(A,"~",5)
 S UID=$P(A,"~",6)
 ;
 ;
 I STA["-" S STA="-"_$P(STA,"-",2)
 ;
 I $$^W4AUTHCD(STA),'$$EMV^W4PRM D
 .N TEL,MSG,VTS S VTS=$E(SOUT,25) Q:'VTS
 .S TEL=$$TELCA^W4OPT(VTS)
 .S $P(A,"~",3)=TEL
 ;
 I STA'="000" D  Q ER_";"_STA_";"_TRAN_";"_$$CLWEB^%L1FRM($P(A,"~",3))_";~"_$G(STRIN)_"~"_$G(SOUT)
 .N STRIN S STRIN=$$GETP^%W1PRM("STRIN") Q:$L(STRIN)=0
 .K @$$^W4GL("W4STRIN")@(HZM,"IN",STRIN)
 .D KILL^%W1PRM("STRIN")
 ;
 D
 .N IND S IND=$O(@$$^W4GIO@(99999999),-1)+1
 .S @$$^W4GIO@(IND,"IN")=STRIN
 .S @$$^W4GIO@(IND,"OU")=A
 ;
 S S21=""
 S TRAN("IN")=STRIN
 ;
 S TIPCA=0
 I STA="000" D
 .S S21=$$^W4TRAN(SOUT,TRAN,TIPCA)
 ;
OKEND ;
 Q "OK;000;;;~"_$G(STRIN)_"~"_$G(SOUT)
 ;
 ;
GLORD D GLORD^W4HZMST
 Q
 ;
 ;
GETCA(ST,LET)
 N A,A1,J S A=$P(ST,LET,2)
 S A1=""
 F J=1:1:$L(A) Q:$E(A,J)?1U  S A1=A1_$E(A,J)
 Q A1
 ;
PUTCA(ST,LET,VL,FROM,TO)
 N A,A1,PREF,POST,VLN S A=$P(ST,LET,2)
 S PREF=$P(ST,LET,1)
 S VLN="" F J=1:1:$L(A) Q:$E(A,J)?1U  S VLN=VLN_$E(A,J)
 S POST=$E(A,J,255)
 I $G(FROM),$G(TO) S $E(VLN,FROM,TO)=VL
 E  S VLN=VL
 S A1=PREF_LET_VLN_POST
 Q A1
 ;
INOUT(STRIN,UIDBIT) ;
 N A S A=""
 S A=$$^W4STRINW(STRIN,$G(UIDBIT)) ; --- STRIN+HIYUV
 Q A
 ;
 ;
DBL(STRIN) ;
 I '$G(HZM) Q 0
 ;
 ;
 I $$GET^W4TMPPAY(3,"SUM")<0 Q 0
 ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","V",N)) Q:N=""  D  Q:OK
 .I $E($G(^(N,"STRIN")),1,65)=$E(STRIN,1,65),STRIN'["BC" S OK=1,@$$^W4ORD@(HZM,"DBLIN")=STRIN_"\"_$H_"\"_$$^W4MYDVN
 Q OK
 ;
 ;
TR(VL,LN) ;
 Q $$TR^W4STRINW(VL,LN)
 ;
GETFLOU(HZM,UID) ;
 N M
 N OBR,FL,SZ,K,A
GETFLOU1 ;
 S OBR="/tmp/tmpemvou*_"_HZM_"_*"
 ;
 S FL=$ZSEARCH(OBR)
 I FL="" Q "" 
 S SZ=$P($$^%L1FLP(FL),"^",2)
 I SZ<1000 D  G GETFLOU1
 .ZSY "mv "_FL_" /tmp/eremvou"_$P(FL,"tmpemvou",2)
 I $D(M(FL)) Q ""
 S M(FL)=""
 O FL:(REWIND:READONLY) 
 U FL R A C FL
 I A[("""uid"":"""_UID_"""") Q FL
 G GETFLOU1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
