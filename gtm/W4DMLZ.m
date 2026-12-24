W4DMLZ ; DOCH MELZARIM [ 24.04.24 13:21 ] [ 22.02.24 13:43 ] [ 06.04.22 14:38 ] 
 N (JB,%ARG,%REM,P1B) D ^W4IN
 Q:$G(%ARG("SHOW"))=0
 I $G(%ARG("SORT")) G S
 D B
S D SHOW
 Q
 ;
 ;
B D VRM,TEMP K @VRM,@TEMP
  ; INPUT : DAT1,DAT2,MESHAA,ADSHAA
  ; SGR=1 - LEFI PRITIM, 2 -KASPI
TV ;
 D ^%W1ARG
 S (MESUGS1,ADSUGS1)=""
 I '$G(MESUGS),'$G(ADSUGS) S MESUGS="",ADSUGS=""
 I '$TR($G(MESHAA),":",""),'$TR($G(ADSHAA),":","") S MESHAA="",ADSHAA=""
 S D1=$$^%L1DC(DAT1,3)
 S D2=$$^%L1DC(DAT2,3)
 K @VRM N HZM1 S HZM1="",HZM0="" ; HZM0 - FIRST ORDER AFTER Z .
 ;
 I $D(P1TIPMZ) S SGR=2
 N VRM D VRM
 N TEMP D TEMP
 ;
 S D=D1-1 F  S D=$O(@$$^W4REF@(D)) Q:D=""  Q:D>D2  D
 .S HZM="" F  S HZM=$O(@$$^W4REF@(D,HZM)) Q:HZM=""  I HZM?1N.N D
 ..
 ..I $D(P1TIPMZ),@$$^W4REF@(D,HZM)["^",D1=D2 D  Q
 ...K @VRM S HZM0=HZM+1
 ..
 ..I $$^W4CLOSE(HZM) S HZM1=HZM
 ..
 ..Q:'($D(@$$^W4ORD@(HZM))#2)
 ..Q:$$MSL^W4HZMST(HZM)
 ..I $G(%ARG("SUGHZ"))=1,$$^W4CLOSE(HZM) Q
 ..I $G(%ARG("SUGHZ"))=2,'$$^W4CLOSE(HZM) Q
 ..
 ..D GA^%L1SCREF(HZSCR,$$^W4ORD_"(HZM)") S:MKBL="" MKBL="???"
 ..;
 ..I $G(MESUGS)!$G(ADSUGS),$G(NMB) S SUGS=$$SUGL^W4L(NMB) I SUGS<MESUGS!(SUGS>ADSUGS) Q
 ..;
 ..N OKS S OKS=0
 ..I MESHAA'="00:00"!(ADSHAA'="24:00") D  Q:'OKS
 ...S MESHAA=MESHAA+$J($P(MESHAA,":",2)/60,2,2)
 ...S ADSHAA=ADSHAA+$J($P(ADSHAA,":",2)/60,2,2)
 ...I MESHAA>ADSHAA S ADSHAA=ADSHAA+24
 ...I MESHAA<$$ENDZ^W4SHAA,ADSHAA'>$$ENDZ^W4SHAA S MESHAA=MESHAA+24,ADSHAA=ADSHAA+24
 ...I ADSHAA<$$ENDZ^W4SHAA S ADSHAA=ADSHAA+24
 ...N SHAA1 S SHAA1=$$^W4SHAA(HZM)
 ...;
 ...I SHAA1<MESHAA!(SHAA1'<ADSHAA) Q
 ...S OKS=1
 ..
 ..S MLZP=$$MLZP(HZM) Q:MLZP=""
 ..
 ..D
 ...S @VRM@(MLZP,"PDNHB")=$G(@$$^W4MAIN("VRM")@(MLZP,"PDNHB"))+SHUL+SHULA-$S('$$TIPPD:TIP,1:0)
 ...S @VRM@(MLZP,"PDNHBA")=$G(@VRM@(MLZP,"PDNHBA"))+SHULA
 ...I $G(SGR)=1 S (DMSH,TIP,HNH)=0 ;---- DOCH LEFI PRITIM
 ...S ^("SHER")=$G(@VRM@(MLZP,"SHER"))+DMSH
 ...S ^("TIP")=$G(@VRM@(MLZP,"TIP"))+TIP
 ...S ^("HNH")=$G(@VRM@(MLZP,"HNH"))+HNH
 ...S @VRM@(MLZP,"CIBHN")=$G(@VRM@(MLZP,"CIBHN"))+$G(@$$^W4ORD@(HZM,"CIBHN"))
 ..;
 ..S SOAD=$$SOAD^W4SOAD(SOAD,TSHL,$G(NMB))
 ..S:TSHL+HNH ^("SOAD")=$G(@VRM@(MLZP,"SOAD"))+SOAD
 ..
 ..S ^("HZM")=$G(@VRM@(MLZP,"HZM"))+$S(TSHL>0:1,TSHL<0:-1,1:0)
 ..
 ..I $G(SGR)'=1 S @VRM@(MLZP,"HZMN",HZM)=""
 ..I $G(SGR)=1 D  ; LEFI PRITIM
 ...N N S N="" F  S N=$O(@$$^W4GL("P1MLZ")@(HZM,N)) Q:N=""  D
 ....S @VRM@(N,"HZMN",HZM)=""
 ..
 ..
 ..D  ;------------------------------ > PDN,BTL
 ...
 ...I $G(SGR)'=1 S ^("PDN")=$G(@VRM@(MLZP,"PDN"))+TSHL
 ...
 ...I $G(SGR)=1 D  ;-- PRITIM -- HISHUV PIDYON
 ....;;Q:'$$^W4CLOSE(HZM)
 ....S ^("PDN")=$G(@VRM@(MLZP,"PDN"))+DMSH
 ....S ^("PDN")=$G(@VRM@(MLZP,"PDN"))-HNH
 ....N N,N1,TS
 ....S N="" F  S N=$O(@$$^W4GL("P1MLZ")@(HZM,N)) Q:N=""  D  ; N - MELZAR
 .....S N1="",TS=0,HNHP=0
 .....F  S N1=$O(@$$^W4GL("P1MLZ")@(HZM,N,N1)) Q:N1=""  D  ; N1 -- PARIT
 ......S TS=TS+$P(^(N1),"*",2),HNHP=HNHP+$P(^(N1),"*",4)
 .....S ^("PDN")=$G(@VRM@(N,"PDN"))+TS-HNHP
 ...
 ...S BTL=0
 ...I '$G(@$$^W4PRM@("MLZ")) D  Q  ;------ HISHUV BITULIM IF WAITER PROTECTION
 ....N I F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .....Q:$$AVAR^W4HZMST(HZM,I)  ; -- LO LEHASHEV BITULEY HAAVARA
 .....N SUMST S SUMST=$$SUM^W4HZMST(HZM,I)
 .....N PARST S PARST=$$PAR^W4HZMST(HZM,I)
 .....I SUMST<0 S BTL=BTL+(-SUMST)
 ....S ^("BTL")=$G(@VRM@(MLZP,"BTL"))+BTL
 ...
 ...;---------- HISHUV BITULIM - NO WAITER PROTECTION
 ...N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"BIT",N)) Q:N=""  D  ;
 ....S BTL=0
 ....N MZ S MZ=$P(^(N),"*",2) ; -- MELZAR
 ....I $$SUM^W4HZMST(HZM,N)<0,$$PAR^W4HZMST(HZM,N)'["%" D
 .....Q:$$AVAR^W4HZMST(HZM,N)
 .....S BTL=-$$SUM^W4HZMST(HZM,N)
 .....I $$PAR^W4HZMST(HZM,N+1)["%" S BTL=BTL+(-$$SUM^W4HZMST(HZM,N+1))
 ....I 'MZ,$G(MKBL) S MZ=MKBL
 ....I $D(P1HY) S MZ=$$MLZY(HZM)
 ....I $G(@$$^W4PRM@("BITA")),$$TSHL^W4HZMST(HZM)'<0,'$D(P1B) Q  ; BITA - LEHAZIG RAK BITULEY HAZMANOT SHE BUTLU; P1B - CALL FROM ^P1B
 ....I MZ S ^("BTL")=$G(@VRM@(MZ,"BTL"))+BTL
 .
 .Q:$D(P1TIPDAY)
 .Q:$G(@$$^W4PRM@("TIPMZM"))  ;
 .
 .S SY=1
 .I '$D(P1TIPMZ)&'$D(SGIRATJOM)!$G(@$$^W4PRM@("TIPMZM")) D
 ..N J S J=D_"^" F  S J=$O(@$$^W4GL("TIPMZ")@(J)) Q:J=""  Q:$P(J,"^")'=D  D
 ...I $G(^(J))["?" S SY=SY+1
 ...N N1 S N1="" F  S N1=$O(@$$^W4GL("TIPMZ")@(J,N1)) Q:N1=""  D  ;-- N1 - MELZAR
 ....N N11 S N11=N1
 ....I $D(P1HY) S N1=$$MLZY1(D,SY)
 ....Q:'$$ALL
 ....S @VRM@(N11,"TIP")=$G(@VRM@(N11,"TIP"))+$G(@$$^W4GL("TIPMZ")@(J,N11))
 ;
 I $G(SGR)=1 D  ; -- HISHUV MISP SOADIM LEFI KAMUT PRITIM
 .N N,HZ,MLZP,I,SMLZ,SD
 .S N="" F  S N=$O(@VRM@(N)) Q:N=""  D  ; -- N - MELZAR
 ..K @VRM@(N,"SOAD")
 ..S HZ="",I=0
 ..F  S HZ=$O(@VRM@(N,"HZMN",HZ)) Q:HZ=""  D  S I=I+(SD/$S('SMLZ:1,1:SMLZ))
 ...S SD=$$SOAD^W4HZMST(HZ)
 ...N N1 S N1="",SMLZ=0
 ...F  S N1=$O(@$$^W4GL("P1MLZ")@(HZ,N1)) Q:N1=""  S SMLZ=SMLZ+1 ; - K-VO PAR-V
 ..S @VRM@(N,"SOAD")=$J(I,2,2)
 ;
 Q:$D(P1TIPDAY)
 ;
 I $D(P1TIPMZ),D1=D2 D  G Z2 ;---------- HISHUV ZIKUIM LE DOH TIPIM BE MEZUMAN
 .N DAT S DAT=$$^%L1DC($$^%L1DC(D1,1),2)
 .N N,A S N="" F  S N=$O(@$$^W4GL("TOT")@(DAT,"MIN3",1,N)) Q:N=""  Q:N'?5N  D
 ..S A=$G(^(N)) S ^("ZIC")=$G(@VRM@(N,"ZIC"))+A
 ;
 ;------------------------------------ HISHSUV ZICUIM RAGIL
 S N="" F  S N=$O(@$$^W4GL("P1TZ")@(N)) Q:N=""  D GA^%L1SCREF("P1TZ",$$^W4GL("P1TZ")_"(N)") D
 .I DZ'<D1,DZ'>D2,MLZ D
 ..I $G(NMB),$L(NMB)<4,$G(MESUGS)!$G(ADSUGS),$$SUGS^W4L(NMB)<MESUGS!($$SUGS^W4L(NMB)>ADSUGS) Q
  ..S:CA<0 CA=-CA
 ..S ^("ZIC")=$G(@VRM@(MLZ,"ZIC"))+(MZM+CHK+CA+$G(ASR)+$G(TL))
 ..S @VRM@(MLZ,"TZ",N)="" ; N - NOM TEUD ZIC
 ;
 ;------------------------------------ HORADAT ZICUIM
Z2 I $G(SGR)'=1 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S ^("PDN")=$G(@VRM@(N,"PDN"))-$G(^("ZIC"))
 .S ^("PDNHB")=$G(@VRM@(N,"PDNHB"))-$G(^("ZIC"))
 ;
 S I=0,N="" K @TEMP
 ;
 S (SUMPD,SUMSHR,SUMTIP,SUMBIT,SUMSD,SUMHZ,SUMZIC,SUMHN,SUMHNCB)=0
 ;
 ;----------------------- SIKUMIM LEFI KOL MELZARIM ---
 ;
 F  S N=$O(@VRM@(N)) Q:N=""  D
 .N TIP S TIP=+$G(@VRM@(N,"TIP"))
 .S SUMPD=SUMPD+$G(@VRM@(N,"PDN"))+$S($$TIPPD:TIP,1:0)
 .S SUMSHR=SUMSHR+$G(@VRM@(N,"SHER"))
 .S SUMTIP=SUMTIP+TIP
 .S SUMHN=SUMHN+$G(@VRM@(N,"HNH"))-$G(^("CIBHN"))
 .S SUMSD=SUMSD+$G(@VRM@(N,"SOAD"))
 .S SUMHZ=SUMHZ+$G(@VRM@(N,"HZM"))
 .S SUMBIT=SUMBIT+$G(@VRM@(N,"BTL"))
 .S SUMZIC=SUMZIC+$G(@VRM@(N,"ZIC"))
 .S SUMHNCB=SUMHNCB+$G(@VRM@(N,"CIBHN"))
 ;
 D TEMP
 I $G(SGR)=1 G Z3
 ;
 I $D(P1TIPMZ) D  Q  ;---- DOCH MELZARIM IF CALL FROM TIPIM B MEZUMAN
 .K @VRM@("TIPMZ")
 .N LNZ S LNZ=LASTZ ; ?
 .I $D(@$$^W4GL("TIPMZ")@(LNZ)) D
 ..S N="" F  S N=$O(@$$^W4GL("TIPMZ")@(LNZ,N)) Q:N=""  D
 ...S @VRM@(N,"TIPMZ")=$G(@$$^W4GL("TIPMZ")@(LNZ,N))
 .
 .F  S N=$O(@VRM@(N)) Q:N=""  D
 ..S I=I+1 S TIP=$G(^(N,"TIP"))
 ..S @TEMP@(I)=N_"\"_$$^W4NAME(N)_"\"
 ..S @TEMP(I)=@TEMP(I)_($G(@VRM@(N,"PDN"))+TIP)_"\"
 ..S @TEMP@(I)=@TEMP@(I)_"\"_$G(@VRM@(N,"SHER"))_"\"_TIP_"\"
 ..S @TEMP@(I)=@TEMP@(I)_+$G(@VRM@("TIPMZ"))_"\"_(TIP+$G(^("TIPMZ")))
 ;
 ;
Z3 ;---------------------- DOCH MELZARIM ----------------
 ; 1   2     3   4   5  6    7   8   9   10   11    12
 ;MLZ\NAME\SHER\BTL\HNH\ZIC\TIP\PDN\SOAD\HZM\PDNHB\HNHCIB
 ;
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .N PDN S PDN=$G(@VRM@(N,"PDN"))+$S($$TIPPD:$G(@VRM@(N,"TIP")),1:0)
 .I $G(SGR)=2,'$D(P1JOM) S PDN=$G(@VRM@(N,"PDNHB"))
 .N J,OK S OK=0 S:PDN OK=1
 .I 'OK F J="SHER","BTL","HNH","ZIC","HZM","SOAD","TIP","PDNHB" D
DD ..I $G(@VRM@(N,J)) S OK=1
 .Q:'OK
 .S I=I+1 S @TEMP@(I)=N_"\"_$$^W4NAME(N)_"\"
 .I '$$MTAW S @TEMP@(I)=@TEMP@(I)_$G(@VRM@(N,"SHER"))_"\"
 .S @TEMP@(I)=@TEMP@(I)_$G(@VRM@(N,"BTL"))_"\"
 .S @TEMP@(I)=@TEMP@(I)_($G(@VRM@(N,"HNH"))-$G(^("CIBHN")))_"\"
 .S @TEMP@(I)=@TEMP@(I)_$G(@VRM@(N,"ZIC"))_"\"
 .I '$$MTAW S @TEMP@(I)=@TEMP@(I)_$G(@VRM@(N,"TIP"))_"\"
 .S @TEMP@(I)=@TEMP@(I)_PDN_"\"
 .I '$$MTAW S @TEMP@(I)=@TEMP@(I)_$G(@VRM@(N,"SOAD"))_"\"
 .S @TEMP@(I)=@TEMP@(I)_$G(@VRM@(N,"HZM"))_"\"
 .S @TEMP@(I)=@TEMP@(I)_$G(@VRM@(N,"PDNHB"))_"\"_$G(^("CIBHN"))_"\@@"
 ;
 Q:$D(P1JOM)
 ;
 I SUMSD S SOADMZ=$J(SUMPD/SUMSD,2,2)
 ;
 D S4B
 ;
END K @TEMP,@VRM
 Q
 ;
 ;
MSP0 ;
 N PDN,SOAD,MSOAD
 S PDN=$P(@$$^W4MAIN("TEMP")@(SH),"\",8)
 S SOAD=$P(^(SH),"\",9) Q:'SOAD
 S MSOAD=$J(PDN/SOAD,2,2)
 Q
 ;
 ;
S4B ;
 K %S4B N I
 ;
 S %S4B("FIX")=2,%S4B("LEFT")=4
 S %S4B("VGR1")=4,%S4B("NOEXP")="",%S4B("INV")=""
 S %S4B("NGR1")=20
 ;           ; 1   2    3    4   5   6    7   8   9   10  11   12
 N MC1 S MC1="MLZ\NAME\SHER\BTL\HNH\ZIC\TIP\PDN\SOAD\HZM\PDNHB\CIBHN"
 I $$MTAW S MC1="MLZ\NAME\BTL\HNH\ZIC\PDN\HZM\PDNHB\CIBHN"
 ;
 N MC2,MC2SUM S MC2="MLZ\NAME\HZM\PDN\SOAD\AVR\TIP\ZIC\BTL\HNH\CIBHN"
 I $$MTAW S MC2="MLZ\NAME\HZM\PDN\AVR\ZIC\BTL\HNH\CIBHN"
 ;
 S MC2SUM="\SUMHZM\SUMPD\SUMSD\\SUMTIP\SUMZIC\SUMBT\SUMHN\SUMHBCB"
 ;
 D S4GB
 ;
 K @S4B F I=1:1 Q:'$D(@TEMP@(I))  D
 .N T,T1 S T=$G(@TEMP@(I)),T1=""
 .D SET^%L1FRM(T,MC1,"\","T1",MC2,"\") ; --- T --> T1
 .;
 .I '$$MTAW D
 ..S $P(T1,"\",6)=$S($P(T1,"\",5):$J($P(T1,"\",4)/$P(T1,"\",5),2,2),1:"")
 ..F J=1,2,3,5 S $P(@S4B@(I),"\",J)=$P(T1,"\",J)
 ..F J=4,6:1:11 S $P(@S4B@(I),"\",J)=$J($P(T1,"\",J),2,2)
 ..I $G(@$$^W4PRM@("COEF")) D
 ...S $P(@S4B@(I),"\",7)=$J($P(@S4B@(I),"\",7)*@$$^W4PRM@("COEF"),2,2)
 .
 .I $$MTAW D
 ..S $P(T1,"\",5)=$S($P(T1,"\",3):$J($P(T1,"\",4)/$P(T1,"\",3),2,2),1:"")
 ..F J=1,2,3 S $P(@S4B@(I),"\",J)=$P(T1,"\",J)
 ..F J=4:1:9 S $P(@S4B@(I),"\",J)=$J($P(T1,"\",J),2,2)
 ;
 ;-------------- SICUMIM
 D SUM4B
 ;
 I $G(@$$^W4PRM@("COEF")) S SUMSHR=$J($G(SUMSHR)*@$$^W4PRM@("COEF"),2,2)
 ;
 S @SUM4B="\\"_SUMHZ_"\"_$J(SUMPD,2,2)
 ;
 I '$$MTAW D
 .S @SUM4B=@SUM4B_"\"_$S($G(SGR)=1:"",1:SUMSD)
 .S @SUM4B=@SUM4B_"\"_$S($G(SGR)=1!'SUMSD:"",1:$J(SUMPD/SUMSD,2,2))
 .S @SUM4B=@SUM4B_"\"_$J(SUMTIP,2,2)
 ;
 I $$MTAW S @SUM4B=@SUM4B_"\"_$S($G(SGR)=1!'SUMHZ:"",1:$J(SUMPD/SUMHZ,2,2))
 ;
 S @SUM4B=@SUM4B_"\"_$J(SUMZIC,2,2)
 S @SUM4B=@SUM4B_"\"_$J(SUMBIT,2,2)
 S @SUM4B=@SUM4B_"\"_$J(SUMHN,2,2)_"\"_$J(SUMHNCB,2,2)
 ;
 D S4BPRM
 ;
 Q
 ;
 ;
T(S) ;
 Q $P(S,":")*60+$P(S,":",2)
 ;
SUM(HZM,MLZ) ;
 S SUM=0
 N N S N="" F  S N=$O(@$$^W4GL("P1MLZ")@(HZM,MLZ,N)) Q:N=""  D
 .S SUM=SUM+$P(^(N),"*",2)-$P(^(N),"*",4)
 Q
 ;
MLZP(HZM) ;
 I $D(P1HY) S MLZP=$$MLZY(HZM) Q MLZP
 N MKBL S MKBL=$$MKBL^W4HZMST(HZM)
 S MLZP=MKBL
 I $G(@$$^W4PRM@("MLZ")),$G(@$$^W4GL("P1MLZ")@(HZM)),$G(@$$^W4PRM@("LAST")),$G(SGR)=2 S MLZP=@$$^W4GL("P1MLZ")@(HZM)
 Q MLZP
 ;
MLZY(HZM) ;
 N DT,MLZY,HZMY S DT=$$^%L1DC($$DATK^W4HZMST(HZM),3)
 I '$D(@$$^W4GL("P1HY")@(DT)) S MLZY="99999" Q MLZY
 I $D(@$$^W4GL("P1HY")@(DT,HZM)) S MLZY=^(HZM) Q MLZY
 S HZMY=$O(@$$^W4GL("P1HY")@(DT,HZM),-1) I HZMY="" Q "99999"
 S MLZY=@$$^W4GL("P1HY")@(DT,HZMY)
 Q MLZY
 ;
MLZY1(DT,SY) ;
 S MLZY=99999
 N N,Y S N="",Y=0
 F  S N=$O(@$$^W4GL("P1HY")@(DT,N)) Q:N=""  D  Q:Y=SY
 .S Y=Y+1 I Y=SY S MLZY=$G(@$$^W4GL("P1HY")@(DT,N))
 Q MLZY
 ;
TIPPD(STAM) ;
 Q $$^W4TIPPD
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
TEMP ;
 S TEMP=$$^W4MAIN("TEMP")
 Q
 ;
SUM4B ;
 S SUM4B=$$BG^W4MAIN("S4B")_"99999)"
 Q
S4GB ;
 S S4B=$$^W4MAIN("S4B")
 Q
MTAW(STAM) ;
 Q $$MTAW^W4MTAW
 ;
ALL(STAM) ;
 I '$G(MESUGS),'$G(ADSUGS),'$G(MESHAA),'$G(ADSHAA) Q 1
 Q 0
 ;
SHOW ; 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 S %SCRN="W4DMLZ"
 I $$MTAW S %SCRN="W4DCSR"
 D S4BPRM
 W "<div dir="""_$$^%W1DIR_""" "_$$INV^%W1ALIGN_" >"
 W $$^%W1DICT("SORT")_$$NBSP^%L1FRM(2)
 W "<select id=""sort"" onChange=""ChangeSort('"_%SCRN_"')"">",!
  N PRM S PRM=%S4B("PRM")
  N K S K=0
  F I=$L(PRM,"|")-1:-1:2 D
  .S K=K+1
  .W "<option value="""_(I-1)_""" "
  .I $G(%ARG("SORT")),%ARG("SORT")=K W " selected=""selected"" "
  .W ">"_$$H2U^%L1FRM($P(PRM,"|",I))_"</option>",!
 W "</select>",!
 W $$NBSP^%L1FRM(1)
 W "</div>",!
 ;
 S S4B=""
 D PC^W4DMANY
 Q
 ;
S4BPRM ;
 S %S4B("PRM")="|'SODEXO' zegpd| zegpd| milehia |miekif|mitih|creql rvenn| micreq | zexikn |zepnfd|  xvln my  |xvln 'qn|"
 I $D(P1HY) S %S4B("PRM")="|'SODEXO' zegpd|  zegpd | milehia|  zexiy |creql rvenn|micreq|dtwd+oeict|  mitih  | miekif |zepnfd|  y""ng` my  |y""ng` 'qn|"
 I $$MTAW D
 .S %S4B("PRM")="| zegpd | milehia | miekif | oeaygl rvenn | zexikn | zepeayg| (z)i`tew my  |(z)i`tew 'qn|"
 S %S4B("PRINT")="",%S4B("VIEW")=""
 ;
 S %S4B("RG",2)="H"
 S %S4B("VRB","SGR")=$G(%ARG("SGR"))
 K %S4BO
Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
