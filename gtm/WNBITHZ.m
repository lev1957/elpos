M1BITHZ ; [ 22.08.15 12:27 ] [ 22.06.09 18:12 ] [ 07.06.08 19:59 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C,^M1IN
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
 D VVCRD ; --> COP, MCARD, ARM
 I '$G(MCARD) G END
 D ^M1RCV2V("GET")
 I RCD'=0 Q
 D MSGOK
 D HZ I $G(HZMNEW)<1 D  G END
 .I $G(HZMNEW)=-1 S %GET="<ENTER> ugl. iekifl zepnfd oi`"
 .I '$G(HZMNEW) S %GET="<ENTER> ugl. dpnfd iekifa d`iby"
 .D N^%L1GET Q
 ;
END Q
 ;
VVCRD ;
 D ^M1GETDET
 Q
HZ ;
 D ^M1BITHZ1(COP,CRD)
 Q
SEND ;
 D ^M1TRANS("BLD",$$BLD^M1PREPSN(BLI))
 I $G(RES)'=M1C("OK") Q
 D ^M1RCV2V("BLD")
 I RCD D ^M1GM(RCD,$G(ERR)) Q
 I $L($G(MES)) S KOT="'hxkl mihixt lehia;;;"_$G(COP)_";"_BLI_";"_$G(EMP)_";"_$G(BLF)_";"_$G(TRS) D ^M1PCMSG(MES("MES0"),,KOT)
 D MSGOK2
 Q
MSGER S %GET="<ENTER> ugl. ("_$G(RCD)_" gewl ipezp zlawa d`iby"
 D N^%L1GET Q
MSGER1 S %GET="<ENTER> ugl. ("_$G(RCD)_") dpnfd lehiaa d`iby"
 D N^%L1GET Q
MSGOK S %GET="<ENTER> ugl. dglvda elawzd gewl ipezp"
 D N^%L1GET Q
MSGOK2 S %GET="<ENTER> ugl. dglvda mlyed dpnfd lehia"
 D N^%L1GET Q
