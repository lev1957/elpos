P1PAREX ; [ 04.02.19 17:46 ] [ 22.07.17 13:06 ] [ 20.07.17 10:09 ] 
 N (%NMF,%UPRCOD,%XMSG,%TIP) D ^%L1C,^%L1TS
 U 0 S PRT=$P S %S="" I $D(%NMF) S %NMF1="" G IN
Z1 Q:$D(%NMF1)  X %chista S %FL="" U 0 S %SAY=" EXCEL uaewn hixtz znwd" X %XMSGV
 S %GET=": EXCEL uaew ly `ln my ++3,70,HH#++40,E,I"
 D ^%L1GET
 I %S="?"!(%TO="F7") D O13^%L1OS S %S=$S($G(%PATH)'="":%PATH_"\",1:"")_$TR($E(%L2VNM,1,8)_"."_$E(%L2VNM,11,13)," ","") G Z1
 G:%S=""!(%TO="END") END
 S %NMF=%S
IN U 0 W !!?5,%NMF
 S MRK=$$^%L1MRK I MRK="" S %SAY=" ! xcbed `l fkxn " X %XMSGV(1) G END
 K ^TMPT($P)
 S %ER=$$^%L1ZOS(10,%NMF) I %ER<0 D ^%L1OS1 G Z1
 ;
 M ^PAR00=^PAR K ^PAR
 ;
 D ^W1EX2PAR
 Q
 ;
 O %NMF:(REWIND:READONLY)
 N DLM S DLM=","
 F  U %NMF R %STRING Q:$ZEOF  D
 .S COD=$P(%STRING,DLM) Q:'COD
 .S SHEM=$P(%STRING,DLM,2) Q:SHEM=""
 .S SHEM=$$INVH^%L1FRM($TR(SHEM,TS1,TS0))
 .S SHEML=$P(%STRING,DLM,3)
 .S MH=$P(%STRING,DLM,4)
 .S KVZ=$P(%STRING,DLM,5)
 .S $P(^PAR(COD),"**")=SHEM
 .S $P(^PAR(COD),"**",14)=SHEML
 .S $P(^PAR(COD),"**",2)=MH
 .S $P(^PAR(COD),"**",5)=KVZ
 .S $P(^PAR(COD),"**",11)="G"
 C %NMF
 ;S P1PAREX=""
 ;D TV^P1TR2P
END K ^TMPT($P) Q
 
 
 
 
 
 
 
 
 
 
 
