W3RCN ; [ 19.01.12 09:46 ] [ 16.12.11 10:34 ] [ 02.12.11 09:17 ]
 N (JB,CODE,%ARG) S ORD=JB
 S MSD=$$GET^%W1PRM("MSD")
 I MSD="" Q
 I $$^W3UCI(MSD)="" Q
 ;;S $ZGBLDIR=$$^W3UCI(MSD)
 D HDMSD^W3ORDVW(MSD)
 D ^%L1WEBHD($$^W3MSDG(MSD),"T")
 ;
 ;;W "<br>",!
 W "<table dir="""_$$^%W1DIR_""" style=""color:"_$$FGODHD1^W3CSS_";font-size:"_$$^W3FSZ(18)_""" cellpadding=""30"" border=""0"">",!
 W "<tr><td style=""text-align:center"">",!
 W $$^%W1DICT("WRITEFEEDBACK")
 W "</td></tr></table>"
 Q
 ;
SV(PRM) N NM,PELE,EMAIL
 S MSD=$$GET^%W1PRM("MSD") I 'MSD Q -1
 S PRM=$$CNWEB^%L1FRM(PRM)
 S NM=$$INVH^%L1FRM($P(PRM,";"))
 S PELE=$P(PRM,";",2)
 S EMAILFROM=$P(PRM,";",3)
 S DESC=$$SPA^%L1FRM($P(PRM,";",4,100))
 I $L(DESC)<5 Q -2
 S DESC=$$INVH^%L1FRM(DESC)
 D DLG^%L1FRM(DESC,40)
 K ^[$$^W3MAIN]W3RCN(MSD,JB)
 S ^[$$^W3MAIN]W3RCN(MSD,JB)=NM_"\"_PELE_"\"_$$FUNC^%UCASE(EMAILFROM)_"\"_$H
 I $$^%W1DIR'="RTL" S ^[$$^W3MAIN]W3RCN(MSD,JB,1)=DESC
 I $$^%W1DIR="RTL" D
 .S ^[$$^W3MAIN]W3RCN(MSD,JB,1)=""
 .N I F I=1:1 Q:'$D(%CHAST(1,I))  D
 ..S ^[$$^W3MAIN]W3RCN(MSD,JB,I)=%CHAST(1,I)
TV ;S MSDR=$$MSDR(MSD)
 S DESC=$$RPL^%L1FRM(DESC,"_","<BR>")
 D
 .N EMAILTO S EMAILTO=$$EMAIL^W3R(MSD) Q:EMAILTO=""
 .N FROM S FROM=$$H2U^%L1FRM(NM)_" "_PELE_" "_EMAILFROM
 .S OK=$$^W3SNDMSG(EMAILTO,FROM,FROM_"<br><br>"_$$H2U^%L1FRM(DESC))
 Q 1
 ;
NAME(STAM) ;
 I $D(@$$^W3ORD(JB)@(JB)) Q $$NAME^W3HZMST(JB,$$^W3ORD)
 Q $$NAME^W3HZMST(JB)
 ;
PELE(STAM) ;
 I $D(@$$^W3ORD(JB)@(JB)) Q $$PELE^W3HZMST(JB,$$^W3ORD)
 Q $$PELE^W3HZMST(JB)
 ;
EMAIL(STAM) ;
 Q $$EMAIL^W3L($$GET^%W1PRM("CODE"))
 ;
MSDR(MSD) ;
 N N,OK S N="",OK=0
 F  S N=$O(^[$$^W3MAIN]W3MSDR(N)) Q:N=""  D  Q:OK
 .I $D(^(N,MSD)) S OK=N
 I 'OK Q " "
 Q OK
