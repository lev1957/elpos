W4DLKHZ ; [ 18.01.18 09:06 ] [ 
 N (JB,%ARG,%REM)
 S DT1=$$^%L1DC("MEDAT",3)
 S DT2=$$^%L1DC("ADDAT",3)
 S BYDAT=$G(%ARG("BYDAT"))
 S VRM=$$^W4MAIN("VRM") K @VRM
 ;
 I BYDAT="ORD" D
 .S N="" F  S N=$O(@$$^W4GL("W4LINK")@(N)) Q:N=""  D
 ..S A=$G(^(N))
 ..S DTHZ=$P(A,"~",6)
 ..I DTHZ<DT1!(DTHZ>DT2) Q
 ..D SETVRM(N)
 ;
 I BYDAT="SEND" D
 .S DT="" F  S DT=$O(@$$^W4GL("W4LINKD")@(DT)) Q:DT=""  D
 ..S N="" F  S N=$O(@$$^W4GL("W4LINKD")@(DT,N)) Q:N=""  D
 ...S DTHZ=DT
 ...I DTHZ<DT1!(DTHZ>DT2) Q
 ...D SETVRM(N)
 ;
 Q
 ;
SETVRM(N) ;
 N NMB,SUM,B
 S NMB=$$NMB^W4HZMST(N) Q:'$$HZM^W4MSL(N)
 S SUM=$$TSHL^W4HZMST(N)
 S B=$G(@VRM@(NMB))
 S B=B+1_"\"_($P(B,"\",2)+SUM)
 S @VRM@(NMB)=B
 S @VRM@(NMB,N)=SUM
 Q
