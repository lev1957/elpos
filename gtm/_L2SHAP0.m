%L2SHAP ; SHP(%L2("COD")) ;                      [ 27.06.08 08:24 ] [ 12.04.07 18:33 ] [ 10.12.06 18:07 ]
 ;--------------------------------------------
 ;%L2("U") - 0,3;KOD OF SHP - %L2("COD") ;
 ; ARRAY OF VALUE REKV (MAS);
 ; %L2("SM") - OFFSET, %L2("SC") -  COUNTER OF LINES, %L2("SL") - COUNTER OF PAGES
 ; %L2("PC") - PRINT FLAG, %L2("RZ") - DELIMITER
 ; %L2("RL") - SIZE OF PAGE, %L2("LAST") - LAST POSITION
 ;---------------------------------------------
 I %L2("U")'=0,%L2("U")'=$P,%L2("U")'="LEVPC" S %L2("U")=3
 N %L2GLOB D L2GLOB
 D
 .N I F I="B","N","PG","COND","NOCOND" I '$D(%L1SCPC("MDP",I)),$D(%L1OUT("MDP",I))#2,%L2("U") S %L1SCPC("MDP",I)=%L1OUT("MDP",I)
 I '$D(%L1SCPC("MDP","B")) S %L1SCPC("MDP","B")=$S(%L2("U"):$C(27)_"W1",1:%LIGHT1)
 I '$D(%L1SCPC("MDP","N")) S %L1SCPC("MDP","N")=$S(%L2("U"):$C(27)_"W0",1:%CCL)
 I '$D(%L1SCPC("MDP","PG")) S %L1SCPC("MDP","PG")=$C(13,12)
 I '$D(%L1SCPC("MDP","GWPC")) S %L1SCPC("MDP","GWPC")=80
 I '$D(TS0)!'$D(TSS)!'$D(TS1) D ^%L1TS
 S %L2("SS")="&" S:'$D(%L2("SM")) %L2("SM")=0 S:'$D(%L2("SC")) %L2("SC")=0 S:$D(%L2("SL")) %L2("SL")=%L2("SL")+1 S:'$D(%L2("SL")) %L2("SL")=1 S:'$D(%L2("PC")) %L2("PC")="1V"
 I %L2("PC"),'$D(%L2("U")) D MSG("A DEVICE WAS NOT DEFINED (%L2(""U"")) !") Q
 I '$D(%L2("COD")) D MSG("A HEADER CODE WAS NOT DEFINED (%L2(""COD"")) !") Q
 I '$D(@%L2GLOB@(%L2("COD"))) D MSG("A NODE "_%L2("COD")_" THERE IS NOT IN "_%L2GLOB_" !") Q
 S %NEXTS=@%L2GLOB@(%L2("COD"),1)
 I +%L2("PC") D
 .;;I %L2("U"),%L2("U")'=$P&(%L2("PC")="1V"),$G(%MDPSUG)=5 W $C(18)
 .I %L2("U"),%L2("U")'=$P&(%L2("PC")="1V")&'$D(%L2("!")) S %ST=%L1SCPC("MDP","PG") D STPC Q
 .S %ST="" D STPC S %ST="" D STPC Q
 I %L2("PC")="1V" D  S %L2BEG=1 D FSHAP
 .I '$G(%L1SCPC("LOGO")),'$D(%L1SCPC(1)) S %AT=$$SPA^%L1FRM($$^%L1HEAD("")) I $L(%AT) D
 ..I $G(%MDPSUG)=7 D  Q
 ...S %AT=$$SPC^%L1FRM(%AT)
 ...S %ST=%L1SCPC("MDP","B")_$$CENTR^%L1FRM($$TR($TR(%AT,"#_","")),%L1SCPC("MDP","GWPC"))_%L1SCPC("MDP","N")
 ...D STPC S %ST="" D STPC
 ..
 ..S %ST=%L1SCPC("MDP","B")_$$CENTRB^%L1FRM($$TR($TR(%AT,"#_","")),%L1SCPC("MDP","GWPC"))_%L1SCPC("MDP","N") D STPC S %ST="" D STPC
 .
 .N %J F %J=1:1:$G(%L1SCPC("LOGO")) W ! S %L2("SC")=$G(%L2("SC"))+1
 I %L2("PC")="1N" D NSHAP
 I %L2("PC")=0 D FSTR
END K %NEXTS,%IND,%J1,%J2,%K,%LENGTH,%NST,%POZ,%SHPZ,%STR,%STRS
 Q
FSHAP ;
 N %I,%DLMD
 S %DLMD="$" I $D(%L2("$")) S %DLMD=%L2("$")
 I %L2("U")=0!(%L2("U")=$P) U $P:(NOECHO:NOWRAP) N %ECHO
 I $G(%L2("PC"))="1V" D
 F %I=%L2BEG:1 Q:'$D(@%L2GLOB@(%L2("COD"),%I))#10  Q:^(%I)[%DLMD  S %STRS=^(%I),%POZ=0 D PSK D
 .I %L2("PC") S %ST=$J("",%L2("SM")) D  D STPC Q
 ..
 ..I $D(%L1SCPC("EXCEL")),$D(%L1SCPC("GLOB")) D
 ...I $G(%L2("PC"))="1V"!($G(%L2("PC"))="1N") D
 ....N IND,%SMB S IND=$O(@%L1SCPC("GLOB")@(99999),-1)+1
 ....I %L2("PC")="1V" D  Q:%SMB="!"
 .....I %STRS?.P1"-"."-".P,$G(@%L2GLOB@(%L2("COD"),%I+1))?.P1":".E,%I'<(%L2("VG")-4) D  Q
 ......F %I1=%I+1:1 Q:'$D(@%L2GLOB@(%L2("COD"),%I1))#10  Q:^(%I1)[%DLMD  S %STRS=^(%I1) Q:%STRS?.P1"-"."-".P  D
 .......S %SMB="!"
 .......S @%L1SCPC("GLOB")@(IND)=$G(@%L2GLOB@(%L2("COD"),%I1))_%SMB
 .......S IND=$O(@%L1SCPC("GLOB")@(99999),-1)+1
 ......S %I=%L2("VG")-1
 .....S %SMB="^"
 ....I %L2("PC")="1N" S %SMB="="
 ....S @%L1SCPC("GLOB")@(IND)=%STRS_%SMB
 ..
 ..S %ST=%ST_$$TR(%STRS) D:'$D(%L1SCPC("GLOB"))
 ...S %ST=$J("",%L2("SM"))_$$TR($P(%STRS,"#")) S %W1=0
 ...F %II=2:1:$L(%STRS,"#") S %W1='%W1 D
 ....S:%L2("U")&(%L2("U")'=$P) %ST=%ST_$S(%II#2:%L1SCPC("MDP","N"),1:%L1SCPC("MDP","B"))
 ....I '%L2("U")&%W1 S %ST=%ST_%LIGHT1
 ....N %ST1 S %ST1=$P(%STRS,"#",%II)
 ....I %L2("U")&%W1,$G(%MDPSUG)=7 S %ST1=$$SPC^%L1FRM(%ST1)
 ....S %ST=%ST_$$TR(%ST1)
 ....I '%L2("U") S %ST=%ST_%CCL
 ...I $D(%L1SCPC("MDP","_")),$D(%L1SCPC("MDP","\_")) D
 ....S %ST=$J("",%L2("SM"))_$$TR($P(%STRS,"~")) S %W1=0
 ....F %II=2:1:$L(%STRS,"~") S %W1='%W1 S:%L2("U")&(%L2("U")'=$P) %ST=%ST_$S(%II#2:%L1SCPC("MDP","_"),1:%L1SCPC("MDP","\_")) S:'%L2("U")&%W1 %ST=%ST_%LIGHT1 S %ST=%ST_$$TR($P(%STRS,"~",%II)) S:'%L2("U") %ST=%ST_%CCL
 .S %L2("SC")=%L2("SC")+1
 .I %L2("SC")>60 S %L2("SC")=0,%L2("SL")=%L2("SL")+1
 I $D(^(%I)) S %L2("VG")=%I
 Q
PSK ;
 F  S %POZ=$F(%STRS,%L2("SS"),%POZ) Q:%POZ<1  D
 .S %IND=+$E(%STRS,%POZ,%POZ+1) D DEFL
 .;;S %NST=$S($D(MAS(%IND)):$E(MAS(%IND),1,%LENGTH),1:"")
 .S %NST=$S($D(MAS(%IND)):$E($$CLST^%L1FRM(MAS(%IND),"",""),1,%LENGTH),1:"")
 .S %STRS=$E(%STRS,1,%POZ-2)_$J(%NST,%LENGTH)_$E(%STRS,%POZ-1+%LENGTH,255)
 .Q
 Q
DEFL ;
 F %K=%POZ+2:1:132 Q:$E(%STRS,%K)'=" "
 S %LENGTH=%K-%POZ+1 S:$E(%STRS,%K)=">" %LENGTH=%LENGTH+1 K %K ;S ^("S"_%IND)=%LENGTH
 Q
FSTR ;
 N %DLMD
 S %DLMD="$" I $D(%L2("$")) S DLMD=%L2("$")
 S FLAG="ER"
 I '$D(%L2("VG"))!'$D(%I) F %I=1:1 Q:'$D(^(%I))#10  Q:^(%I)[%DLMD
 I  I $D(^(%I)) S %L2("VG")=%I
 Q:'$D(%L2("VG"))
 S %STR=^(%I),%POZ=$F(%STR,%DLMD)-1,%L2("VG")=%I ;
 S %L2("LG1")=1,%L2("LG2")=%POZ-1
 S:'$D(%L2("RZ")) %L2("RZ")=":"
 K %L2("MP") F %J1=%I:1 Q:'$D(^(%J1))  S %STR=$$SPR^%L1FRM(^(%J1)),%NT=$E(%STR,$L(%STR)) Q:%NT'?1N.N  D
 .S %POZ=%L2("LG2")+1,%SHPZ=0
 .F  S %POZ=$F(%STR,%L2("RZ"),%POZ) Q:'%POZ  S %SHPZ=%SHPZ+1,%L2("MP",%NT,%SHPZ)=%POZ+%L2("SM")-1
 .S %L2("MP",%NT)=%SHPZ
 K %NT,%STR,%POZ,%SHPZ
 Q:'$D(^(%J1))
 ; ________________________________;
 F %J2=%J1:1 Q:'$D(^(%J2))  S %STR=$$SPR^%L1FRM(^(%J2)) Q:%STR[%DLMD
 Q:'$D(^(%J2))
 S %L2("PG1")=$F(%STR,%DLMD),%L2("PG2")=$L(%STR)
 S %L2("NG")=%J2+1,%L2("RL")=%L2("NG")-%L2("VG")-1 ;-$G(%L1SCPC("LOGO"))
 F %J1=%I:1 Q:'$D(^(%J1))  S %STR=$$SPR^%L1FRM(^(%J1)),%NT=$E(%STR,$L(%STR)) Q:%NT'?1N.N  D
 .S %STR=$E(%STR,%L2("LG2")+1,%L2("PG1")-1)
 .F %J2=1:1:%L2("MP",%NT) S %S=$P(%STR,%L2("RZ"),%J2) X "F %OFF=$L(%S):-1:1 Q:$E(%S,%OFF)=9" D ALL^%S1KA D  S %L2("FF",%NT,%J2)=%FF
 ..I %S["9" S %FF=9_","_%OFF_":"_($L(%S)-(%S[".")) S:%S["." %FF=%FF_","_$L($P(%S,".",2)) S:$E(%S)="S" %FF=%FF_",S" Q
 ..I %S["TP" S %FF="TP," S %FF=%FF_$L($P(%STR,%L2("RZ"),%J2)) Q
 ..I %S?1"T"."T" S %FF="T,"_$L(%S) Q
 ..S %FF="T,"_$L($P(%STR,%L2("RZ"),%J2))
 K %NT,%S
 S FLAG=""
 Q
NSHAP ;
 D L2GLOB
 I '$D(%L2("NG")) D FSTR
 I '$D(%L2("NG")) Q
 S %L2BEG=%L2("NG") D FSHAP
 Q
MSG(TXT) ;
 U 0 W *7 S %SAY="*** %L2SHAP ."_TXT X %XMSGV(1)
 Q
STPC ;
 I $G(%L2("U"))=0!($G(%L2("U"))=$P) Q:$D(%L1SCPC("EXCEL"))  U $P:(NOECHO:NOWRAP) W $TR($TR(%ST,%TES1,%TES2),%TEN,%THB),! Q
 I $D(%L1SCPC("GLOB")) D  D ^%L1STPC(%ST,%L1SCPC("GLOB"),"%L1SCPC(""MDP"")") Q
 .I $L(%ST)<79,$A($E(%ST))<$A(" "),%L2("U")'=51 S %ST=%ST_$J("",79-$L(%ST))
 W %ST
 W !
 Q
TR(%ST) I $G(%L2("U"))=0 Q %ST
 Q $TR($TR(%ST,TS0,TSS),TS1,TSS)
L2GLOB ;
 I '$D(%L2("GLOB")) S %L2GLOB="^SHP"
 E  S %L2GLOB=%L2("GLOB")
 Q
