W4SNDLK(JB,DT) ; [ 07.07.26 06:04 ] [ 24.11.25 09:43 ] [ 06.08.24 15:40 ] 
 N (JB,%ARG,%REM,DT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 S KLF=$$^W4GL("KLF")
 S TMPF=$$^W4MAIN("TMP") K @TMP
 ; 
 S HL1=$$^W4GL("P1HL1")
 S LK="" F  S LK=$O(@HL1@(LK)) Q:LK=""  D
 .S HZ="" F  S HZ=$O(@HL1@(LK,HZ)) Q:HZ=""  D
 ..S DTLK=$G(^(HZ)) I '$D(@$$^W4REF@(DT,HZ)) Q
 ..N N,HV S HV=0 S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","ASR",N)) Q:N=""  I N D
 ...N A S A=$G(^(N)) I $P(A,"*")=LK D
 ....S HV=HV+$P(A,"*",4)
 ..S @TMP@(DT,LK,HZ)=HV_"\"_DTLK
 ;
 ;
 N LK,LKR,I S FDBLK=DT_"^"
 N MSD S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 ;
 S LK="" F  S LK=$O(@TMP@(DT,LK)) Q:LK=""  D
 .S I=0 S (SUGL,SUGL1)=""
 .S LK1=$$LKH^W4L(LK)
 .S LKR=$G(@$$^W4GL("P1EZL")@(LK)) I LKR="" S LKR=LK
 .S LKR1=$$LKH^W4L(LKR)
 .I LKR S SUGL=$$SUGL^W4L(LKR),SUGL1=$$SUGL1^W4L(LKR)
 .I 'LKR S SUGL=$$SUGL^W4L(LK),SUGL1=$$SUGL1^W4L(LK)
 .
 .S HZ="" F  S HZ=$O(@TMP@(DT,LK,HZ)) Q:HZ=""  D
 ..S HV=$G(^(HZ))
 ..S MAZMIN=$$MAZMIN^W4HZMST(HZ)
 ..S MAZMIN=$$CLWEB^%L1FRM(MAZMIN)
 ..S TEL=$$TELB^W4HZMST(HZ)
 ..S FDBLK=FDBLK_LKR_"~"_$$CLWEB^%L1FRM(LKR1)_"~"_LK_"~"_$$CLWEB^%L1FRM(LK1)_"~"_HZ_"~"_HV_"~"_MAZMIN_"~"_TEL_"~"_SUGL_"~"_$$CLWEB^%L1FRM(SUGL1)_"^"
 ..I $L(FDBLK)>1500 D SNDLK(MSD,DT) S FDBLK=DT_"^" H 2
 ;
 D SNDLK(MSD,DT)
 K @TMP
 Q  ;
 ;
 ;
SNDLK(MSD,DT) ;
 S SH=$G(SH)+1
 N FILEINT S FILEINT="tmplk"_MSD_"_"_DT
 N URLT S URLT=$$OU^W3ASKURL_"w3anslk.jsp?"
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I 'MSDR S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 N PRM S PRM="MSDR="_MSDR_"&MSD="_$G(@$$^W4PRM@("WEB","MSD"))_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))_"&SH="_SH
 D SEND(FILEINT,URLT,PRM,FDBLK)
 Q
 ;
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 ;
SETTMP(LK,HZ) ; 
 N N,HV S HV=0 S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","ASR",N)) Q:N=""  I N D
 .N A S A=$G(^(N)) I $P(A,"*")=LK D
 ..S HV=HV+$P(A,"*",4)
 S @TMP@(DT,LK,HZ)=HV
 Q
 
 
 
 
 
 
 
 
 
 
