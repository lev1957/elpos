W4CRITMH(JB) ; [ 10.06.25 15:00 ] [ 09.06.25 12:51 ] [ 
 N (JB,%ARG,%REM)
 S DT0=$O(@$$^W4REF@(""))
 S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 S DT="" F  S DT=$O(@$$^W4REF@(DT)) Q:DT=""  D 
 .S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,N)) Q:N=""  I N D
 ...S A=$G(^(N)) 
 ...S CD=$P(A,"\"),MH=$P(A,"\",4) Q:'CD
 ...S @TMP@(CD,DT)=MH
 .Q:DT=DT0
 .D CMPMH(DT)
 ;
 K @TMP
 D PUT^%W1PRM("CHITPROT",1)
 Q
 ;
 ;
CMPMH(DT) ;
 N CD 
 S CD="" F  S CD=$O(@TMP@(CD)) Q:CD=""  D
 .S MH=$G(@TMP@(CD,DT)) Q:MH=""
 .S DTO=$O(@TMP@(CD,DT),-1) Q:DTO=""
 .S MHO=$G(@TMP@(CD,DTO)) Q:MHO=""
 .I +MH'=+MHO D
 ..S @$$GL^W4PARMH@(DT,CD)=MH_"\"_MHO
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
