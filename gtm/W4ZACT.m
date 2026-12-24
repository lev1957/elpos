W4ZACT(JB,P1DZ,DVN) ; [ 20.12.26 13:32 ] [ 17.12.26 01:27 ] [ 30.07.26 10:07 ] 
 N (JB,P1DZ,%ARG)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S @$$^W4GL("w4zact")=$ZD($H,"DD.MM.YY  24:60")_"\"_JB_"\"_$G(DVN)
 ;
 D ZACTIONS
 D CLEARALL^W4KLFL
 D CLRGL
 D CLEARJSP^W4JOB(JB)
 D CLRTRCKR
 I $G(@$$^W4PRM@("TIKITRAZ")) D TIKITRA^W4JOB(JB)
 I '$D(@$$^W4GL("W4INPI")) D DIR^W4MLREST
 ;---- 04/05/22
 N DT S DT=P1DZ
 F  S DT=$O(@$$^W4REF@(DT)) Q:DT=""  D
 .N HZ S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..D PUT^W4HZMST(HZ,"DATK",$ZD(DT,"DD.MM.YY"))
 ;
 I $$SUPER^W3PRM D CP2ML
 K ^|$$^W3MAIN|devp
 ;
 D CLRFLAGZ
 K @$$^W4GL("w4zact")
 Q
 ;
 ;
ZACTIONS ;
 I $$MYCHECK^W4PRM D
 .K @$$WTR^WMCGL
 .K @$$GT^WMCGL
 .K @$$CL2HZ^WMCGL
 .K @$$PY^WMCGL
 ;
 N NZ S NZ=$G(@$$^W4GL("Z"))
 ;
 I $$MAILZ^W4PRM D ^W4MAILZ(JB,P1DZ)
 I $$MLYHUZ^W4PRM D ^W4MLYHUZ(JB,P1DZ,P1DZ)
 I $$RSTGO^W4PRM D ^W4RSTGSN(JB,P1DZ)
 I $$ZSTR^W4PRM D ^W4ZSTR(JB,P1DZ,NZ)
 I $$MMOUT^W4PRM D ^W4MAILMS(JB,P1DZ)
 ;
 I $$GAP^W4PRM!$G(@$$^W4PRM@("SNDZ2SRV")) N AMER S AMER=1 D SNDGAP(P1DZ)
 ;
 I $$SNDOUT^W4PRM D  ; -- WAS SNDOUT^W4PRM=2
 .D ^W4MRKMAN(JB,P1DZ,P1DZ)
 ;
 I $G(@$$^W4PRM@("W4SNOU1")) D ^W4SNOU1(JB,P1DZ,P1DZ) ;
 ;
 I $$^W4CIBLKH D SETUP^WCSETUP
 N A
 I $$IT4WEB^W4PRM,$G(@$$^W4PRM@("IT4WEB","Z")) S %ARG("RCVMENU")=1 S A=$$^W3ASKIT
 ;
 D CLRVIP
 K @$$^W4GL("W3TRM")
 ;
 D PARMH(P1DZ)
 Q
 ;
 ;
CLRGL ;
 N JB0 S JB0=$P(JB,".") N JB S JB=JB0
 K ^[$$^W3MAIN]TMPMLZ(JB),^[$$^W3MAIN]TMPS(JB)
 K ^[$$^W3MAIN]TMPASKA
 K @$$^W4TMPORD
 K ^PARCAT
 K ^TMPMLPAR
 K ^TMPMLI
 K ^TMPPARI
 K ^TMPPAR
 K ^TMPWRD
 K @$$^W4MAIN("S111")
 K @$$^W4MAIN("TMPS111")
 ;
 N N S N="" F  S N=$O(@$$^W4GL("W4IBON")@(N)) Q:N=""  I N<($H-10) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("TMPBISA")@(N)) Q:N=""  I N<($H-10) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4RSTGPR")@(N)) Q:N=""  I N<($H-90) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4RSTGPW")@(N)) Q:N=""  I N<($H-90) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4EMP")@(N)) Q:N=""  I N<($H-10) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4TRCKPR")@(N)) Q:N=""  I N<($H-30) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4EMVNPR")@(N)) Q:N=""  I N<($H-30) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W3ASKDUP")@(N)) Q:N=""  I N<($H-10) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W3CLRGL")@(N)) Q:N=""  I N<($H-10) K ^(N)
 ;
 N N S N="" F  S N=$O(@$$^W4GL("L1FTP")@(N)) Q:N=""  I N<($H-10) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("LV")@(N)) Q:N=""  I N<($H-60) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4TVORD")@(N)) Q:N=""  I N<($H-90) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4TVPR")@(N)) Q:N=""  I N<($H-90) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("WQPROT")@(N)) Q:N=""  I N<($H-30) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4MSDSTA")@(N)) Q:N=""  I N<($H-50) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4MSLSTA")@(N)) Q:N=""  I N<($H-50) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W4RDRSTG")@(N)) Q:N=""  I N<($H-90) K ^(N)
 N N S N="" F  S N=$O(@$$^W4GL("W1SsID")@(N)) Q:N=""  D
 .N A,D S A=$G(^(N)),D=$P(A,"*",4) I D<($H-30) K ^(N)
 ;
 N N S N="" F  S N=$O(@$$^W4GL("WCGP")@(N)) Q:N=""  D
 .I N<($H-90) K ^(N)
 K @$$^W4MAIN("TMPS111")
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRM1")
 K @$$^W4MAIN("TEMP")
 K @$$^W4MAIN("TMP")
 ;
 Q
 ;
 ;
CP2ML ;
 I '$D(@$$^W4GL("MLDEP")) D
 .M @$$^W4GL("MLDEP")=@$$^W4GL("DEP")
 ;
 I '$D(@$$^W4GL("MLSUGP")) D
 .N N S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 ..S @$$^W4GL("MLSUGP")@(N)=$G(@$$^W4GL("PARSUG")@(N))
 ..S $P(@$$^W4GL("MLSUGP")@(N,1),"\")=$P($G(@$$^W4GL("PARSUG")@(N,1)),"\")
 Q
 ;
CLRFLAGZ ;
 K @$$^W4GL("FLAG")@("Z")
 Q
 ;
CLRVIP ;
 N GLDEV S GLDEV=$$^W4DEV
 N N,IP S N="" F  S N=$O(@GLDEV@(N)) Q:N=""  D
 .S IP=$G(^(N))
 .I $G(^(N,"H"))="VIP" D
 ..K @$$^W4PLUK@(N)
 ..K @GLDEV@(N)
 ..I IP K @$$^W4DEVI@(IP)
 Q
 ;
 ;
CLRTRCKR ; 
 ZSY "find "_$ZDIR_" -name 'mumps.mjl_2*' -mtime +12 -exec rm {} \; 2> /dev/null"
 ;
 ZSY "find /tmp -maxdepth 1 -name 'tmp*' -type f -mtime +0 -delete"
 ZSY "find /tmp -maxdepth 1 -name 'fl*' -type f -mtime +0 -delete"
 ZSY "find /tmp -maxdepth 1 -name 'rstg*' -type f -mtime +60 -delete"
 ZSY "find /tmp -maxdepth 1 -name 'emv*' -type f -mtime +10 -delete"
 ZSY "find /tmp -maxdepth 1 -name 'tv*' -type f -mtime +1 -delete"
 ;
 ZSY "rm "_$ZDIR_"1/tmp/tmpfdb*"
 N CMD S CMD="find "_$ZDIR_"1/tmp -maxdepth 1 -mtime +0 -type f -name 'tmp*' -delete 2>/dev/null"
 ZSY CMD
 N CMD S CMD="find "_$$WEBL^W3MAIN_" -maxdepth 1 -mtime +10 -type f -name 'OVTFK*' -delete 2>/dev/null"
 ZSY CMD
 N CMD S CMD="find "_$$WEBL^W3MAIN_"tmp -maxdepth 1 -mtime +1 -type f -name 'whatsapp*' -delete 2>/dev/null"
 ZSY CMD
 N CMD S CMD="find /tmp  -maxdepth 1 -mtime +10 -type f -name 'tran*' -delete 2>/dev/null 2>/dev/null"
 ZSY CMD
 N CMD S CMD="find /tmp  -maxdepth 1 -mtime +10 -type f -name 'cibn*' -delete 2>/dev/null"
 ZSY CMD
 N CMD S CMD="find /tmp -maxdepth 1 -mtime +1 -type f -name 'tv*' -delete 2>dev/null"
 ZSY CMD
 N CMD S CMD="find /tmp -maxdepth 1 -mtime +1 -type f -name 'tmp*' -delete 2>/dev/null"
 ZSY CMD
 N CMD S CMD="find /tmp -maxdepth 1 -mtime +10 -type f -name 'kc*' -delete 2>/dev/null"
 ZSY CMD
 ZSY "find /tmp -maxdepth 1 -name '*' -type f -mtime +10 -delete"
 ZSY "find "_$ZDIR_"1/tmp -maxdepth 1 -type f -mtime +10 -name '*' -delete"
 Q
 ;
 ;
SNDGAP(DT) ; 
 I DT["-" D  Q
 .N DT1,DT2
 .S DT1=$P(DT,"-")
 .S DT1=$$^%L1DC(DT1,3)
 .S DT2=$P(DT,"-",2)
 .S DT2=$$^%L1DC(DT2,3)
 .F DT=DT1:1:DT2 D SNDGAP1(DT)
 ;
 D SNDGAP1(DT)
 Q
 ; 
SNDGAP1(DT);
 N MSD00 S MSD00=$$GETP^%W1PRM("MSD")
 D PUT^%W1PRM("MSD00",MSD00)
 S DT=$$^%L1DC(DT,3)
 D GETMSD^W4GAPNET(DT)
 I $$PAPJ^W4PRM,$G(AMER) D ^W4GAP(JB,DT)
 D ^W4GAPNET(JB,DT),^W4SNDTIM(JB,DT),^W4SNDPRP(JB,DT)
 D ^W4SNDLK(JB,DT),^W4Z2NET(JB,DT),^W4ZRSTG(JB,DT)
 D ^W4SNDCLK(JB,DT)
 D ^W4SNDTFK(JB,DT)
 D ^W4SNDMZB(JB,DT)
 D ^W4SNDPOS(JB,DT)
 D ^W4SNDSL(JB,DT)
 I $$PAPJ^W4PRM D ^W4SNDZIC(JB,DT)
 I '$G(MSD00) S MSD00=$$GETP^%W1PRM("MSD00")
 D PUT^%W1PRM("MSD",MSD00)
 Q
 ;
PARMH(P1DZ);
 N GLPAR,GLPAR0,N S GLPAR=$$^W4GL("PAR"),GLPAR0=$$^W4GL("PARO")
 S N="" F  S N=$O(@GLPAR@(N)) Q:N=""  D
 .N A,MH S A=$G(^(N)),MH=$P(A,"**",2)
 .N MH0 S MH0=$P($G(@GLPAR0@(N)),"**",2) Q:MH0=""
 .I +MH'=+MH0 D
 ..S @$$GL^W4PARMH@(P1DZ,N)=MH_"\"_MH0
 K @GLPAR0 M @GLPAR0=@GLPAR
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

