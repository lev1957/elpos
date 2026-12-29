W3ASKFD1 ; [ 29.12.26 20:47 ] [ 22.07.26 06:59 ] [ 07.07.26 04:24 ] 
 D ^W3ASKFDN Q  ; -- !!!!!!!!!!!!!
 ;
 N (NOMTB)
 S MYDVN=$$^%L3MYDVN
 ;
 S FILEIN=$$INDB^W3ASKPTH
 S FILEINP=$$INDBP^W3ASKPTH
 S FILEINM=$$INDBM^W3ASKPTH
 ;;S FILEINS=$$INDBS^W3ASKPTH
 ;
 S URL=$$^W3ASKURL_"w3ansfdb.jsp?"
 S URLP=$$^W3ASKURL_"w3anspay.jsp?"
 S URLM=$$^W3ASKURL_"w3ansmsl.jsp?"
 ;
 S PRM="MSD="_$G(^P1PRM("WEB","MSD"))_"&PSW="_$G(^P1PRM("WEB","PSW"))
 ;
 S FDB="",FDBP="",FDBM="" D ^P1IN
 S MAX=2000
 ;
 S DT=P1DZ-1
 F  S DT=$O(^P1H(DT)) Q:DT=""  D
 .S HZ="" F  S HZ=$O(^P1H(DT,HZ)) Q:HZ=""  D
 ..S ASM=$$HZMLAK^P3HZMST(HZ) Q:ASM=""
 ..Q:$E(ASM)'="W"
 ..S ASM=$E(ASM,2,20)
 ..I $L(FDB)<MAX S FDB=FDB_ASM_":"_HZ_";"
 ..
 ..N TM S TM=$G(^P1HZ(HZ,"TM"))
 ..I TM,$L(FDBM)<MAX S FDBM=FDBM_ASM_"-"_HZ_"-"_$P(TM,"\",2)_"-"_$$PSLN(TM)_";"
 ..I '$$^P3CLOSE(HZ) Q
 ..
 ..I $L(FDBP)<MAX D
 ...S FDBP=FDBP_ASM_":"_HZ
 ...I $G(^P1DEL(HZ)) D
 ....S FDBP=FDBP_"D-"_$$TIMEDEL(HZ)_"-"_$$NAMEDEL(HZ)
 ...I '$G(^P1DEL(HZ)),'$$TSHL^P3HZMST(HZ),$D(^P1HZ(HZ,"BIT")) D
 ....Q:$G(^P1HZ(HZ,"HR2"))["xar"
 ....S FDBP=FDBP_"D-"_$$TIMEDEL1(HZ)_"-"_$$NAMEDEL1(HZ)
 ...S FDBP=FDBP_";"
 .
 S FDB=$$FDB(FDB)
 ;
 S FDBP=$$FDB(FDBP)
 ;
 S FDBM=$$FDB(FDBM)
 ;
 D SEND(FILEIN,URL,PRM,FDB)
 ;
 D SEND(FILEINP,URLP,PRM,FDBP)
 ;
 D SEND(FILEINM,URLM,PRM,FDBM)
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
 I MNL=$G(^P1PRM("WEB","MKBL")) Q "ldpn"
 Q $$SHORT^P1NAME(MNL)
 ;
DELA(HZ) ;
 N HZD S HZD=$G(^P1DEL(HZ)) I HZD="" Q ""
 N NB S NB=$O(^P1HZ(HZD,"BIT","")) I NB="" Q ""
 N A S A=$G(^P1HZ(HZD,"BIT",NB)) I A="" Q ""
 Q A
 ;
TIMEDEL1(HZ) ;
 N NB S NB=$O(^P1HZ(HZ,"BIT","")) I NB="" Q ""
 N A S A=$G(^P1HZ(HZ,"BIT",NB)) I A="" Q ""
 N TIME S TIME=$P(A,"*",5)
 I TIME="" D
 .N DAT,TM,DATCB
 .S DATCB=$$ZMANK^P3HZMST(HZ)
 .S DAT=$P(DATCB,"  "),TM=$P(DATCB,"  ",2)
 .S TIME=$$^%L1DC(DAT,3)_","_($P(TM,":")*3600+($P(TM,":",2)*60)+600)
 Q TIME
 ;
NAMEDEL1(HZ) ;
 N NB S NB=$O(^P1HZ(HZ,"BIT","")) I NB="" Q ""
 N A S A=$G(^P1HZ(HZ,"BIT",NB)) I A="" Q ""
 I $P(A,"*")=$G(^P1PRM("WEB","MKBL")) Q "ldpn"
 Q $$SHORT^P1NAME($P(A,"*"))
 ;
PSLN(TM) ;
 N PSL S PSL=$P(TM,"\") I 'PSL Q ""
 Q $G(@$$^W4GL("P1SL")@(PSL))
 ;
FDB(FDB,MAX) ;
 I '$G(MAX) S MAX=49
 S FDB=$E(FDB,1,$L(FDB)-1)
 N BG S BG=$L(FDB,";")-MAX I BG<1 S BG=1
 S FDB=$P(FDB,";",BG,$L(FDB,";"))
 ;
 S FDB=$$CLWEB^%L1FRM(FDB)
 Q FDB
 ;
SEND(FILEIN,URL,PRM,FDB) ;
 C FILEIN:(DELETE)
 O FILEIN:(NEWVERSION:REWIND)
 U FILEIN
 N PRM0
 S PRM0=$P(URL,"?",2)
 I $L(PRM0),$L($G(PRM)) S PRM=PRM0_"&"_PRM
 I URL["?" S URL=$P(URL,"?")
 W "url="_URL
 I $L($G(PRM)) W "?"_PRM_"&FDB="_FDB
 E  W "?FDB="_FDB
 C FILEIN
 ;
 S FILE=FILEIN_".ou"
 C FILE:(DELETE)
 ;
 N CMD S CMD="curl -s -m 35 -K "_FILEIN
 N SNDNEW S SNDNEW=0
 D
 .I $G(^P1PRM("WEB","DUAL_SEND_NEW"))="" Q
 .N SRV,TOKEN
 .S SRV=$G(^P1PRM("WEB","SRVADDR_NEW")) Q:SRV=""
 .S TOKEN=$G(^P1PRM("WEB","SYNC_TOKEN_NEW")) Q:TOKEN=""
 .S SNDNEW=1
 ;
 I 'SNDNEW S CMD=CMD_" -o "_FILE
 B  ;
 ZSY CMD H 2
 ;
 I $T(SEND^W3ASKDUP)'="" D SEND^W3ASKDUP(FILEIN,URL,PRM,FDB)
 ;
 ;;S @$$^W4GL("W3SNDPR")@(+$H,$P($H,",",2))=CMD
 ;;S @$$^W4GL("W3SNDPR")@(+$H,$P($H,",",2),"ZSY")=$ZSY
 H 1 C FILEIN:(DELETE) ; -- 12/09/24
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

