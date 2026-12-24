%L1FIND ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 U $P:(X=0:Y=21:CLEARSCREEN)
ZF S %GET="FILE NAME  :++20,5,EE,,R#++50,E,I"
 D ^%L1GET Q:%S=""!(%TO="END")
 S %NMF=%S
 I %S'[".",%S'["*" S %NMF=%NMF_"*"
 S %GET="BEGIN FROM :++22,5,EE#"_$ZDIR_"++50,E,I"
 D ^%L1GET I %S=""!(%TO="END") G ZF
 S %PATH=%S
 S %CMD="find "_%PATH_" -name '"_%NMF_"' > l1os.f"
 ZSY %CMD
 ZSY "vi l1os.f"
 Q
