%L1SDAT ; [ 11.10.15 12:05 ] [ 09.11.12 17:57 ] [ 08.09.12 11:46 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 X %chista
 S %SAY=" drye jix`z zxcbd " X %XMSGV
ZD S %GET="jix`z++3,70,HH#"_$$^%L1DC($H,1)_"++8,D,I" D ^%L1GET Q:%S?.P!(%TO="END")
 S DAT=%S
 S DD=$E(DAT,1,2)
 S MM=$E(DAT,3,4)
 S YY=$E(DAT,5,6)
 S TM=$$T^%L1TIME($H)
 S ST="sudo date -s 20"_YY_"-"_MM_"-"_DD
 U $P W !!?20
 ZSY ST
ZT S %GET="dry++3,50,HH#"_TM_"++8,T,I" D ^%L1GET I %S?.P!(%TO="END") G ZT
 S TM=%S
 U $P W !!?20
 ZSY "sudo date -s "_$E(TM,1,2)_":"_$E(TM,3,4)
 ZSY "sudo /sbin/hwclock --systohc"
 S %GET="<ENTER> ugl" D N^%L1GET Q
