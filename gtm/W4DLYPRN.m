W4DLYPRN(HZM,JB) ; [ 21.08.25 12:50 ] [ 03.08.25 10:25 ] [ 26.05.24 10:30 ] 
 N (JB,%ARG,HZM) 
 S GLDLY=$$^W4GL("W4DLYPRN")
 S DT=$$^%L1DC($$TRH^W4HZMST(HZM),3)
 S SHAA=$$SHAA^W4HZMST(HZM)
 ;
 S DATCB=$$DATCB^W4HZMST(HZM)
 N TMCB S TMCB=$P(DATCB,"  ",2)
 S DTCB=$$^%L1DC($P(DATCB," "),3)_","_(TMCB*3600+($P(TMCB,":",2)*60))
 S RZN0=$$DIF^%L1TIME(DT_","_(SHAA*3600+($P(SHAA,":",2)*60)),DTCB)
 S RZN=$$DIF^%L1TIME(DT_","_(SHAA*3600+($P(SHAA,":",2)*60)),$H)
 ;
 I RZN<-40 Q
 ;
 I $$GETP^%W1PRM("BGJ")=HZM D KILL^%W1PRM("BGJ")
 ;
 S IR=$$IR^W4HZMST(HZM)
 S AZR=$$AZOR^W4HZMST(HZM)
 ;
 S MN=SHAA*60+$P(SHAA,":",2)
 S DAKOT=$$DAKOT^W4HZPCHD(IR,AZR)
 ;
 S DLYPRN=$$DLYPRN^W4PRM
 S SM=+DLYPRN
 I $$TAKEAWAY^W4HZMST(HZM) D
 .S DAKOT=$$THZTAW^W3TIME
 .I $$WOLT^W4HZMST(HZM) S DAKOT=30 ; -- 26.05.24
 ;
 S MN=MN-DAKOT ;;-5
 I MN<0 D
 .S MN=MN+(24*60)
 .S DT=DT-1
 ;
 S SEC=MN*60
 S JB1=$P(JB,".")
 S IND=DT_$TR($J(SEC,5)," ",0)_$TR($J(HZM,10)," ",0)_$TR($J(JB1,10)," ",0)
 N LASTIND
 S LASTIND=$O(@GLDLY@(""),-1)
 I $E(IND,1,10)=$E(LASTIND,1,10) D
 .S IND=DT_$TR($J(SEC+3,5)," ",0)_$TR($J(HZM,10)," ",0)_$TR($J(JB1,10)," ",0)
 .
 S @$$^W4ORD@(HZM,"SVTIME1")=DT_","_+$E(IND,6,10)_"\"_$$^W4MYDVN_"\JB="_$G(JB)_"\"_$$MKBL^W4HZMST(HZM)
 S @$$^W4ORD@(HZM,"SVTIME1",$H)=DT_","_+$E(IND,6,10)_"\"_$$^W4MYDVN_"\JB="_$G(JB)_"\"_$$MKBL^W4HZMST(HZM)
 ;
 L +@GLDLY@(IND):1
 S @GLDLY@(IND)=HZM_"\"_AZR_"\"_DAKOT
 L -@GLDLY@(IND)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
