W4POSMSK(NMB) ; [ 22.01.24 10:22 ] [ 24.12.23 16:45 ] [ 17.12.23 12:31 ] 
 N SUGS S SUGS=$$SUGS^W4L(NMB)
 I SUGS,$G(@$$^W4GL("W4POSMSK")@(SUGS)) Q 1
 Q 0
 ;
SAVE(ORD,ZMANI) ;
 N (JB,%ARG,%REM,ORD,ZMANI)
 I '$D(@$$^W4TMPORD@(1)) Q "NOITEMS"
 N GL S GL=$$GL
 N GLREF S GLREF=$$GLREF
 L +@GL:2
 I '$G(ORD) S ORD=$$GETP^%W1PRM("HZM") S:ORD'["M" ORD=0
 ;
 S NOM=+$G(ORD)
 ;
 S NMB=$$NMB^W3HZMST(JB)
 ;
 I 'NOM D
 .I '$G(ZMANI) D
 ..N LAST S LAST=$O(@GL@(9999999),-1)
 ..S NOM=LAST+1
 .
 .I $G(ZMANI),NMB>0 D
 ..S ORD=$$^W4HZFR(NMB)
 ..S NOM=$S(ORD>0:+ORD,1:$O(@GL@(9999999),-1)+1)
 ;
 K @GL@(NOM)
 M @GL@(NOM)=@$$^W4TMPORD
 S I="" F  S I=$O(@GL@(NOM,I)) Q:I=""  I I D
 .N A,QN S A=$G(^(I)),QN=$P(A,"~",5)
 .S $P(^(I),"~",5)=$J(QN,3,3)
 ;
 N H S H=$$^W4DZ
 S SUM=$$TSHL^W3HZMST(JB)
 S MKBL=$$MKBL^W3HZMST(JB)
 S @GLREF@(H,NOM)=NMB_"\"_$ZD($H,"DD.MM.YY 24:60")_"\"_SUM_"\"_MKBL 
 ;
 I $G(ZMANI) D
 .S @GL@(NOM,"ZMANI")=$H
 ;
 I '$G(ZMANI) D
 .K @GL@(NOM,"ZMANI")
 .D PRINTMSK(NOM)
 ;
 L -@GL
 D ^W4KORD(JB)
 D KILL^%W1PRM("HZM")
 Q 1
 ;
 ;
PRINTMSK(NOM) ;
 N (JB,%ARG,%REM,NOM)
 S HD=$G(@$$GL@(NOM))
 D ^W4MDPPC
 ;
 S ST="lwyn zpnfd" D PCST(ST,"BB",1)
 D PCST("")
 S ST=NOM D PCST(ST,"BB",1,1)
 D PCST("")
 S ST=$P(HD,"~",4)_" : dpnfd zwtd onf" D PCST(ST)
 S ST=$$^W4MYDVN_" dcnr 'qn" D PCST(ST)
 S MKBL=$$MKBL^W3HZMST(NOM,$$GL)
 S ST=$$^W4NAME(MKBL)_" :  dpnfd lawn" D PCST(ST)
 ;
 N GL S GL=$$GL
 D PCST("")
 D PCST($$KAV)
 D PCST("")
 S SQN=0,SSUM=0
 ;
 S N="" F  S N=$O(@GL@(NOM,N)) Q:N=""  I N D
 .S A=$G(^(N))
 .S NM=$P(A,"~",3)
 .S QN=$J($P(A,"~",5),3,3)
 .S MH=$P(A,"~",4)
 .S SUM=QN*MH
 .I QN=1 D
 ..S ST=$J(SUM,7,2)_" "_$J(NM,31) D PCST(ST)
 .I QN'=1 D
 ..S ST=NM D PCST(ST)
 ..S ST=$J(SUM,7,2)_" = "_$J(MH,7,2)_" X "_$J(QN,7)_$J("",12) D PCST(ST)
 .S SQN=SQN+$S(SUM'<0:1,1:-1)
 .S SSUM=SSUM+SUM
 ;
 D PCST("")
 D PCST($$KAV)
 D PCST("")
 S ST=$J(SSUM,6,2)_" :       k""dq" D PCST(ST,"BB")
 D PCST("")
 S ST=$J(SQN,6)_" :mihixt k""dq" D PCST(ST,"BB")
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
 ;
COPY(HZMSK)
 N (JB,%ARG,%REM,HZMSK)
 I '$G(HZMSK) Q "NOHZMSK"
 S LAST=$O(@$$^W4TMPORD@(99999),-1)
 S GL=$$GL
 S K=LAST
 S N="" F  S N=$O(@GL@(HZMSK,N)) Q:N=""  I N D
 .S K=K+1
 .S @$$^W4TMPORD@(K)=$G(@GL@(HZMSK,N))
 ;
 S @$$^W4TMPORD@("HZMSK",HZMSK)=$H
 Q 1
 ;
 ;
DELSHOW(HZMSK)
 N (JB,%ARG,%REM,HZMSK)
 I '$G(HZMSK) Q "NOHZMSK"
 S @$$GL@(HZMSK,"DEL")=$H_"\"_$$^W4MYDVN
 Q 1
 ;
PCST(TXT,PCBIG,CENTER,INV) ;
 N (JB,%ARG,%REM,TXT,PCBIG,CENTER,PRINT,%MDP,INV)
 S BIG=($G(PCBIG)["B")
 N WD S WD=$$WDPC
 I $G(BIG) S WD=WD\2
 ;
 I $G(CENTER),'$G(BIG) D  G PCST1
 .S TXT=$$SPA^%L1FRM(TXT)
 .S SM=$J("",WD-$L(TXT)\2)
 .S TXT=$J(TXT_SM,WD)
 .I $G(INV) S TXT=$G(%MDP("I"))_TXT_$G(%MDP("IE"))
 ;
 I $G(CENTER),$G(BIG) D  G PCST1
 .S TXT=$$SPA^%L1FRM(TXT)
 .S SM=$J("",WD-$L(TXT)\2)
 .S TXT=$J(TXT_SM,WD)
 .I $G(INV) S TXT=$G(%MDP("I"))_TXT_$G(%MDP("IE"))
 .S TXT=$G(%MDP(PCBIG))_TXT_$G(%MDP("N"))
 ;
 S TXT=$J(TXT,WD)
 I $G(BIG) S TXT=$G(%MDP(PCBIG))_TXT_$G(%MDP("N"))
PCST1 ;
 S SH=$O(^AA("W4POSMSK-PCST",9999),-1)+1
 ;;S ^AA("W4POSMSK-PCST",SH)=TXT
 D S1^W4HZTH
 Q
 ;
 ;
KAV()
 N ST
 S ST=$TR($J("",$$WDPC)," ","-")
 Q ST
 ;
GL() ;
 Q $$^W4GL("W4TMP")
 ;
GLREF() ;
 Q $$^W4GL("W4TMPREF")
 ;
POS(A) ;
 Q $P(A,"\")
 ;
TIME(A) ;
 Q $P(A,"\",2)
 ;
SUM(A) ;
 Q $P(A,"\",3)
 ;
OVED(A) ;
 Q $P(A,"\",4)
 ;
HZKUP(A) ; 
 Q $P(A,"\",5)
 ;
WDPC() ;
 Q 40
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
