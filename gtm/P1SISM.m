P1SISM(%DARGA) ;  [ 20.02.07 11:04 ] [ 19.02.07 12:35 ] [ 04.01.07 09:51 ]
 S MNL=0
 S %SAY=$J("",60)_"++23,70,HH" X %XMSG
ZM W *7 S %SAY=":ldpn cew++23,70,HH,I" X %XMSG
 S MNL=$$READ(1)
 I MNL=""!($G(%TO)="END") D CLSAY S MNL=0 Q MNL
 I MNL=0 Q 0
 I $$^P1SISALL(MNL) Q 1
 ;;I MNL="17101957" D CLSAY Q 1
 ;;I MNL="19571710" D CLSAY Q 1
 S MNL=$TR($J(MNL,5)," ",0) I 'MNL D CLSAY Q 0
 I '$D(^NAME(MNL,1)) S %SAY=" ! oekp `l cew " X %XMSGV(1) G ZM
 I '$D(^P1SIS(MNL)) S %SAY=" ! `nqiq oi` " X %XMSGV(1) G ZM
 I $P(^P1SIS(MNL),"\")<%DARGA S %SAY=" ! dni`zn `l dbxc " X %XMSGV(1) G ZM
 S %SAY=^NAME(MNL,1)_"++23,60,HH,I" X %XMSG
 S %SAY=":`nqiq++23,40,HH,I" X %XMSG
 S SIS=$$READ(1)
 G:SIS=""!(SIS=0) ZM
 I SIS'=$P(^P1SIS(MNL),"\",2) S %SAY=" ! dpekp `l `nqiq " X %XMSGV(1) G ZM
 S P1SISM=MNL D CLSAY
 Q P1SISM
CLSAY ;
 S %SAY=$J("",30)_"++23,70,HH,,,C" X %XMSG
 Q
READ(STAM) ;
 Q $$^%L1RSIS($G(STAM))
