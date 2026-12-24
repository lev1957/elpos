%L1PCIN ; [ 23.08.06 18:26 ] [ 20.08.06 10:32 AM ] [ 07.09.05  9:22 AM ]
 ; IN  : %REPN
 ; OUT : %L1PC("FLD")
 ;       %L1PC("MIUN")
 ;       %L1PC("SIK0")
 ;       %L1PC("FLD")
 ;       %L1PC("SIK")
 ;       %L1PC("CT")
 ;
 ;       MIUN,SIK,CT,MAXMIUN
 ;       COLG,COLGM,GLOB1,GLOB2
 ;
 K (%REPN,USTR,MAS,QUERY,%SMI,%OLDIND,%L1PC) D ^%L1C
 ;
 S FLMODIF=0 S %ENGLISH=0
 ;
 N %N,%I,%J,I
 S %N="" F  S %N=$O(%REPN(%N)) Q:%N=""  S @%N=%REPN(%N)
 S %L1PC("FLD")="",%L1PC("MIUN")="",%L1PC("SIK0")="",%L1PC("CT")=""
 S %L1PC("SIK")=""
 ;
 F %I=1:1:$L(^rep(%REPN,"FLD"),"*") D
 .N %FLD S %FLD=$P(^rep(%REPN,"FLD"),"*",%I) Q:%FLD=""
 .I $G(^rep(%REPN,0,%FLD,"SET")) S %L1PC("S0",%FLD)=""
 .I $P($G(^rep(%REPN,"FLD0")),"*",%I)'="-" D
 ..S %L1PC("FLD")=%L1PC("FLD")_%FLD_"*"
 ..S %L1PC("MIUN")=%L1PC("MIUN")_$P($G(^rep(%REPN,"MIUN")),"*",%I)_"*"
 ..S %L1PC("SIK0")=%L1PC("SIK0")_$P($G(^rep(%REPN,"SIK0")),"*",%I)_"*"
 ..S %L1PC("CT")=%L1PC("CT")_$P($G(^rep(%REPN,"CT")),"*",%I)_"*"
 .I $P($G(^rep(%REPN,"FLD0")),"*",%I)="-" D
 ..N A S A=$P(^rep(%REPN,"FLD"),"*",%I) Q:A?.P
 ..I '$D(%L1PC("VAL",A))!'$D(@("ME"_A)) S @("ME"_A)=""
 ..I '$D(%L1PC("VAL",A))!'$D(@("AD"_A)) S @("AD"_A)=$TR($J("",+$P(^rep(%REPN,0,A),";",2))," ",9)
 ;
 S %L1PC("FLD")=$E(%L1PC("FLD"),1,$L(%L1PC("FLD"))-1)
 S %L1PC("MIUN")=$E(%L1PC("MIUN"),1,$L(%L1PC("MIUN"))-1)
 S %L1PC("SIK0")=$E(%L1PC("SIK0"),1,$L(%L1PC("SIK0"))-1)
 S %L1PC("CT")=$E(%L1PC("CT"),1,$L(%L1PC("CT"))-1)
 ;
 S %L1PC("SIK")="" S %J=0 F %I=1:1:$L(^rep(%REPN,"FLD"),"*") D
 .S A=$P(^("FLD"),"*",%I) I $E(A)="x",$P($G(^("FLD0")),"*",%I)'="-" D
 ..S %L1PC("SIK")=%L1PC("SIK")_$P(^rep(%REPN,"SIK"),"*",$E(A,2,3))_"*"
 S %L1PC("SIK")=$E(%L1PC("SIK"),1,$L(%L1PC("SIK"))-1)
 ;
 S ONLYSIK=0,MONE=0 K ^TREP($J)
 ;
 F I=1:1:$L(%L1PC("FLD"),"*") S A=$P(%L1PC("FLD"),"*",I) Q:A["x"
 ;------------ MAXMIUN - SPISOK PRIZN.REKV, COLG - SPISOK KOL. REKV.
 S MAXMIUN=I-(%L1PC("FLD")["*x")
 S COLG=$L(%L1PC("FLD"),"*")-MAXMIUN
 S COLGM=$L($P(^rep(%REPN,"FLD"),"*x1*",2),"*")+1
 S GLOB1=^rep(%REPN,"GLOB1"),GLOB2=^rep(%REPN,"GLOB2")
 S %BS=0,FRST=1
V ;
 K MIUN,SIK,CT
 F I=1:1:MAXMIUN D
 .S MIUN(I)=$S($P(%L1PC("MIUN"),"*",I)>MAXMIUN:"",1:$P(%L1PC("MIUN"),"*",I))
 .S SIK(I)=$P(%L1PC("SIK0"),"*",I)
 .S CT(I)=$P(%L1PC("CT"),"*",I) ;-- KOTERET
 Q
