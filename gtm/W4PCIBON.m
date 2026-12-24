W4PCIBON(HZM) ; HAZAGAT HAZMANA LMAAREHET IBON [ 22.01.23 18:49 ] [ 18.10.22 06:16 ] [ 29.08.22 15:59 ] 
 N (JB,%ARG,%REM,HZM,LKHN,NMB,GLBV,GLBV1,P1HZOP,P1HZMET,P3PCHZ,NOPCMDB,BG)
 ;
 I $$SUPER^W3PRM Q
 I $$^W4HZMH(HZM) Q
 I $$^W4PIZUL(HZM) Q
 ;
 D ^W4IN,^W4INP
 I '$G(NOPCMDB),'$$MDBYAD^W4PRM D ^W4MDBPC(HZM)
 ;
 S SHB=0,BONTM=+$H_$TR($J($P($H,",",2),5)," ",0)
 ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 N BG S BG=1
 D COMPBG(HZM)
 ;
 S NOPCTAW=$$NOPCTAW
 ;
 S MKRDLV=$$MKRDLV^W4HZMST(HZM)
 ;
 N EX S EX=0
 ;
 S ERMDP=0,NP=0 S DAT=$$^%L1DC(P1DZ,2),MANA=0,FRPC=1,PRBIT=0
 S DTHZ=P1DZ
 S III=0
 ;
 S %SCRN=HZSCR,I=0,SM=1 K PRINTF
 ;
 K @$$^W4PC1
 ;
 S TAWMSL=$$^W4TAWMSL(HZM)
 S FBAR=0 S NMB=$$NMB^W4HZMST(HZM)
 ;
 N N0,N1,N2,N3,ST
 S N0=1 I $G(P1HZMET) S N0=P1HZMET
 ;
BODY ; ------------------------------------- BODY ----------------------
 ;
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 N TMPBG S TMPBG=$E(TMP,1,$L(TMP)-1)_","
 S KT=0
 N N,N1,N2,N3,CD,NM,QN,PRC,HR
 ;
 F N1=BG:1 Q:'$D(@$$^W4ORD@(HZM,N1))  D
 .N ST S ST=$G(^(N1))
 .S REF=$$^W4ORD_"(HZM,N1)" 
 .S PAR=$P(ST,"\")
 .
 .I PAR,$$DD^W4EZA(PAR) D  Q
 ..S N2="" F  S N2=$O(@$$^W4ORD@(HZM,N1,N2)) Q:N2=""  D
 ...S ST2=$G(^(N2))
 ...S REF1=$$^W4ORD_"(HZM,N1,N2)"
 ...S N3="" F  S N3=$O(@$$^W4ORD@(HZM,N1,N2,N3)) Q:N3=""  D
 ....S ST=$G(^(N3))
 ....S REF2=$$^W4ORD_"(HZM,N1,N2,N3)"
 ....Q:$$NOPRINT($G(@REF2))
 ....I $$SETWASPRINT(REF2)
 ....;
 ....I $P(ST,"\") D  Q
 .....S KT=KT+1
 .....S CD=$P(ST,"\")
 .....S NM=$P(ST,"\",2)
 .....S PRC=$P(ST,"\",7)
 .....S QN=$P(ST,"\",3)
 .....S HR=$P(ST,"\",6)
 .....S @TMP@(KT)=CD_"\\"_NM_"\"_PRC_"\"_QN_"\\"_$J(PRC*QN,2,2)_"\"_HR
 ....
 ....I $P(ST,"\",4) D  Q
 .....S CD=$P(ST,"\",4)
 .....S NM=$P(ST,"\",5)
 .....S PRC=$P(ST,"\",7)
 .....S QN=$P(ST,"\",3)
 .....S HR=$P(ST,"\",6)
 .....S @TMP@(KT,CD)=NM_"\"_PRC_"\"_QN_"\"_HR
 .
 .N ST S ST=$G(@REF)
 .I '$$NOPRINT(ST) D
 ..S KT=KT+1
 ..S @TMP@(KT)=$$CLRMOD(ST)
 ..I $$SETWASPRINT(REF)
 .
 .S N2="" F  S N2=$O(@$$^W4ORD@(HZM,N1,N2)) Q:N2=""  D
 ..N REF1
 ..S REF1=$$^W4ORD_"(HZM,N1,N2)"
 ..N ST S ST=$G(@REF1)
 ..I '$$NOPRINT(ST) D
 ...S @TMP@(KT,N2)=$$CLRMOD(ST)
 ...I $$SETWASPRINT(REF1)
 ..
 ..S N3="" F  S N3=$O(@$$^W4ORD@(HZM,N1,N2,N3)) Q:N3=""  D
 ...N REF2
 ...S REF2=$$^W4ORD_"(HZM,N1,N2,N3)"
 ...N ST S ST=$G(@REF2)
 ...I '$$NOPRINT(ST) D
 ....S @TMP@(KT,N2,N3)=$$CLRMOD(ST)
 ....I $$SETWASPRINT(REF2)
 ;
 N PRDEL S PRDEL=0
 ;
 S %ARG("GLORD")=TMP
 ;
 F N1=BG:1 Q:'$D(@TMP@(N1))  D
 .N ST S ST=$G(^(N1)) K ADOM,DBL,MDPMAIN,MDP
 .S (REF,REF0)=TMPBG_"N1)",N2=""
 .K DBL D LINE D
 ..N P1H11 S P1H11=1
 ..S PAR=$P($G(@TMP@(N1)),"\")
 ..I $P($G(@TMP@(N1)),"\",5)<0 S PRDEL=1
 ..D ^W4N2V(HZM,N1)
 ..N VRMHZ S VRMHZ=$$^W4MAIN("VRMHZ")
 ..
 ..S N2V="" K PRINTF1 F P1H=1:1 S N2V=$O(@VRMHZ@(N2V)) Q:N2V=""  D
 ...S N2=$G(^(N2V)) Q:N2=""
 ...S ST=$G(@TMP@(N1,N2))
 ...
 ...N REF S REF=TMPBG_"N1,N2)"
 ...
 ...K DBL,COL0 N MDP D LINE2 ;;D DBL2 K DBL
 ...
 ...N PAR,MDPMAIN1 S FRPC=1
 ...S N3="" F P1H1=1:1 S N3=$O(@TMP@(HZM,N1,N2,N3)) Q:N3=""  D
 ....K DBL N MDP S FRPC=(P1H1=1) D LINE3 S FRPC=(P1H1=1) ;;D DBL3 K DBL
 ..K @VRMHZ
 ;
 I N1'>1 G EBODY
 I N1>1 S @$$^W4ORD@(HZM,"H")=N1-1
 ;
 S W4IBON=$$^W4IBON
 S SHB="",K=0 F  S SHB=$O(@W4IBON@(P1DZ,BONTM,HZM,SHB)) Q:SHB=""  S K=K+1
 I 'K G EBODY
 ;
 ;----------------------------------------------------------------------
 N ORDTYPE S ORDTYPE=$S(BG>1:5,1:1)
 S ST=$$KOTHZM(HZM,ORDTYPE)_"""Items"": [",PREVMAIN=1,FIRSTMAIN=1,ADDS=0
 ;
 S SHB="" F  S SHB=$O(@W4IBON@(P1DZ,BONTM,HZM,SHB)) Q:SHB=""  D
 .N RF S RF=$G(^(SHB))
 .S ST=ST_" "_$$ITHZM(RF)_" "
 ;
 I ADDS S ST=ST_" ] " 
 N ST2 S ST2=$$SPA^%L1FRM(ST) I $E(ST2,$L(ST2))'="," S ST=ST_" ,"
 S ST=ST_" "_$$MDF_" } ] }"
 ;
EBD0 K PRINTF,PRINTF1,pc
 S MAC1=$$^W4ORD_"(HZM)",MAC2=$$^W4GL("P1HZ0")_"(HZM)" D ^%S1GC1
WRITE ;
 S DIR=$G(@$$^W4PRM@("IBON","DIR"))
 S URL=$G(@$$^W4PRM@("IBON","URL"))
 ;
 S FILE=DIR_"IB"_$ZD($H,"YYMMDD")_"_"_$TR($J($P($H,",",2),5)," ",0)_"_"_$$^W4MYDVN_"_"_HZM
 ;
 C FILE:(DELETE)
 O FILE:(NEWVERSION:REWIND:WRITE)
 U FILE
  W ST,!
 C FILE
 ;
 S CMD="iconv -c -f cp1255 -t utf-8 "_FILE_" -o "_FILE_".utf8"
 ZSY CMD
 ;
 S CMD="curl -k -H ""Content-Type:application/json"" -d@"_FILE_".utf8 "_URL_" > null"
 ZSY CMD
 D
 .N DT,DAT,SH S DT=$$^W4DZ
 .S DAT=$ZD(DT,"YYMMDD") 
 .S SH=$O(@$$^W4GL("CMDIB")@(DAT,999999),-1)+1
 .S @$$^W4GL("CMDIB")@(DAT,SH)=CMD
 .S @$$^W4GL("CMDIB")@(DAT,SH,"ZSY")=$ZSY
 .I $ZSY D
 ..H 1 ZSY CMD
 ..S SH=$O(@$$^W4GL("CMDIB")@(DAT,999999),-1)+1
 ..S @$$^W4GL("CMDIB")@(DAT,SH)=CMD
 ..S @$$^W4GL("CMDIB")@(DAT,SH,"ZSY")=$ZSY
 ;
EBODY L  K @$$^W4MAIN("TMP")
 K %ARG("GLORD")
 Q
 ;
 ;
CLRMOD(TX) ;
 S $P(TX,"\",10)=""
 Q TX
 ;
COMPBG(HZM) ;
 N N1
 D  ;
 .S N1=9999 F  S N1=$O(@$$^W4ORD@(HZM,N1),-1) Q:N1=""  S A=$G(^(N1))  I A["@@",A'["@@!" Q
 .S BG=N1+1
 Q
 ;
SMB(ST) ;
 N NOMOD S NOMOD=$$NOMOD(ST)
 I NOMOD["@@!" Q "!"
 I NOMOD["@@?" Q "?"
 I NOMOD["@@+" Q "+"  ; -- 30/09/09
 Q ""
 ;
CODP(ST) Q $P(ST,"\")
NM(ST) Q $P(ST,"\",3)
QN(ST) Q $P(ST,"\",5)
 ;
HRP(ST) N HRP S HRP=$P(ST,"\",8)
 Q $$CLRHR(HRP)
 ;
NOMOD(ST,PR) Q $P(ST,"\",10)
 ;
SETNOMOD(REF,VL,PR) S $P(@REF,"\",10)=VL
 Q
 ;
SETNOMODST(VL) ;
 S $P(ST,"\",10)=VL
 Q
 ;
DEFMDP(PRINT) ;
 N NOPC S NOPC=""
 D DEFMDP^W4DEFPRN($G(PRINT))
 Q
 ;
DEFMDP1 N NOPC S NOPC="" D DEFMDP1^W4DEFPRN
 Q
 ;
LINE ; --- HADPASAT PARIT ROSHI / RAGIL
 ;
 S ERMDP=0,OK=0,MIN=0,FLAG="",PAR=$P(ST,"\") Q:PAR=""  N PRT
 Q:$E(PAR)?.P
 N ST0 S ST0=ST
 ;
 S PRMAIN=$P(ST,"\",5)
 ;
 N NOPC S NOPC=""
 I PAR="0" Q:$$NOPRINT(ST)  D  G EL
 .N MDP,MDP1,PRINT
 .S MDP=$P(ST,"\",11)
 .I MDP="",$$NODLVORD^W4PRM S MDP=$$ALLPRN^W4DEFPRN
 .I MDP="",'$$NODLVORD^W4PRM S MDP=0
 .I MDP D PCLP
 .Q  ;
 ;
 I $$NOPRINT(ST) Q
 Q:PAR=""
 ;
 D  ;--> %MDP,ERMDP
 .N PRINT,MDPS S MDP=$$PRINTIG^W3PRMDP(PAR) I MDP="" Q
 .D LINEPRN(MDP) Q:$G(MDP1)=""
 ;
 I $$DD^W4EZA(PAR),$$PRMANA=1 G EL
 ;
 I $P(ST,"\",2)[">",$G(P1HZOP)="BIT1",P1PCBIT'=2 S ERMDP=2
 ;
 I $$QN(ST)<0 D
 .I '$G(P1PCBIT) S ERMDP=2 Q
 .I $G(P1PCBIT)<1,'$$PRMV($$HRP(ST)) S ERMDP=2 Q
 ;
 D:'ERMDP DEFPRN(PAR) I ERMDP,ERMDP'=2 Q
 ;
 I ERMDP=2 G:$G(MDP) EL
 ;
LINEP ;
 I $G(MDP)=0 G EL
 I '$D(%MDP)!'$G(PRINT) Q
 Q:ERMDP
 ;
 D CLMANA(8)
 ;
LINEP1 I $$QN(ST)<0 S TXT("R")=1,ADOM=1
 D PCLP
 I $G(PRINT) S FIRSTHD(PRINT)=0
 ;
EL ;
 ;;I $$SETWASPRINT(REF) Q
 ;;S OK=1
 ;;N RF S RF=@REF I $$^W4MSD(NMB)!TAWMSL D PLU2
 Q
 ;
 ;
LINEPRN(MDP) ;--> PRINT,%MDP
 D DEFMDP1 Q:MDP1=""  D HZ^W4MDP(MDP1)
 Q
 ;
 ;
PCLP ;
 ;
 D BONSCR
 Q
 ;
CLMANA(DLM) ;
 Q:'$D(MANA)  N OLDMANA
 S OLDMANA=MANA,MANA=0
 D DEFMANA($P(ST,"\",DLM))
 I MANA,$$PRMANA D
 .S $P(ST,"\",DLM)=$$^W4CLRMN($P(ST,"\",DLM))
 I 'MANA S MANA=OLDMANA
 I $$PRMANA>1,DLM=8 S MANA=0 ; -- MIUN LEFI TOSAFOT
 Q
 ;
ERMDP(PAR) ;
 S ERMDP=1
 I $$NOPCTAW S ERMDP=2
 Q
 ;
NOPCTAW(STAM)
 I $$MTAW^W4MTAW,'$G(@$$^W4PRM@("TAWHZ")) Q 1
 I $G(NMB),$$TAW^W4DLPK(NMB),'$G(@$$^W4PRM@("TAWHZ")) Q 1
 I $D(P1HZOP) Q 1
 Q 0
 ;
QNT(ST) Q $P(ST,"\",3)
HRT(ST) Q $$CLRHR($P(ST,"\",4))
 ;
CLRHR(HR)
 S HR=$G(HR)
 I HR'["[[" Q $TR(HR,"[]","--")
 Q $$CLRHR^W4HZTH(HR)
 ;
 ;
LINE2 ; --
 S PRMAIN=0
 N P1EZT,II,UR
 S UR=$S($D(N23):3,1:2)
 ;
 I UR=2,$D(@REF@(1)) Q
 ;
 S NP=NP+1,OK=0,ERMDP=0
 I $$NOPRINT(ST,UR) Q
 ;
 I $G(P1HZOP)="BIT" S ERMDP=2
 ;
 I UR=3,$G(PAR0) S PAR=PAR0
 ;
 I $L($G(PAR)),$$^W4EZAT(PAR) S PRMAIN=0 D  G:ERMDP=2 LN2 Q:ERMDP  G LINE21
 .I $$NOPCDEL(ST) S ERMDP=2 Q
 .N P1EZT I $$DD^W4EZT(PAR)!$G(@$$^W4PRM@("AINIFRAD")) S P1EZT=""
 .D DEFPRN(N2)
 ;
 D  G:ERMDP=2 LN2 Q:ERMDP  G LINE21
 .I UR=3,$G(@$$^W4PRM@("AINIFRAD"))&($G(DLT2)>20) S P1EZT=""
 .I $$NOPCDEL(ST) S ERMDP=2 Q
 .D:'ERMDP DEFPRN(N2)
 ;
LINE21 ;
 ;--------------------- AI -------------------------
 ;
PT D PCLT ; --- !!!! -- PRINT LINE
 ;
LN2 ;
 ;;I $$SETWASPRINT(REF,UR) Q
 ;;
 ;;I UR=3 D SUM3($G(@REF)) G LN21 ; --- LEV 3 ADDONS
 ;;
 ;;S COLP=$P(@($P(REF,",",1,2)_")"),"\",5)
 ;;N RF S RF=$G(@REF) N PAR S PAR=N2
 ;;
 ;;D:$$^W4MSD(NMB)!TAWMSL PLU3 S OK=1
 ;
LN21 ;
 Q
 ;
 ;
PCLT ;
 D BONSCR
 Q
 ;
NOPCDEL(ST) ;
 I $$QNT(ST)<0,'$G(P1PCBIT) Q 1
 I $$QNT(ST)<0,$G(P1PCBIT)<1,'$$PRMV($$HRT(ST)) Q 1
 ;;I '$$QNT(ST) Q 1  ; -- 20/10/20
 Q 0
 ;
CODTT3(ST) Q $P(ST,"\",4)
NMT3(ST) Q $P(ST,"\",2)
NMTT3(ST) Q $P(ST,"\",5)
MHT3(ST) Q $P(ST,"\",7)
HRT3(ST) Q $P(ST,"\",6)
QNT3(ST) Q $P(ST,"\",3)
 ;
 ;
LINE3 ;
 N N23,REF S N23=N2
 N ST
 S REF=TMPBG_"N1,N23,N3)",ST=$G(@REF)
 N PAR0 S PAR0=$P($G(@TMP@(N1)),"\")
 I $$CODP(ST)'="" S PAR=$$CODP(ST),COL0=$$QNT3(ST)
 N COL3 S COL3=$$QNT3(ST)
 ;
 I $$NOPRINT(ST,3) Q
 ;
 S CODP3=0
 ;
 I $$CODP(ST)'="" D  S FRPC=1,CODP3=1 D LINE2 S:$G(MDP) MDPMAIN1=MDP Q
 .S MDPMAIN1=""
 .S ST=$$NMT3(ST)_"\"_$$MHT3(ST)_"\"_COL0_"\"_$$HRT3(ST)_"\"_$P(ST,"\",8,25)
 .D SETHR3
 .Q:'$$^W4EZAT(PAR0)
 .
 .N STT S STT=$G(@TMP@(N1,N23,N3+1)) Q:STT=""
 ;
 ;--- PRINT ADDONS LEV 2
 N N2,PRUR S PRUR=2
 S N2=$$CODTT3(ST)
 ;
 S ST=$$NMTT3(ST)_"\"_$$MHT3(ST)_"\"_$G(COL3,1)_$$DOP^W4PIZZA($$QNT3(ST))_"\"_$$HRT3(ST)_"\"_$P(ST,"\",8,25)
 ;
 D SETHR3
 D LINE2
 Q
 ;
 ;
SETHR3 ;
 N REF2,ST2
 S REF2=TMPBG_"N1,N23)",ST2=$G(@REF)
 I '$$^W4DEFMN($P(ST,"\",6)),$$^W4DEFMN($P(ST2,"\",4)) D
 .S $P(ST,"\",6)=$P(ST2,"\",4)_" "_$P(ST,"\",6)
 Q
 ;
SUM3(ST) ;
 N PAR
 I $$CODP(ST)'="" Q
 S PAR="A-"_$$CODTT3(ST)
 S COL=$G(COL0),PRC=0,SUM=0 D PLT
 Q
 ;
 ;
BONSCR ;
 S SHB=$O(@$$^W4IBON@(P1DZ,BONTM,HZM,99999),-1)+1
 N REF1 S REF1=$P(REF,"(")_"("
 ;
 N J F J=1:1:$L(REF,",") D
 .N IND S IND=$P(REF,",",J)
 .I IND["(" S IND=$P(IND,"(",2)
 .I IND[")" S IND=$P(IND,")")
 .I J>1 S IND=$G(@IND)
 .I $E(IND)'="""" S IND=""""_IND_""""
 .I $E(IND)="""",$E(IND,$L(IND))'="," S IND=IND_","
 .S REF1=REF1_IND
 ;
 I $E(REF1,$L(REF1))="," S REF1=$E(REF1,1,$L(REF1)-1)
 S REF1=REF1_")"
 ;
 S @$$^W4IBON@(P1DZ,BONTM,HZM,SHB)=REF1
 Q
 ;
 ;
PLU D PLU^W4HZMPC
 Q
 ;
PLU2 ;
 D PLU2^W4HZMPC
 Q
 ;
 ;
PLU3 ;
 D PLU3^W4HZMPC
 Q
 ;
 ;
PLT ;
 D PLT^W4HZMPC
 Q
 ;
 ;
DEFPRN(PRT) ;
 N NOPC S NOPC=""
 D ^W4DEFPRN(HZM,PRT)
 Q
 ;
 ;
DEFMANA(CMT) ;
 S MANA=$$^W4DEFMN(CMT)
 Q
 ;
 ;
 ;
QNPIZZA(C) ;
 Q $$QNPZ^W4PIZZA(C)
 ;
 ;
SBR(HR) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("P1SBR")@(N)) Q:N=""  I $$SPA^%L1FRM(^(N))=$$SPA^%L1FRM(HR) S OK=1 Q
 Q OK
 ;
 ;
MYDEV(STAM) ;
 Q $$^W4MYDVN
 ;
 ;
NOPRINT(ST,UR) ;
 N NOMOD S NOMOD=$$NOMOD(ST)
 I NOMOD["@@"&'$D(P1HZMET)&'$G(DBL) Q 1
 I NOMOD["@@!" Q 1
 I NOMOD["@@@"&$G(P1HZMET)&'$G(DBL) Q 1
 I NOMOD["@@@"&$D(P1HZMET("ETEK"))&'$G(DBL) Q 1
 I NOMOD["@@+"&$G(DBL)&'$G(P1HZMET) Q 1
 I NOMOD["@@@+" Q 1
 Q 0
 ;
 ;
SETWASPRINT(REF,UR) ;
 N REFC S REFC=$G(@REF)
 N SMB S SMB=$$SMB(REFC)
 S UR=$G(UR)
 ;
 I $G(P1HZMET),'$G(DBL),$$NOMOD(REFC)["@@@" Q 1
 ;
 I $G(P1HZMET),'$D(P1HZMET("SHZM")),$$NOMOD(REFC,UR)'["@@!" D
 .D SETNOMOD(REF,"@@@"_SMB,UR)
 ;
 I $G(DBL),$G(LASTDBL),DBL=LASTDBL,$$NOMOD(REFC,UR)="@@" D SETNOMOD(REF,"@@+",UR)
 I $G(DBL),$G(LASTDBL),DBL=LASTDBL,$$NOMOD(REFC,UR)="@@@" D SETNOMOD(REF,"@@@+",UR)
 ;;W "REF="_REF_"  @REF="_@REF,!
 I $$NOMOD(REFC,UR)["@@" Q 1
 ;
 D SETNOMOD(REF,"@@"_$S($G(P1HZOP):"@",1:""),UR)
 Q 0
 ;
 ;
PRMANA(STAM) ;
 Q $$MANA^W4PRM
 ;
ERMDP2 ;
 S ERMDP=2
 Q
 ;
PRMV(HR) ;
 Q $$PRMV^W4HZPCFN(HR)
 ;
ATTN(STAM) ; 
 Q $$ATTN^W4HZPCFN(HR)  
 ;
KOTHZM(HZM,ORDTYPE) ;
 S ST="{"
 S ST=ST_$$RKV("OrderNo",HZM)_","
 N RESHET S RESHET=$G(@$$^W4PRM@("IBON","MAIN"))
 S ST=ST_$$RKV("Chain",RESHET)_","
 N STORE S STORE=$G(@$$^W4PRM@("IBON","STORE"))
 S ST=ST_$$RKV("Store",STORE)_","
 S ST=ST_$$RKV("Terminal",$$^W4MYDVN)_","
 S MKBL1=$$^W4NAME($$MKBL^W4HZMST(HZM))
 S ST=ST_$$RKV("Cashier",$$CLR(MKBL1),"H")_","
 S ST=ST_$$RKV("Date",$ZD($H,"MMDDYYYY"))_","
 S ST=ST_$$RKV("Time",$ZD($H,"246060"))_","
 N CUSTNM S CUSTNM=$$LKHNM^W4HZMST(HZM)
 I $$HZM^W4MSD(HZM),CUSTNM="" D
 .S CUSTNM=$$HRAED^W4HZMST(HZM)
 S CUSTNM=$$CLR(CUSTNM)
 S ST=ST_$$RKV("CustomerName",CUSTNM,"H")_","
 ;
 N PELE S PELE=$$PELE^W4HZMST(HZM)
 N NMB S NMB=$$NMB^W4HZMST(HZM)
 I PELE="" S PELE=$$PELE^W4L(NMB)
 I PELE="" S PELE=$$TEL^W4L(NMB)
 I $E(PELE,1,2)'="05",$E(NMB,1,2)="05" S PELE=NMB
 S ST=ST_$$RKV("CustomerPhone",PELE)_","
 ;
 ;;N DELHZ S DELHZ=$$^W4DEL(HZM)
 ;;N ORDTYPE S ORDTYPE=$S(DELHZ=HZM:2,DELHZ:3,$G(PRDEL):4,BG>1:5,1:1)
 ;
 S ST=ST_$$RKV("OrderType",ORDTYPE,"N")_","
 S ST=ST_$$RKV("Total",$$TSHL^W4HZMST(HZM),"N")_","
 N TAW S TAW=$S($$TAKEAWAY(HZM):"true",1:"false")
 I $$PAPJ^W4PRM,$$^W4KIOSKO(HZM) S TAW="false"
 S ST=ST_$$RKV("IsTakeAway",TAW,"B")_","
 N DLV S DLV=$S($$HZM^W4MSL(HZM)&(TAW="false"):"true",1:"false")
 I $$PAPJ^W4PRM,$$^W4KIOSKO(HZM) S DLV="false"
 S ST=ST_$$RKV("IsDelivery",DLV,"B")_", "
 I $$MDBYAD^W4PRM D REFORD(HZM)
 Q ST
 ;
RKV(NM,VL,PR) ;
 I $G(PR)="H" S VL=$$HB(VL)
 I $G(PR)="I" S VL=$P(VL,".")
 I $G(PR)'="N",$G(PR)'="B",$G(PR)'="I" S VL=""""_VL_""""
 Q """"_NM_""": "_VL
 ;
HB(VL) ;
 I '$D(TS0)!'$D(TS1) D ^%L1TS
 Q $TR($$INVH^%L1FRM(VL),TS0,TS1)
 ;
CLR(TX)
 Q $TR(TX,$$SMBS," ")
 ;
SMBS(STAM) ;
 Q "$%^&()<>/\[]{}?""':,"
 ;
ITHZM(RF) ;
 N (JB,RF,PREVMAIN,FIRSTMAIN,ADDS,HZM,BG,PRDEL)
 N A S A=$G(@RF)
 N IND
 S IND=$P($P(RF,"(",2),")")
 S STIT=""
 ;
 I $L(IND,",")=2 D
 .I ADDS S STIT=STIT_" ] "
 .S ADDS=0
 .
 .I 'FIRSTMAIN D
 ..N STIT2 S STIT2=$$SPA^%L1FRM(STIT)
 ..I $E(STIT2,$L(STIT2))'="," S STIT=STIT_" ,"
 ..S STIT=STIT_" "_$$MDF_" } ,"
 .
 .S PREVMAIN=1
 .S CD=$P(A,"\")
 .S NM=$P(A,"\",3)
 .D CDNM(CD)
 .S PRC=$P(A,"\",4)
 .S QN=$P(A,"\",5)
 .S TSF=$P(A,"\",6)
 .S SUM=$P(A,"\",7)
 .S HR=$P(A,"\",8)
 .S STIT=STIT_"{" D SETIT
 .I FIRSTMAIN S FIRSTMAIN=0
 ;
 I $L(IND,",")=3 D
 .S CD=$P(IND,",",3)
 .S:$E(CD)="""" CD=$E(CD,2,$L(CD)-1)
 .I PREVMAIN S STIT=STIT_" , ""SubItems"": ["
 .S NM=$P(A,"\")
 .D CDNM(CD)
 .S PRC=$P(A,"\",2)
 .S QN=$P(A,"\",3)
 .S HR=$P(A,"\",4)
 .I ADDS S STIT=STIT_", "
 .S STIT=STIT_"{" D SETIT S STIT=STIT_"}"
 .S PREVMAIN=0,ADDS=1
 ;
 I $L(IND,",")=4 D
 .I PREVMAIN S STIT=STIT_" , ""SubItems"": [" S PREVMAIN=0
 .I $P(A,"\") D
 ..S CD=$P(A,"\")
 ..S:$E(CD)="""" CD=$E(CD,2,$L(CD)-1)
 ..S NM=$P(A,"\",2)
 ..D CDNM(CD)
 ..S QN=$P(A,"\",3)
 ..S PRC=$P(A,"\",7)
 ..S HR=$P(A,"\",6)
 ..I ADDS S STIT=STIT_", "
 ..S STIT=STIT_" { " D SETIT S STIT=STIT_" } "
 ..S ADDS=1
 .
 .I $P(A,"\",4) D
 ..S CD=$P(A,"\",4)
 ..S:$E(CD)="""" CD=$E(CD,2,$L(CD)-1)
 ..S NM=$P(A,"\",5)
 ..D CDNM(CD)
 ..S QN=$P(A,"\",3)
 ..S PRC=$P(A,"\",7)
 ..S HR=$P(A,"\",6)
 ..I ADDS S STIT=STIT_", "
 ..S STIT=STIT_" { " D SETIT S STIT=STIT_" } "
 ;
 Q STIT
 ;
 ;
SETIT ;
 S STIT=STIT_$$RKV("Code",CD)_", " 
 ;;I NM["""" S NM=$$RPL^%L1FRM(NM,"""","\""")
 S NM=$$CLR(NM)
 N DELHZ S DELHZ=$$^W4DEL(HZM)
 N DATCB S DATCB=$$DATCB^W4HZMST(HZM)
 N TYP S TYP=$S(DELHZ=HZM:2,DELHZ:3,QN<0:4,BG>1:5,1:1)
 S STIT=STIT_$$RKV("Type",TYP,"N")_", "
 S STIT=STIT_$$RKV("Name",NM,"H")_", "
 ;
 S HR=$$^W4CLRMN(HR)
 S HR=$$^W4CLRMVC(HR)
 S HR=$$RPL^%L1FRM(HR,"[ ","-")
 S HR=$$RPL^%L1FRM(HR," ]","-")
 S HR=$$CLR(HR)
 ;
 S STIT=STIT_$$RKV("Message",HR,"H")_" ,"
 ;
 N QNPZ S QNPZ=""
 I QN["|" S QNPZ=$P(QN,"|",2),QN=$P(QN,"|")
 E  I QN[":" S QNPZ=$P(QN,":",2),QN=$P(QN,":")
 S STIT=STIT_$$RKV("Quantity",QN,"I")_", "
 S STIT=STIT_$$RKV("Price",PRC,"N")_", "
 S STIT=STIT_$$RKV("TotalPrice",QN*PRC,"N")
 I $L(QNPZ) S STIT=STIT_" ,"_$$RKV("IconId",QNPZ)
 Q
 ;
MDF(STAM) ; 
 Q " ""Modifiers"":[]"
 ;
CDNM(CD) ;
 I $$CDNM^W4MDBPC,CD D
 .N TX S TX=$$SPA^%L1FRM($$SHEM^W4P(CD))
 .I $L(TX) S NM=TX
 Q 
 ;
REFORD(HZM) ; 
 N REFORD
 S REFORD=$$WEB^W3MAIN
 I $E(REFORD,$L(REFORD))'="/" S REFORD=REFORD_"/"
 S REFORD=REFORD_"w4mdbpc.jsp?ORD="_HZM
 S REFORDOBJ="{""orderDone"":"""_REFORD_"""}"
 S ST=ST_"""WebHooks"":"_REFORDOBJ_", "
 Q
 ;
TAKEAWAY(HZM) ; 
 I $$TAKEAWAY^W4HZMST(HZM) Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
