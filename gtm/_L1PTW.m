%L1PTW(GLOB,FL) ; HAAVARAT KVAZIM DEREH POWERTERM     [ 23.11.05 13:15 ] [ 16.06.03  9:26 AM ] [ 15.06.03 12:38 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,GLOB,DIR,FL) D ^%L1C
 X %chista S %SAY=" "_FL_" uaewl mipezp zxard "
 S I=1,N="",J=0
C ;                                                                                       j
 S N=$O(@GLOB@(N)) Q:N=""
 S ST=$$PRST($G(^(N)))
 S TYP=$S('I:"w+",1:"a+")
 I '$$TV(FL,TYP,ST,I) Q
 S I=I+1,J=0 G C
 Q
TV(FL,TYP,ST,I) ;
 N J,OK S J=0
 N FLRCV S FLRCV="tranas.psl" G TV1
TV0(STAM) ;
TV1 S ST=$$PRST(ST)
 U 0 W $C(27)_"P$s"_FLRCV_" "_FL_" "_TYP_" """_ST_""""_$c(27)_"\"
 R OK:10
 I OK="NOKI=" U 0 W "--- DOUBLE I="_I,! Q 1
 I OK'="OK" U 0 W "--- ERROR ! ",! S J=J+1 G:J<8 TV1 Q 0
 Q 1
 ;
TVB(FL,ST,I) ;
 N J,OK,TYP S J=0
 I I=0 S TYP="w+"
 E  S TYP="a+"
 S FLRCV="tranb.psl"
TVB1 Q $$TV0
 ;
PRST(ST) ;
 S ST=$TR(ST,""";","',")
 Q ST
 S ST=$$RPL^%L1FRM(ST,"[","\[")
 S ST=$$RPL^%L1FRM(ST,"]","\]")
 S ST=$$RPL^%L1FRM(ST,"{","\{")
 S ST=$$RPL^%L1FRM(ST,"}","\}")
 S ST=$$RPL^%L1FRM(ST,"$","\$")
 S ST=$$RPL^%L1FRM(ST,"$","\$")
 Q
