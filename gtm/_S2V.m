%S2V N (%NMF,%UPRCOD,%XMSG,%XMSGV,%XMSGN,%S2V) D ^%L1C ; [ 04.01.04 12:04 ] [ 29.06.03 22:33 ] [ 18.06.03 09:06 ]
 S TS0=$C(96) F J=97:1:122 S TS0=TS0_$C(J)
 S TSS=$C(128) F J=129:1:154 S TSS=TSS_$C(J)
 U 0 S PRT=$J,%S="" I $D(%NMF) S %NMF1="" S:$E(%NMF,$L(%NMF))=">" %NMF1=">",%NMF=$E(%NMF,1,$L(%NMF)-1) G IN
Z1 X %chista G:$D(%NMF1) END S %FL=""
 U 0 S %SAY=" VIEW FILE " X %XMSGV
 W !!,"FULL NAME OF HOST FILE (INPUT): " D ^%ZMSL G:%S=""!(%TO="END") END
 I %S="?" D O13^%L1OS S %S=$S($G(%PATH)'="":%PATH_"\",1:"")_$TR($E(%L2VNM,1,8)_"."_$E(%L2VNM,11,13)," ","") G Z1
 S %NMF=%S
IN U $P ;;W:'$L($G(%NMF1)) !!?5,%NMF
 ;;I '$L($ZSEARCH(%NMF)) G Z1
 N $ZT S $ZT="ZG "_$ZL_":ER" K DOS
 C %NMF I $$^%L1ZOS(10,%NMF)<0 K ^TMPS111(PRT) G V
 O %NMF:(READONLY:REWIND)
 I %NMF'["LEVPC",'$L($G(%NMF1)),'$D(%S2V("TEXTFILE")) D  Q:%S=""!(%TO="END")  G @LAB
 .S %GET="LINUX FORMAT - 1 , DOS FORMAT - 2 , HEXA - 3++23,10,EE#1++1,E,I++123"
 .D ^%L1GET
 .I %S=3 D NOTEXT S LAB="V"
 .I %S=2 S DOS=""
 .S LAB="CYC"
CYC K ^TMPS111(PRT) S %I1=0 F %I=1:1 U %NMF:(TERMINATOR=$C(13,10,26,27)) R %STRING Q:$ZEOF  D  I '(%I#500) U $P W "." W:'(%I#40000) ! U %NMF
 .N S S S=$E(%STRING,1,412)
 .S S=$TR(S,$C(12),"#")
 .N N S N="" F  S N=$O(%CV(N)) Q:N=""  S S=$$RPL^%L1FRM(S,%CV(N),"")
 .N N S N="" F  S N=$O(%CV(N)) Q:N=""  S S=$$RPL^%L1FRM(S,$TR(%CV(N),TS0,TSS),"")
 .S S=$$RPL^%L1FRM(S,"37m","")
 .S S=$$RPL^%L1FRM(S,$TR("37m",TS0,TSS),"")
 .I $D(DOS) S S=$P(S,$C(13))
 .S %I1=%I1+1,^TMPS111(PRT,%I1)=$TR(S,TSS,TS0)
 C %NMF S $ZT=""
V S U=1,%FLI=1 U $P:(NOECHO:NOWRAP:NOESC) D ^%S2VIEW
 I $G(%NMF1)=">" D ^%L1OUT
 K ^TMPS111(PRT) G:'$D(%NMF1) Z1
END C %NMF K %NMF Q
 ;
NOTEXT ;
 U %NMF K ^TMPS111(PRT) F %I=1:1 S %ST="" D  S ^TMPS111(PRT,%I)=%ST Q:$ZC'=0  I '(%I#50) U $P W "." U %NMF
 .F  Q:$L(%ST)>47  U %NMF R *%A Q:$ZC'=0  S %ST=%ST_$TR($J($$^%L1ZH(%A),2)," ",0)_" "
 .S %ST1=%ST,%ST=%ST_$J("",50-$L(%ST1))_" ||" F %II=1:1:$L(%ST1," ") X "S %SMB=$$^%L1ZH("""_$P(%ST1," ",%II)_"#"")" S %SMB=$S(%SMB>31&(%SMB<128):$C(%SMB),1:" ") S %ST=%ST_%SMB
 C %NMF Q
ER I $ZEOF!($ZS["IOEOF") C %NMF U $P G V
 U $P S %SAY=$$FUNC^%UCASE($ZS) X %XMSGV(1)
 S %OK=0 G CYC ;;Q:$D(%NMF1)
 K %Q S %Q("Z")="CONTINUE" D N^%S1ASK I 'YES Q:$D(%NMF1)  G Z1
 G V ;  Z1
