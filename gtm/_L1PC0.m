%L1PC ;                              [ 26.12.04 17:47 ] [ 17.05.04 18:51 ] [ 17.02.04 09:06 ]
 ;INPUT :%REPN - REPORT CODE
 ;       %REPN(... - REPORT PARAMETERS
 ;
 ;       %L1PC("SHEIL") - PROG FOR SHEILTA
 ;       %L1PC("SHEIL1") - DOP. ZAPROSY
 ;
 ;       ^rep(%REPN,"MIUN","PROG") - PROGR. VMESTO PROC. MIUN ( -> ^TREPK($P))
 ;       ^rep(%REPN,"SIX") - GORIZ. COMM. FOR SIKUMIM
 ;
 ; I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"M2")) X ^("M2") S OUTFL=@^rep(%REPN,0,A,"OUT") D SAVFL Q
 ; I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"FILE")) D  Q
 ; .N FILE S FILE=^rep(%REPN,0,A,"FILE") S OUTFL=$G(@FILE@(INFL)) D SAVFL
 ;-------------------------------------------------------------------
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%REPN,%L1PC,MAS,USTR,%REPN)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
BG K (%REPN,USTR,MAS,QUERY,%SMI,%OLDIND) D ^%L1C S FLMODIF=0 S %ENGLISH=0
 I $E(%TYPCRT,1,3)="VT5" W $C(17,27,91)_"?108h",$C(27,91)_"?35h" ;-- NUM LOCK(DECNUMLK),HEB (DECHEBM)
 S %N="" F  S %N=$O(%REPN(%N)) Q:%N=""  S @%N=%REPN(%N)
 I $D(^rep(%REPN,"QUERY")),$O(^rep(%REPN,"QUERY",$O(^rep(%REPN,"QUERY",""))))'="" X %chista S %LAB="ENDPC" G QUERY
 G V0
QUERY I $D(^rep(%REPN,"QUERY")) D  I $G(FLAG)'="" S:%LAB="ENDPC" %BS=1 G @%LAB
 .N %LAB,%L1,INDEX,MAC
 .S MAC="^rep(%REPN,""QUERY"")",%L1("EU")=3
 .I $G(%OLDIND) S %L1("IND")=%OLDIND
 .S %L1("T1")=" g""ec zxevz xegal `p "
 .S %L1("TXT1")="%NXN"
 .S %L1("BE")=6 D ^%L1NU Q:FLAG'=""  Q:INDEX=""  S QUERY=INDEX,%OLDIND=INDEX("N")
 .N I F I="MIUN","SIK0","CT","FLD0" S ^rep(%REPN,I)=$G(^rep(%REPN,"QUERY",QUERY,I))
 ;
V0 S %L1PC("FLD")="",%L1PC("MIUN")="",%L1PC("SIK0")="",%L1PC("CT")=""
 F %I=1:1:$L(^rep(%REPN,"FLD"),"*") D
 .N %FLD S %FLD=$P(^rep(%REPN,"FLD"),"*",%I) Q:%FLD=""
 .;;I $P($G(^rep(%REPN,"FLD0")),"*",%I)'="-",$G(^rep(%REPN,0,%FLD,"SH"))'=0 D
 .I $P($G(^rep(%REPN,"FLD0")),"*",%I)'="-" D
 ..S %L1PC("FLD")=%L1PC("FLD")_%FLD_"*"
 ..S %L1PC("MIUN")=%L1PC("MIUN")_$P($G(^rep(%REPN,"MIUN")),"*",%I)_"*"
 ..S %L1PC("SIK0")=%L1PC("SIK0")_$P($G(^rep(%REPN,"SIK0")),"*",%I)_"*"
 ..S %L1PC("CT")=%L1PC("CT")_$P($G(^rep(%REPN,"CT")),"*",%I)_"*"
 .I $P($G(^rep(%REPN,"FLD0")),"*",%I)="-"  D
 ..N A S A=$P(^rep(%REPN,"FLD"),"*",%I)
 ..S @("ME"_A)=""
 ..S @("AD"_A)=$TR($J("",+$P(^rep(%REPN,0,A),";",2))," ",9)
 S %L1PC("FLD")=$E(%L1PC("FLD"),1,$L(%L1PC("FLD"))-1)
 S %L1PC("MIUN")=$E(%L1PC("MIUN"),1,$L(%L1PC("MIUN"))-1)
 S %L1PC("SIK0")=$E(%L1PC("SIK0"),1,$L(%L1PC("SIK0"))-1)
 S %L1PC("CT")=$E(%L1PC("CT"),1,$L(%L1PC("CT"))-1)
 S %L1PC("SIK")="" S %J=0 F %I=1:1:$L(^rep(%REPN,"FLD"),"*") D
 .S A=$P(^("FLD"),"*",%I) I $E(A)="x",$P($G(^("FLD0")),"*",%I)'="-" D
 ..S %L1PC("SIK")=%L1PC("SIK")_$P(^rep(%REPN,"SIK"),"*",$E(A,2,3))_"*"
 S %L1PC("SIK")=$E(%L1PC("SIK"),1,$L(%L1PC("SIK"))-1)
 S ONLYSIK=0,MONE=0 K ^TREP($P),^TREPK($P)
 F I=1:1:$L(%L1PC("FLD"),"*") S A=$P(%L1PC("FLD"),"*",I) Q:A["x"
 ;------------ MAXMIUN - SPISOK PRIZN.REKV, COLG - SPISOK KOL. REKV.
 S MAXMIUN=I-(%L1PC("FLD")["*x"),COLG=$L(%L1PC("FLD"),"*")-MAXMIUN
 S COLGM=$L($P(^rep(%REPN,"FLD"),"*x1*",2),"*")+1
 X %chista S GLOB1=^rep(%REPN,"GLOB1"),GLOB2=^rep(%REPN,"GLOB2")
 S %BS=0,FRST=1
V ;
 K MIUN,SIK,CT
 F I=1:1:MAXMIUN D
 .S MIUN(I)=$S($P(%L1PC("MIUN"),"*",I)>MAXMIUN:"",1:$P(%L1PC("MIUN"),"*",I))
 .S SIK(I)=$P(%L1PC("SIK0"),"*",I)
 .S CT(I)=$P(%L1PC("CT"),"*",I) ;-- KOTERET
 ;;G:$D(%L1PC("SHEIL")) S ;---------------- SVOJA PROC DLQ SHEILTY
 S %L1GET="" D SHEIL K %L1GET ; ----- VISV. SHEIL.
 ;
Z I $D(%L1PC("SHEIL")) G ENDPC
 S %SAY="" I $L($G(QUERY)) S %SAY=" <CTRL>+E - """_$$SPA^%L1FRM($$HBR^%L1FRM(QUERY,40))_""" `zli`y lehia "
 S %SAY=%SAY_"++23,78,HH" X %XMSG
 S %ZMSF="",%GET=" <ENTER> - jiyndl, <F10> - g""ec ixhnxt zxiny ,<F9> - g""ecd akxda iepiy " D N^%L1GET I %TO="F9" S %S=99 S FLMODIF=FLMODIF+1
 I %TO="DEL",$L($G(QUERY)) K ^rep(%REPN,"QUERY",QUERY) S QUERY="" G BG
 S %SAY="++23,78,HH,,,C" X %XMSG
 I %TO="F7" S %LAB="V0" G QUERY
 I %TO="F10" D SAVE G Z
 I (%S=99) D  S %LAB="V0" G V0 ;--- BITUL SADOT MEJUTAROT
 .S %HBRY="" N I,J,A,A1,O,%MBS F I=1:1:$L(^rep(%REPN,"FLD"),"*") D
 ..S A=$P(^("FLD"),"*",I),A1=""
 ..I $L(A) S A1=$P(^rep(%REPN,0,A),";")
 ..S %MBS("Z",I)=A1,%MBS("O",I)=$P($G(^rep(%REPN,"FLD0")),"*",I)
 ..S %MBS("D",I,1)=1
 ..S %MBS("S",I)="-",%MBS("RGS",I)="E"
 .S %MBS("DZ")=14,%MBS("N")=" miievx `l zecy ""-""a onql `p " D ^%S3BST
 .S O="" F I=1:1 Q:'$D(%MBS("O",I))  S O=O_%MBS("O",I)_"*"
 .I $G(^rep(%REPN,"FLD0"))'=$E(O,1,$L(O)-1) S FLMODIF=FLMODIF+1
 .S ^rep(%REPN,"FLD0")=$E(O,1,$L(O)-1)
 ;
S D SHEIL1^%L1PCS K %L1GET
 I %BS,$O(^rep(%REPN,"QUERY",$O(^rep(%REPN,"QUERY",""))))'="" X %chista S %LAB="ENDPC" G QUERY
ENDPC I %BS K %L1PC,MAS,%REPN Q  ;----------------------- END
 ;
 S MM=0 F I=1:1:MAXMIUN I $G(MIUN(I))>MM,$G(MIUN(I))<MAXMIUN S MM=+$G(MIUN(I))
S1 F I=1:1:MAXMIUN I +$G(MIUN(I))=0 S MM=MM+1,MIUN(I)=MM G S1
 F IJK=1:1:MAXMIUN I MIUN(IJK)>MAXMIUN S %SAY=" icn lecb oein 'qn " X %XMSGN(1) G S
 F I=1:1:MAXMIUN F J=I+1:1:MAXMIUN I +MIUN(I),+MIUN(I)=+MIUN(J) S %SAY=" ! miinrt ywed oein xtqn eze` " X %XMSGN(1) G S
S3 D SHEIL31^%L1PCS I %BS G S
S31 S SIKUM="" I $G(%L1PC("SIK0"))[1!($G(%L1PC("SIK"))[1) S %GET=" <F9> - minekiq wx " D N^%L1GET G:$G(%TO)="END" S S:%TO="F9" %S=99 S SIKUM=%S
S2 ;
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) K @("ME"_COD),@("AD"_COD)
 S %SRKM=0 G:SIKUM M1
 S %GET=" <F9> - mitqep mikezig zeyrl " D N^%L1GET G:%TO="END" S3 S:%TO="F9" %S=99 G:%S'=99 M1
 S %L1GET="" D SHEIL2 K %L1GET D SHEIL2
 I %BS D  K %L1PC("SHP"),%L1PC("COD") G V0
 .F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) K @("ME"_COD),@("AD"_COD)
 ;
 ; MIUN - SAVE PRIZN MIUN ; SIK0 - SAVE PRIZN SUMM ; CT - SAVE PRIZN KOT
 ;
M1 K MIUN1 S J=0 F I=1:1:MAXMIUN D
  .S J=J+1 S MIUN1(+MIUN(I))=$G(MIUN(I))
M2 .I $P($G(^rep(%REPN,"FLD0")),"*",J)="-" S J=J+1 G M2
 .N K F K="MIUN","SIK0","CT" D
 ..S:$P($G(^rep(%REPN,K)),"*",J)'=$S(K="SIK0":SIK(I),1:@K@(I)) FLMODIF=FLMODIF+1
 ..S $P(^rep(%REPN,K),"*",J)=$S(K="SIK0":SIK(I),1:@K@(I))
ZU S %GETIN=0
 S %GET=": <F10 - g""ec ixhnxt xenyl , 0 - jqn , 3 - zqtcn " D N^%L1GET K %GETIN
 I %TO="F10" D SAVE G ZU
 I %S=""!($G(%TO)="END") G S3
 S USTR=%S ;;I USTR D LPT G:%EROP ZU
 I SIKUM=99 S ONLYSIK=1
 F I=1:1:MAXMIUN S A=$P(%L1PC("FLD"),"*",I) S:@("ME"_A)?.P @("ME"_A_"=0") S:@("AD"_A)?.P @("AD"_A_"=$TR($J("""",$P($G(^rep(%REPN,0,A)),"";"",2)),"" "",9)")
11 ;
 ; --------------- CHECK FOR DFLT ( MIUN - POSLEDN )
 S N="" F  S N=$O(SIK(N)) Q:N=""  I SIK(N),$G(MIUN(N)) S SIK(N)=MIUN(N)
 ;;I $G(SIK(MIUN(MAXMIUN)))>0,'ONLYSIK S SIK(MIUN(MAXMIUN))=0
 ; ------------------------- SEDM -  PERESORT SPISOK PR. REKV.
 ; ------------------------- SEDSM - PERESORT SPISOK PRIZ. SIK.
 S SEDM=%L1PC("FLD"),SEDSM=""
 F JJ=1:1:MAXMIUN D
 .S A=$P(%L1PC("FLD"),"*",JJ)
 .S $P(SEDM,"*",MIUN(JJ))=A
 .S $P(SEDSM,"*",MIUN(JJ))=$S(+SIK(JJ)=0:0,1:1)
 S N="" F  S N=$O(CT(N)) Q:N=""  D
 .I CT(N)=1 D  Q
 ..S N1="" F  S N1=$O(CT(N1)) Q:N1=""  I MIUN(N1)<MIUN(N) S CT(N1)=1
 .I CT(N)=2 D  Q
 ..S N1="" F  S N1=$O(CT(N1)) Q:N1=""  I MIUN(N1)<MIUN(N),CT(N1)'=1 S CT(N1)=2
 S MCT=0,MCT2=0 F I=1:1:MAXMIUN S:CT(I)=1 MCT=MCT+1 S:CT(I)=1!(CT(I)=2) MCT2=MCT2+1
 S J=0 F JJ=1:1:MCT S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S J=J+1 I $D(^rep(%REPN,0,A,"OUT")) S J=J+1
 S COL0=J ;---------- COL REKV V.SHAP
 S J=0 F JJ=1:1:MCT2 S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S J=J+1 I $D(^rep(%REPN,0,A,"OUT")) S J=J+1
 S COL01=J ;---------- COL. REKV V+NIJ SHAP
VVV D INIT,MIUN G:$G(OK)=9 END D FORM
 S KOTNUM=1
 I '$D(^TREPK($P)) W *7 S %GET=".jyndl <ENTER> ywd .dbvdl mipezp oi`" D N^%L1GET G END
 ;;D ^%L1PC3
ALDSP S %L1PC("FILE")="TREPK"
 I USTR=0!(USTR=$P) X %chista
 D ^%L1PC1
 K ^TREP($P),^TREPK($P),^TREPK0($P)
END ;
 ;;I FLMODIF K %Q S %Q("Y")=23,%Q("X")=5 S %Q("Z")=" zcxtp `zli`y jeza mze` xenyl m`d .g""ec ly dpana miepiy eid" D ^%S2ASK I YES  D SAVE
 G BG
 ;
MIUN N A,A1,IN,%IND,K,K1,K2,I,JJ1,GLO,GLOB,OK,ST ;
   ;---- INPUT: GLOB1 - START, GLOB2 - FINISH
   ;           ^rep(%REPN,"US" - PROGR. FOR FIELDS DEFINING
   ;     OUTPUT: ^TREP($P,... - MIUN HADASH
   ;------------------------------------------
   N %NMB
   S %SAY=" ... oeinl oznd `p` " X %XMSGN
   I $D(^rep(%REPN,"MIUN","PROG"))#2 D @^("PROG") Q:'$D(%L1PC("CONTINUE"))
   I $L($$^%L1IND(GLOB1,1)) S GLOB1=$E(GLOB1,1,$L(GLOB1)-1)
   S %IND=$P($P(GLOB2,GLOB1,2),")")
   I $E(%IND)?1P S %IND=$E(%IND,2,255)
   S K1=$L(GLOB1,","),K2=$L(GLOB2,","),GLOB=GLOB1
   I $L($$^%L1IND(GLOB1,1)) S K1=K1+1
   S JJ1=0 F I=K1:1:$L(%IND,",")+K1-1 S JJ1=JJ1+1 S IN(I)=$P(%IND,",",JJ1)
   S K=K1
LP  S %NMB=0
    I +$G(@("ME"_IN(K)))=$G(@("ME"_IN(K)))!($G(@("ME"_IN(K)))=""),+$G(@("AD"_IN(K)))=$G(@("AD"_IN(K))) S %NMB=1
LP0 S @IN(K)=$S(%NMB:$G(@("ME"_IN(K))),1:"") I $G(@IN(K)),@IN(K)'=+@IN(K) S %NMB=0
    S IN=IN(K)
    I $L($$^%L1IND(GLOB,1)) S GLOBL=GLOB_","""")",GLOB=GLOB_","_IN_")"
    I '$L($$^%L1IND(GLOB,1)) S GLOBL=GLOB_"("""")",GLOB=GLOB_"("_IN_")"
    I $O(@GLOBL,-1)'="",$O(@GLOBL,-1)'?."-"1N.N.".".N S %NMB=0
    I @IN(K)'="" S @IN(K)=$ZP(@GLOB)
LP1 S @IN(K)=$O(@GLOB) S OK=1
    I @IN(K)'="" D  G:'OK LP1
    .N A,%INDOLD S A=$G(@IN(K))
    .I $P($G(^rep(%REPN,0,IN(K))),";",2)["D" D
    ..I A["/"!(A[".") S A=$$^%L1DC(A,3) Q
    ..S A=$$^%L1DC(A,4)
    .I A'=+A S %NMB=0
    .;;I $G(@("ME"_IN(K)))'="",%NMB I A<@("ME"_IN(K)) S OK=0 Q
    .I $G(@("ME"_IN(K)))'="" I A<@("ME"_IN(K)) S OK=0 Q  ;02.05.00 *** LEV
    .I $G(@("AD"_IN(K)))'="" I A>@("AD"_IN(K)) S OK=$S(%NMB:2,1:0) Q
    .I $D(^rep(%REPN,"US",$L(GLOB,","))) D  Q:OK'=1
    ..N JJ F JJ=1:1:20 S @("x"_JJ)=""
    ..X ^rep(%REPN,"US",$L(GLOB,","))
    .I $L(GLOB,",")=$L(GLOB2,",") D  Q:OK'=1
    ..N %IND
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" I $D(@%IND)#2 S %INDOLD(II)=@%IND
    ..S GLO="^TREP($P,"
    ..;;N LL S LL=$P($G(^rep(%REPN,0,$P(SEDM,"*",II))),";",2)
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" D
    ...N LL S LL=$P($G(^rep(%REPN,0,$P(SEDM,"*",II))),";",2)
    ...S:$G(@%IND)="" @%IND=" - " S @%IND=$TR(@%IND,",*""()"," X'[]")
    ...I $L($P(SEDM,"*",II)),LL["D",@%IND["/"!(@%IND[".") S @%IND=$$^%L1DC(@%IND,3)
    ...F JJ=1:1 Q:'$D(MIUN(JJ))  Q:+MIUN(JJ)=II
    ...I $D(MIUN(JJ)),MIUN(JJ)["!",$D(^rep(%REPN,0,$P(SEDM,"*",II),"FILE")),$E(^("FILE"))'="+" D
    ....N A,A1,A2 S A2=$G(^("FILE")) Q:A2=""
    ....S A=$G(@A2@(@$P(SEDM,"*",II)))
    ....I A2="^PAR" S A=$P(A,"**")
    ....S A=$TR($E(A,$L(A)-9,$L(A)),",*""()"," X'[]")
    ....S A1="" F JJ=1:1:10 S A1=$E(A,JJ)_A1
    ....S A1=A1_$J("",10-$L(A1))_$J(@$P(SEDM,"*",II),+LL)
    ....S @%IND=A1 S:@%IND="" @%IND="          "
    ...S GLO=GLO_%IND_","
    ..S GLO=$E(GLO,1,$L(GLO)-1)_")"
    ..F JJ=1:1:COLGM I $G(@("MEx"_JJ))!$G(@("ADx"_JJ)) S %SRKM=1 Q
    ..S OK=1 I %SRKM D  ;---------- HITUHIM NOSAFIM
    ...F JJ=1:1:COLGM S A1=$G(@("x"_JJ)) I $D(@("MEx"_JJ)),$D(@("ADx"_JJ)),A1<@("MEx"_JJ)!(A1>@("ADx"_JJ)) S OK=0 Q
    ..Q:'OK
    ..S ST="" S:'$D(@GLO) @GLO="" F JJ=1:1:COLG S A1=@$P(%L1PC("FLD"),"*",MAXMIUN+JJ) S $P(@GLO,"*",JJ)=$S($P(%L1PC("SIK"),"*",JJ):$P($G(@GLO),"*",JJ)+A1,1:A1)
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" I $D(%INDOLD(II))#2 S @%IND=%INDOLD(II)
    ..K %INDOLD
    I @IN(K)=""!(OK=2) S K=K-1 G:K<K1 EMIUN S GLOB=$P(GLOB,",",1,$L(GLOB,",")-1)_")" G LP1
    S K=K+1 I K>K2 S K=K-1 G LP1
    S GLOB=$E(GLOB,1,$L(GLOB)-1) G LP
EMIUN ;
  Q
FORM N I,IN,IND,K,K1,K2,LEVELBG,FIRSTS,GLOB,GLOBO,PRITOG,%STRING ;
   ;---- INPUT : GLOB (^TREP($P,...),SEDM - OTSORT. FILE
   ;     OUTPUT: ^TREPK($P,... - VIX.FORMA S SIKUMIMAMI
   ;     WORK  : IN(I) - MAS.REKV-IND IN GLOB ( GLOB(@IN(1),@IN(2),...)
   ;             K -  LEVEL COUNTER
   ;             K2 - MAX.COL. IND (PROST.STR)
   ;             K1 - MIN.COL. IND
   ;---------------------------------------------------
   S %SAY=" g""ec zwtdl oznd `p` " X %XMSGN
   F I=1:1:$L(SEDM,"*") S IN(I)=$P(SEDM,"*",I)
   S K=1,K1=1,K2=MAXMIUN+1,GLOB="^TREP($P",FIRSTS=0 K INO S PRITOG=0
   ;;;;;;
   S GLOB=GLOB_","""")"
   S GLOB=$Q(@GLOB) Q:GLOB=""  Q:$P(GLOB,",")'=("^TREP("""_$P_"""")
   D IND(GLOB)
FRM1 F I=1:1:$L(IND,",") S INO(I)=$P(IND,",",I),@IN(I)=INO(I)
   D:FIRSTS STRSHP D:'ONLYSIK PROST S K=$L(IND,",") D SIK S FIRSTS=0
   S GLOB=$Q(@GLOB) G:GLOB="" FORME G:$P(GLOB,",")'=("^TREP("""_$P_"""") FORME
   D IND(GLOB)
   F I=1:1:$L(IND,",") I $P(IND,",",I)'=INO(I) D  Q
   .F K=$L(IND,","):-1:I D STRSIK
   .I I'>MCT S FIRSTS=1
   F I=1:1:$L(IND,",") S @IN(I)=$P(IND,",",I)
   G FRM1
FORME F K=$L(IND,","):-1:0 D STRSIK
   Q
IND(GLOB) S:GLOB["^[" GLOB=$P(GLOB,"]",2)
  S:GLOB["^|" GLOB=$P(GLOB,"|",3)
  S IND=$P($P(GLOB,"(",2),")")
  N IND1,IND2,I S IND1=""
  F I=2:1:$L(IND,",") S IND2=$P(IND,",",I) S:$E(IND2)="""" IND2=$P(IND2,"""",2) S IND1=IND1_IND2_","
  S IND=$E(IND1,1,$L(IND1)-1)
  Q
PROST ;
 Q:ONLYSIK  N %STRING,A,INFL,JJ,JJ1
 I PRITOG D  S PRITOG=0
 .N IND S IND=$O(^TREPK($P,99999),-1) I IND,^TREPK($P,IND)'?1"#"."#" S %STRING="" D SAVST
PROST1 S %STRING=""
 F JJ=1:1:MAXMIUN S INFL=@IN(JJ),A=IN(JJ) D OUTFL
 S JJ1=0 S %STRING=%STRING_$G(@GLOB)
 D SAVST
 Q
SAVST S MONE=$O(^TREPK($P,999999),-1)+1 S ^TREPK($P,MONE)=%STRING
 S ^TREPK($P)=MONE
 Q
SIK ; K - UR, LASTFN - STR. KODOV DLQ PECH, SUMFL - STR. SUM
 N ST,KK S ST=@GLOB
 F KK=0:1:K F JJ=1:1:COLG I $P(%L1PC("SIK"),"*",JJ) S SUM(KK,JJ)=$G(SUM(KK,JJ))+$P(ST,"*",JJ)
 F KK=1:1:K S INO(KK)=@IN(KK)
 Q
STRSHP ;
 N %STRING S %STRING="#############" D SAVST
 Q
STRSIK ;
 ;------------------- FORM ITOG STROKI DLQ PECHATI ( FROM "K" UR).
 Q:($P(SEDSM,"*",K)'[1)&(K>0)  ;-- NET PR. SIK
 N %STRING,INFL,A,I,J,JJ,JJ1,JJJ,IND
 S %STRING=""
STRSIKA ;
 S JJ1=0 F JJ=K+1:1:$L(SEDSM,"*") I $P(SEDSM,"*",JJ)>0 S JJ1=JJ1+1
 ;-- JJ1=0 -> POSL. ITOG
 I ONLYSIK,'JJ1,PRITOG D  S PRITOG=0 S %STRING="" ;PUST STR. POSLE ITOGA (ONLYSIK)
 .N IND S IND=$O(^TREPK($P,99999),-1) I IND,^TREPK($P,IND)'?1"#"."#" S %STRING="" D SAVST
 S %STRING=""
 I 'ONLYSIK!(ONLYSIK&JJ1) D  S PRITOG=1 ;-- PREDITOG. STR.
 .F SP=FLDNUM-COLG+1:1:FLDNUM S %STRING=%STRING_"===========*"
 .D SAVST
 S %STRING="" ;------ ITOG. STR
 F JJ=1:1:K S INFL=INO(JJ),A=IN(JJ) D OUTFL
 F JJ=$L(%STRING,"*"):1:FLDNUM-COLG S OUTFL=$TR($J("",16)," ","-") D SAVFL
 ;;I 'JJ1,ONLYSIK,$L(GLOB) G ESS
 I 'JJ1,ONLYSIK G ESS
 I $P(SEDM,"*",K)'="" D
 .S $P(%STRING,"*",FLDNUM-COLG-2)=$TR($J("",16)," ","-")
 .N A,D S A=$G(^rep(%REPN,0,$P(SEDM,"*",K))),D=$P(A,";",2)
 .S $P(%STRING,"*",FLDNUM-COLG-1)=$P(A,";")
 .S $P(%STRING,"*",FLDNUM-COLG)=$S(D["D":$$^%L1DC(INO(K),1),$G(MIUN1(K))["!":$$INV^%L1FRM(INO(K)),1:INO(K))
ESS ;
 I $D(^rep(%REPN,"SIX")) D ;-- PKUDA L SHURA SIKUMIM ( HORIZ )
 .N JJ,JJ1,ER F JJ=1:1:$L(^rep(%REPN,"FLD"),"*") Q:$E($P(^("FLD"),"*",JJ))="x"
 .S ER=0
 .F JJ1=JJ:1:$L(^rep(%REPN,"FLD"),"*") I $E($P($G(^("FLD0")),"*",JJ1))="-" S ER=1 Q
 .I 'ER,$D(^rep(%REPN,"SIX")) X ^("SIX") ;-- PKUDA L SHURA SIKUMIM ( HORIZ )
 S JJ1=0 F JJ=FLDNUM-COLG+1:1:FLDNUM S JJ1=JJ1+1 S %STRING=%STRING_$J($G(SUM(K,JJ1)),2,2)_"*"
 D SAVST F J=K:1:MAXMIUN K SUM(J)
 Q
 ;
OUTFL ;-- INFL --> OUTFL (FORM-E VIX. REKV IZ VX. V ZAVIS. OT ^rep(%REPN,0,A,..))
  ; ^rep(%REPN,0,A,"OUT")=<VRB>, -> INFL*F(INFL) ;; F(INFL)= X ^rep(%REPN,0,A,"M2") -> VRB
  ;-----------------------------------------------------------------------
  I INFL="" G OF1
  Q:$G(A)=""
  ;;I $L(INFL)>10,INFL'?1N.N S INFL=$E(INFL,11,20)
  N LL S LL=+$P($G(^rep(%REPN,0,A)),";",2),INFL=$$SPA^%L1FRM($E(INFL,$L(INFL)-LL+1,255))
  I $P($G(^rep(%REPN,0,A)),";",2)["D" D  Q
  .S OUTFL=INFL
  .I INFL'["."&(INFL'["/"),$L(INFL)=6 S OUTFL=$E(INFL,5,6)_"/"_$E(INFL,3,4)_"/"_$E(INFL,1,2)
  .I INFL'["."&(INFL'["/"),$L(INFL)=8 S OUTFL=$E(INFL,7,8)_"/"_$E(INFL,3,4)_"/"_$E(INFL,1,2)
  .I INFL'["."&(INFL'["/"),$L(INFL)=5 S OUTFL=$$^%L1DC(INFL,1)
  .D SAVFL
  ;;I $G(^rep(%REPN,0,A,2))=2 S OUTFL=INFL D SAVFL X ^rep(%REPN,0,A,3) D SAVFL Q
  ;;I $G(^rep(%REPN,0,A,2))=3 X ^rep(%REPN,0,A,3) D SAVFL Q
OF1 N DOT S DOT=$P($P($G(^rep(%REPN,0,A)),";",2),",",2)
  I DOT S OUTFL=$J(INFL,DOT,DOT)
  S OUTFL=INFL D SAVFL
  I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"M2")) X ^("M2") S OUTFL=$TR($G(@^rep(%REPN,0,A,"OUT")),"*""(),","X'[] ") D SAVFL Q
  I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"FILE")),$E(^("FILE"))'="+",INFL'="" D  Q
  .N FILE S FILE=^rep(%REPN,0,A,"FILE") S OUTFL=$TR($G(@FILE@(INFL)),"*""(),","X'[] ") D SAVFL
  Q
  ;
SAVFL S %STRING=%STRING_OUTFL_"*"
 Q
 ;
INIT ;
 S %L1PC("COD")=""
 F JJ=1:1 S A=$P(SEDM,"*",JJ) Q:A=""  S %L1PC("COD")=%L1PC("COD")_A_"*" I $D(^rep(%REPN,0,A,"OUT")) S %L1PC("COD")=%L1PC("COD")_^rep(%REPN,0,A,"OUT")_"*"
 S %L1PC("COD")=$E(%L1PC("COD"),1,$L(%L1PC("COD"))-1)
 S SEDFL=%L1PC("COD") ;---- SPISOK REKV DLQ PECH
 S FLDNUM=$L(%L1PC("COD"),"*") K SUM ; --- FLDNUM -- KOL REKV
 Q
 ;
KAV S %STRING="" F JJ=1:1:3 S %STRING=%STRING_"-----------------------------------*"
 D SAVST S PRSUM=1
 Q
 ;
SHEIL D SHEIL^%L1PCS
 Q
LPT ;
  S %EROP=0 I USTR=0!(USTR=$P) Q
  S %DEV="USTR" D ^%L1LPT
  ;U USTR W $C(27),"@",$C(15)
  Q
SHEIL2 D SHEIL2^%L1PCS ;
 Q
SHEIL3 D SHEIL3^%L1PCS
 Q
SAVE ;
 S %GET=" `zli`yd my ++22,75,HH,,R#"_$G(QUERY)_"++60,H,I++++++^rep(%REPN,""QUERY"")\60\1\16" D ^%L1GET G:%S=""!(%TO="END") ESAVE
 S QUERY=$$SPA^%L1FRM(%S) D KOT
 I $D(^rep(%REPN,"QUERY",QUERY)) S %GET=" 99 - xey`l . zniiw xak `zli`y " D N^%L1GET G:%S'=99&(%TO'="F9") ESAVE
 N I F I="MIUN","SIK0","CT","FLD0" D
 .S ^rep(%REPN,"QUERY",QUERY,I)=$G(^rep(%REPN,I))
 S %GET=" <ENTER> . dnlyed dxiny " D N^%L1GET
ESAVE N %YY S %YY=21,%XX=0 X %POSIC X %chiste
 Q
KOT S %SAY=" "_$G(QUERY)_" : "_$G(^rep(%REPN)) X %XMSGV
 Q
