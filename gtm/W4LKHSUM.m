W4LKHSUM(DAT) ; [ 26.12.14 18:41 ] [ 14.04.12 14:26 ] [ 13.04.12 19:49 ]
 N (JB,%ARG,%REM,DAT,SGIRATJOM,DOCH) ; -- DAT- YYMMDD
 D ^W4IN
 S KUP=901,NZ=0
 I $D(SGIRATJOM) S NZ=$G(@$$^W4GL("Z"))+1
 S DT=$$^%L1DC(DAT,4)
 S GLBL=$$^W4MAIN("TEMP") K @GLBL
 ;
 D DOCSUM(DT)
 ;
 I $G(DOCH)="Z" D
 .N LAST S LAST=$O(@$$^W4GL("W4DIRD")@(DT,999999),-1)
 .I LAST,$G(^(LAST))'["^" S ^(LAST)=$G(^(LAST))_",^"
 ;
 ;------------------ HMK HOFSHI ----------------------------
 K CBCB
 D CB^W4SUM(DAT,"HMK")
 S N="" F  S N=$O(CBCB(N)) Q:N=""  S @GLBL@(N,1)=$G(@GLBL@(N,1))+CBCB(N)
 ;
 ; ----------------- KABALOT -------------------------------
 K CBCB
 D CB^W4SUM(DAT,"CB")
 S N="" F  S N=$O(CBCB(N)) Q:N=""  S @GLBL@(N,1)=$G(@GLBL@(N,1))+CBCB(N)
 ;
 ;----------------- HESHB-T  --------------------------------
 D FRMHSVH^W4SUM(DAT)
 ;
 ;----------------- HESHBONIOT ZICUY ------------
 G MVTOT
 ;
 N N,HB,STRING,SUM,DHB,MAM
 S N="" F  S N=$O(@$$^W4GL("KLIN")@("TZ",N)) Q:N=""  D
 .S STRING=$G(^(N)),HB=N,LKH=$$LK^W4STRING("TZ",N)
 .I STRING'["+",STRING'["^",STRING'["W" D  ; --- YADANI
 ..I '$D(@$$^W4GL("KLF")@(LKH,"TZ",HB)) S ER=1 Q
 ..S ST=$G(^(HB))
 ..S SUM=$P(ST,"\",2)
 ..S DHB=$$^%L1DC($P(ST,"\",4),4)
 ..S MAM=$P(ST,"\",3)
 ..Q:DHB'=$$^%L1DC(DAT,3)
 ..D TMPHSVTZ^W4SUM(LKH,HB,SUM,MAM)
 ;
MVTOT ;
 S GLTOT=$$GLTOT($G(DOCH),DAT)
 K @GLTOT
 L +@GLTOT:1
 D ^%S2GLSV(GLTOT,$$^W4FGIB,"K")
 M @GLTOT=@$$^W4MAIN("TEMP")
 D ^%S2GLSV(GLTOT,$$^W4FGIB)
 K @$$^W4MAIN("TEMP")
 L -@GLTOT
 ;
 Q
 ;
 ;
DOCSUM(DT) ;
 ; ---------------- MEFURAT:TASHL, BIT, HANAHOT , DM MISHL  ------------------
 S NDOC="" F  S NDOC=$O(@$$^W4GL("W4DIRD")@(DT,NDOC)) Q:NDOC=""  D
 .I $D(SGIRATJOM),$G(^(NDOC))["^" K @GLBL Q
 .S KMAM=$$KMAM^W4DOC(NDOC)
 .I $$MZ(NDOC) D
 ..S @GLBL@("F",1)=$G(@GLBL@("F",1))+$$MZ(NDOC)
 ..S @GLBL@("F#",1)=$G(@GLBL@("F#",1))+1
 ..S @GLBL@("F","CMAM")=$G(@GLBL@("F","CMAM"))+($$MZ(NDOC)*KMAM)
 .
 .N CHKS S CHKS=$$CHK(NDOC)-$$CHKB(NDOC)
 .I CHKS D
 ..S @GLBL@("GO",1)=$G(@GLBL@("GO",1))+CHKS
 ..S @GLBL@("GO#",1)=$G(@GLBL@("GO#",1))+$O(@$$GLHMKCB(NDOC)@(9999),-1)
 ..S @GLBL@("GO","CMAM")=$G(@GLBL@("GO","CMAM"))+(CHKS*KMAM)
 .I $$CHKB(NDOC) D
 ..S @GLBL@("GM",1)=$G(@GLBL@("GM",1))+$$CHKB(NDOC)
 ..S @GLBL@("GM#",1)=$G(@GLBL@("GM#",1))+1
 ..S @GLBL@("GM","CMAM")=$G(@GLBL@("GM","CMAM"))+($$CHKB(NDOC)*KMAM)
 .
 .S VTS=$$VTS(NDOC)
 .I $$CAV(NDOC),$L(VTS) D
 ..S @GLBL@(VTS,1)=$G(@GLBL@(VTS,1))+$$CAV(NDOC)
 ..S @GLBL@(VTS_"#",1)=$G(@GLBL@(VTS_"#",1))+1
 ..S @GLBL@(VTS,"CMAM")=$G(@GLBL@(VTS,"CMAM"))+($$CAV(NDOC)*KMAM)
 .
 .S PRMAM=$$PRMAM^W4DOC(NDOC)
 .S AHMAM=$$AHMAM^W4DOC(NDOC)
 .S (BITQ,BITS,HNHP)=0
 .
 .F I=1:1 Q:'$D(@$$^W4GL("W4DOC")@(NDOC,I))  D
 ..N A,QN,SUM S A=$G(^(I))
 ..S QN=$P(A,"\",4)
 ..S SUM=QN*$P(A,"\",3)*(100-$P(A,"\",5))*.01
 ..I PRMAM S SUM=$J(SUM*(100+AHMAM)*.01,2,2)
 ..I QN<0 S BITQ=BITQ+QN,BITS=BITS+SUM
 ..S HNHP=HNHP+$$DISC^W4DOC(NDOC,I)
 .;
 .S @GLBL@("BIT",1)=$G(@GLBL@("BIT",1))-BITS
 .S @GLBL@("BIT#",1)=$G(@GLBL@("BIT#",1))-BITQ
 .
 .D TOT^W4DOC(NDOC)
 .I DISCNIS+DISCA D
 ..S @GLBL@("MIN",1)=$G(@GLBL@("MIN",1))+DISCNIS+DISCA ;+HNHP
 ..S @GLBL@("MIN#",1)=$G(@GLBL@("MIN#",1))+1
 .
 .I DMSH D
 ..S @GLBL@("DMSH",1)=$G(@GLBL@("DMSH",1))+DMSH
 ..S @GLBL@("DMSH#",1)=$G(@GLBL@("DMSH#",1))+1
 .
 .I $D(@$$^W4GL("W4DOC")@(NDOC,"TM")),'$D(@$$^W4GL("W4DOC")@(NDOC,"TM","HB")) D
 ..S @GLBL@("TM",1)=$G(@GLBL@("TM",1))+$$SUMTD^W4DOC(NDOC)
 ..S @GLBL@("TM#",1)=$G(@GLBL@("TM#",1))+1
 Q
 ;
 ;
GLHMKCB(NDOC)
 Q $$^W4GL("W4DOC")_"("_+NDOC_",""HMK"",""CB"")"
 ;
HMKCB(NDOC)
 Q $G(@$$GLHMKCB(NDOC))
 ;
HMKCBV(NDOC)
 Q $G(@$$^W4GL("W4DOC")@(NDOC,"HMK","CBV"))
 ;
MZ(NDOC) ;
 N A
 S A=$$HMKCB(NDOC)
 Q $P(A,"\",2)
 ;
CHK(NDOC) ;
 N A
 S A=$$HMKCB(NDOC)
 Q $P(A,"\",6)
 ;
CHKB(NDOC) ;
 N A
 S A=$$HMKCB(NDOC)
 Q $P(A,"\",8)
 ;
VTS(NDOC) ;
 N A
 S A=$$HMKCBV(NDOC)
 Q $E($P(A,"*"),2,6)
 ;
CAV(NDOC) ;
 N A
 S A=$$HMKCBV(NDOC)
 N SUM S SUM=$P(A,"*",7)
 Q SUM
 ;
GLCB(NOM) ;
 N STRING
 S STRING=$$LK^W4STRING("CB",NOM) I STRING="" Q ""
 Q $G(@$$^W4GL("KLF")@(STRING,"CB",NOM))
 ;
GLCBV(NOM) ;
 N STRING
 S STRING=$$LK^W4STRING("CB",NOM) I STRING="" Q ""
 Q $G(@$$^W4GL("KLF")@(STRING,"CBV",NOM))
 ;
MZCB(NOM) ;
 N A S A=$$GLCB(NOM)
 Q $P(A,"\",2)
 ;
CHKCB(NOM) ;
 N A S A=$$GLCB(NOM)
 Q $P(A,"\",6)-$P(A,"\",8)
 ;
HVBCB(NOM) ;
 N A S A=$$GLCB(NOM)
 Q $P(A,"\",8)
 ;
VTSCB(NOM) ;
 N A
 S A=$$GLCBV(NOM)
 Q $E($P(A,"*"),2,6)
 ;
CAVCB(NOM) ;
 N A
 S A=$$GLCBV(NOM)
 N SUM S SUM=$P(A,"*",7)
 Q SUM
 ;
GLTOT(DOCH,DAT) ;
 N GLBL
 D GLBL^W4SUM($G(DOCH),DAT)
 Q GLBL
