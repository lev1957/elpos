%L1RNG ;      [ 15.01.06 19:31 ] [ 08.07.01  4:21 PM ] [ 06.05.01  1:13 PM ]
 ; D ^%L1RNG ---- FROM DATE TO DATE
 ; D YM^%L1RNG --- FROM YEAR, MONTH TO YEAR, MONTH
 ; D RR^%L1RNG --- FROM "ME" TO "AD"
D ; INPUT : %YY
 ; OUTPUT : %L1DAT01,%L1DAT02 (YYMMDD)
 ;          %L1DAT11,%L1DAT12 (DD.MM.YY)
 ;          %L1D1,%L1D2 ($H)
 K %L1DAT01,%L1DAT02
 I '$D(%L1DAT11) S %L1DAT11=$$^%L1DC($H,1)
 N %YYDAT S:'$D(%YY) %YY=3 S %YYDAT=%YY
Z1 U 0 S %GET="jix`zn++"_%YYDAT_",70,HH#"_$TR($G(%L1DAT11),"./","")_"++8,D,I"
 I %ENGLISH S %GET="FROM DATE++"_%YYDAT_",10,EE#"_$TR($G(%L1DAT11),"./","")_"++8,D,I"
 D ^%L1GET I %S=""!($G(%TO)="END")!($G(%TO)="UP") K %L1DAT01,%L1DAT02,%L1DAT11,%L1DAT12,%L1D1,%L1D2,%L1CALL Q
 I %TO="F7",$D(%L1CALL("PROG")) D ^%L1CALL(%L1CALL("PROG"),$G(%SCRN),$G(%L1CALL("VRB"))_",%L1CALL(""OUT"")") S %L1DAT11=$G(%L1CALL("OUT")) G Z1
 S %L1D1=$$^%L1DC(%L1DAT1,3)
 I $E(%L1D1)="?" S %SAY=" ! d`iby " X %XMSGV(1) G Z1
 S %L1DAT01=%L1DAT,%L1DAT11=%L1DAT1
Z2 U 0 S %GET="jix`z cr++"_%YYDAT_",45,HH#"_$TR($G(%L1DAT12,%L1DAT11),"./","")_"++8,D,I"
 I %ENGLISH S %GET="TO DATE++"_%YYDAT_",45,EE#"_$TR($G(%L1DAT12,%L1DAT11),"./","")_"++8,D,I"
 D ^%L1GET G:%S=""!($G(%TO)="END")!($G(%TO)="UP") Z1
 I %TO="F7",$D(%L1CALL("PROG")) D ^%L1CALL(%L1CALL("PROG"),$G(%SCRN),$G(%L1CALL("VRB"))_",%L1CALL(""OUT"")") S %L1DAT12=$G(%L1CALL("OUT")) G Z2
 S %L1D2=$$^%L1DC(%L1DAT1,3)
 I $E(%L1D2)="?" S %SAY="! d`iby " X %XMSGV(1) G Z2
 S %L1DAT02=%L1DAT,%L1DAT12=%L1DAT1
 I %L1D2<%L1D1 N %YY0 S %YY0=%YY S %SAY=" ! d`iby " W *7 X %XMSGV H 2 S %SAY="         " W *7 X %XMSGV S %YY=%YY0 G D
 K %L1CALL Q
YM K YYMM N YY,MM S YY=$P($$^%L1DC($H,1),".",3),MM=$P($$^%L1DC($H,1),".",2)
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
 I TYP="D",%MERNGV?5N S %MERNGV=$$^%L1DC(%MERNGV,1) I %MERNGV?.P S %MERNGV="  "_$$MMGG($H)
 I TYP="T",$G(%ADRNGV)>24 S %ADRNGV=%ADRNGV-24
 S %GET=$P(%RNG,"++")_"n++"_$P($P(%RNG,"++",2,20),"#")_"#"_$G(%MERNGV)_$P(%RNG,"#",2,20)
 I %ENGLISH S %GET=" FROM "_$P(%RNG,"++")_"++"_$P($P(%RNG,"++",2,20),"#")_"#"_$G(%MERNGV)_$P(%RNG,"#",2,20)
 D ^%L1GET
 Q:$G(%TO)="END"!($G(%TO)="UP")  ;I "/.>u"[%S,$L(%S) S %TO="END1" Q
 I TYP="D" S @%MER=%L1DAT
 E  S @%MER=%S
 I TYP="D",%L1DAT?.P,'$D(%L1GET),$D(%RNG("DAT")) W *7,*7,*7 G RR
 I $D(%RNG("ME")) X %RNG("ME")
 I %TO="DW" Q
 I $G(%RNGER) S %RNGER=0 G R0
 S %TO=""
 ;I $D(%RNGREST) X %RNGREST
RR1 S %RNGX=$P($P(%RNG,"++",2),",",2)-$L($P(%RNG,"++"))-$P($P(%RNG,"#",2),"++",2)-4
 I %ENGLISH S %RNGX=$P($P(%RNG,"++",2),",",2)+$L($P(%RNG,"++"))+$P($P(%RNG,"#",2),"++",2)+7
 I %RNGX>45,'%ENGLISH S %RNGX=45
 I $D(%L1GET) S %RNGO="" G RR2
 I $G(@%ADR)="" S %RNGO=$S(TYP="D":$$^%L1DC(@%MER,1),1:%S)
 E  S %RNGO=$G(@%ADR)
 ;I TYP="D",%RNGO?6N S %RNGO=$E(%RNGO,5,6)_$E(%RNGO,3,4)_$E(%RNGO,1,2)
 I TYP="D",%RNGO?5N S %RNGO=$$^%L1DC(%RNGO,1)
 I "/.>u"[%S,$L(%S) S %TO="END1" Q
RR2 I $P($P(%RNG,"#"),",",6)="C" S $P(%RNG,",",6)=$E($P(%RNG,",",6),2,255)
 S %FL=1 S %GET=$P(%RNG,"++")_" cr++"_$P($P(%RNG,"++",2),",")_","_%RNGX_","_$P($P($P(%RNG,"#"),"++",2),",",3,20)_"#"_%RNGO_"++"_$P($P(%RNG,"#",2),"++",2,25)
 I %ENGLISH S %GET=" TO "_$P(%RNG,"++")_"++"_$P($P(%RNG,"++",2),",")_","_%RNGX_","_$TR($P($P($P(%RNG,"#"),"++",2),",",3,20),"H","E")_"#"_%RNGO_"++"_$P($P(%RNG,"#",2),"++",2,25)
 D ^%L1GET G:$G(%TO)="END"!($G(%TO)="UP") RR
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
