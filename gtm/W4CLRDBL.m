W4CLRDBL(HZM) ; [ 18.03.19 14:20 ] [ 27.10.16 14:51 ] [ 23.10.16 02:06 ] 
 N (JB,%ARG,HZM)
 Q:$G(HZM)<1
 I $$^W4CLOSE(HZM) Q
 Q:$$TSHL^W4HZMST(HZM)<1
 ;
 I $$^W4CLOSE(HZM) Q
 ;
 S DBLORD=$$^W4GL("DBLORD")
 K @DBLORD@(HZM)
 ;
 D ^W4CHKDBL(HZM)
 ;
 I $D(@DBLORD@(HZM))'=11 Q
 ;
 S GLDBL=$$^W4GL("P1HZDBL")
 K @GLDBL@(HZM)
 M @GLDBL@(HZM)=@$$^W4ORD@(HZM)
 ;
 S GLDBL0=$$^W4GL("P1HZDBL0")
 I '$D(@GLDBL0@(HZM)) D
 .K @GLDBL0@(HZM)
 .M @GLDBL0@(HZM)=@$$^W4ORD@(HZM)
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 S VRM1=$$^W4MAIN("VRM1") K @VRM1
 ;
 M @VRM=@GLDBL@(HZM)
 ;
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  I N D
 .I $D(@DBLORD@(HZM,N)) D
 ..K @VRM@(N)
 ..F IND="BIT","MRG","TS","ST","MVFROM","HNHP","HNH","MVTO","FROM" D
 ...S N1="" F  S N1=$O(@VRM@(IND,N1)) Q:N1=""  D
 ....I +N1=N K ^(N1)
 ;
 S K=0
 S @VRM1=$G(@VRM)
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  I N D
 .S K=K+1
 .M @VRM1@(K)=@VRM@(N)
 .D SETIND(N,K)
 ;
 K @$$^W4ORD@(HZM)
 M @$$^W4ORD@(HZM)=@VRM1
 K @VRM,@VRM1
 D ^W4CALC(HZM)
 Q
 ;
 ;
SETIND(N,K) ;
 N IND,N1,NEWIND
 F IND="BIT","MRG","TS","ST","MVFROM","HNHP","HNH","MVTO","FROM" D
 .S N1="" F  S N1=$O(@VRM@(IND,N1)) Q:N1=""  D
 ..I +N1=N D
 ...S NEWIND=K
 ...I N1["-" S NEWIND=K_"-"_$P(N1,"-",2,5)
 ...M @VRM1@(IND,NEWIND)=@VRM@(IND,N1)
 ...K @VRM1@(IND,NEWIND,"O2T")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
