W4SGKVZ(DT,DISP) ; [ 22.04.21 16:57 ] [ 21.04.21 08:12 ] [ 16.06.20 09:20 ] 
 N (JB,%ARG,DISP,DT) 
 S TEMP=$$^W4MAIN("TEMP")
 S SM=3
 S TXT="" D S1(""),S1("")
 ;
 I '$$TOT(DT) D
 .I $$HB S TXT=$$^%L1DC(DT,1)_" -l mihixt zeveaw  g""ec " D S1(TXT)
 .I '$$HB S TXT=$$PCTX("REPORTGRSALES","S")_" "_$$^%L1DC(DT,1) D S1(TXT)
 ;
 I $$TOT(DT) D
 .D RNGDAT^W4TELREP(DT)
 .I $$HB S TXT=RNGDAT_" - l mihixt waevez g""ec " D S1(TXT)
 .I '$$HB S TXT=$$PCTX("REPORTGRSALES","S")_" "_RNGDAT D S1(TXT)
 ;
 I $$HB S TXT="  mekq : zenk :    dveaw  my    "
 I '$$HB S TXT="   "_$$PCTX("GRNAME","S")_"   : "_$$PCTX("QN","S")_" : "_$$PCTX("SUM","S")_" "
 S L=$L(TXT) D KAV(L)
 S PRKOT=1 D S1(TXT) K PRKOT
 D KAV(L)
 ;
 K MDPAR S (SKAM,SSUM)=0
 F I=1:1 Q:'$D(@TEMP@(I))  D
 .D G^%L1SCV("W4DP1",^(I))
 .S KVZ=+$$SUG^W4P(PAR)
 .S $P(MDPAR(KVZ),"*")=$G(MDPAR(KVZ))+KAM
 .S $P(MDPAR(KVZ),"*",2)=$P($G(MDPAR(KVZ)),"*",2)+SUM
 .S SKAM=SKAM+KAM
 .S SSUM=SSUM+SUM
 ;
 S KVZ="" F  S KVZ=$O(MDPAR(KVZ)) Q:KVZ=""  D
 .S KAM=$P(MDPAR(KVZ),"*"),SUM=$P(MDPAR(KVZ),"*",2)
 .S KVZ1=$G(@$$^W4GL("PARSUG")@(KVZ))
 .I $$HB S TXT=$J(SUM,6,1)_" :"_$J(KAM,5)_" : "_$$HBR^%L1FRM(KVZ1,16) D S1(TXT)
 .I '$$HB S TXT=$$ENG^%L1FRM(KVZ1,16)_" : "_$J(KAM,5)_" : "_$J(SUM,6,1) D S1(TXT)
 ;
 D
 .D KAV(L)
 .I $$HB S TXT=$J(SSUM,6,1)_" :"_$J(SKAM,5)_" : k""dq" D S1(TXT)
 .I '$$HB S TXT=$$PCTX("TOTAL","S")_" : "_$J(SKAM,5)_" : "_$J(SSUM,6,1) D S1(TXT)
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
