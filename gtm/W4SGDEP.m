W4SGDEP(DT,DISP) ; [ 23.11.22 10:56 ] [ 16.06.20 09:20 ] [ 15.06.20 21:23 ] 
 N (JB,%ARG,DISP,DT) 
 S TEMP=$$^W4MAIN("TEMP")
 S SM=3
 S TXT="" D S1(""),S1("")
 ;
 I '$$TOT(DT) D
 .I $$HB S TXT=$$^%L1DC(DT,1)_" - l mihixt zewlgn g""ec " D S1(TXT)
 .I '$$HB S TXT=$$PCTX("REPORTDEPSALES","S")_" "_$$^%L1DC(DT,1) D S1(TXT)
 ;
 I $$TOT(DT) D
 .D RNGDAT^W4TELREP(DT)
 .I $$HB S TXT=RNGDAT_" - l mihixt zewlgn g""ec " D S1(TXT)
 .I '$$HB S TXT=$$PCTX("REPORTDEPSALES","S")_" "_RNGDAT D S1(TXT)
 ;
 I $$HB S TXT="  mekq : zenk :    dwlgn my    "
 I '$$HB S TXT="   "_$$PCTX("DEPNAME","S")_"   : "_$$PCTX("QN","S")_" : "_$$PCTX("SUM","S")_" "
 S L=$L(TXT) D KAV(L)
 S PRKOT=1 D S1(TXT) K PRKOT
 D KAV(L)
 ;
 K MDPAR S (SKAM,SSUM)=0
 F I=1:1 Q:'$D(@TEMP@(I))  D
 .D G^%L1SCV("W4DP1",^(I))
 .S DEP=+$$DEP^W4P(PAR)
 .S $P(MDPAR(DEP),"*")=$G(MDPAR(DEP))+KAM
 .S $P(MDPAR(DEP),"*",2)=$P($G(MDPAR(DEP)),"*",2)+SUM
 .S SKAM=SKAM+KAM
 .S SSUM=SSUM+SUM
 ;
 S DEP="" F  S DEP=$O(MDPAR(DEP)) Q:DEP=""  D
 .S KAM=$P(MDPAR(DEP),"*"),SUM=$P(MDPAR(DEP),"*",2)
 .S DEP1=$G(^DEP(DEP))
 .I $$HB S TXT=$J(SUM,6,1)_" :"_$J(KAM,5)_" : "_$$HBR^%L1FRM(DEP1,16) D S1(TXT)
 .I '$$HB S TXT=$$ENG^%L1FRM(DEP1,16)_" : "_$J(KAM,5)_" : "_$J(SUM,6,1) D S1(TXT)
 ;
 D
 .D KAV(L)
 .I $$HB S TXT=$J(SSUM,6,1)_" :"_$J(SKAM,5)_" : k""dq" D S1(TXT)
 .I '$$HB S TXT=$$PCTX("TOTAL","S")_" : "_$J(SKAM,5)_" : "_$J(SSUM,6,1) D S1(TXT)
 ;
 I $G(PRINT)>0 D ^W4CUT($G(%MDP("CUT"))) 
 Q
 ;
S1(TXT) D ^W4PCST(TXT,DISP)
 Q
 ;
KAV(L) ; 
 N TXT S TXT=$TR($J("",L)," ","-") D S1(TXT)
 Q
 ;
TOT(DT) ;
 I $G(DT)["-" Q 1
 Q 0
 ;
PCTX(KEY,L,PRM) ; 
 Q $$^W4PCTX(KEY,$G(L),$G(PRM)) 
 ;
HB(STAM) ; 
 Q $$^%W1HB 
 
 
 
 
 
 
 
 
 
 
 
