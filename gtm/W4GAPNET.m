W4GAPNET(JB,DT,NOPRT) ; [ 06.12.26 08:17 ] [ 04.12.26 12:28 ] [ 03.12.26 18:37 ] 
 N (JB,%ARG,%REM,DT,SND,NOPRT)
 ;
 S MSD0=$$GETP^%W1PRM("MSD")
 I $$PAPJ^W4PRM D DEFMSD(DT)
 ;
 D SCOMP^W4TOT(DT,DT)
 ;
 D DEFMSDPRM
 ;
 S ST=MSDR_","_MSD_","_DT ; -- 1,2,3
 ;
 ;;S MHIROT=SDLV+SREST
 ;
 S MHIROT=$$MHIROT(DT)
 S SDLV=MHIROT-SREST
 ;
 S ST=ST_","_MHIROT; -- 4
 ;
 S SWEB=$$LMAM(SWEB)
 S ST=ST_","_SWEB ; -- 5
 ;
 S SWEBDLV=$$LMAM(SWEBDLV)
 S ST=ST_","_SWEBDLV ; -- 6
 ;
 S SDLV=$$LMAM(SDLV)
 S ST=ST_","_SDLV ; -- 7
 ;
 S SREST=$$LMAM(SREST)
 S ST=ST_","_SREST ; -- 8
 ;
 S ST=ST_","_SMAM ; -- 9
 ;
 S ST=ST_","_SBIT ; -- 10
 ;
 S ST=ST_","_ORDQ ; -- 11
 ;
 S ST=ST_","_DLVQ ; -- 12
 ;
 S ST=ST_","_WEBQ ; -- 13
 ;
 S ST=ST_","_(DLVQ-WEBQ) ; -- 14
 ;
 S ST=ST_","_RESTQ ; -- 15
 ;
 S ST=ST_","_SMIN ; -- 16
 ;
 S ST=ST_","_(DLVQ-TAWQ-DLVDLYQ) ; -- 17
 ;
 S BRUTTO=MHIROT+SDISC
 S BRRUTTO=$$LMAM(BRUTTO)
 S ST=ST_","_BRUTTO ; -- 18
 ;
 S ST=ST_","_SDISC ; -- 19
 ;
 S STAW=$$LMAM(STAW)
 S ST=ST_","_STAW ; -- 20
 ;
 S STAW=$$LMAM(SWEBTAW)
 S ST=ST_","_SWEBTAW ; -- 21
 ;
 S ST=ST_","_TAWQ ; -- 22
 ;
 S ST=ST_","_WEBDLVQ ; -- 23
 ;
 S ST=ST_","_WEBTAWQ ; -- 24
 ;
 S ST=ST_","_$G(SZIC) ; -- 25
 ;
 S ST=ST_","_$G(STIP) ; -- 26
 S ST=ST_","_$G(FICTQ) ; -- 27
 S ST=ST_",,,"
 ;
 N N S N="" F  S N=$O(SMKR(N)) Q:N=""  D
 .S ST=ST_","_N_"~"_MKRQN(N)_"~"_SMKR(N)
 S ST=ST_",.5"_"~"_$G(RESTQ)_"~"_SREST
 ;
 S DIR=$$DIR
 S FLNM=DIR_"GAPN"_"-"_MSDR_"-"_MSD_"-"_$ZD(DT,"YYMMDD")
 S PRM="MSD="_MSD_"&PSW="_PSW
 ;
 D SEND^W3ASKFD1(FLNM,URL,PRM,ST)
 ;
 I '$G(NOPRT) D SENDPRT(DT)
 I $G(MSD0) D PUT^%W1PRM("MSD",MSD0)
 Q
 ;
 ;
LMAM(SUM) ; 
 Q SUM
 ;
PREPOLD(DT) ;
 S PLUTOT=$$^W4GL("PLUTOT")
 D
 .N DAT,MRK,N,A,QN,SUM,HNP
 .S DAT=$ZD(DT,"YYMMDD")
 .S MRK="" F  S MRK=$O(@PLUTOT@(DAT,MRK)) Q:MRK=""  D
 ..S N="" F  S N=$O(@PLUTOT@(DAT,MRK,N)) Q:N=""  D
 ...S A=$G(^(N))
 ...S QN=$P(A,"*",1)
 ...S SUM=$P(A,"*",2)
 ...S HNP=$P(A,"*",4)
 ...S @VRM@(N,"QN")=$G(@VRM@(N,"QN"))+QN
 ...S @VRM@(N,"SUM")=$G(@VRM@(N,"SUM"))+SUM-HNP
 ;
 S ST=""
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S ST=ST_N_"*"_$G(@VRM@(N,"QN"))_"*"_$G(@VRM@(N,"SUM"))_"|"
 Q
 ;
MHIROT(DT) ; 
 N (JB,%ARG,DT)
 D PREP^W4Z(DT,DT) ; 
 ;
 Q $G(ZZ("A"))+$G(ZZ("H")) 
 ;
TV(JB,DAT1,DAT2) ; 
 I '$G(JB) Q
 I $G(DAT1)=""!($G(DAT2)="") Q
 ;
 N DT,DT1,DT2 
 S DT1=$$^%L1DC(DAT1,3) 
 S DT2=$$^%L1DC(DAT2,3) 
 F DT=DT1:1:DT2 D
 .D W4GAPNET(JB,DT)
 D ^W4MNYSN(JB,DT1,DT2)
 Q
 ;
 ; 
SENDPRT(DT) 
 N (JB,DT,%ARG,%REM)
 D DEFMSDPRM
 S VRM=$$^W4MAIN("VRM") K @VRM
 S FILEIN=$$DIR_"GAPIT"_"-"_MSDR_"-"_MSD_"-"_$ZD(DT,"YYMMDD")
 ;
 S URL=$$OU^W3ASKURL_"w3ansitrep.jsp"
 ;
 D ^W4RSTGP1(DT)
 ;
 N PRM,FDB
 S SH=1
 S PRM="MSDR="_MSDR_"&DT="_DT_"&MSD="_MSD_"&SH="_SH
 S ST=""
 S N="" F  S N=$O(@VRM@("PAR",N)) Q:N=""  D
 .S CDT="" F  S CDT=$O(@VRM@("PAR",N,CDT)) Q:CDT=""  D
 ..N CD S CD=N_"-"_CDT
 ..S ST=ST_CD_"*"_$G(@VRM@("PAR",N,CDT,"QN"))_"*"_$G(@VRM@("PAR",N,CDT,"SUM"))_"|"
 .I $L(ST)>1500 D ZAP H 2
 ;
 D ZAP
 Q
 ;
DEFMSDPRM ; 
 S DIR=$$DIR
 S URL=$$OU^W3ASKURL_"w3ansgap.jsp?"
 S MSDR=+$G(@$$^W4PRM@("WEB","MSDR"))
 I 'MSDR S MSDR=+$G(@$$^W4PRM@("IT4WEB","MSDR"))
 S MSD=+$G(@$$^W4PRM@("WEB","MSD"))
 I 'MSD S MSD=+$G(@$$^W4PRM@("IT4WEB","MSD"))
 S PSW=$G(@$$^W4PRM@("WEB","PSW"))
 I 'PSW S PSW=$G(@$$^W4PRM@("IT4WEB","PSW"))
 Q
 ;
DIR(STAM) ;
 Q "/tmp/"
 ;
 ;
ZAP ;
 S SH=$G(SH)+1
 ;;C FILEIN:(DELETE)
 ;;O FILEIN:(WRITE:REWIND:NEWVERSION)
 ;;U FILEIN
 ;;W ST,!
 ;;C FILEIN
 ;
 S ST=$$CLWEB^%L1FRM(ST)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,ST) ;
 ;
 ;;S CMD="curl -k -s -d@'"_FILEIN_"' '"_URL_"' > /dev/null"
 ;;ZSY CMD
 ;;I $ZSY H 3 ZSY CMD
 ;;I $ZSY H 3 ZSY CMD
 S PRM="MSDR="_MSDR_"&DT="_DT_"&MSD="_MSD_"&SH="_SH
 S ST=""
 Q
 ;
DEFMSD(DT) ; 
 I '$$GETP^%W1PRM("MSD") D PUT^%W1PRM("MSD",1)
 D GETMSD(DT)
 Q
 ;
GETMSD(DT) ;
 N MSD S MSD=$G(@$$^W4PRM@("IT4WEB","MSD"))
 I MSD=10200,DT'>$$^%L1DC("010725",3) D PUT^%W1PRM("MSD",5) Q; --- DIZENGODF
 I MSD=10201,DT<$$^%L1DC("010126",3) D PUT^%W1PRM("MSD",6) Q  ; -- -RISHON MIZHAH
 I MSD=10209,DT'<$$^%L1DC("011122",3),DT'>$$^%L1DC("260624",3) D PUT^%W1PRM("MSD",4) Q
 I MSD=10211,DT<$$^%L1DC("020225",3) D PUT^%W1PRM("MSD",4) Q; -- MODIIN
 I MSD=10212,DT<$$^%L1DC("201124",3) D PUT^%W1PRM("MSD",4) Q; -- YAVNE
 I MSD=10214,DT<$$^%L1DC("160226",3) D PUT^%W1PRM("MSD",6) Q  ; -- RAMAT A-SHAR
 I MSD=10214,DT<$$^%L1DC("010726",3) D PUT^%W1PRM("MSD",26) Q  ; -- RAMAT A-SHAR
 I MSD=10215,DT<$$^%L1DC("010125",3) D PUT^%W1PRM("MSD",4) Q; -- BAT YAM
 I MSD=10217,DT<$$^%L1DC("010625",3) D PUT^%W1PRM("MSD",5) Q; -- HOLON
 I MSD=10217,DT<$$^%L1DC("010825",3) D PUT^%W1PRM("MSD",25) Q
 I MSD=10218,DT'<$$^%L1DC("071123",3),DT'>$$^%L1DC("060724",3) D PUT^%W1PRM("MSD",4) Q  ; -- K-UNO
 I MSD=10219,DT'<$$^%L1DC("090622",3),DT'>$$^%L1DC("300524",3) D PUT^%W1PRM("MSD",4) Q ; -- ASHKELON
 I MSD=10220,DT<$$^%L1DC("151025",3) D PUT^%W1PRM("MSD",5) Q  ; -- BEER SHEVA
 I MSD=10223,DT<$$^%L1DC("010226",3) D PUT^%W1PRM("MSD",6) Q  ; -- YEHUD
 I MSD=10223,DT<$$^%L1DC("070526",3) D PUT^%W1PRM("MSD",26) Q  ; -- YEHUD
 I MSD=10224,DT<$$^%L1DC("300925",3) D PUT^%W1PRM("MSD",5) Q  ; -- PIL ZAFON
 I MSD=10224,DT<$$^%L1DC("100526",3) D PUT^%W1PRM("MSD",6) Q  ; -- PIL ZAFON
 I MSD=10225,DT<$$^%L1DC("010126",3) D PUT^%W1PRM("MSD",6) Q  ; -- LEVONTIN DAROM
 I MSD=10226,DT<$$^%L1DC("011226",3) D PUT^%W1PRM("MSD",6) Q  ; -- RAANANA
 I MSD=10228,DT<$$^%L1DC("010126",3) D PUT^%W1PRM("MSD",5) Q  ; -- PARDES HANA
 I MSD=10228,DT<$$^%L1DC("011026",3) D PUT^%W1PRM("MSD",60) Q  ; -- PARDES HANA
 I MSD=10229,DT<$$^%L1DC("010825",3) D PUT^%W1PRM("MSD",5) Q; -- NETANIYA
 I MSD=10230,DT<$$^%L1DC("010126",3) D PUT^%W1PRM("MSD",6) Q  ; -- ZICHRON
 I MSD=10231,DT<$$^%L1DC("010126",3) D PUT^%W1PRM("MSD",6) Q  ; -- RAMAT ISHAI
 I MSD=10233,DT<$$^%L1DC("010126",3) D PUT^%W1PRM("MSD",6) Q  ; -- NOF A-GALIL
 I MSD=10234,DT<$$^%L1DC("010126",3) D PUT^%W1PRM("MSD",5) Q  ; -- HARISH
 I MSD=10236,DT<$$^%L1DC("300626",3) D PUT^%W1PRM("MSD",6) Q  ; -- RISHON MAARAV
 I MSD=10238,DT<$$^%L1DC("010725",3) D PUT^%W1PRM("MSD",5) Q  ; --RAMAT EFAL
 I MSD=10239,DT<$$^%L1DC("010725",3) D PUT^%W1PRM("MSD",5) Q  ; -- BEER YAKOV
 I MSD=10240,DT<$$^%L1DC("010825",3) D PUT^%W1PRM("MSD",5) Q  ; -- KADIMA
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 





