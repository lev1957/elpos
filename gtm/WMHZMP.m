WMHZMP ; [ 30.08.15 09:23 ] [ 23.08.15 15:15 ] [ 10.06.08 14:51 ]
 N (JB,%ARG,HZM,COP,MCARD,M1CRD) D ^WMIN
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S OK=0,HZM=0
 ;
 F NMB=1:1:999 D  Q:OK
 .I $$NOMP(NMB) Q
 .I $G(@$$^W4GL("P1HL")@(NMB)) Q
 .S HZ=$O(@$$^W4GL("P1HL")@(NMB,999),-1) I HZ="" S OK=1 Q
 .I $$^W4CLOSE(HZM) S OK=1 Q
 ;
 I 'OK S MSG="0;NOTFREETABLES" G END
 S SHULH=NMB
 S @$$^W4GL("P1HL")@(NMB)=1
 S THZMP=$$^W4MAIN("THZMP")
 ;
 K @THZMP
 S N="",I=0 F  S N=$O(@$$^W4GL("WMGT")@("RCV",JB,"BLL","LST",N)) Q:N=""  D
 .S A=$G(^(N))
 .S CODP=$$SPA^%L1FRM($P(A,"|"))
 .S NAME=$$SPA^%L1FRM($P(A,"|",2))
 .S NAME=$$INVH^%L1FRM(NAME)
 .S MH=$J($$SPA^%L1FRM($P(A,"|",3))*.01,2,2)
 .S I=I+1,@THZMP@(I)=CODP_"\"_NAME_"\"_MH
 ;
 ;;S %SCRN="M1HZMP"
 ;;S ^SCR(%SCRN,"G","MAX")=$O(^THZMP(%L3MYDVN,99999),-1)
 ;;D ^%L1SC I %BS G END
 ;
 D PUT
TS N M1HZMP S %S=4,HZM=HZMS,M1HZMP=""
 ;
 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .S A=$G(^(I)) Q:A=""
 .D PLUTOT($P(A,"\"),$P(A,"\",5),$P(A,"\",7),$P(A,"\",4))
 ;
END K @THZMP S @$$^W4GL("P1HL")@(NMB)=0 Q
 ;
 ;
NOMP(NMB) ;
 I $TR($$SUGL1^W4L(NMB),".","")="MP"  Q 0
 Q 1
 ;
PUT ;
 I $P($G(@THZMP@(1)),"\")?.P S MSG="0;NOTITEMSINORDER" Q MSG
 S HZMS=$$^W4NEWHZ(NMB)
 K @$$^W4ORD@(HZMS) S @$$^W4ORD@(HZMS)=""
 N K S K=0
 F I=1:1 Q:'$D(@THZMP@(I))  D
 .S A=$G(^(I)) Q:'$P(A,"\",4)
 .S K=K+1
 .S ST=$G(@$$^W4ORD@(HZMS,K))
 .S $P(ST,"\",1)="M"_$P(A,"\")
 .S $P(ST,"\",3)=$P(A,"\",2)
 .S $P(ST,"\",4)=$P(A,"\",3)
 .S $P(ST,"\",5)=$P(A,"\",4)
 .S $P(ST,"\",6)=0
 .S $P(ST,"\",7)=$P(A,"\",5)
 .S $P(ST,"\",8,9)="\\"
 .S @$$^W4ORD@(HZMS,K)=ST
 ;
 S STHD=SHULH
 S $P(STHD,"\",4)=$ZD($H,"DD.MM.YY  24:60")
 S $P(STHD,"\",11)=TSHL
 S $P(STHD,"\",18)=MLZR0
 S @$$^W4ORD@(HZMS)=STHD
 ;
 S LASTU=$P($H,",",2)
 S LKH=$$^WMMLKH(COP,M1CRD)
 S @$$^W4GL("WMHL")@(LKH,HZMS)=$H
 S @$$^W4GL("WMHLI")@(HZMS)=LKH
 D ^W4GIBHZ(HZMS)
 L  Q
 Q
 ;
PLUTOT(MPAR,COL,SUM,PRC) ;
 N ST
 S PAR=$$^WMPAR(MPAR)
 S DAT=$$^%L1DC(P1DZ,2)
 L +@$$^W4GL("PLUTOT")@(DAT,MRK,PAR)
 S ST=$G(@$$^W4GL("PLUTOT")@(DAT,MRK,PAR)) D SUMST
 S @$$^W4GL("PLUTOT")@(DAT,MRK,PAR)=ST
 S ST=$G(@$$^W4GL("PLUTOT")@($E(DAT,1,4),MRK,PAR)) D SUMST
 S @$$^W4GL("PLUTOT")@($E(DAT,1,4),MRK,PAR)=ST
 ;
 D
 .D SHAA
 .S ST=$G(@$$^W4GL("PLUTOT")@(DAT,MRK,PAR,SHAA)) D SUMST
 .S @$$^W4GL("PLUTOT")@(DAT,MRK,PAR,SHAA)=ST
 ;
 L -@$$^W4GL("PLUTOT")@(DAT,MRK,PAR) Q
 ;
SUMST ;
 S $P(ST,"*",1)=$P(ST,"*",1)+COL
 S $P(ST,"*",2)=$P(ST,"*",2)+SUM
 S $P(ST,"*",3)=PRC
 Q
 ;
SHAA ;
 S SHAA=$$T^%L1TIME($P($H,",",2))
ESHAA S SHAA=+$TR(SHAA," ","")
 Q
