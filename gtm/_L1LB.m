%L1LB(%TXT,%GLB,%PR,%PR2) ; AUTO FIND ; [ 27.11.03 09:57 ] [ 16.11.03 15:27 ] [ 24.08.00  1:02 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%TXT,%GLB,%PR,%L1LB,%L3VN) D ^%L1C
 I $$HZGTOUCH^%L2MOUSE,'$$KB^%L2MOUSE Q
 N %TXTI,%I,%N S %I=0
 K %L1LB,%L3VN S %TXTI=$$INV^%L1FRM(%TXT)
 I $L($G(%TXT))=0 Q
 I $G(%PR)="" S %PR="C"
 I %PR="I" D
 .S %N="" F  S %N=$O(@%GLB@(%N)) Q:%N=""  D
 ..I $E(%N,1,$L(%TXTI))=%TXTI D
 ...S %I=%I+1,%L1LB(%I)=$$INV^%L1FRM(%N)
 ;
 I %PR="C" D
 .S %N="" F  S %N=$O(@%GLB@(%N)) Q:%N=""  S %A=$G(^(%N)) I $L(%A)'<$L(%TXT) D
 ..N %B,%JJ,%OK S %OK=0 F %JJ=1:1:$L(%A," ") S %B=$P(%A," ",%JJ) D  Q:%OK
 ...I $E(%B,$L(%B)-$L(%TXT)+1,255)=%TXT D  S %OK=1
 ....S %I=%I+1,%L1LB(%I)=%A
 ;
 S %L1("VIEW")=""
TV S %SMY=$Y+1,%SMX=$X
 N %L1LBO
 S MAC1="%L1LB",MAC2="%L1LBO" D ^%S1GC1
 S %L3VMAC="%L1LB" S %SMY=8,%L1("NGR")=23,%SM=35 D ^%L3VIEW
 S MAC1="%L1LBO",MAC2="%L1LB" D ^%S1GC1
 Q
