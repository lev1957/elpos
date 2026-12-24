%L1HOV(%DAT) ; HOV TISKORET [ 16.01.04 11:37 ] [ 24.06.03  1:45 PM ] [ 23.06.03  1:54 PM ]
 I '$D(^%HOV) Q 1
 I $$^%L1DC(^%HOV,3)-7'>%DAT D  Q $S($$^%L1DC(^%HOV,3)<%DAT:0,1:1)
 .S %GET="!!! dqxib oekcrl dpkez wtql xywzdl `p"
 .N %RZ S %RZ=$$^%L1DC(^%HOV,3)-%DAT
 .I %RZ>0 S %GET="( mini "_($$^%L1DC(^%HOV,3)-%DAT)_" cer ex`yp ) "_%GET
 .D N^%L1GET
 ;;I $$^%L1DC(^%HOV,3)'>%DAT I 1/0 Q
 Q 1
 N %DT,%DT1,%GG,%MM,%DD,%OK
 S %DT=$ZD(%DAT,3),%GG=$P(%DT,"/",3),%MM=$P(%DT,"/",2),%DD=$P(%DT,"/")
 S %DT1=%GG+%MM S %OK=1 I %DD<20 K ^%HOV(1)
 Q:$P($H,",",2)<22000 1
 I $D(^%HOV),$G(^%HOV)'=(%DT1\%MM) D  I '%OK Q %OK
 .N %SH S %SH=0
Z .S %GET=" : "_%MM_"."_%GG_" ycegl `nqiq yiwdl `p #4" D N^%L1GET I %TO="END" S %OK=0 Q
 .I %S'=(%DT1\%MM) S %SH=%SH+1 S %SAY=" ! dieby `nqiq " X %XMSGV(1) G:%SH<3 Z S %OK=0 Q
 .S ^%HOV=%S
 I $D(^%HOV),'$D(^%HOV(1)),%DD>20 D
 .N %Q,YES
 .K %Q S %Q("Z")="`ad ycegl `nqiq jl reci m`d",%Q("X")=30,%Q("Y")=22 D ^%S2ASK
 .I YES S ^%HOV(1)="" Q
 .S %GET="<ENTER> . `ad ycegl `nqiq xxale .c.y.xl xywzdl `p " D N^%L1GET
 Q %OK
