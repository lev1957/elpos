SHEIL N %L1PCER ;     [ 01.07.07 11:15 ] [ 23.08.06  2:43 PM ] [ 21.08.06  2:55 PM ]
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
SHEIL1 N COD,IJK,TYP,%GETREST S %BS=0,%TO=""
 I $D(%L1PC("SHEIL")) X %L1PC("SHEIL") Q
 N %HBRY S %HBRY=""
 I $D(%L1GET) S Y1=4,Y2=Y1+MAXMIUN+1,X1=3,X2=79 D ^%L1RBUA
 D KOT
 S %SAY="{} zxzek | mekiq | oein {}  (.) - zezli`y blcl ++2,45,HH" X %XMSG
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) D  Q:%BS
 .Q:$G(^rep(%REPN,0,COD,"SH"))=0  K %RNG
ZSH .S %RNG=^rep(%REPN,0,COD) S DL=$P(%RNG,";",2),TYP=$TR($P(%RNG,";",2),"0123456789,","") S:TYP?.P TYP="E"
 .S %SAY=$P($P(%RNG,";"),"++")_"++"_(3+IJK)_",77,HH"
 .D S0
 .X %XMSG
 .S %RNG="++"_(3+IJK)_",60,HH#++"_DL_","_TYP_",I",%L1PCER=0
 .I %TYPCRT'="PC"&(%TYPCRT'["VT5") S %GETREST="N %GET,%XX,%YY,IJK,%RNG,%S S %L1GET="""" D SHEIL1^%L1PCS K %L1GET"
 .S %RNG=%RNG_"++++"_$G(^rep(%REPN,0,COD,"HELP"))
 .I $D(^rep(%REPN,0,COD,"FILE")) S %RNG=%RNG_"++"_^rep(%REPN,0,COD,"FILE")
 .S %RNG("V")=COD
 .I TYP="D" K:$G(%L1GET)="END1"&'$D(%L1PC("VAL",COD)) %L1GET
 .I $D(%L1PC("VAL",COD)),'$D(%L1GET) S %L1GET="V"
 .D RR^%L1RNG I $G(%L1GET)="V" K %L1GET
 .I $D(%L1GET) G ZSHM
 .I $G(%TO)="END"!($G(%TO)="UP") D  S IJK=IJK-1 S:IJK<0 %BS=1 Q
 ..N IJKOK S IJKOK=0
 ..F IJK=IJK-1:-1:1 S COD=$P(%L1PC("FLD"),"*",IJK) I $L(COD) D  Q:IJKOK
 ...I $D(%L1PC("VAL",COD)) Q
 ...I $G(^rep(%REPN,0,COD,"SH"))'=0 S IJKOK=1 Q
 .I $G(%TO)="END1" S %L1GET="END1"  ;------- <.> --> %TO="END1"
 .;;I $D(^rep(%REPN,0,COD,"M2")),'$D(%L1GET) X ^("M2") I %L1PCER W *7 G ZSH
 .I TYP="D",@("ME"_COD)?6N S @("ME"_COD)=$$^%L1DC(@("ME"_COD),4)
 .I TYP="D",@("AD"_COD)?6N S @("AD"_COD)=$$^%L1DC(@("AD"_COD),4)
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
 .S %RNG=^rep(%REPN,0,COD) S DL=+$P(%RNG,";",2),TYP="E"
ZSH2 .S %SAY=$P($P(%RNG,";"),"++")_"++"_IJK1_",77,HH"
 .D S0
 .X %XMSG
 .S %RNG="++"_IJK1_",60,HH#++"_DL_","_TYP_",I"
 .I %TYPCRT'="PC"&(%TYPCRT'["VT5") S %GETREST="N %GET,%XX,%YY,IJK,%RNG,%S S %L1GET="""" D SHEIL21^%L1PCS K %L1GET"
 .S %RNG("V")=COD ;S %RNG("DAT")=""
 .I '$D(%L1GET),$D(%L1PC("VAL",COD)) S %L1GET="V"
 .D RR^%L1RNG I $G(%L1GET)="V" K %L1GET
 .Q:$D(%L1GET)
 .I $G(%TO)="END"!($G(%TO)="UP") S IJK=IJK-2 S:IJK<MAXMIUN %BS=1 Q
 .I TYP="D",@("ME"_COD)?6N S @("ME"_COD)=$$^%L1DC(@("ME"_COD),4)
 .I TYP="D",@("AD"_COD)?6N S @("AD"_COD)=$$^%L1DC(@("AD"_COD),4)
 .I TYP="D",'$G(@("AD"_COD))!'$G(@("ME"_COD)),'$D(%L1PC("VAL",COD)) W *7 G ZSH2
 .I @("ME"_COD)?.P S @("ME"_COD)=-99999999
 .I @("AD"_COD)?.P S @("AD"_COD)=99999999
 .I $G(%TO)="END1" S %L1GET="END1" Q  ;------- <.> --> %TO="END1"
 S %SRKM=1 K:$G(%L1GET)="END1" %L1GET
 Q
 ;
SHEIL3 ;
 N %L1PCER,IJK,COD,Y1,Y2,CMIN,%I ; --> %FLDMIN (-)
 S %FLDMIN="",%BS=0,%TO=""
 F %I=1:1:$L(^rep(%REPN,"FLD"),"*") I $P($G(^rep(%REPN,"FLD0")),"*",%I)="-"  D
 .K %RNG
 .S COD=$P(^rep(%REPN,"FLD"),"*",%I)
 .Q:$G(^rep(%REPN,0,COD,"SH"))=0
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
 .S %RNG=^rep(%REPN,0,COD) S DL=+$P(%RNG,";",2),TYP=$TR($P(%RNG,";",2),"0123456789,","") S:TYP?.P TYP="E"
 .S %SAY=$P($P(%RNG,";"),"++")_"++"_(Y1+IJK)_",77,HH"
 .D S0
 .X %XMSG
 .S %RNG="++"_(Y1+IJK)_",60,HH#++"_DL_","_TYP_",I",%L1PCER=0
 .I %TYPCRT'="PC"&(%TYPCRT'["VT5") S %GETREST="N %GET,%XX,%YY,IJK,%RNG,%S S %L1GET="""" D SHEIL31^%L1PCS K %L1GET"
 .I $D(^rep(%REPN,0,COD,"FILE")) S %RNG=%RNG_"++++++"_^rep(%REPN,0,COD,"FILE")
 .S %RNG("V")=COD
 .I TYP="D" K:$G(%L1GET)="END1" %L1GET
 .I $D(%L1PC("VAL",COD)),'$D(%L1GET) S %L1GET="V"
 .D RR^%L1RNG I $G(%L1GET)="V" K %L1GET
 .Q:$D(%L1GET)
 .I $G(%TO)="END"!($G(%TO)="UP") S IJK=IJK-2 S:IJK<0 %BS=1 Q
 .I $G(%TO)="END1" S %L1GET="END1" Q  ;------- <.> --> %TO="END1"
 .Q:$D(%L1GET)
 .I TYP="D",@("ME"_COD)?6N S @("ME"_COD)=$$^%L1DC(@("ME"_COD),4)
 .I TYP="D",@("AD"_COD)?6N S @("AD"_COD)=$$^%L1DC(@("AD"_COD),4)
 .;;I $D(^rep(%REPN,0,COD,"M2")) X ^("M2") I %L1PCER W *7 G ZSH3
 .I TYP="D",'$G(@("AD"_COD))!'$G(@("ME"_COD)),'$D(%L1PC("VAL",COD)) W *7 G ZSH3
 .I $G(%TO)="DW" S %TO="" Q
 K:$G(%L1GET)="END1" %L1GET
 I '$D(%L1GET) F I=1:1:$L(%FLDMIN,"*") S A=$P(%FLDMIN,"*",I) I A'?.P D
 .S:$G(@("ME"_A))?.P @("ME"_A_"=-99999999")
 .I $G(@("AD"_A))?.P S @("AD"_A)=$TR($J("",$P($G(^rep(%REPN,0,A)),";",2))," ",9)
 Q
KOT S %SAY=" "_$G(QUERY)_" : "_$G(^rep(%REPN)) X %XMSGV
 Q
S0 ;
 I ","_$P($P($G(GLOB2),"(",2),")")_","[(","_COD_",")!$D(%L1PC("S0",COD)) S %RNG("S0")=1 S %SAY="*"_%SAY
 Q
