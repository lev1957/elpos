KLHZG ;                 [ 27.10.09 18:22 ] [ 19.10.09 09:45 ] [ 05.06.09 15:46 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,CODDOC,KLHZG,NUMBER,STRING,FLAG)
 S MAC="^KLIN(CODDOC)" N LKH,DAT,SUM,NAME,CB
 K %L1 S %L1("T1")="  mekq  |  dwtd  |  jix`zl |      gewl  my      |   gewl   | 'qn  "
 ;
 I CODDOC="H" D
 .S %L1("T2")="S %SAY=""  ipci ote`a ewtedy zeipeayg onqn '+' ++3,58,HH,I"" X %XMSG"
 .S %L1("DO")="N HESB,NMB S HESB=INDEX_$S(%NXS[""^MLY"":""<"",%NXS[""+M"":""M"",%NXS[""+"":"" "",1:""+""),NMB=$P($P(%NXS,""+""),""^"") D HESB1^P1DHB"
 .S %L1("DO","CODDOC")=CODDOC
 ;
 I CODDOC="CB" D
 .S %L1("DO")="N HESB,NMB S NUMBER=INDEX,NMB=$P(%NXS,""+""),%OLDTO="""",NRZD=6,%SCRN=""KLINC"" D NUMBER^KLINC"
 .S %L1("DO","CODDOC")=CODDOC
 ;
 S %L1("EU")=2,%L1("BE")=7
 S %L1("SET")="S LKH=$G(^KLIN(CODDOC,%NXN)) I $L(LKH) D EXT^KLHZG"
 S %L1("US")="$G(LKH)",%L1("REV")=""
 I $D(KLHZG("LKH")) S %L1("US")="$P($P($G(^KLIN(CODDOC,%NXN)),""+""),""^"")=KLHZG(""LKH"")"
 S %L1("TXT1")="SUM<>9,2\/DATHFK<>8\/DAT<>9\/NAME<>20H\/$P($P(LKH,""+""),""^"")<>10\/%NXN_$S(LKH[""^MLY"":""<"",LKH[""+M"":""M"",LKH[""+""!(CODDOC'=""H""):"" "",1:""+"")<>7"
 D ^%L1NU I FLAG="" S NUMBER=INDEX,STRING=^KLIN(CODDOC,NUMBER) Q
 K ^MBG($P)
 Q
EXT ;
 S %NXS=$S(LKH'["+":$G(^KLF($P(LKH,"^"),CODDOC,%NXN)),1:$G(@$$^W4GL("P1LHB")@($P(LKH,"+"),%NXN)))
 ;
 I LKH'["+" D  ;--- JAD,CB
 .I LKH["^MLY" D  Q
 ..S SUM=0,(DAT,DATHFK,NAME)=""
 ..N A S A=$G(@("^["""_^UCI("MLG")_"""]"_$P(LKH,"^",2))) Q:A=""
 ..S SUM=$P(A,"*",10)
 ..S DAT=$$^%L1DC($P(A,"*",15),1)
 ..S DATHFK=DAT
 ..S NAME=$G(^LKH($P(LKH,"^")))
 .
 .S %NXS=$G(^KLF(LKH,CODDOC,%NXN))
 .S SUM=$S(CODDOC="CB":$P(%NXS,"\",1),1:$P(%NXS,"\",2))
 .S DAT=$$^%L1DC($P(%NXS,"\",4),1)
 .S DATHFK=$S(CODDOC="CB":DAT,1:$P($P(%NXS,"\",9)," "))
 .S NAME=$G(^LKH(LKH))
 ;
 I LKH["+" D
 .S %NXS=$G(@$$^W4GL("P1LHB")@($P(LKH,"+"),%NXN))
 .S SUM=$P(%NXS,"\",4),DAT=$$^%L1DC($P(%NXS,"\",8),1) ;;DAT=$P($P(%NXS,"\",3)," ")
 .S DATHFK=$P($P(%NXS,"\",3)," ")
 .S NAME=$G(@$$^W4GL("LKH")@($P(LKH,"+")))
 Q
