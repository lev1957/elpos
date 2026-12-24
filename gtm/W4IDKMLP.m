W4IDKMLP(JB) ; [ 20.02.26 14:03 ] [ 10.02.26 14:34 ] [ 05.02.26 13:50 ] 
 N (JB,%ARG)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $$NEWMLY^W4PRM,$G(@$$^W4GL("W3PRM")@("NOVWOLD")) D CRTMPPAR^W4MAIN(JB)
 K @$$^W4MAIN("TMPPARI")
 S GL=$$^W4GL("MLPAR")
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S NAME=$G(^(N)) Q:NAME=""
 .D SET(N,NAME,$G(%ARG("CLOSED")))
 Q
 ;
SET(N,NAME,CLS)
 N CLOSED S CLOSED=$$MLMAZAV^W4MLPRT(N) I CLOSED,'$G(CLS) Q
 S NAME=$TR(NAME,""".&-","")
 I NAME?1N.N Q
 N I F I=1:1:$L(NAME," ") D
 .S WORD=$P(NAME," ",I)
 .S WORD=$TR(WORD,"""()#+.-&","")
 .I WORD?.P Q
 .N NMI S NMI=$E($$INVH^%L1FRM(WORD),1,10)
 .S NMI=NMI_$J("",10-$L(NMI))
 .N JJ F JJ=1:1 Q:'$D(@$$^W4MAIN("TMPPARI")@(NMI_JJ))
 .S @$$^W4MAIN("TMPPARI")@(NMI_JJ)=N
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
