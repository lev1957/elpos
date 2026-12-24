%L1FLP(%X) ; DOS FILE ATTRIBUTES : NAME^SIZE^$H^TM [ 14.11.09 10:01 ] [ 28.02.07 09:56 ] [ 15.10.06 14:27 ]
 I $$WEB^W3MAIN'["192.168.1.182" Q $$^%L1SZ(%X)
 ;
 N %I,%SZ,%DT,%TM,%WN,%A,%NM,%M
 N $ZT S $ZT="ZG "_$ZL_":ER"
 S %NM=$ZPARSE(%X,"NAME")_$ZPARSE(%X,"TYPE")
 S %XX=$ZPARSE(%X)
 S %WN="L1FLP."_$ZPARSE($P,"NAME")
 ZSY "ls -l "_%XX_" > "_%WN
 O %WN:(READONLY:REWIND:EXCEPTION="G ER^%L1FLP")
 U %WN R %A
 C %WN:DELETE
 Q $$PRS(%A)
 ;
ER U $P Q ""
 ;Jan;Feb;Mar;Apr;May;Jun;Jul;Aug;Sep;Oct;Nov;Dec;
 ;ipe;tax;nxu;`tx;n`i;iep;iel;`eb;qth;`ew;pea;cvn;
PRS(%A) ; --> %NM,%SZ,%DT,%TM
 I $G(%A)="" Q ""
 S %A=$$SP1^%L1FRM(%A)
 I %A?.P Q ""
 N $ZT S $ZT=$G(^ZT)
 N %I,%M,%M1,%MM,%DT,%SZ,%TM,%NM
 D ^%L1TS
 S %MM=$T(ER+1)
 F %I=2:1:$L(%MM,";")-1 S %M($P(%MM,";",%I))=%I-1
 S %MM=$T(ER+2)
 F %I=2:1:$L(%MM,";")-1 S %M1($P(%MM,";",%I))=%I-1
 S %SZ=$P(%A," ",5)
 I $P(%A," ",6)["-" D  G PRS1
 .N %DT0 S %DT0=$P(%A," ",6)
 .S %DT0=$P(%DT0,"-",3)_"/"_$P(%DT0,"-",2)_"/"_$P(%DT0,"-")
 .S %DT=$$^%L1DC(%DT0,3)
 .S %TM=$P(%A," ",7)
 S %DT=$P(%A," ",6)_$P(%A," ",7)
 I $L(%DT)<4 S %DT="",%TM="" G PRS1
 S %MM("MMD")=$G(%M($E(%DT,1,3)),"00")
 I '%MM("MMD") S %MM("MMD")=$G(%M1($E(%DT,1,3)),"00")
 I '%MM("MMD") S %MM("MMD")=$G(%M1($TR($E(%DT,1,3),TS1,TS0)),"00")
 S %MM("MMH")=$P($ZD($H,"DD/MM/YY"),"/",2)
 S %MM("YYH")=$P($ZD($H,"DD/MM/YY"),"/",3)
 S %MM("YYD")=%MM("YYH")
 I %MM("MMD")>%MM("MMH") S %MM("YYD")=%MM("YYD")-1
 S %DT=$$^%L1DC($TR($E(%DT,4,5)," ",0)_"/"_%MM("MMD")_"/"_%MM("YYD"),3)
 S %TM=$P(%A," ",8)
PRS1 S %NM=$P(%A," ",9)
 Q %NM_"^"_%SZ_"^"_%DT_"^"_%TM
