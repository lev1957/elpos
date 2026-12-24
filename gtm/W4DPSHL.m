W4DPSHL(MEDAT,ADDAT) ; DOCH HAZMANOT;   [ 16.12.17 11:36 ] [ 20.04.17 17:18 ] [ 23.11.11 19:01 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT,%REPN)
 D ^W4IN,^%W1PCVRM K @VRM
 S D1=$$^%L1DC(MEDAT,3),D2=$$^%L1DC(ADDAT,3)
 ;
 F NN=D1:1:D2 I $D(@$$^W4REF@(NN)) S N1="" D
 .F  S N1=$O(@$$^W4REF@(NN,N1)) Q:N1=""  D
 ..I $$^W4HZMH(N1) Q
 ..I $$^W4PIZUL(N1) Q
 ..S HZM=N1,SSUM=0 N MZ,PAR D
 ...S NMB=$$NMB^W4HZMST(HZM) Q:$$^W4MSL(NMB)  D PLU1
 ;
 S %REPN="W4SHPR"
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("MEDAT")=MEDAT,%REPN("ADDAT")=ADDAT
 S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 D PUT^%W1PRM("HRFREP","w4dpshl.jsp?JB="_JB)
END Q
 ;
PLU1 N I,PAR,RF
 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .S PAR=$$PAR^W4HZMST(HZM,I) S RF=^(I) D
 ..Q:'$L(PAR)  S SUGS=$$SUGL^W4L(NMB)  S:'SUGS SUGS=0 D PLU2
 ..N N S N="" F  S N=$O(@$$^W4ORD@(HZM,I,N)) Q:N=""  D
 ...S RF=^(N),PAR=N D PLU3
 Q
 ;
PLU2 ;
 N COL,PRC,SUM,ST,SUG,N,A
 S COL=$P(RF,"\",5),PRC=$P(RF,"\",4),COLP=COL
 S SUM=PRC*COL
 I PAR'["%" D
 .S PARO=PAR
 .S SUGP=+$$SUG^W4P(PAR),DEP=+$$DEP^W4P(PAR)
 ;
 S A="" I $D(PARO) S A=$G(@VRM@(SUGS,NMB,DEP,SUGP,PARO))
 S $P(A,"*",1)=$P(A,"*",1)+COLP
 I PAR'["%" S $P(A,"*",3)=$P(A,"*",3)+SUM D HNH
 I PAR["%" S SUM=$P(RF,"\",7),$P(A,"*",2)=$P(A,"*",2)-SUM
 I $D(PARO) S @VRM@(SUGS,NMB,DEP,SUGP,PARO)=A
 Q
 ;
PLU3 ;
 N ST0,COL,PRC,SUM,PARO,SUMHN
 S ST0=$P(RF,"\",2,25)
 S PARO=PAR N PAR S PAR=PARO
 I $E(PAR,1,2)="A-" D  G PLU31
 .S COL=+ST0,SUM=0,PRC=0
 .S PARO=PAR,PAR="A-"_$P(PAR,"-",3)
 I ST0["\+\" D
 .S COL=($L(ST0,"+\")-1)*COLP
 .S SUM=$P(ST0,"\",6)*COLP
 I ST0'["\+\" D
 .S COL=$P(ST0,"\",2) S:'COL COL=COLP
 .S SUM=$P(ST0,"\")*COL
 S PRC=$P(ST0,"\")
 ;
PLU31 N SUGP S SUGP=+$$SUG^W4P(PAR)
 S DEP=+$$DEP^W4P(PAR)
 S A=$G(@VRM@(SUGS,NMB,DEP,SUGP,PAR))
 S $P(A,"*",1)=$P(A,"*",1)+COL
 S $P(A,"*",3)=$P(A,"*",3)+SUM
 S @VRM@(SUGS,NMB,DEP,SUGP,PAR)=A
 Q
 ;
 ;
PAR N A S A=$G(@GLOB)
 S x1=$P(A,"*",1),x2=$P(A,"*",3)
 S x3=$P(A,"*",2)
 S x4=$P(A,"*",4)
 S x5=$J(x2-x3-x4,2,2)
 S PAR1=$$SHEM^W4P(PAR)
 I $G(SUGS),$G(^SUGS(SUGS))["OTH" D
 .S x2=$J($$MH^W4P(PAR)*x1,2,2),x4=x2-x3
 .S x5=$J(x2-x3-x4,2,2)
 Q
 ;
HNH ;
 Q
 
 
 
