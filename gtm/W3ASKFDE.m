W3ASKFDE ; [ 11.08.13 14:45 ] [ 02.05.13 11:36 ] [ 15.10.12 15:54 ]
 N (JB,%ARG,%REM,NOMTB)
 S MYDVN=$$^%L3MYDVN
 N FILEIN,FILEINP
 S FILEIN=$$INDB^W3ASKPTH
 S FILEINP=$$INDBP^W3ASKPTH
 S FILEINM=$$INDBM^W3ASKPTH
 ;
 C FILEIN:(DELETE)
 O FILEIN:(NEWVERSION:REWIND)
 ;
 S GLPRM="^P1PRM"
 ;
 S URL=$$^W3ASKURL_"w3ansfdb.jsp?"
 S URLP=$$^W3ASKURL_"w3anspay.jsp?"
 S URLM=$$^W3ASKURL_"w3ansmsl.jsp?"
 S PRM="MSD="_$G(@GLPRM@("WEB","MSD"))_"&PSW="_$G(@GLPRM@("WEB","PSW"))
 ;
 S FDB="",FDBP="",FDBM="" D ^W4IN
 S DT=P1DZ-1
 F  S DT=$O(^P1H(DT)) Q:DT=""  D
 .S HZ="" F  S HZ=$O(^P1H(DT,HZ)) Q:HZ=""  D
 ..S ASM=$$HZMLAK^W4HZMST(HZ) Q:ASM=""
 ..Q:$E(ASM)'="W"
 ..S ASM=$E(ASM,2,20)
 ..S FDB=FDB_ASM_":"_HZ_";"
 ..N TM S TM=$G(@$$ORD@(HZ,"TM"))
 ..I TM S FDBM=FDBM_ASM_"-"_HZ_"-"_$P(TM,"\",2)_";"
 ..I '$$^P3CLOSE(HZ) Q
 ..S FDBP=FDBP_ASM_":"_HZ
 ..I $G(^P1DEL(HZ)) D
 ...S FDBP=FDBP_"D-"_$$TIMEDEL(HZ)_"-"_$$NAMEDEL(HZ)
 ..I '$G(^P1DEL(HZ)),'$$TSHL^W4HZMST(HZ),$D(@$$ORD@(HZ,"BIT")) D
 ...Q:$G(@$$ORD@(HZ,"HR2"))["xar"
 ...S FDBP=FDBP_"D-"_$$TIMEDEL1(HZ)_"-"_$$NAMEDEL1(HZ)
 ..S FDBP=FDBP_";"
 .
 S FDB=$E(FDB,1,$L(FDB)-1)
 S FDB=$$CLWEB^%L1FRM(FDB)
 ;
 S FDBP=$E(FDBP,1,$L(FDBP)-1)
 S FDBP=$$CLWEB^%L1FRM(FDBP)
 S FDBM=$E(FDBM,1,$L(FDBM)-1)
 S FDBM=$$CLWEB^%L1FRM(FDBM)
 ;
 U FILEIN W "url="_URL_PRM_"&FDB="_FDB C FILEIN
 ZSY "curl -s -m 15 -K "_FILEIN
 ;
 C FILEINP:(DELETE)
 O FILEINP:(NEWVERSION:REWIND)
 U FILEINP W "url="_URLP_PRM_"&FDB="_FDBP C FILEINP
 ZSY "curl -s -m 15 -K "_FILEINP
 ;
 C FILEINM:(DELETE)
 O FILEINM:(NEWVERSION:REWIND)
 U FILEINM W "url="_URLM_PRM_"&FDB="_FDBM C FILEINM
 ZSY "curl -s -m 15 -K "_FILEINM
 ;
 Q
 ;
 ;
TIMEDEL(HZ) ;
 Q $P($$DELA(HZ),"*",5)
 ;
NAMEDEL(HZ) ;
 N MNL S MNL=$P($$DELA(HZ),"*")
 I MNL="" Q ""
 I MNL=$G(@GLPRM@("WEB","MKBL")) Q "ldpn"
 Q $$SHORT^W4NAME(MNL)
 ;
DELA(HZ) ;
 N HZD S HZD=$G(^P1DEL(HZ)) I HZD="" Q ""
 N NB S NB=$O(@$$ORD@(HZD,"BIT","")) I NB="" Q ""
 N A S A=$G(@$$ORD@(HZD,"BIT",NB)) I A="" Q ""
 Q A
 ;
TIMEDEL1(HZ) ;
 N NB S NB=$O(@$$ORD@(HZ,"BIT","")) I NB="" Q ""
 N A S A=$G(@$$ORD@(HZ,"BIT",NB)) I A="" Q ""
 N TIME S TIME=$P(A,"*",5)
 I TIME="" D
 .N DAT,TM,DATCB
 .S DATCB=$$ZMANK^W4HZMST(HZ)
 .S DAT=$P(DATCB,"  "),TM=$P(DATCB,"  ",2)
 .S TIME=$$^%L1DC(DAT,3)_","_($P(TM,":")*3600+($P(TM,":",2)*60)+600)
 Q TIME
 ;
NAMEDEL1(HZ) ;
 N NB S NB=$O(@$$ORD@(HZ,"BIT","")) I NB="" Q ""
 N A S A=$G(@$$ORD@(HZ,"BIT",NB)) I A="" Q ""
 I $P(A,"*")=$G(@GLPRM@("WEB","MKBL")) Q "ldpn"
 Q $$SHORT^W4NAME($P(A,"*"))
 ;
ORD(STAM) ;
 Q "^P1HZ"
