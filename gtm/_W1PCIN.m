%W1PCIN ; [ 02.12.25 12:36 ] [ 13.02.25 13:06 ] [ 27.03.23 10:38 ] 
 ; IN  : %REPN
 ; OUT : %L1PC("FLD")
 ;       %L1PC("MIUN")
 ;       %L1PC("SIK0")
 ;       %L1PC("SIK")
 ;       %L1PC("CT")
 ;
 ;       MIUN,SIK,CT,MAXMIUN
 ;       COLG,COLGM,GLOB1,GLOB2
 ;
 ;       ME...   AD...
 ;;K (JB,%ARG,%REM,%L1PC,QUERY,%REPN)
 ;
 ;;S ^AA("W1PCIN","JB")=JB
 D GLREP
 D GLPRM
 N %N,%I,%J,I
 ;
 ;;I '$D(%REPN),$D(@GLPRM@("REPN")) M %REPN=@GLPRM@("REPN")
 I $D(@GLPRM@("REPN")) M %REPN=@GLPRM@("REPN")
 ;
 S %N="" F  S %N=$O(%REPN(%N)) Q:%N=""  D
 .I $D(%REPN(%N))#2 S @%N=%REPN(%N) D
 ..I $D(%REPN(%N,"VIEW")) S %L1PC("VAL",%N)=%REPN(%N)
 ;
 ;---- CREATE %L1PC("FLD"),%L1PC("MIUN")
 ;----        %L1PC("SIK0"),%L1PC("CT"),%L1PC("SIK")
 ;
 S %L1PC("FLD")="",%L1PC("MIUN")="",%L1PC("SIK0")="",%L1PC("CT")=""
 S %L1PC("SIK")=""
 S %L1PC("MAM")=""
 D FLD0
 ;
 ;;S ^AA("W4PCIN","GLREP")=GLREP
 F %I=1:1:$L($G(@GLREP@("FLD")),"*") D
 .N %FLD S %FLD=$P($G(@GLREP@("FLD")),"*",%I) Q:%FLD=""
 .;
 .I $G(@GLREP@(0,%FLD,"SET")) S %L1PC("S0",%FLD)=""
 .
 .I $P($G(@GLREP@("FLD0")),"*",%I)'="-" D
 ..S %L1PC("FLD")=%L1PC("FLD")_%FLD_"*"
 ..N MIUNI S MIUNI=$P($G(@GLREP@("MIUN")),"*",%I)
 ..I $G(@GLREP@(0,%FLD,"SH"))=0 S MIUNI=$P($G(@GLREP@("MIUN")),"*",%I-1)+1
 ..S %L1PC("MIUN")=%L1PC("MIUN")_MIUNI_"*"
 ..S %L1PC("SIK0")=%L1PC("SIK0")_$P($G(@GLREP@("SIK0")),"*",%I)_"*"
 ..N CTI S CTI=$P($G(@GLREP@("CT")),"*",%I)
 ..I $G(@GLREP@(0,%FLD,"SH"))=0 S CTI=$P($G(@GLREP@("CT")),"*",%I-1)
 ..S %L1PC("CT")=%L1PC("CT")_CTI_"*"
 .
 .I $P($G(@GLREP@("FLD0")),"*",%I)="-" D
 ..N A S A=$P(@GLREP@("FLD"),"*",%I) Q:A?.P
 ..I '$D(%L1PC("VAL",A))!'$D(@("ME"_A)) S @("ME"_A)=""
 ..I '$D(%L1PC("VAL",A))!'$D(@("AD"_A)) D
 ...S @("AD"_A)=$TR($J("",+$P(@GLREP@(0,A),";",2))," ",9)
 ;
 S %L1PC("FLD")=$E(%L1PC("FLD"),1,$L(%L1PC("FLD"))-1)
 S %L1PC("MIUN")=$E(%L1PC("MIUN"),1,$L(%L1PC("MIUN"))-1)
 S %L1PC("SIK0")=$E(%L1PC("SIK0"),1,$L(%L1PC("SIK0"))-1)
 S %L1PC("CT")=$E(%L1PC("CT"),1,$L(%L1PC("CT"))-1)
 ;
 S %L1PC("SIK")="" S %J=0 F %I=1:1:$L($G(@GLREP@("FLD")),"*") D
 .N A S A=$P($G(^("FLD")),"*",%I) I $E(A)="x",$P($G(^("FLD0")),"*",%I)'="-" D
 ..S %L1PC("SIK")=%L1PC("SIK")_$P($G(@GLREP@("SIK")),"*",$E(A,2,3))_"*"
 S %L1PC("SIK")=$E(%L1PC("SIK"),1,$L(%L1PC("SIK"))-1)
 ;
 S %L1PC("MAM")="" S %J=0 F %I=1:1:$L($G(@GLREP@("FLD")),"*") D
 .N A S A=$P($G(^("FLD")),"*",%I) I $E(A)="x",$P($G(^("FLD0")),"*",%I)'="-" D
 ..S %L1PC("MAM")=%L1PC("MAM")_$P($G(@GLREP@("MAM")),"*",$E(A,2,3))_"*"
 S %L1PC("MAM")=$E(%L1PC("MAM"),1,$L(%L1PC("MAM"))-1)
 ;----------------------------------------------------------------------
 ;
 S ONLYSIK=0,MONE=0
 ;
 ;------------ MAXMIUN - SPISOK PRIZN.REKV, COLG - SPISOK KOL. REKV.
 ;
 F I=1:1:$L(%L1PC("FLD"),"*") S A=$P(%L1PC("FLD"),"*",I) Q:A["x"
 ;
 S MAXMIUN=I-(%L1PC("FLD")["*x")
 S COLG=$L(%L1PC("FLD"),"*")-MAXMIUN
 S COLGM=$L($P($G(@GLREP@("FLD")),"*x1*",2),"*")+1
 ;
 S GLOB1=$G(@GLREP@("GLOB1")),GLOB2=$G(@GLREP@("GLOB2"))
 S GLOB1=$$GLOB2W4(GLOB1)
 S GLOB2=$$GLOB2W4(GLOB2)
 D
 .N J F J="FLD","S0","MIUN","SIK0","SIK","CT" S @GLPRM@(J)=$G(%L1PC(J))
 .F J="MAXMIUN","COLG","COLGM","GLOB1","GLOB2" S @GLPRM@(J)=@J
 ;
 S %BS=0,FRST=1
V ;------------------------
 ; %L1PC("MIUN") -> MIUN() ; %L1PC("SIK0") --> SIK() ; %L1PC("CT") --> CT
 ;
 K MIUN,SIK,CT
 ;
 F I=1:1:MAXMIUN D
 .S MIUN(I)=$S($P(%L1PC("MIUN"),"*",I)>MAXMIUN:"",1:$P(%L1PC("MIUN"),"*",I))
 .S SIK(I)=$P(%L1PC("SIK0"),"*",I)
 .S CT(I)=$P(%L1PC("CT"),"*",I) ;-- KOTERET
 .
 Q
 ;
 ;
SAVE(JB) ; ------------------------------------------------------------
 D GLPRM
 S:'$D(@GLPRM)#2 @GLPRM=$H
 M @GLPRM@("REPN")=%REPN
 D
 .N N S N="" F  S N=$O(%REPN(N)) Q:N=""  M @GLPRM@("VAL",N)=%REPN(N)
 ;
 N %J,%FLD,%MIUN,%CT,%SIK,%SIK0
 ;
 N %N S %N="" F  S %N=$O(MIUN(%N)) Q:%N=""  D
 .S @GLPRM@("MIUN",%N)=$G(MIUN(%N))
 ;
 S %N="" F  S %N=$O(CT(%N)) Q:%N=""  D
 .S @GLPRM@("CT",%N)=$G(CT(%N))
 ;
 S %N="" F  S %N=$O(SIK(%N)) Q:%N=""  D
 .S @GLPRM@("SIK",%N)=$G(SIK(%N))
 ;
 S %N="" F  S %N=$O(SIK0(%N)) Q:%N=""  D
 .S @GLPRM@("SIK0",%N)=$G(SIK0(%N))
 ;
 I $L($G(QUERY))>0 S @GLPRM@("QUERY")=$G(QUERY)
 ;-------------------------- END SAVE -----------------------------------
 Q
 ;
 ;
MEAD(%FLD) ;
 Q:$G(%FLD)=""
 ;
 I $G(@("ME"_%FLD))="" D
 .S @("ME"_%FLD)=$S($E(%FLD)="x":-99999999,1:"")
 .S @GLPRM@("VAL","ME"_%FLD)=@("ME"_%FLD)
 ;
 I $G(@("AD"_%FLD))="" D
 .S @("AD"_%FLD)=$TR($J("",+$P(@GLREP@(0,%FLD),";",2))," ",9)
 .S @GLPRM@("VAL","AD"_%FLD)=@("AD"_%FLD)
 Q
 ;
 ;
GET(JB) ;------------------- START GET ----------------------------------
 ; ^W1PCPRM -> %L1PC, MIUN, MAXMIUN ,SIK, SIK0 , CT ,
 D GLPRM,GLREP
 M %REPN=@GLPRM@("REPN")
 I $G(%REPN)="" S @GLPRM@("ER")="NOREPN" G GETE
 ;
 ;;D %W1PCIN ; --->
 ;
 S %FLDMIN=$G(@GLPRM@("FLDMIN"))
 ;
 I $D(@GLPRM@("QUERY"))#2 D
 .S QUERY=^("QUERY")
 .I QUERY?1N.N D  Q:QUERY=""
 ..N N,I S N="" F I=1:1:QUERY S N=$O(@GLREP@("QUERY",N)) Q:N=""
 ..I N'=""  S QUERY=N
 .Q:QUERY=""
 .Q:$D(@GLREP@("QUERY",QUERY))<10
 .N I F I="MIUN","SIK0","CT","FLD0" S @GLREP@(I)=$G(@GLREP@("QUERY",QUERY,I))
 ;
 D %W1PCIN ; --- !!!
 ;
 I $D(@GLPRM@("SHEIL")) S %L1PC("SHEIL")=$G(^("SHEIL"))
 N N  ;
 I $D(@GLPRM@("VAL"))>9 D
 .S N="" F  S N=$O(@GLPRM@("VAL",N)) Q:N=""  D
 ..N A S A=$G(@GLPRM@("VAL",N)) Q:N="QUERY"
 ..S @N=A
 ;
 K SIK
 I $D(@GLPRM@("SIK"))>9 D
 .;;K SIK
 .S N="" F  S N=$O(@GLPRM@("SIK",N)) Q:N=""  D
 ..S SIK(N)=$G(@GLPRM@("SIK",N))
 ;
 K SIK0
 I $D(@GLPRM@("SIK0"))>9 D
 .;;K SIK0
 .S N="" F  S N=$O(@GLPRM@("SIK0",N)) Q:N=""  D
 ..S SIK0(N)=$G(@GLPRM@("SIK0",N))
 ;
 I $D(@GLPRM@("CT"))>9 D
 .K CT
 .S N="" F  S N=$O(@GLPRM@("CT",N)) Q:N=""  D
 ..S CT(N)=$G(@GLPRM@("CT",N))
 ;
 F I=1:1:MAXMIUN D
 .S A=$P(%L1PC("FLD"),"*",I)
 .D MEAD(A)
 ;
 I $L($G(%FLDMIN)) F I=1:1:$L(%FLDMIN,"*") D
 .S A=$P(%FLDMIN,"*",I)
 .D MEAD(A)
GETE Q
 ;
 ;
REST(JB) ;
 D GLARX
 S MAC=GLARX
 S %L1("EU")=3
 S %L1("BE",2)=4
 S %L1("BE",3)=6
 D ^%L1NU Q:FLAG'=""
 S %REPN=$$^%L1IND(MAC,2)
 S QUERY=$$^%L1IND(MAC,3)
 I %REPN=""!(QUERY="") S %SAY=" RESTORE ERROR ! " X %XMSGV(1) Q
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM=@GLARX@(%REPN,QUERY)
 Q
GLREP ;
 S GLREP=$$^%W1GLREP
 Q
GLPRM ;
 S GLPRM=$$^%W1GLPRM
 Q
GLARX ;
 S GLARX=$$^%W1GLARX
 Q
GLOB2W4(GLOB) ;
 Q $$FILE2W4^%W1PCP(GLOB)
 ;
FLD0 ;
 ;;I %REPN="W4DPMH" D
 .N TIP S TIP=$$GETP^%W1PRM("W4DPMHTIP")
 .S ^LV("FLD0")=@GLREP@("FLD0")
 .S $P(@GLREP@("FLD0"),"*",12)=$S(TIP:"",1:"-")
 ;
 S %L1PC("FLD0")=$G(@GLREP@("FLD0"))
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
