W3TIME(H,IR) ; [ 08.05.25 15:57 ] [ 25.03.25 12:05 ] [ 26.09.24 16:19 ] 
 S IR=$$CNWEB^%L1FRM(IR)
 N TM,DT,HR,ND,THZ K W3TIME S ND=0
 S DT=$P(H,",")
 S THZ=$$THZ(IR)
 ;
 I $$^%L1DC(+H,8)=7,$G(@$$^W4PRM@("SHBTIME")) S THZ=THZ+^("SHBTIME")
 S HR=$P(H,",",2)+(THZ*60)
 I HR>(60*60*24) S HR=HR-(60*60*24),W3TIME("ND")=1
 I $D(W3TIME("ND")) S DT=DT+1
 S TM=DT_","_HR
 Q TM
 ;
THZ(IR) ;
 S IR=$G(IR)
 I $L($P(IR,",",2)) S IR=$P(IR,",",2) 
 I $L($P(IR,":")) S IR=$P(IR,":")
 ;;S ^AA("W3TIME-THZ","IR")=IR
 I ($TR(IR," ","")["TAKEAWAY")!($TR(IR,". ","")["TAW")!$$TAWDLV^W4PRM Q $$THZTAW
 ;
 N THZ S THZ=0
 I $L($G(IR)) D
 .I $$POLYGON^W4PRM,$$GETP^%W1PRM("AZRPLGN") S THZ=$$TMARVPLGN^W3SP Q
 .S THZ=$$ZMSHD^W3SP(IR)
 ;
 I 'THZ S THZ=$G(@$$^W4PRM@("TIMEHZ"))
 I 'THZ S THZ=40
 I $D(@$$^W4GL("W3TMZONE")) S THZ=THZ+@$$^W4GL("W3TMZONE")
 Q THZ
 ;
 ;
TM(H,IR,PR) ;
 N TM S TM=$$W3TIME(H,IR)
 S TM=$$T^%L1TIME(TM)
 N DOP
 N HR,MN S HR=$P(TM,":")
 S MN=$P(TM,":",2)
 ;
 I $$ADSHAA^W4PRM D
 .N TMAD S TMAD=HR*60+MN+$$PLUSTIME^W4PRM
 .S TMAD=$$DOP^%L1FRM(TMAD\60)_":"_$$DOP^%L1FRM(TMAD#60)
 .S TM=TM_":"_TMAD
 Q TM
 ;
THZTAW(STAM) ;
 N THZ
 S THZ=+$G(@$$^W4PRM@("TAWTIME"))
 I 'THZ S THZ=+$G(@$$^W4PRM@("DLYPRN"))
 I 'THZ S THZ=30
 Q THZ
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
