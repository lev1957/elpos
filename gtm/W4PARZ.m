W4PARZ ;                [ 13.07.17 08:33 ] [ 12.07.17 19:40 ] [ 15.09.16 09:41 ] 
 N (JB,%REM,%ARG,P1DZ,NZ,P1X,DISP,DOCH,P1TOT)
 S SM=0 D ^W4MDPPC
 S DISP=$G(DISP)
 I 'DISP,$G(NZ) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 S TXT="" D W(TXT,DISP) S TXT="" D W(TXT,DISP)
 ;
 I '$D(P1TOT) D
 .I '$$DEP D
 ..I $$HB S TXT=$J("",6)_$$^%L1DC(P1DZ,1)_" - l mihixt zxikn g""ec " D W(TXT,DISP)
 ..I '$$HB S TXT=$J("",6)_$$PCTX("REPORTITEMSALES","S")_" "_$$^%L1DC(P1DZ,1) D W(TXT,DISP)
 .I $$DEP D
 ..I $$HB S TXT=$J("",6)_$$^%L1DC(P1DZ,1)_" - l zewlgn g""ec " D ^W(TXT,DISP)
 ..I '$$HB S TXT=$J("",6)_$$PCTX("REPORTDEPSALES","S")_" "_$$^%L1DC(P1DZ,1) D W(TXT,DISP)
 ;
 I $D(P1TOT) D
 .D RNGDAT^W4TELREP(P1TOT)
 .I '$$DEP D  Q
 ..I $$HB S TXT=$J("",6)_RNGDAT_" - l mihixt zxikn g""ec " D W(TXT,DISP) Q
 ..I '$$HB S TXT=$J("",6)_$$PCTX("REPORTITEMSALES","S")_" "_RNGDAT D W(TXT,DISP)
 .I $$HB S TXT=$J("",6)_RNGDAT_" - l zewlgn g""ec " D W(TXT,DISP)
 .I '$$HB S TXT=$J("",6)_$$PCTX("REPORTDEPSALES","S")_" "_RNGDAT D W(TXT,DISP)
 ;
 I $$HB S TXT="  mekq :zenk:     hixt xe`z   :hixt cew"
 I '$$HB S TXT=$$PCTX("ITEMCODE","S")_":     "_$$PCTX("ITEMNAME","S")_"    : "_$$PCTX("QN","S")_" : "_$$PCTX("SUM","S")
 S L=$L(TXT) D KAV(L)
 S PRKOT=1 D W(TXT,DISP) K PRKOT
 D KAV(L)
 ;
 S (SKAM,SSUM)=0
 F I=1:1 Q:'$D(@$$^W4MAIN("TEMP")@(I))  D
 .D G^%L1SCV("P1DP1",^(I))
 .S SKAM=SKAM+KAM,SSUM=SSUM+SUM
 .I $$HB S TXT=$J(SUM,6,1)_" :"_$J(KAM,3)_" :"_$$HBR^%L1FRM(PAR1,17)_":"_$J(PAR,8)
 .I '$$HB S TXT=$J(PAR,8)_":"_$$ENG^%L1FRM(PAR1,17)_": "_$J(KAM,3)_" : "_$J(SUM,6,1)
 .D W(TXT,DISP)
 ;
 I $D(P1TOT) D
 .D KAV(L)
 .I $$HB S TXT=$J(SSUM,6,1)_" :"_$J(SKAM,3)_" :: k""dq "
 .I '$$HB S TXT=$$PCTX("TOTAL","S")_" :: "_$J(SKAM,3)_" : "_$J(SSUM,6,1)
 .D W(TXT,DISP)
 .
 Q
 ;
KAV(L) ;
 N TXT S TXT=$TR($J("",L)," ","-") D W(TXT,$G(DISP))
 Q
 ;
W(TXT,DISP) ;
 D ^W4PCST(TXT,$G(DISP))
 Q
 ;
DEP(STAM) ;
 I $G(DOCH)="DEP" Q 1
 ;I $$^W4ASKPRC Q 1
 Q 0
 ;
PCTX(KEY,L,PRM) ; 
 Q $$^W4PCTX(KEY,$G(L),$G(PRM)) 
 ;
HB(STAM) ; 
 Q $$^%W1HB 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
