W4N2V(HZM,N1) ; [ 01.01.26 10:39 ] [ 02.11.23 16:56 ] [ 02.12.19 07:33 ] 
 N (JB,%ARG,%REM,HZM,N1)
 N VRMHZ S VRMHZ=$$^W4MAIN("VRMHZ")
 K @VRMHZ
 D W4HZM
 ;
 S GLADD=$$^W4GL("W4ADDSID")
 ;
 S ST=$G(@W4HZM@(N1))
 S CD=$P(ST,"\")
 S SUG=$$SUG^W4P(CD)
 ;
 I SUG,$D(@GLADD@(SUG))>9 D
 .N N2V,ST S ST=$G(@W4HZM@(N1)),CD=$P(ST,"\") Q:'CD
 .N N2 S N2="" F  S N2=$O(@W4HZM@(N1,N2)) Q:N2=""  D
 ..S N2V=+$$SRCADD(CD,N2)
 ..Q:'N2V  ; -- 1/01/26
 ..;;I 'N2V!$D(@VRMHZ@(N2V)) D; -- 1/01/26 --> COMMENT
 ...S N2V=$O(@VRMHZ@(999999),-1)+1
 ..S @VRMHZ@(N2V)=N2
 .
 ;
 N N2 S N2="" F  S N2=$O(@W4HZM@(N1,N2)) Q:N2=""  D
 .N N2V,ST S ST=$G(^(N2))
 .S N2V=N2 I $P(ST,"\",$$NRZ) S N2V=$P(ST,"\",$$NRZ)
 .I $D(@VRMHZ@(N2V)) D
 ..S N2V=$O(@VRMHZ@(999999),-1)+1
 .S @VRMHZ@(N2V)=N2
 Q
 ;
NRZ(STAM) ;
 Q 7
 ;
W4HZM I $D(%ARG("GLORD")) S W4HZM=%ARG("GLORD") Q
 N GL D GL S W4HZM=GL
 Q
 ;
GL S GL=$$^W4GL("P1HZ")_"(HZM)"
 I $G(HZM),HZM>0,HZM["-" D
 .N NTS,HZMAIN S HZMAIN=+HZM,NTS=$P(HZM,"-",2)
 .S GL=$$^W4GL("P1HZ")_"("_HZMAIN_",""PART"","_NTS_")"
 Q
 ;
SRCADD(CD,N2) ; 
 I '$G(CD) Q 0
 N SUG S SUG=$$SUG^W4P(CD) I 'SUG Q 0
 N GLADD S GLADD=$$^W4GL("W4ADDSID")
 N OK S OK=0
 N J S J="" F  S J=$O(@GLADD@(SUG,J)) Q:J=""  D  Q:OK
 .I ^(J)=N2 S OK=J 
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
