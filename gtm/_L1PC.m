%L1PC ;                                [ 10.07.06 16:49 ] [ 07.02.06 08:15 ] [ 13.01.06 12:46 ]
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
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%REPN,%L1PC,MAS,USTR) D ^%L1C
 I $E(%TYPCRT,1,3)="VT5" W $C(17,27,91)_"?108h",$C(27,91)_"?35h" ;-- NUM LOCK(DECNUMLK),HEB (DECHEBM)
BG ;
 K (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%REPN,%L1PC,MAS,USTR) D ^%L1C
 I %REPN["m" S %REPN=$P(%REPN,"m")
 K ^L1PCSND($P)
 I $D(^rep(%REPN,"QUERY")),$O(^rep(%REPN,"QUERY",$O(^rep(%REPN,"QUERY",""))))'="" X %chista S %LAB="ENDPC" G QUERY
 G V0
QUERY I $D(^rep(%REPN,"QUERY")) D  I $G(FLAG)'="" S:%LAB="ENDPC" %BS=1 G @%LAB
 .N %LAB,%L1,INDEX,MAC
 .S MAC="^rep(%REPN,""QUERY"")",%L1("EU")=3
 .I $G(%OLDIND) S %L1("IND")=%OLDIND
 .S %L1("T1")=" g""ec zxevz xegal `p "
 .S %L1("TXT1")="%NXN"
 .S %L1("BE")=4 D ^%L1NU
 .Q:FLAG'=""  Q:INDEX=""  S QUERY=INDEX,%OLDIND=INDEX("N")
 .N I F I="MIUN","SIK0","CT","FLD0" S ^rep(%REPN,I)=$G(^rep(%REPN,"QUERY",QUERY,I))
 ;
V0 D ^%L1PCIN
 ;
 X %chista
 S %L1GET="" D SHEIL K %L1GET ; ----- VISV. SHEIL.
 ;
Z I $D(%L1PC("SHEIL")) G ENDPC
 S %SAY="" I $L($G(QUERY)) S %SAY=" <CTRL>+E - """_$$SPA^%L1FRM($$HBR^%L1FRM(QUERY,40))_""" `zli`y lehia "
 S %SAY=%SAY_"++23,78,HH" X %XMSG
 S %ZMSF="",%GET=" <F10> - mixhnxt zxiny ,<F9> - g""ecd akxda iepiy , <F7> - zezl`y zniyx " D N^%L1GET I %TO="F9" S %S=99 S FLMODIF=FLMODIF+1
 I %TO="DEL",$L($G(QUERY)) K ^rep(%REPN,"QUERY",QUERY) S QUERY="" G BG
 S %SAY="++23,78,HH,,,C" X %XMSG
 I %TO="F7" S %LAB="V0" G QUERY
 I %TO="F10" D SAVE G Z
 ;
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
S D SHEIL1^%L1PCS K %L1GET ; ---- VERXN. SHEILTA
 I %BS,$O(^rep(%REPN,"QUERY",$O(^rep(%REPN,"QUERY",""))))'="" X %chista S %LAB="ENDPC" G QUERY
ENDPC I %BS K %L1PC,MAS,%REPN Q  ;----------------------- END
 ;
 S MM=0 F I=1:1:MAXMIUN I $G(MIUN(I))>MM,$G(MIUN(I))<MAXMIUN S MM=+$G(MIUN(I))
S1 F I=1:1:MAXMIUN I +$G(MIUN(I))=0 S MM=MM+1,MIUN(I)=MM G S1
 F IJK=1:1:MAXMIUN I MIUN(IJK)>MAXMIUN S %SAY=" icn lecb oein 'qn " X %XMSGN(1) G S
 F I=1:1:MAXMIUN F J=I+1:1:MAXMIUN I +MIUN(I),+MIUN(I)=+MIUN(J) S %SAY=" ! miinrt ywed oein xtqn eze` " X %XMSGN(1) G S
 ;
S3 D SHEIL31^%L1PCS I %BS G S ; --- NIJN. SHEILTA
 ;
S31 S SIKUM="" I $G(%L1PC("SIK0"))[1!($G(%L1PC("SIK"))[1) S %GET=" <F9> - minekiq wx " D N^%L1GET G:$G(%TO)="END" S S:%TO="F9" %S=99 S SIKUM=%S
S2 ;
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") D
 .S COD=$P(%L1PC("FLD"),"*",IJK) K @("ME"_COD),@("AD"_COD)
 ;
 S %SRKM=0 G:SIKUM M1
 S %GET=" <F9> - mitqep mikezig zeyrl " D N^%L1GET G:%TO="END" S3 S:%TO="F9" %S=99 G:%S'=99 M1
 ; ---------- HITUHIM NOSAFIM --------
 S %L1GET="" D SHEIL2 K %L1GET D SHEIL2
 I %BS D  K %L1PC("SHP"),%L1PC("COD") G V0
 .F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) K @("ME"_COD),@("AD"_COD)
 ;
M1 ;
  S J=0 F I=1:1:MAXMIUN D
  .S J=J+1
M2 .I $P($G(^rep(%REPN,"FLD0")),"*",J)="-" S J=J+1 G M2
 .N K F K="MIUN","SIK0","CT" D
 ..S:$P($G(^rep(%REPN,K)),"*",J)'=$S(K="SIK0":SIK(I),1:@K@(I)) FLMODIF=FLMODIF+1
 ..S $P(^rep(%REPN,K),"*",J)=$S(K="SIK0":SIK(I),1:@K@(I))
 ;
ZU K %L1PC("L1PCPRM")
 I $$^%L1MRK=1000,$$ADSL^%L1PORT D ^%L1PCSND G:'$G(%L1PCOK) BG I %L1PCOK=1 S %L1PC("L1PCPRM")=""
 ;
 S %GETIN=0
 S %GET=": <F10> - mixhnxt zxiny ,0 - jqn , 3 - zqtcn " D N^%L1GET K %GETIN
 I %TO="F10" D SAVE G ZU
 I %S=""!($G(%TO)="END") G S3
 S USTR=%S I USTR D LPT G:%EROP ZU
 ;
 I '$D(%L1PC("L1PCPRM")) D ^%L1PCP
 ;
 S KOTNUM=1
 I '$D(^TREPK($P)) W *7 S %GET=".jyndl <ENTER> ywd .dbvdl mipezp oi`" D N^%L1GET G END
 ;
ALDSP S %L1PC("FILE")="TREPK"
 I '$$^%L1DISP(USTR) X %chista
 D ^%L1PC1
 K ^TREP($J),^TREPK($P),^TREPK0($P)
END ;
 G BG
 ;
KAV S %STRING="" F JJ=1:1:3 S %STRING=%STRING_"-----------------------------------*"
 D SAVST S PRSUM=1
 Q
 ;
SHEIL D SHEIL^%L1PCS
 Q
LPT ;
  S %EROP=0 I $$^%L1DISP(USTR) Q
  S %DEV="USTR" D ^%L1LPT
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
KOT U $P S %SAY=" "_$G(QUERY)_" : "_$G(^rep(%REPN)) X %XMSGV
 Q
SAVST S MONE=$O(^TREPK($P,999999),-1)+1 S ^TREPK($P,MONE)=%STRING
 S ^TREPK($P)=MONE
 Q
