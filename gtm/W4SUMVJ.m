W4SUMVJ(DT1,DT2) ; [ 03.07.22 09:23 ] [ 
 N (JB,%ARG,%REM,DT1,DT2) ;
 S SUMJ=0
 F DT=DT1:1:DT2 D
 .S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..S IND="" F  S IND=$O(@$$^W4ORD@(HZ,"CB","V",IND)) Q:IND=""  I IND D
 ...S ST=$G(^(IND))
 ...S NCA=$P(ST,"*",2)
 ...I $L(NCA)<4!'NCA S SUMJ=SUMJ+$P(ST,"*",7)
 Q SUMJ
 
 
 
 
