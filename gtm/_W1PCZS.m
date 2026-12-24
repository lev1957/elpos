%W1PCZS ; [ 30.10.17 16:58 ] [ 08.08.17 13:54 ] [ 24.07.16 17:12 ] 
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%REPN) D ^%L1C
 S FLMODIF=0
 S GLREP="^[$$^W3MAIN]W1REP(""H"")"
 S GLREPBG="^[$$^W3MAIN]W1REP(""H"","
 S JB=$$^%W1SsID("W1PCZ")
QUERY ;
 X %chista
 I $D(@GLREP@(%REPN,"QUERY")) D  I $G(FLAG)'="" S %BS=1 G ENDPC
 .N %LAB,%L1,INDEX,MAC
 .S MAC=GLREPBG_"%REPN,""QUERY"")",%L1("EU")=3
 .I $G(%OLDIND) S %L1("IND")=%OLDIND
 .S %L1("T1")=" g""ec zxevz xegal `p "
 .S %L1("TXT1")="%NXN"
 .S %L1("BE")=4 D ^%L1NU
 .Q:FLAG'=""  Q:INDEX=""  S QUERY=INDEX,%OLDIND=INDEX("N")
 .N I F I="MIUN","SIK0","CT","FLD0" D
 ..S @GLREP@(%REPN,I)=$G(@GLREP@(%REPN,"QUERY",QUERY,I))
 ;
V0 D
 .N GLREP
 .D ^%W1PCIN
V01 X %chista
 S %L1GET="" D SHEIL K %L1GET ; ----- VISV. SHEIL.
 ;
Z ;;I $D(%L1PC("SHEIL")) G ENDPC
 S %SAY="" I $L($G(QUERY)) S %SAY=" <CTRL>+E - """_$$SPA^%L1FRM($$HBR^%L1FRM(QUERY,40))_""" `zli`y lehia "
 S %SAY=%SAY_"++23,78,HH" X %XMSG
 S %GETIN=""
 S %ZMSF="",%GET=" <F10> - mixhnxt zxiny ,<F9> - g""ecd akxda iepiy , <F7> - zezl`y zniyx " D N^%L1GET I %TO="F9" S %S=99 S FLMODIF=FLMODIF+1
 I %TO="DEL",$L($G(QUERY)) K @GLREP@(%REPN,"QUERY",QUERY) S QUERY="" G QUERY
 S %SAY="++23,78,HH,,,C" X %XMSG
 I %TO="F7" S %LAB="V0" G QUERY
 I %TO="F10" D SAVE G Z
 ;
 I (%S=99) D  S %LAB="V0" G V01 ;--- BITUL SADOT MEJUTAROT
 .S %HBRY="" N I,J,A,A1,O,%MBS F I=1:1:$L(@GLREP@(%REPN,"FLD"),"*") D
 ..S A=$P(^("FLD"),"*",I),A1=""
 ..I $L(A) S A1=$P(@GLREP@(%REPN,0,A),";")
 ..S %MBS("Z",I)=A1,%MBS("O",I)=$P($G(@GLREP@(%REPN,"FLD0")),"*",I)
 ..S %MBS("D",I,1)=1
 ..S %MBS("S",I)="-",%MBS("RGS",I)="E"
 .S %MBS("DZ")=14,%MBS("N")=" miievx `l zecy ""-""a onql `p " D ^%S3BST
 .;
 .S O="" F I=1:1 Q:'$D(%MBS("O",I))  S O=O_%MBS("O",I)_"*"
 .S FLD0=$E(O,1,$L(O)-1)
 .S @GLREP@(%REPN,"FLD0")=FLD0
 ;
S D SHEIL1 K %L1GET ; ---- VERXN. SHEILTA
 I %BS,$O(@GLREP@(%REPN,"QUERY",$O(@GLREP@(%REPN,"QUERY",""))))'="" X %chista S %LAB="ENDPC" G QUERY
ENDPC I %BS K %L1PC,MAS Q  ;----------------------- END
 ;
 ;
 S MM=0 F I=1:1:MAXMIUN I $G(MIUN(I))>MM,$G(MIUN(I))<MAXMIUN S MM=+$G(MIUN(I))
S1 F I=1:1:MAXMIUN I +$G(MIUN(I))=0 S MM=MM+1,MIUN(I)=MM G S1
 F IJK=1:1:MAXMIUN I MIUN(IJK)>MAXMIUN S %SAY=" icn lecb oein 'qn " X %XMSGN(1) G S
 F I=1:1:MAXMIUN F J=I+1:1:MAXMIUN I +MIUN(I),+MIUN(I)=+MIUN(J) S %SAY=" ! miinrt ywed oein xtqn eze` " X %XMSGN(1) G S
 ;
S3 D SHEIL31 I %BS G S
 D IS3^%L1GET
 I %S=0 G END
 I %S=2 D SAVE G END
 I %S=1!($G(%TO)="END") G S3
END Q
 ;
SHEIL N %L1PCER ;     [ 01.07.07 11:15 ] [ 23.08.06  2:43 PM ] [ 21.08.06  2:55 PM ]
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
SHEIL1 N COD,IJK,TYP,%GETREST S %BS=0,%TO=""
 I $D(%L1PC("SHEIL")) X %L1PC("SHEIL") Q
 N %HBRY S %HBRY=""
 I $D(%L1GET) S Y1=4,Y2=Y1+MAXMIUN+1,X1=3,X2=79 D ^%L1RBUA
 D KOT
 S %SAY="{} zxzek | mekiq | oein {}  (.) - zezli`y blcl ++2,45,HH" X %XMSG
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) D  Q:%BS
 .;
 .Q:$G(@GLREP@(%REPN,0,COD,"SH"))=0  K %RNG
ZSH .S %RNG=$G(@GLREP@(%REPN,0,COD))
 .S DL=$P(%RNG,";",2),TYP=$TR($P(%RNG,";",2),"0123456789,","")
 .S:TYP?.P TYP="E"
 .S %SAY=$P($P(%RNG,";"),"++")_"++"_(3+IJK)_",77,HH"
 .D S0
 .X %XMSG
 .S %RNG="++"_(3+IJK)_",60,HH#++"_DL_","_TYP_",I",%L1PCER=0
 .I %TYPCRT'="PC"&(%TYPCRT'["VT5") S %GETREST="N %GET,%XX,%YY,IJK,%RNG,%S S %L1GET="""" D SHEIL1 K %L1GET"
 .S %RNG=%RNG_"++++"_$G(@GLREP@(%REPN,0,COD,"HELP"))
 .I $D(@GLREP@(%REPN,0,COD,"FILE")) S %RNG=%RNG_"++"_@GLREP@(%REPN,0,COD,"FILE")
 .S %RNG("V")=COD
 .I TYP="D" K:$G(%L1GET)="END1"&'$D(%L1PC("VAL",COD)) %L1GET
 .I $D(%L1PC("VAL",COD)),'$D(%L1GET) S %L1GET="V"
 .D RR^%L1RNG I $G(%L1GET)="V" K %L1GET
 .I $D(%L1GET) G ZSHM
 .I $G(%TO)="END"!($G(%TO)="UP") D  S IJK=IJK-1 S:IJK<0 %BS=1 Q
 ..N IJKOK S IJKOK=0
 ..F IJK=IJK-1:-1:1 S COD=$P(%L1PC("FLD"),"*",IJK) I $L(COD) D  Q:IJKOK
 ...I $D(%L1PC("VAL",COD)) Q
 ...I $G(@GLREP@(%REPN,0,COD,"SH"))'=0 S IJKOK=1 Q
 .
 .I $G(%TO)="END1" S %L1GET="END1"  ;------- <.> --> %TO="END1"
 .;
 .I TYP="D" D
 ..I @("ME"_COD)?6N S @("ME"_COD)=$$^%L1DC(@("ME"_COD),4) Q
 ..I @("ME"_COD)?2N1"."2N1"."2N S @("ME"_COD)=$$^%L1DC(@("ME"_COD),3) Q
 .I TYP="D" D
 ..I @("AD"_COD)?6N S @("AD"_COD)=$$^%L1DC(@("AD"_COD),4) Q
 ..I @("AD"_COD)?2N1"."2N1"."2N S @("AD"_COD)=$$^%L1DC(@("AD"_COD),3) Q
 .
 .I TYP="D",'$G(@("AD"_COD))!'$G(@("ME"_COD)),'$D(%L1PC("VAL",COD)) W *7 G ZSH
 .I $G(%TO)="DW" S %TO="" Q
ZSHM .S %GET="++"_(3+IJK)_",25,H#"_$S($G(MIUN(IJK)):$G(MIUN(IJK)),1:"")_"++2,E,I++++(oein 'qn ixg` ""!"" siqedl `p a""` itl oeinl) 'eke 2- dpyn oein ,1- deab ikd oein"
 .D ^%L1GET I $G(%TO)="END"!($G(%TO)="UP") S:$D(%L1PC("VAL",COD)) IJK=IJK-1 S:IJK<1 %BS=1 Q:%BS  G ZSH
 .S MIUN(IJK)=%S
ZSHM1 .S %GET="++"_(3+IJK)_",15,H#"_$S($G(SIK(IJK)):$G(SIK(IJK)),1:"")_"++1,E,I++3210++ 0 - zxg` ,2 - rvenn, 1 - dcy itl mekiq lawl " D ^%L1GET I $G(%TO)="END"!($G(%TO)="UP") G ZSHM
 .S SIK(IJK)=+%S
 .S %GET="++"_(3+IJK)_",7,H#"_$S($G(CT(IJK)):$G(CT(IJK)),1:"")_"++1,E,I++012++oeniq `ll e` 0 - izxbiy dcy ,2 -zexeyd oia zxzek,1 - g""ec zxzeka dcy" D ^%L1GET I $G(%TO)="END"!($G(%TO)="UP") G ZSHM1
 .S CT(IJK)=+%S
 Q:%BS  I $D(%L1PC("SHEIL1")) X %L1PC("SHEIL1")
 K:$G(%L1GET)="END1" %L1GET
 I $D(%L1GET) D SHEIL3
 Q
 ;
SHEIL2 ;---------------- HITUHIM NOSAFIM
 I $D(%L1PC("SHEIL")) Q
 N JJ,OLDCOD S JJ=0
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
SHEIL21 N COD,IJK,TYP,%GETREST S %BS=0
 N %HBRY S %HBRY="",%TO=""
 I $D(%L1GET) S Y1=14,Y2=Y1+$L(%L1PC("FLD"),"*")-MAXMIUN+1,X1=3,X2=79,%L1RBCL="" D ^%L1RBUA
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) I COD'?.P D  Q:%BS
 .K %RNG
 .S IJK1=IJK-MAXMIUN+13
 .S %RNG=@GLREP@(%REPN,0,COD) S DL=+$P(%RNG,";",2),TYP="E"
ZSH2 .S %SAY=$P($P(%RNG,";"),"++")_"++"_IJK1_",77,HH"
 .D S0
 .X %XMSG
 .S %RNG="++"_IJK1_",60,HH#++"_DL_","_TYP_",I"
 .I %TYPCRT'="PC"&(%TYPCRT'["VT5") S %GETREST="N %GET,%XX,%YY,IJK,%RNG,%S S %L1GET="""" D SHEIL21 K %L1GET"
 .S %RNG("V")=COD ;S %RNG("DAT")=""
 .I '$D(%L1GET),$D(%L1PC("VAL",COD)) S %L1GET="V"
 .D RR^%L1RNG I $G(%L1GET)="V" K %L1GET
 .Q:$D(%L1GET)
 .I $G(%TO)="END"!($G(%TO)="UP") S IJK=IJK-2 S:IJK<MAXMIUN %BS=1 Q
 .I TYP="D" D
 ..I @("ME"_COD)?6N S @("ME"_COD)=$$^%L1DC(@("ME"_COD),4) Q
 ..I @("ME"_COD)["." S @("ME"_COD)=$$^%L1DC(@("ME"_COD),3) Q
 .I TYP="D" D
 ..I @("AD"_COD)?6N S @("AD"_COD)=$$^%L1DC(@("AD"_COD),4) Q
 ..I @("AD"_COD)["." S @("AD"_COD)=$$^%L1DC(@("AD"_COD),3) Q
 .I TYP="D",'$G(@("AD"_COD))!'$G(@("ME"_COD)),'$D(%L1PC("VAL",COD)) W *7 G ZSH2
 .I @("ME"_COD)?.P,TYP="N" S @("ME"_COD)=-99999999
 .I @("AD"_COD)?.P S @("AD"_COD)=99999999
 .I $G(%TO)="END1" S %L1GET="END1" Q  ;------- <.> --> %TO="END1"
 S %SRKM=1 K:$G(%L1GET)="END1" %L1GET
 Q
 ;
SHEIL3 ;
 N %L1PCER,IJK,COD,Y1,Y2,CMIN,%I ; --> %FLDMIN (-)
 S %FLDMIN="",%BS=0,%TO=""
 F %I=1:1:$L($G(@GLREP@(%REPN,"FLD")),"*") I $P($G(@GLREP@(%REPN,"FLD0")),"*",%I)="-"  D
 .K %RNG
 .S COD=$P(@GLREP@(%REPN,"FLD"),"*",%I)
 .Q:$G(@GLREP@(%REPN,0,COD,"SH"))=0
 .I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)="" ;;99999999
 .S %FLDMIN=%FLDMIN_COD_"*"
 Q:%FLDMIN=""
 S %FLDMIN=$E(%FLDMIN,1,$L(%FLDMIN)-1)
SHEIL31 I $D(%L1PC("SHEIL")) Q
 S CMIN=$L(%FLDMIN,"*")
 N %HBRY S %HBRY=""
 S Y1=4+MAXMIUN+3,Y2=Y1+CMIN+1,X1=3,X2=79 I $D(%L1GET) D ^%L1RBUA
 D KOT
 S Y1=Y1-1
 S %SAY="(.) - zezli`y blcl ++"_(Y1-1)_",45,HH" X %XMSG
 F IJK=1:1:$L(%FLDMIN,"*") D  Q:%BS
ZSH3 .S COD=$P(%FLDMIN,"*",IJK) Q:COD=""  I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
 .S %RNG=@GLREP@(%REPN,0,COD) S DL=+$P(%RNG,";",2),TYP=$TR($P(%RNG,";",2),"0123456789,","") S:TYP?.P TYP="E"
 .S %SAY=$P($P(%RNG,";"),"++")_"++"_(Y1+IJK)_",77,HH"
 .D S0
 .X %XMSG
 .S %RNG="++"_(Y1+IJK)_",60,HH#++"_DL_","_TYP_",I",%L1PCER=0
 .I %TYPCRT'="PC"&(%TYPCRT'["VT5") S %GETREST="N %GET,%XX,%YY,IJK,%RNG,%S S %L1GET="""" D SHEIL31 K %L1GET"
 .I $D(@GLREP@(%REPN,0,COD,"FILE")) S %RNG=%RNG_"++++++"_@GLREP@(%REPN,0,COD,"FILE")
 .S %RNG("V")=COD
 .I TYP="D" K:$G(%L1GET)="END1" %L1GET
 .I $D(%L1PC("VAL",COD)),'$D(%L1GET) S %L1GET="V"
 .D RR^%L1RNG I $G(%L1GET)="V" K %L1GET
 .Q:$D(%L1GET)
 .I $G(%TO)="END"!($G(%TO)="UP") S IJK=IJK-2 S:IJK<0 %BS=1 Q
 .I $G(%TO)="END1" S %L1GET="END1" Q  ;------- <.> --> %TO="END1"
 .Q:$D(%L1GET)
 .I TYP="D" D
 ..I @("ME"_COD)?6N S @("ME"_COD)=$$^%L1DC(@("ME"_COD),4) Q
 ..I @("ME"_COD)["." S @("ME"_COD)=$$^%L1DC(@("ME"_COD),3) Q
 .I TYP="D" D
 ..I @("AD"_COD)?6N S @("AD"_COD)=$$^%L1DC(@("AD"_COD),4) Q
 ..I @("AD"_COD)["." S @("AD"_COD)=$$^%L1DC(@("AD"_COD),3) Q
 .;;I $D(@GLREP@(%REPN,0,COD,"M2")) X ^("M2") I %L1PCER W *7 G ZSH3
 .I TYP="D",'$G(@("AD"_COD))!'$G(@("ME"_COD)),'$D(%L1PC("VAL",COD)) W *7 G ZSH3
 .I $G(%TO)="DW" S %TO="" Q
 K:$G(%L1GET)="END1" %L1GET
 I '$D(%L1GET) F I=1:1:$L(%FLDMIN,"*") S A=$P(%FLDMIN,"*",I) I A'?.P D
 .I $G(@("ME"_A))?.P,TYP="N" S @("ME"_A_"=-99999999")
 .I $G(@("AD"_A))?.P S @("AD"_A)=$TR($J("",$P($G(@GLREP@(%REPN,0,A)),";",2))," ",9)
 Q
KOT S %SAY=" "_$G(QUERY)_" : "_$G(@GLREP@(%REPN)) X %XMSGV
 Q
S0 ;
 I ","_$P($P($G(GLOB2),"(",2),")")_","[(","_COD_",")!$D(%L1PC("S0",COD)) S %RNG("S0")=1 S %SAY="*"_%SAY
 Q
 ;
SAVE ;
 S %GET=" `zli`yd my ++22,75,HH,,R#"_$G(QUERY)_"++60,H,I++++++"_GLREPBG_"%REPN,""QUERY"")\60\1\16" D ^%L1GET G:%S=""!(%TO="END") ESAVE
 S QUERY=$$SPA^%L1FRM(%S) D KOT
 ;
 I $D(@GLREP@(%REPN,"QUERY",QUERY)) S %GET=" 99 - xey`l . zniiw xak `zli`y " D N^%L1GET G:%S'=99&(%TO'="F9") ESAVE
 ;
 M SIK0=SIK
 S FLD0=$G(@GLREP@(%REPN,"FLD0"))
 ;
 I FLD0="" D
 .S FLD0=$G(@GLREP@(%REPN,"FLD"))
 .S FLD0=$P(FLD0,"*x1")
 .S ^("FLD0")=FLD0
 S @GLREP@(%REPN,"QUERY",QUERY,"FLD0")=FLD0
 ;
 N I F I="MIUN","SIK0","CT" D
 .N PRM,J S PRM="",J=0
 .N SH F SH=1:1:$L(FLD0,"*") D
 ..I $P(FLD0,"*",SH)="-" S PRM=PRM_"*" Q
 ..S J=J+1,PRM=PRM_$G(@I@(J))_"*"
 .;
 .S @GLREP@(%REPN,"QUERY",QUERY,I)=$E(PRM,1,$L(PRM)-1)
 S %GET=" <ENTER> . dnlyed dxiny " D N^%L1GET
ESAVE N %YY S %YY=21,%XX=0 X %POSIC X %chiste
 Q
 
 
 
 
 
 
 
 
 
 
