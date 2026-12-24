W4NEWCUS(MEDAT,ADDAT) ; [ 01.08.21 14:34 ] [ 20.07.20 19:37 ] [ 06.07.20 15:49 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT,%REPN)
 D ^W4IN ;;,^%W1PCVRM K @VRM
 S DT1=$$^%L1DC(MEDAT,3),DT2=$$^%L1DC(ADDAT,3)
 S GL=$$^W4GL("W4NEWCUS")
 ;
 I '$D(@GL) D CRNEWCUS
 ;
 S %REPN="NEWCUS"
 S %REPN("PRTN")=$$^%W1JB
 S %REPN("METRH")=DT1,%REPN("ADTRH")=DT2
 S %REPN("METRH","VIEW")=1,%REPN("ADTRH","VIEW")=1
 S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 ;
 D PUT^%W1PRM("HRFREP","w4newcus.jsp?JB="_JB)
 ;
 Q 
 ;
 ;
DAT ;
 I DT<METRH S OK=0 Q
 I DT>ADTRH S OK=2 Q
 S TRH=$ZD(DT,"DD.MM.YY")
 Q
 ;
LK ;
 N HZ,STAT,MKRDLV,MKR
 S HZ=$G(@GLOB)
 ;;S ^AA("NEWCUS",+LK,"GLOB")=GLOB
 ;;S ^AA("NEWCUS",+LK,"HZ")=HZ
 S (x1,x2,x3,x4,x5,x6,x7)=""
 S x1=HZ
 S x2=$$TSHL^W4HZMST(HZ)
 S x3=$$TRH^W4HZMST(HZ)
 S STAT=$S($$DEL^W4DEL(HZ):"dlhea",$$^W4HZMH(HZ):"xign zrvd",1:"dxye`")
 S MKRDLV=$$MKRDLV^W4HZMST(HZ)
 S MKR="" I MKRDLV S MKR=$G(@$$^W4GL("W3MKR")@(MKRDLV))
 S CMNT=$$CMNT^W4HZMST(HZ)
 S x4=CMNT
 S x5=STAT
 S x6=MKR
 S KIND=$$KINDORD^W4HZMST(HZ)
 S x7=$S(KIND:"ihxt",1:"iwqr")
 S x8=1
 Q
 ;
CRNEWCUS ; 
 N LK,MSD,HZ
 S GL=$$^W4GL("W4NEWCUS")
 S LK="" F  S LK=$O(@$$^W4GL("W4LINKI")@(LK)) Q:LK=""  D
 .S MSD="" F  S MSD=$O(@$$^W4GL("W4LINKI")@(LK,MSD)) Q:MSD=""  D
 ..S HZ=$O(@$$^W4GL("W4LINKI")@(LK,MSD,"")) Q:HZ=""  D
 ...S DT=$$^%L1DC($P($$DATCB^W4HZMST(HZ)," "),3)  ;+$G(^(HZ))
 ...S @GL@(DT,LK)=HZ
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
