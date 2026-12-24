LEVSODY ;                                     [ 04.02.24 15:35 ] [ 11.10.15 05:42 ] [ 16.06.15 15:04 ] 
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
BG K  D ^%L1C
 X %chista U $P:(NOECHO:NOWRAP)
 R !!,"PASSWORD :",PASSW Q:PASSW=""
 I PASSW'=^LEV("PSW"),PASSW'=19571710 W *7,*7,*7," ???" H 1 G BG
 W %HBR S %HBRY="" N %ECHO,PKOD,PNAME,PSAY,PREG
 D PP
ZAPR1 D ^LEVZ G:%S=""!($G(%TO)="END") END
 I $D(^NAME(STRING))<10 S %SAY="! d`iby++2,20,HH,I" X %XMSG H 2 G ZAPR1
 S COD=STRING
ZD U $P:(NOECHO:NOWRAP) X %chista
 S %L1DS=$ZD($H,"DDMMYY")
 S %SAY=" jix`z wegnl - d`ivil " X %XMSGN
 S %SAY=^NAME(STRING,1) X %XMSGV
 S %SAY="jix`z++3,60,HE" X %XMSG S %XX=45,%YY=3 D ^%L1DAT
 I %S=""!($G(%TO)="END") G ZAPR1
 S YYMMDD=%L1DAT
 S DAT1=%L1DAT,DAT11=%L1DAT1
 S DAT2=%L1DAT,DAT21=%L1DAT1
 S DT1=$$^%L1DC(DAT1,4),DT2=$$^%L1DC(DAT2,4)
 S KOD="LEV",USTR=0
 ;;S BEGIN=6 S $Y=6 K ^TMPS111($J),SHOLD S FLSLR=1,MAS(99)=1 D PCO^LEVTYP
 S M(0)=" ipci oewiz "
 S M(2)="dcear onf zclwd"
 S M(3)="d n c w n"
 S M(4)="q e p e a"
 F I=3:1 Q:'$D(PKOD(I-2))  S M(I+2)=PNAME(PKOD(I-2))
 S M(1)="d`ivi"
 S MAC="M" K %CLEAR D ^%L2MENU G:%I=1 ZAPR1 S %I=%I-1
 I %I=1 G P
 I %I=2 S %GET="mekq++23,60,HH#"_$G(@$$^W4GL("FILE")@(COD,DAT1,"HKDM"))_"++8,E,I++0123456789." D ^%L1GET G:%S="" ZD S @$$^W4GL("FILE")@(COD,DAT1,"HKDM")=%S D  H 2 G ZD
 .D ^%S3GLSV($$^W4GL("FILE")_"("""_COD_""","""_DAT1_""",""HKDM"")",$$^P1FGIB)
 I %I=3 S %GET="mekq++23,60,HH#"_$G(^FILE(COD,DAT1,"BONUS"))_"++8,E,I++0123456789." D ^%L1GET G:%S="" ZD S ^FILE(COD,DAT1,"BONUS")=%S D  H 2 G ZD
 .D ^%S3GLSV($$^W4GL("FILE")_"("""_COD_""","""_DAT1_""",""BONUS"")",$$^P1FGIB)
 I %I>3,'$D(PKOD(%I-3)) H 1 G ZD
 S PREG=%I-3
 ;
 I %I>3 D ZD2 G:'$D(DT1) ZAPR1 S FIN=0,BIT=0 D  G ZD
 .N DATD,DT,NAME,SAY
 .F DT=DT1:1:DT2 D  Q:FIN
 ..S DAT=$$^%L1DC(DT,2) S NAME=$G(PNAME(PKOD(PREG)))
 ..S DATD=$E(DAT,5,6)_"."_$E(DAT,3,4)_"."_$E(DAT,1,2)
 ..I $G(^FILE(COD,DAT,PKOD(PREG)))=1 D  Q
 ...I PKOD(PREG)="SHON" S NAME=$G(^FILE(COD,DAT,"SHON","TXT"))
 ...K %Q S %Q("X")=10,%Q("Y")=5 W *7 S %Q("Z")="lhal ."_NAME_" mei - "_DATD_" jix`zy oniq miiw xak" D ^%S2ASK S:YES BIT=1 Q:'YES  K ^FILE(COD,DAT,PKOD(PREG)) Q
 ..S N=$N(^FILE(COD,DAT,-1)) I N?1N.N,PKOD(PREG)'="SHON" W *7 S %SAY=" car caer "_DATD_" jix`za " X %XMSGV H 3 S FIN=1 Q
 ..I N'=-1,N'=PKOD(PREG),$D(PSAY(N)) W *7 S %SAY=PSAY(N)_" caer "_DATD_" jix`za " X %XMSGV H 3 S FIN=1 Q
 ..S ^FILE(COD,DAT,PKOD(PREG))=1
 ..D ^%S3GLSV("^FILE("""_COD_""","""_DAT_""","""_PKOD(PREG)_""")",$$^P1FGIB)
 ..I PKOD(PREG)="SHON" D  Q:FIN
 ...D:DT=DT1  Q:FIN
 ....S NAME=""
 ....S %GET=": daiq xe`z++23,70,HH#"_$G(^FILE(COD,DAT,"SHON","TXT"))_"++20,H,I" D ^%L1GET
 ....I %S=""!(%TO="END") S FIN=1 Q
 ...S ^FILE(COD,DAT,"SHON","TXT")=%S,NAME=%S
 ...D ^%S3GLSV("^FILE("""_COD_""","""_DAT_""",""SHON"",""TXT"")",$$^P1FGIB)
 ..S %SAY=" "_NAME_" - "_$G(^NAME(COD,1))_"  caerl "_DATD_" jix`z " X %XMSGV H 2 Q
 .Q:FIN  Q:BIT
 .I $L($G(PKOD(PREG))) D TSHL(DT2,PKOD(PREG))
 .Q
 ;
P S MAS(99)=1 ;-------S %Y1=12,%Y2=24 X %SCROLL
 D CIO
 S BEGIN=6 S $Y=6 K ^TMPS111($J),SHOLD S FLSLR=1 D PCO^LEVTYP
 S %S2V("LEFT")=20,%S2V("TXT1")=" <ESC> - jiyndl " X %chista D ^%S2VIEW K ^TMPS111($J)
 ;S %SAY=^NAME(STRING,1)_"  "_STRING_"++1,40,HH,I" X %XMSG
 ;S %SAY=%L1DAT1_"  jix`z++3,60,HE" X %XMSG
ZT U $P:(NOECHO:NOWRAP)
 S PRZW=0 S N="" F  S N=$O(^FILE(COD,YYMMDD,N)) Q:N=""  I $G(^(N))="Z" S PRZW=1 Q
 I PRZW S %GET=" 99 - zeiakek lhal " D N^%L1GET I %S=99 D
 .S N="" F  S N=$O(^FILE(COD,YYMMDD,N)) Q:N=""  I $G(^(N))="Z" K ^(N)
 S $Y=1 S %GET="onf++1,79,HE#++8,T,I" D ^%L1GET
 G:%S=""!($G(%TO)="END") ZD
 S H1=%L1TIME
 S N=H1-1,N1="" F  S N=$O(^FILE(COD,YYMMDD,N)) Q:N=""  Q:N>(H1+59)  Q:N'?1N.E  S N1=N
 I N1="" G ZI
 S %SAY="miiw xak++3,79,HH,I" X %XMSG
 K %Q S %Q("Z")="lhal",%Q("X")=56,%Q("Y")=3 D ^%S2ASK
 I YES K ^FILE(COD,YYMMDD,N1),^FILE1(COD,YYMMDD,N1)
 G P
ZI K T1 S T="" F  S T=$O(^FILE(COD,YYMMDD,T)) Q:T=""  Q:T'<H1  S T1=T
 I $D(T1) S %SAY=$$T^%L1TIME(T1)_" dpexg` "_$S(^(T1)="I":"dqipk",1:"d`ivi") X %XMSGV
 S %GET=": 2 - d`ivi , 1 - dqipk++9,70,HH#++1,E,I++12" D ^%L1GET I %S=""!(%TO="END") G ZT
 S CIO=$S(%S=1:"I",1:"O")
 I $D(T1),CIO=^FILE(COD,YYMMDD,T1) S ERR=10 D ER G ZI
 S %GET=": dxrd++11,70,HH#++30,H,I++++ ! cgia odipyl `le d`ivil e` dqipkl e` dxrd cilwdl xzen " D ^%L1GET S HRA=%S
 K %Q S %Q("Z")="rval",%Q("X")=58,%Q("Y")=13 D ^%S2ASK G:'YES ZI
 ; S ^FILE(COD,"CIO")=CIO
 I $G(^LEV("HAFSAKA")),CIO="O" D
 .K %Q S %Q("Z")="dwqtd onf cixedl",%Q("X")=46,%Q("Y")=15 D ^%S2ASK Q:'YES
 .S H1=H1-(^LEV("HAFSAKA")*60)
 .S %GET=$$T^%L1TIME(H1)_"-k myxpe ( zewc "_+^LEV("HAFSAKA")_"  ) dwqtd onfl mcwed d`ivi onf "
 .D N^%L1GET
 S ^FILE(COD,YYMMDD,H1)=CIO
 S ^FILE1(COD,YYMMDD,H1)=CIO
 I $L(HRA) D
 .S ^FILE(COD,YYMMDD,H1,"H")=HRA
 .S ^FILE1(COD,YYMMDD,H1,"H")=HRA
 ;
 D ^%S3GLSV("^FILE("""_COD_""","""_YYMMDD_""")",$$^P1FGIB)
 ;
 I $G(^P1PRM("VIDEO"))=2 D
 .N TXT
 .S TXT=COD_"\"_$$^P1NAME(COD)_"\"_YYMMDD_"\"_H1_"\"_CIO
 .D ^P2VIDEO("",TXT,9)
 G P
END Q
ER S %SAY=" d`iby ++11,40,HH,I" X %XMSG H 2
 Q
ZD2 K DT1,DT2 S %L1DAT11=$G(DAT11) D ^%L1RNG Q:'$D(%L1DAT01)
 S DAT1=%L1DAT01,DAT2=%L1DAT02
 S DT1=%L1D1,DT2=%L1D2
 I $E(DAT2,1,4)'=$E(DAT1,1,4) W *7 S %SAY=" cg` yceg jeza wx " X %XMSGV H 2 G ZD2
 Q
PP F I=1:1 S T=$T(PAR+I) Q:T=""  Q:T["Q"  S PKOD(I)=$P(T,";",2),PNAME(PKOD(I))=$P(T,";",3),PSAY(PKOD(I))=$P(T,";",4)
 Q
CIO N CIO1,YY,HH S YY="" F  S YY=$O(^FILE(COD,YY)) Q:YY=""  D
 .S HH="" F  S HH=$O(^FILE(COD,YY,HH)) Q:HH=""  S:$D(^(HH))#2 CIO1=^(HH)
 I $D(CIO1) S ^FILE(COD,"CIO")=CIO1,^FILE1(COD,"CIO")=CIO1 K CIO1 D
 .D ^%S3GLSV("^FILE("""_COD_""",""CIO"")",$$^P1FGIB)
 Q
PAR ;
 ;HF;yteg;ytega did;
 ;MHL;dlgn;dleg did;
 ;MHLY;cli zlgn;dleg cli;
 ;ML;mi`elin;me`elna did;
 ;HT;melyz `ll zexcrd; dceara did `l;
 ;SHON;zepey zeaiq;zepey zeaiq llba dceara did `l;
 Q
TSHL(DT,REG) ;
 N TSHL S TSHL=$G(^FILE(COD,$$^%L1DC(DT,2),REG,"TSHL"))
 S %GET=": melyzl++23,40,HH#"_TSHL_"++10,E,I" D ^%L1GET Q:'%S
 N DAT S DAT=$$^%L1DC(DT,2)
 S ^FILE(COD,DAT,REG,"TSHL")=%S
 D ^%S3GLSV("^FILE("""_COD_""","""_DAT_""","""_REG_""")",$$^P1FGIB)
 Q
 
 
