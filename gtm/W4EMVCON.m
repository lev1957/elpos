W4EMVCON(ST,STOUT,VUID) ; [ 29.08.23 17:57 ] [ 23.08.23 16:18 ] [ 22.08.23 11:11 ] 
 N (JB,%ARG,%REM,ST,STOUT,OUT,EMV3,VUID,UIDBIT)
 D ^%L1TS
 ;
 ZSY ST ; --- CURL
 ;
 N H,H2 S H=+$H,H2=$P($H,",",2)
 ;
 D DB(H,H2)
 ;
 I $ZSY Q "ERROR ZSY="_$ZSY
 ;
 S FILE=$$FLOU
 S GL=$$^W4MAIN("TMP")
 K @GL
 ;
 S RES=$$^%L1JSON(FILE,GL,"V") ; -- =1
 ;
 G TV1
TV() ;
TV1 ;
 M ^TMP1=^TMP ; ***
 ;
 S TMPEMV=$$^W4MAIN("TMPEMV")
 K @TMPEMV
 K OUT
 ;
 S HD=""
 S N2="" F  S N2=$O(@GL@(0,N2)) Q:N2=""  D
 .N TX,VL,A
 .S A=$G(^(N2))
 .S TX=$$FUNC^%UCASE($$SPA^%L1FRM($P(A,":")))
 .S VL=$$FUNC^%UCASE($$SPA^%L1FRM($P(A,":",2,20)))
 .S TX=$$CLRQ^W3SORD(TX)
 .S VL=$$CLRQ^W3SORD(VL)
 .S HD=HD_TX_":"_VL_","
 ;
 S @TMPEMV=$E(HD,1,$L(HD)-1)
 ;
 S N1="" F  S N1=$O(@GL@(N1)) Q:N1=""  D
 .S N2="" F  S N2=$O(@GL@(N1,N2)) Q:N2=""  D
 ..S A=$G(^(N2))
 ..D PARSE(N1,N2,A)
 ;
 M ^LV(H,H2,"EMVCON","OUT")=OUT
 ;
 S HZM=$$GETP^%W1PRM("HZM")
 ;
 ;;M ^TMPEMV1=^TMPEMV ; ***
 ;
 I HZM,'$$^W4CLOSE(HZM) D
 .N LAST S LAST=$O(@$$^W4ORD@(HZM,"CB","V",999),-1)+1
 .M @$$^W4ORD@(HZM,"EMV",LAST)=@TMPEMV
 ;
 ;
 I $G(OUT("STA"))?."-"1N.N D
 .S $E(STOUT,1,3)=$$TR($G(OUT("STA")),3)
 ;
 I '$G(UIDBIT) D
 .S $E(STOUT,24)=$S($E($G(OUT("MUTAG")))?1N:$E($G(OUT("MUTAG"))),1:" ")
 .S $E(STOUT,60)=$S($E($G(OUT("MANPIK")))?1N:$E($G(OUT("MANPIK"))),1:" ")
 .S $E(STOUT,25)=$S($E($G(OUT("SOLEK"))):$E($G(OUT("SOLEK"))),1:" ")
 ;
 I $G(OUT("VIZ")) D
 .S $E(STOUT,5,23)=$$TR($G(OUT("VIZ")),19)
 I $L($G(OUT("AUTHNO"))) S $E(STOUT,71,77)=$$TR($G(OUT("AUTHNO")),7)
 I $L($G(OUT("NMCARD"))) S $E(STOUT,104,118)=$$HBR^%L1FRM($G(OUT("NMCARD")),15)
 ;
 D DB1(H,H2,"EMVCON","STOUT",STOUT)
 ;
 K @GL
 S STA=$E(STOUT,1,3)
 S MSG=$G(OUT("RESMSG"))
 ;
 I $$^W4AUTHCD(STA) D
 .S MSG=$TR($G(OUT("SAPAKTEL"))_"^"_$G(OUT("SAPAK")),"""","")
 ;
 I STA="000",$G(OUT("UID")),$D(@$$^W4GL("W4EMVUID")@(OUT("UID"))),'$G(UIDBIT) S STA=990,MSG="PAIDED"
 ;
 I STA="000",$D(EMV3) D
 .N ARR,FLOU
 .S FLOU=$$FLOU
 .D FL2ARR^W4EMV3(FLOU)
 .N I,A,TRREC S A=""
 .F I=1:1 Q:'$D(ARR(I))  S A=A_ARR(I)
 .S TRREC=$$GET^W4EMV3(A,"settelment_record")
 .D REC2GL^W4EMV3(TRREC,GL,3000)
 ;
 S ^LV(H,H2,"EMVCON","MSG")=$G(MSG)
 D DB1(H,H2,"EMVCON","MSG",$G(MSG))
 Q "OK~"_STA_"~"_MSG_"~"_STOUT_"~~"_$G(OUT("UID"))_"~"_$G(VUID)
 ;
 ;
TR(VL,LN) ;
 Q $$TR^W4STRINW(VL,LN)
 ;
DIROU(STAM) ;
 Q $G(@$$^W4PRM@("ASH","PATHTRAN"))
 ;
 ;
PARSE(N1,N2,A) ; 
 N TX,VL
 S TX=$$FUNC^%UCASE($$SPA^%L1FRM($P(A,":")))
 S VL=$$FUNC^%UCASE($$SPA^%L1FRM($P(A,":",2,20)))
 S TX=$$CLRQ^W3SORD(TX)
 S VL=$$CLRQ^W3SORD(VL)
 ;
 I N1=0 D  Q
 .I TX="RESULT" S OUT("STA")=VL
 .I TX="RESULTMESSAGE" S OUT("RESMSG")=VL
 .I TX="SOLEK_NAME" S OUT("SOLEKNAME")=VL
 .I TX="SOLEK_PHONE" S OUT("SOLEKPHONE")=VL
 ;
 I N1=1 D
 .I TX="xtqn" S OUT("VIZ")=VL
 .I TX="witpn xeyi`" S OUT("AUTHNO")=VL
 .I TX="seqn 'qn" S OUT("MASOF")=VL
 .I TX="qihxk" S OUT("NMCARD")=$$INVH^%L1FRM(VL),VL=OUT("NMCARD")
 ;
 I N1=3!(N1=2) D
 .I TX="UID" S OUT("UID")=VL
 .I TX="VUID" S OUT("VUID")=VL
 .I TX="SOLEK" S OUT("SOLEK")=VL
 .I TX="SOLEK_COMP_NUMBER" S OUT("SAPAK")=VL
 .I TX="SOLEK_PHONE" S OUT("SAPAKTEL")=VL
 .I TX="ISSUER_AUTH_NUM" S OUT("AUTHNO")=VL
 .I TX="MUTAG" S OUT("MUTAG")=VL
 .I TX="MANPIK" S OUT("MANPIK")=VL
 ;
 S @TMPEMV@(N1,N2)=TX_":"_VL
 Q
 ;
FLOU(STAM) ;
 N FLOU
 S FLOU=$P(ST,"--output-file=",2)
 S FLOU=$P(FLOU," 2>")
 Q FLOU
 ;
DB(H,H2) ; 
 I $$GETP^%W1PRM("HZM") D
 .N VL S VL=$$GETP^%W1PRM("HZM")_"\"_$ZD($H,"DD.MM.YY 24:60")
 .D DB1(H,H2,"EMVCON","HZM",VL)
 D DB1(H,H2,"EMVCON","I_ST",ST)
 D DB1(H,H2,"EMVCON","I_ST-ZSY",$ZSY)
 D DB1(H,H2,"EMVCON","STOUT0",$G(STOUT))
 D DB1(H,H2,"EMVCON","VUID",$G(VUID))
 Q
 ;
DB1(H,H2,IND,RKV,VL)
 S ^LV(H,H2,IND,RKV)=$G(VL)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
