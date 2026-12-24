W3HZG10B ; [ 18.08.19 17:50 ] [ 11.07.11 19:25 ] [ 10.11.09 10:00 ] 
 D ^%L1C,^%L1TS
ZD X %chista
 S %SAY=" SHOW 10BIS ORDER " X %XMSGV
 S %GET="jix`z++3,70,HH#"_$ZD($H,"DDMMYY")_"++8,D,I" D ^%L1GET Q:%S=""!(%TO="END")
 S DAT=%S
ZH S %GET="qiaph zpnfd 'qn++5,70,HH#++10,E,I" D ^%L1GET I (%TO="END") G ZD
 S HZ10B=%S
 S SUM=""
 I 'HZ10B D  I (%TO="END")!(%S="") G ZH
 .S %GET="mekq++7,70,HH#++8,E,I" D ^%L1GET
 .S SUM=%S
 ;
 S DT=$$^%L1DC(DAT,3)
 S FIRST1=1
 S FIRST2=1
 K ^TMPS111($J) S I=0
 K ^S10($J)
 K ^S11($J)
 K ^S12($J)
 K ^S13($J)
 ;
 I HZ10B D SHOWORD(HZ10B)
 ;
 I 'HZ10B,SUM D
 .S ORDER="" K MORD
 .S N="" F  S N=$O(^TMPBISA(DT,N)) Q:N=""  D
 ..S N1="" F  S N1=$O(^TMPBISA(DT,N,1,N1)) Q:N1=""  D
 ...S ST=$G(^(N1))
 ...I ST[("<OrderID>") S ORDER=$$VL(ST,"OrderID")
 ...I ST["<TotalSum>",+$$VL(ST,"TotalSum")=+SUM,ORDER,'$D(MORD(ORDER)) D SHOWORD(ORDER) S MORD(ORDER)=""
 ;
 S %S2V("PRINT")=""
 S %S2V("NOHB")=1
 D ^%S2VIEW
 G ZD
 ;
SAVEHD ;
 N N2,N3,I,LASTHD,LASTHD2,ENDHD,M
 S LASTHD=0,LASTHD2=0,I=0
 I FIRST1 D  D HD Q
 .K ^S10($J)
 .F N2=N1:-1:0 Q:$G(^TMPBISA(DT,N,1,N2))["<OrderLineElement"
 .Q:'N2
 .S ENDHD=0
 .F N3=N2:1 Q:'$D(^TMPBISA(DT,N,1,N3))  S:^(N3)["</OrderLineElement" ENDHD=1  D  Q:ENDHD
 ..S I=I+1,^S10($J,I)=$G(^TMPBISA(DT,N,1,N3))
 .S LASTHD=I
 ;
 K ^S11($J)
 D
 .F N2=N1:-1:0 Q:$G(^TMPBISA(DT,N,1,N2))["<OrderLineElement"
 .Q:'N2
 .S ENDHD=0
 .F N3=N2:1 Q:'$D(^TMPBISA(DT,N,1,N3))  S:^(N3)["</OrderLineElement" ENDHD=1  D  Q:ENDHD
 ..S I=I+1,^S11($J,I)=$G(^TMPBISA(DT,N,1,N3))
 .S LASTHD2=I
 ;
 N EQ S EQ=1 K M
 F I=1:1 Q:'$D(^S10($J,I))  D
 .I ^S10($J,I)'=$G(^S11($J,I)) S EQ=0,M(I)=""
 F I=1:1 Q:'$D(^S11($J,I))  D
 .I ^S11($J,I)'=$G(^S10($J,I)) S EQ=0,M(I)=""
 ;
 I 'EQ,LASTHD2>20 D
 .K ^S10($J)
 .M ^S10($J)=^S11($J)
 .D HD
 Q
 ;
SAVECONT(BG) ;
 N N2,N3,I,LASTCN,LASTCN2,ENDCN,M
 S LASTCN=0,LASTCN2=0,I=0
 ;;S BG="GetSingleOrderResponseMsg"
 I FIRST2 D  D CN Q
 .K ^S12($J)
 .F N2=N1:-1:0 Q:$G(^TMPBISA(DT,N,2,N2))[("<"_BG)
 .Q:'N2
 .S ENDCN=0
 .F N3=N2:1 Q:'$D(^TMPBISA(DT,N,2,N3))  S:^(N3)[("</"_BG) ENDCN=1  D  Q:ENDCN
 ..S I=I+1,^S12($J,I)=$G(^TMPBISA(DT,N,2,N3))
 .S LASTCN=I
 ;
 K ^S13($J)
 D
 .F N2=N1:-1:0 Q:$G(^TMPBISA(DT,N,2,N2))[BG
 .Q:'N2
 .S ENDCN=0
 .F N3=N2:1 Q:'$D(^TMPBISA(DT,N,2,N3))  S:^(N3)[("</"_BG) ENDCN=1  D  Q:ENDCN
 ..S I=I+1,^S13($J,I)=$G(^TMPBISA(DT,N,2,N3))
 .S LASTCN2=I
 ;
 N EQ S EQ=1 K M
 F I=1:1 Q:'$D(^S12($J,I))  D
 .I ^S12($J,I)'=$G(^S13($J,I)) S EQ=0,M(I)=""
 F I=1:1 Q:'$D(^S13($J,I))  D
 .I ^S13($J,I)'=$G(^S12($J,I)) S EQ=0,M(I)=""
 ;
 I 'EQ,LASTCN2>20 D
 .K ^S12($J)
 .M ^S12($J)=^S13($J)
 .D CN
 Q
HD ;
 N I
 S ^TMPS111($J,$$IND)=""
 S ^TMPS111($J,$$IND)=""
 S ^TMPS111($J,$$IND)=$TR($J("",20)," ","=")_"   ORDER "_ORDER_" HEADER ("_N_")   "_$TR($J("",20)," ","=")
 F I=1:1 Q:'$D(^S10($J,I))  D
 .N IND S IND=$$IND
 .S ^TMPS111($J,IND)=$TR(^S10($J,I),TSS,TS0) D
 .I $D(M(I)) S ^TMPS111($J,IND)="*"_^TMPS111($J,IND)
 Q
CN ;
 N I
 S ^TMPS111($J,$$IND)=$TR($J("",20)," ","-")_"  ORDER "_ORDER_" CONTENT ("_N_")   "_$TR($J("",20)," ","-")
 F I=1:1 Q:'$D(^S12($J,I))  D
 .N IND S IND=$$IND
 .S ^TMPS111($J,IND)=$TR(^S12($J,I),TSS,TS0) D
 .I $D(M(I)) S ^TMPS111($J,IND)="*"_^TMPS111($J,IND)
 Q
IND(STAM) Q $O(^TMPS111($J,999999),-1)+1
 ;
VL(ST,RKV) ;
 Q $TR($P($P(ST,"<"_RKV_">",2),"</")," ","")
 ;
SHOWORD(ORDER) ;
 N N,N1
 S N="" F  S N=$O(^TMPBISA(DT,N)) Q:N=""  D
 .S N1="" F  S N1=$O(^TMPBISA(DT,N,1,N1)) Q:N1=""  D
 ..S ST=$G(^(N1))
 ..I ST[("<PoolID>"_ORDER_"<") D SAVEHD S FIRST1=0 Q
 ..I ST[("<OrderID>"_ORDER_"<") D SAVEHD S FIRST1=0 Q
 .S N1="" F  S N1=$O(^TMPBISA(DT,N,2,N1)) Q:N1=""  D
 ..S ST=$G(^(N1))
 ..I ST[("<PooledOrderID>"_ORDER_"<") D SAVECONT("GetPooledOrderResponseMsg") S FIRST2=0 Q
 ..I ST[("<OrderID>"_ORDER_"<") D SAVECONT("GetSingleOrderResponseMsg") S FIRST2=0 Q
 Q  ;
 
