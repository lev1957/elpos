P1TST ; BDIKAT HAZMANOT  [ 02.09.12 11:56 ] [ 19.02.06 16:27 ] [ 07.11.01 12:25 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C,^P1IN
 S CLS=$C(27,91,48,109) I $G(%CVET) S CLS=CLS_%CL0
Z X %chista  S %SAY=" zepnfd zwica " X %XMSGV
 S %L1DAT11=$$^%L1DC(P1DZ,1)
 S %L1CALL("PROG")="^P1HZGDAT"
 S %YY=3 D ^%L1RNG Q:%TO="END"
 S D1=$$^%L1DC(%L1DAT01,4),D2=$$^%L1DC(%L1DAT02,4)
 S SSSUM=0,STSH=0,SH=0 K ^S111($J)
 S (SMZM,SCHK,SCA,SISR,SVIZ,SDNR,SAEX,STL,STIP,SASR)=0
 S ST=%CLI_" zepnfd zwica g""ec "_CLS D S1 S ST="" D S1
 S ST=%L1DAT12_" jix`z cr   "_%L1DAT11_" jix`zn " D S1
 S ST=$TR($J("",$L(ST))," ","-") D S1
 S ST="" D S1 W !!
 F NN=D1:1:D2 S ST=$J("",15)_$ZD(NN,"DD/MM/YY") D S1 I $D(^P1H(NN)) S N1="" F  S N1=$O(^P1H(NN,N1)) Q:N1=""  D
 .S HZM=N1,SSUM=0 W HZM_" " S %SCRN=HZSCR D GA^%L1SCREF(HZSCR,"^P1HZ(HZM)")
 .I +(MZM+CHK+CA-TIP+TL+SHULA)'=+TSHL,$D(^P1HZ(HZM,"S")) S ST="" D S1 S ST=$J(TSHL,2,2)_" melyz =' "_$J(MZM+CHK+CA-TIP+TL+SHULA,2,2)_" melyz i`vnr k""dq" D S1 S ER=4
 .S SMZM=SMZM+MZM,SCHK=SCHK+CHK,SCA=SCA+CA,STIP=STIP+TIP,SASR=SASR+SHULA,STL=STL+TL
 .S ER=0
 .;
 .I CA D
 ..I $D(^P1HZ(HZM,"CB","V"))#2 S CAV=$P($G(^P1HZ(HZM,"CB","V")),"*",6),SUGV=$E($P($G(^("V")),"*",1),3) D SCAV(SUGV,CAV) Q
 ..N I,SUMV S I="",SUMV=0
 ..F  S I=$O(^P1HZ(HZM,"CB","V",I)) Q:I=""  D
 ...D ^P1GTVCH(^(I),"V") S SUGV=$E(VTS,2,6) D SCAV(SUGV,CAV) S SUMV=SUMV+CAV
 ..I +SUMV'=+CA D
 ...S ST="" D S1
 ...S ST=$J(CA,7,2)_" : dpnfda meyx mekql mi`zn `l "_$J(SUMV,7,2)_" `""k k""dq " D S1 S ER=4
 .;
 .I $D(^P1HZ(HZM,"CB","CH")) D
 ..I $D(^("CH"))#2,+^("CH")'=+CHK S ST=$J("",10)_$J(CHK,7,2)_" (CHK) '= "_$J(^("CH"),7,2)_" (CH)" D S1 Q
 ..N I S CHSS=0 F I=1:1 Q:'$D(^P1HZ(HZM,"CB","CH",I))  D ^P1GTVCH(^(I),"CH") S CHSS=CHSS+CHS
 ..I +CHSS'=+CHK S ST="" D S1 S ST=$J(CHK,7,2)_" : dpnfda meyx mekql mi`zn `l "_$J(CHSS,7,2)_" miwiy k""dq " D S1 S ER=4
 .;
 .I $D(^P1HZ(HZM,"CB","ASR")) D
 ..N I S ASRS=0,ASR0=ASR F I=1:1 Q:'$D(^P1HZ(HZM,"CB","ASR",I))  D ^P1GTVCH(^(I),"ASR") S ASRS=ASRS+ASR
 ..I +ASRS'=+ASR0 S ST="" D S1 S ST=$J(ASR0,7,2)_" : dpnfda meyx mekql mi`zn `l "_$J(ASRS,7,2)_" dtwd k""dq " D S1 S ER=4
 .S ST=HZM S ITRA=TSHL-SHUL-SHULA+TIP
 .I ITRA'=0 S ST=ST_"  - "_ITRA S ER=1
 .I $G(^P1HZ(HZM,"S"))<2 S ST=ST_"  -  dxebq `l dpnfd" S ER=2
 .D PLU1 I 'ER S ST=ST_"  - OK" D S1
 .I ER S ST="" D S1
 .S SSSUM=SSSUM+SSUM,STSH=STSH+TSHL
 S ST="" D S1
 S ST=$TR($J("",24)," ","-") D S1
 S ST=$J(STSH,7,2)_" : minelyz k""dq" D S1
 S ST=$J("",5)_$J(SMZM,7,2)_" : onefn   k""dq" D S1
 S ST=$J("",5)_$J(SCHK,7,2)_" : wiy     k""dq" D S1
 S ST=$J("",5)_$J(SCA,7,2)_" : `""k    k""dq" D S1
 S ST=$J("",10)_$J(SISR,7,2)_" : hxk`xyi k""dq" D S1
 S ST=$J("",10)_$J(SVIZ,7,2)_" : dfie    k""dq" D S1
 S ST=$J("",10)_$J(SDNR,7,2)_" : qxpiic  k""dq" D S1
 S ST=$J("",10)_$J(SAEX,7,2)_" : AM.EXP  k""dq" D S1
 S ST=$J(SSSUM,7,2)_" : aeyig itl k""dq" D S1
 S ST=$J(STSH-SSSUM,7,2)_" : yxtd" D S1
 S %L1OUT("DAF")=1 D ^%L1OUT K %L1OUT G Z
 Q
PLU1 N I,PAR,RF F I=1:1 Q:'$D(^P1HZ(HZM,I))  S RF=^(I),PAR=$P(RF,"\"),MH=$P(RF,"\",7),SUMP=0 I $L(PAR) D PLU2 D
 .N N S N="" F  S N=$O(^P1HZ(HZM,I,N)) Q:N=""  S RF=^(N),PAR=N D PLU3
 .I +SUMP'=+MH,$E(PAR)'="-" S ST=ST_":" D S1 S ST=$J(SUMP,6,2)_" : aeyig itl "_$J(MH,6,2)_" : xign    : "_$J(I,2)_" dxey "
 S SSUM=SSUM+DMSH-HNH-HNH2
 I $J(SSUM,2,2)'=$J(TSHL,2,2) D S1 S ST=$J("",10)_$J(SSUM,2,2)_": aeyig itl" D S1 S ST=$J("",10)_$J(TSHL,2,2)_": dpnfda" D S1 S ST="" D S1 S ER=3 Q
 I ER D S1
 Q
PLU2 ;
 I $E(PAR)="-",PAR["%" S SUM=$P(RF,"\",7) G PLU21
 N COL,PRC,SUM,ST,SUG,N
 S COL=$P(RF,"\",5),PRC=$P(RF,"\",4),COLP=COL
 S SUM=PRC*COL
PLU21 S SSUM=SSUM+SUM,SUMP=SUMP+SUM
 ;;W !,"PLU2: HZM=",HZM,"  PAR=",$G(PAR),"  COL=",$G(COL),"  PRC=",$G(PRC),"  SUM=",SUM,"  SSUM=",SSUM
 Q
PLU3 ;
 Q:$E(PAR,1,2)="A-"
 N ST0,COL,PRC,SUM S ST0=$P(RF,"\",2,25)
 I ST0["+\" S COL=($L(ST0,"+\")-1)*COLP S SUM=$P(ST0,"\",6)*COLP G PLU31
 S COL=$P(ST0,"\",2) S:'COL COL=COLP S SUM=$P(ST0,"\")*COL
PLU31 S SSUM=SSUM+SUM,SUMP=SUMP+SUM
 ;;W !?5,"PLU3: PAR=",PAR,"  COL=",COL,"  SUM=",SUM,"  SSUM=",SSUM
 Q
S1 S SH=SH+1,^S111($J,SH)=$J("",20)_ST
 Q
SCAV(SUGV,CAV) ;
 I SUGV=1 S SISR=SISR+CAV
 I SUGV=2 S SVIZ=SVIZ+CAV
 I SUGV=3 S SDNR=SDNR+CAV
 I SUGV=4 S SAEX=SAEX+CAV
 Q
