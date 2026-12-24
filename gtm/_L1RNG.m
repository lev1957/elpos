%L1RNG ;      [ 15.01.06 19:34 ] [ 08.04.05 12:40 PM ] [ 20.11.04  3:55 PM ]
 ; D ^%L1RNG ---- FROM DATE TO DATE
 ; D YM^%L1RNG --- FROM YEAR, MONTH TO YEAR, MONTH
 ; D RR^%L1RNG --- FROM "ME" TO "AD"
D ; INPUT : %YY
 ; OUTPUT : %L1DAT01,%L1DAT02 (YYMMDD)
 ;          %L1DAT11,%L1DAT12 (DD.MM.YY)
 ;          %L1D1,%L1D2 ($H)
 K %L1DAT01,%L1DAT02
 I '$D(%L1DAT11) S %L1DAT11=$ZD($H,"DD/MM/YY")
 N %YYDAT S:'$D(%YY) %YY=3 S %YYDAT=%YY
Z1 U 0 S %GET=$G(%RNG("DAT"),"jix`z")_"n++"_%YYDAT_",70,HH#"_$TR($G(%L1DAT11),"./","")_"++8,D,I"
 I %ENGLISH S %GET="FROM DATE++"_%YYDAT_",10,EE#"_$TR($G(%L1DAT11),"./","")_"++8,D,I"
 D ^%L1GET I %S=""!($G(%TO)="END")!($G(%TO)="UP") K %L1DAT01,%L1DAT02,%L1DAT11,%L1DAT12,%L1D1,%L1D2,%L1CALL Q
 I %TO="F7",$D(%L1CALL("PROG")) D ^%L1CALL(%L1CALL("PROG"),$G(%SCRN),$G(%L1CALL("VRB"))_",%L1CALL(""OUT"")") S %L1DAT11=$G(%L1CALL("OUT")) G Z1
 S %L1D1=$$^%L1DC(%L1DAT1,3)
 I $E(%L1D1)="?" S %SAY=" ! d`iby " X %XMSGV(1) G Z1
 S %L1DAT01=%L1DAT,%L1DAT11=%L1DAT1
Z2 U 0 S %GET=$G(%RNG("DAT"),"jix`z")_" cr++"_%YYDAT_",45,HH#"_$TR($G(%L1DAT12,%L1DAT11),"./","")_"++8,D,I"
 I %ENGLISH S %GET="TO DATE++"_%YYDAT_",45,EE#"_$TR($G(%L1DAT12,%L1DAT11),"./","")_"++8,D,I"
 D ^%L1GET G:%S=""!($G(%TO)="END")!($G(%TO)="UP") Z1
 I %TO="F7",$D(%L1CALL("PROG")) D ^%L1CALL(%L1CALL("PROG"),$G(%SCRN),$G(%L1CALL("VRB"))_",%L1CALL(""OUT"")") S %L1DAT12=$G(%L1CALL("OUT")) G Z2
 S %L1D2=$$^%L1DC(%L1DAT1,3)
 I $E(%L1D2)="?" S %SAY="! d`iby " X %XMSGV(1) G Z2
 S %L1DAT02=%L1DAT,%L1DAT12=%L1DAT1
 I %L1D2<%L1D1 N %YY0 S %YY0=%YY S %SAY=" ! d`iby " W *7 X %XMSGV H 2 S %SAY="         " W *7 X %XMSGV S %YY=%YY0 G D
 K %L1CALL,%RNG Q
YM K YYMM N YY,MM S YY=$P($$^%L1DC($H,1),".",3),MM=$P($ZD($H,"DD/MM/YY"),"/",2)
 I $D(%RNG("YMPREV")),MM=1 S YY=YY-1,MM=12
 I $D(%RNG("YMPREV")),MM>1 S MM=MM-1
 S %GET=":dpy++"_%YY_",70,HH#"_YY_"++2,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S YY=%S I YY<80,YY>50 W *7 G YM
YM1 S %GET=":yceg++"_%YY_",60,HH#"_MM_"++2,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") YM
 S MM=$TR($J(%S,2)," ",0) I MM>12!(MM<1) W *7 G YM1
 S YY=$TR($J(YY,2)," ",0)
 S YYMM=YY_MM
 K %RNG Q
R N %RNGZ,%RNGX ;
R1 S %RNGZ=%RNG("Z")_"n"
 S %RNGX=$G(%RNG("X"),70) D RG
 D ^%L1GET
 Q:$G(%TO)="END"!($G(%TO)="UP")
 S @("ME"_$G(%RNG("V"))_"=%S")
 S %RNG("O")=%S
 S %RNGZ=%RNG("Z")_" cr" S %RNGX=%RNGX-$L(%RNGZ)-$G(%RNG("PAR"),2)-11 D RG
 D ^%L1GET G:$G(%TO)="END"!($G(%TO)="UP") R1
 S @("AD"_$G(%RNG("V"))_"=%S")
 K %RNG
 Q
RG ;
 S %GET=%RNGZ_"++"_$G(%RNG("Y"),%YY)_","_$G(%RNGX,70)_",HH,,"_$G(%RNG("RB"))_"#"
 S %GET=%GET_$G(%RNG("O"))_"++"_$G(%RNG("PAR"),"2,E,I")
 S %GET=%GET_"++"_$G(%RNG("CIST"))_"++"_$G(%RNG("HELP"))
 S %GET=%GET_"++"_$G(%RNG("FILE"))_"++"_$G(%RNG("C"))
 Q
RR S %FL=1,%TO=""
 N TYP,%RNGX,%RNGY,%RNGO,%MERNGV,%RNGER,%MER,%ADR
 S %MER="ME"_$G(%RNG("V")),%ADR="AD"_$G(%RNG("V"))
 S %SAY="" X %XMSGN
 S:'$D(@%MER) @%MER="" S:'$D(@%ADR) @%ADR=""
R0 S TYP=$P($P($P(%RNG,"#",2),"++",2),",",2)
 I $P($P($P(%RNG,"++",2),",",3),"#")="HH",%ENGLISH D
 .N CRD S CRD=$P($P(%RNG,"++",2),"#")
 .S CRD=$P(CRD,",")_","_(80-$P(CRD,",",2))_",EE"_$P(CRD,",",4,24)
 .S %RNG=$P(%RNG,"++")_"++"_CRD_"#"_$P(%RNG,"#",2,25)
 S %MERNGV=$G(@%MER) ; -------- %RNG("V") - VALUE NAME
 I TYP="D",$TR(%MERNGV,"./","")?6N S %MERNGV=$E(%MERNGV,5,6)_$E(%MERNGV,3,4)_$E(%MERNGV,1,2)
 I TYP="D",$TR(%MERNGV,"/.","")?8N S %MERNGV=$E(%MERNGV,7,8)_$E(%MERNGV,3,4)_$E(%MERNGV,1,2)
 I TYP="D",%MERNGV?.P,'$D(%L1GET) S %MERNGV="  "_$$MMGG($H)
 I TYP="D",%MERNGV?5N S %MERNGV=$ZD(%MERNGV,"DD/MM/YY") I %MERNGV?.P S %MERNGV="  "_$$MMGG($H)
 I TYP="T",$G(%ADRNGV)>24 S %ADRNGV=%ADRNGV-24
 S %GET=$P(%RNG,"++")_"n++"_$P($P(%RNG,"++",2,20),"#")_"#"_$G(%MERNGV)_$P(%RNG,"#",2,20)
 I %ENGLISH S %GET=" FROM "_$P(%RNG,"++")_"++"_$P($P(%RNG,"++",2,20),"#")_"#"_$G(%MERNGV)_$P(%RNG,"#",2,20)
 I $D(%RNG("S0")),'$D(%L1GET) D
 .S %SAY="(S0-ycg,<F8> mihq zniyx) hq 'qne ""S"" ze` cilwdl `p ""*"" mr zecya mipezp hq zclwdl++22,79,HH,I" X %XMSG
 D ^%L1GET
 Q:$G(%TO)="END"!($G(%TO)="UP")  ;I "/.>u"[%S,$L(%S) S %TO="END1" Q
 I $D(%L1GET) G RR1
 I TYP="D" S @%MER=%L1DAT
 E  S @%MER=%S
 ;
 I $D(%RNG("S0")),%TO="F8" D  G R0
 .S MAC="^RNGSET(%RNG(""V""))"
 .S %L1("EU")=2,%L1("BE")=6 D ^%L1NU Q:FLAG'=""
 .S @(%MER_"=""S"_INDEX_"""")
 .
 I @%MER?1"S"1N.N,'$D(%RNG("S0")) W *7 G R0
 I @%MER?1"S"1N.N,$D(%RNG("S0")),$D(%RNG("V")),'$D(%L1GET) D  S @%ADR="" K %RNG Q
 .D SAVE^%L3MBGG
 .K ^MBG($P)
 .N %NSET,%SSET S %NSET=$E(@%MER,2,3)
 .I %NSET,$D(^RNGSET(%RNG("V"),%NSET)) M ^MBG($P)=^RNGSET(%RNG("V"),%NSET)
 .N %GL S %GL=$P($P(%RNG,"#",2),"++",5)
 .S %MBG("PAR",1)=";oezp qn;60;10;E;"
 .S %MBG("PAR",2)=";my;48;20;E;#"""""
 .I $E(%GL)="^" S %MBG("GLOB",1)=%GL,%MBG("PAR",1)=%MBG("PAR",1)_"##D CMD^%L1RNG"
 .S %MBG("VGR0")=$P(%RNG,"++",2)+1
 .S %MBG("VGR")=%MBG("VGR0")+1
 .S %MBG("STEP")=1
 .D ^%L1MBG1
 .I $G(%MBG("GLOB",1))="^PARIT" S %MBG("D",1)="8."
 .S %MBG("=")=""
 .D ^%L1MBG
 .N %I F %I=1:1 Q:'$D(^MBG($P,%I))  I $G(^(%I))'="" S %ITEM=$P(^(%I),"\") I %ITEM'="" S @%MER@("SET",%ITEM)=""
 .K %Q S %Q("Z")="hq xenyl" S:'%NSET %Q("U")="l" D N^%S2ASK I YES D
 ..I '%NSET S %NSET=$O(^RNGSET(%RNG("V"),9999),-1)+1
ZR ..S %GET="(F8 - dniyx) hq 'qn++24,78,HH,,,C#"_%NSET_"++2,E,I" D ^%L1GET
 ..Q:%TO="END"
 ..I %TO="F8" D  G:FLAG'="" ZR
 ...S MAC="^RNGSET(%RNG(""V""))"
 ...S %L1("EU")=2,%L1("BE")=6 D ^%L1NU
 ...S %NSET=INDEX
 ..Q:%S=""
 ..S %NSET=%S
 ..S %SSET=$G(^RNGSET(%RNG("V"),%NSET))
 ..I $D(^RNGSET(%RNG("V"),%NSET)) D  Q:%S'=99
 ...S %GET="<F9> ugl xeyi`l . miiw xak "_%NSET_" hq++24,65,HH#++1,E,I" D ^%L1GET S:%TO="F9" %S=99
 ..S %GET=": hq my ++24,65,HH#"_%SSET_"++30,H,I" D ^%L1GET S %SSET=%S
 ..M ^RNGSET(%RNG("V"),%NSET)=^MBG($P)
 ..S ^RNGSET(%RNG("V"),%NSET)=%SSET
 .K ^MBG($P)
 .I %TYPCRT="PC" D REST^%L3MBGG Q
 .I $D(%L1PC),$D(%REPN),'$D(%L1GET) D
 ..N IJK,COD,%RNG,%RNGO,%MER,%ADR,%L1GET,TYP,%TO X %chista
 ..S %L1GET="",%L1RNG="" D SHEIL1^%L1PCS
 ;
 I TYP="D",%L1DAT?.P,'$D(%L1GET),$D(%RNG("DAT")) W *7,*7,*7 G RR
 I $D(%RNG("ME")) X %RNG("ME")
 I %TO="DW" Q
 I $G(%RNGER) S %RNGER=0 G R0
 S %TO=""
 ;I $D(%RNGREST) X %RNGREST
RR1 S %RNGX=$P($P(%RNG,"++",2),",",2)-$L($P(%RNG,"++"))-$P($P(%RNG,"#",2),"++",2)-4
 I %ENGLISH S %RNGX=$P($P(%RNG,"++",2),",",2)+$L($P(%RNG,"++"))+$P($P(%RNG,"#",2),"++",2)+7
 I %RNGX>45,'%ENGLISH S %RNGX=45
 I $D(%L1GET) S %RNGO=$G(@%ADR) D  G RR2
 .I TYP="D",%RNGO?5N S %RNGO=$ZD(%RNGO,"DD/MM/YY")
 I $G(@%ADR)="" S %RNGO=$S(TYP="D":$$^%L1DC(@%MER,1),1:%S)
 E  S %RNGO=$G(@%ADR)
 ;I TYP="D",%RNGO?6N S %RNGO=$E(%RNGO,5,6)_$E(%RNGO,3,4)_$E(%RNGO,1,2)
 I TYP="D" I %RNGO?5N S %RNGO=$ZD(%RNGO,"DD/MM/YY")
 I "/.>u"[%S,$L(%S) S %TO="END1" Q
RR2 I $P($P(%RNG,"#"),",",6)="C" S $P(%RNG,",",6)=$E($P(%RNG,",",6),2,255)
 S %FL=1 S %GET=$P(%RNG,"++")_" cr++"_$P($P(%RNG,"++",2),",")_","_%RNGX_","_$P($P($P(%RNG,"#"),"++",2),",",3,20)_"#"_%RNGO_"++"_$P($P(%RNG,"#",2),"++",2,25)
 I %ENGLISH S %GET=" TO "_$P(%RNG,"++")_"++"_$P($P(%RNG,"++",2),",")_","_%RNGX_","_$TR($P($P($P(%RNG,"#"),"++",2),",",3,20),"H","E")_"#"_%RNGO_"++"_$P($P(%RNG,"#",2),"++",2,25)
 D ^%L1GET Q:$D(%L1GET)
 G:$G(%TO)="END"!($G(%TO)="UP") RR
 I TYP="D" S @%ADR=%L1DAT
 E  S @%ADR=%S
 I TYP="D",%L1DAT?.P,'$D(%L1GET),$D(%RNG("DAT")) W *7,*7,*7 G RR1
 I $D(%RNG("AD")) X %RNG("AD")
 I TYP="T" D
 .I @%ADR?4N S @%ADR=$E(@%ADR,1,2)_":"_$E(@%ADR,3,4)
 .I @%MER?4N S @%MER=$E(@%MER,1,2)_":"_$E(@%MER,3,4)
 .S @%MER=$$TDEC^%L1TIME(@%MER)
 .S @%ADR=$$TDEC^%L1TIME(@%ADR)
 .I @%ADR<@%MER S @%ADR=@%ADR+24
 I TYP="D",$$^%L1DC(@%ADR,4)<$$^%L1DC(@%MER,4) W *7 G RR
 I TYP'="D",@%ADR<@%MER W *7 G RR
 I $G(%RNGER) S %RNGER=0 G RR1
 K %RNG ;I $D(%RNGREST) X %RNGREST
 Q
MMGG(H) ;
 Q $E($TR($$^%L1DC($H,1),"/.",""),3,6)
CMD ;
 I $L(%MBG("O",1)),'$D(@%MBG("GLOB",1)@(%MBG("O",1))) S %SC("ST")=1 Q
 S %MBG("O",2)=""
 I $L(%MBG("O",1)) S %MBG("O",2)=$TR($P($G(@%MBG("GLOB",1)@(%MBG("O",1))),"**"),"\","/")
 S ^MBG($P,SH)=%MBG("O",1)_"\"_%MBG("O",2)
 S %MBG("TO",1)="PL"
 Q
