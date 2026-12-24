W4GIBNET(GNSM) ; [ 14.07.26 10:20 ] [ 13.05.26 19:46 ] [ 12.05.26 20:48 ] 
 N (GNSM)
 S GDIR=$ZGBLDIR
 D IND
 S $ZT="G ER^W4GIBNET"
 U 0 W !,"--- GIBORD",!
 D GIBORD
TV1 ;
 U 0 W !,"--- GIBMSDR",!
 D GIBMSDR
 ;
 U 0 W !,"--- GIBMSD",!
 D GIBMSD
 ;
 U 0 W !,"--- GIBDT",!
 D GIBDT
 ;
 U 0 W !,"--- GIBALL",!
 D GIBALL
 S ^|$$^W3MAIN|W4GIBNET(+$H,IND)="OK\"_$ZD($H,"DD.MM.YY 24:60")
 ;
 ;
 U 0 W !,"--- PAPDZ",!
 D PAPDZ
 ;
 U 0 W !,"--- ALEXCC",!
 D ALEX
 ;
 U 0 W !,"--- TZCC",!
 ;;D TZCC; ***
 S $ZGBLDIR=GDIR
 Q
 ;
 ;
GIBORD ;
 N FILE,IND,DT,ORD,GL,GLL,GLR,GLI,GLH,CODE,MSD,ASM,ASMU
 D IND
 S FILE="/home/www2order/gib/NGIBO"_$ZD($H,"YYMMDD")
 S FILE=FILE_"."_IND
 O FILE:(REWIND:WRITE)
 N MO
 F DT=$H-GNSM:1:+$H D
 .F GL="W3LINKDR","W3LINKD" D
 ..S GLL="^"_GL
 ..
 ..S ORD="" F  S ORD=$O(@GLL@(DT,ORD)) Q:ORD=""  D
 ...I $D(MO(ORD)) Q
 ...S GLO="^W3ORD("""_ORD_""")"
 ...N A S A=$G(@GLO) Q:A=""
 ...S MSD=$G(^W3ORD(ORD,"MSD"))
 ...D ^%S3GLSV(GLO,FILE)
 ...S MO(ORD)=""
 ...D
 ....N ASM,ASMU S ASM=$P(A,"~",60),ASMU=""
 ....I ASM["/" S ASMU=$P(ASM,"/",2)
 ....I $L(ASMU) D ^%S3GLSV("^W3LINKU("""_ASMU_""")",FILE)
 ....S ASM=$$SPA^%L1FRM(ASM)
 ....I $L(ASM),MSD D
 .....N GLH S GLH="^W3HZMLAK("""_+MSD_""","""_ASM_""")"
 .....D ^%S3GLSV(GLH,FILE)
 ...
 ...S CODE=$P(A,"~",27) I CODE?.P S CODE=$P(A,"~")
 ...I CODE,MSD,ORD D
 ....S GLI="^W3LINKI("""_CODE_""","""_MSD_""","""_ORD_""")"
 ....D ^%S3GLSV(GLI,FILE)
 ....S GLR="^W3LINKR("""_MSD_""","""_ORD_""")"
 ....D ^%S3GLSV(GLR,FILE)
 ..
 ..S GLL=GLL_"("""_DT_""")"
 ..D ^%S3GLSV(GLL,FILE)
 ; 
 C FILE
 Q
 ;
 ;
GIBMSDR ;
 D IND
 S FILE="/home/www2order/gib/NGIBR"_$ZD($H,"YYMMDD")
 S FILE=FILE_"."_IND
 O FILE:(REWIND:WRITE)
 S MSDR="" F  S MSDR=$O(^|$$^W3MAIN|W3MSDR(MSDR)) Q:MSDR=""  D
 .F DT=$H-GNSM:1:+$H D
 ..F GL="W4CLKNET","W4DLVTIM","W4GAPNET","W4ITREP","W4LKTN","W4MZB","W4RSTGNET" D
 ...S GLL="^"_GL_"("""_MSDR_""","""_DT_""")"
 ...D ^%S3GLSV(GLL,FILE)
 .
 .S MSD="" F  S MSD=$O(^|$$^W3MAIN|W3MSD(MSD)) Q:MSD=""  D
 ..F DT=$H-GNSM:1:+$H D
 ...F GL="W4NETSND" D
 ....S GLL="^"_GL_"("""_MSDR_""","""_MSD_""","""_DT_""")"
 ....D ^%S3GLSV(GLL,FILE)
 C FILE
 Q
 ;
GIBMSD ;
 D IND
 S FILE="/home/www2order/gib/NGIBM"_$ZD($H,"YYMMDD")
 S FILE=FILE_"."_IND
 O FILE:(REWIND:WRITE)
 S MSD="" F  S MSD=$O(^|$$^W3MAIN|W3MSD(MSD)) Q:MSD=""  D
 .F DT=$H-GNSM:1:+$H D
 ..F GL="W4MSDMZV" D
 ...S GLL="^"_GL_"("""_MSD_""","""_DT_""")"
 ...D ^%S3GLSV(GLL,FILE)
 C FILE
 Q
 ;
GIBDT ;
 D IND
 S FILE="/home/www2order/gib/NGIBD"_$ZD($H,"YYMMDD")
 S FILE=FILE_"."_IND
 O FILE:(REWIND:WRITE)
 F DT=$H-GNSM:1:+$H D
 .F GL="W4MNYALL","W4MNYZ" D
 ..S GLL="^"_GL_"("""_DT_""")"
 ..D ^%S3GLSV(GLL,FILE)
 C FILE
 Q
 ;
GIBALL ; 
 D IND
 S FILE="/home/www2order/gib/NGIBA"_$ZD($H,"YYMMDD")
 F GL="^W4KVZNET","^W4PRTNET","W4LK","W4MNLNET" D
 .S %L1GS("SV",GL)=GL
 S %L1GS("TO")=FILE
 D ^%L1GS
 Q
 ;
PAPDZ ;
 S $ZGBLDIR="/home/www2order/app/mumps/papajonsdz/papajonsdz.gld"
 D IND
 S FILE="/home/www2order/gib/NGIBPPDZ"_$ZD($H,"YYMMDD")
 D init^%L1GSEL
 K %ZG,%L1GS
 S %ZG="*" D BDK^%L1GSEL
 N N S N="" F  S N=$O(%ZG(N)) Q:N=""  D
 .I N["ITSSRV" Q
 .I N["PARCAT" Q
 .I N["ITNET" Q 
 .S %L1GS("SV",N)=""
 ;
 S %L1GS("TO")=FILE
 D ^%L1GS
 Q
 ;
ALEX ;
 S $ZGBLDIR="/home/www2order/app/mumps/alexcc/alexcc.gld"
 D IND
 S FILE="/home/www2order/gib/NGIBALX"_$ZD($H,"YYMMDD")
 F GL="*" D
 .S %L1GS("SV",GL)=GL
 S %L1GS("TO")=FILE
 D ^%L1GS
 Q
 ;
TZCC ;
 S $ZGBLDIR="/home/www2order/app/mumps/tzahicc/tzahicc.gld"
 D IND
 S FILE="/home/www2order/gib/NGIBTZCC"_$ZD($H,"YYMMDD")
 F GL="*" D
 .S %L1GS("SV",GL)=GL
 S %L1GS("TO")=FILE
 D ^%L1GS
 Q
 ;
IND ;
 I '$G(GNSM) S GNSM=31
 I $$T^%L1TIME($H)<14 S IND=1 Q
 S IND=2
 Q
 ;
ER ;
 S $ZGBLDIR=GDIR
 W "$ZS="_$ZS,!!
 S ^|$$^W3MAIN|W4GIBNET(+$H,IND)=$ZS_"\"_$ZD($H,"DD.MM.YY 24:60")
 Q
 ;
 ; 
TV ; 
 S GDIR=$ZGBLDIR
 D IND
 S $ZT="G ER^W4GIBNET"
 G TV1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
