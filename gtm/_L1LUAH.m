%L1LUAH ; [ 01/02/2000  1:46 PM ] [ 07/15/98  6:53 PM ] [ 08/14/97  4:20 PM ]
 ;OUT :  COLD - KAMUT JOM B HODESH
 ;       COLDH - KAMUT HAGIM
 ;       %OTM - DATE HAG
 ;; $$TV^%L1LUAH - VIBOR DNJA
 N (%UPRCOD,%XMSGV,COLD,COLDH,%OTM,%L1LUAH,YY,MM)
 I '$D(%POSIC) D ^%L1C
B K %OTM,COLD,COLDH,YY,MM
 X %chista
 D ZAPR Q:%S=""!(%TO="END")
 D INIT D ^%L1RBUA
 D DEF
 D PR Q:$D(%L1LUAH)#2
O D OTM
 S %Q("Z")="xcqa lkd",%Q("X")=40,%Q("Y")=22 D ^%S2ASK G:YES END
 S %XX=0,%YY=24 X %POSIC W %chists
 S %GET="<0> 1 - gel owzl , 0 - dpye yceg owzl++24,60,HH#++1,E,I++01"
 D ^%L1GET G:0[%S B
 G O
END S %N=-1,%JJ=0 F  S %N=$N(%OTM(%N)) Q:%N=-1  S %JJ=%JJ+1
 S COLDH=%JJ
 Q
 ;-
ZAPR ;
 S %DAT=$ZD(+$H,"MM/DD/YEAR")
 S %GET="dpy++2,70,HH#"_$E($P(%DAT,"/",3),3,4)_"++2,E,I++1234567890" D ^%L1GET
 Q:%S=""!($G(%TO)="END")  S YY=%S
 S %GET="yceg++2,50,HH#"_$P(%DAT,"/",1)_"++2,E,I++1234567890" D ^%L1GET
 G:%S=""!(%TO="END") ZAPR S MM=+$TR($J(%S,2)," ",0)
 Q
 ;-
DEF ;
 S DEN=$$^%L1DC("01/"_MM_"/"_YY,8)
 S COLD=+MMM(+MM),NAMEM=$P(MMM(+MM),"\",2)
 Q
PR ;
 F %I=1:1:COLD D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE" S:'$D(%L1LUAH("TV"))&((DEN+%I-2)#7=6) %OTM(%I)="" S:$D(%OTM(%I)) %SAY=%SAY_",I" X %XMSG
 F %J=1:1:7 S %SAY=D(%J)_"++"_(%J-1*STEPY+NPY)_","_(NPX-4)_",HH" X %XMSG
 S %SAY="    "_YY_" "_NAMEM_"++"_(NPY-3)_","_(NPX+15)_",HH" X %XMSG
 S %SAY=" <PGDN> - `ad yceg , <PGUP> - mcew yceg " X %XMSGN
 Q
POZ ;
 S %YY=(DEN+%I-2)#7*STEPY+NPY
 S %XX=STEPX*((DEN+%I-1-.1)\7)+NPX
 Q
OTM ;
 S %SAY="( d`ivi - <ESC> ) bg inei <ENTER> jxc onq " X %XMSGN
PZ S %I=1 D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE,I" X %XMSG
CYC S (%A1,%B)=0 R *%A:0
 I %A=13,$D(%OTM(%I)) K %OTM(%I) G CYC
CYC13 I %A=13 S %OTM(%I)="" G:$D(%L1LUAH("TV")) ENDC G CYC
 I $L($ZB)=4,$D(%UPRCOD($ZB)),$T(@%UPRCOD($ZB))'="" G @%UPRCOD($ZB)
 I %A=27 X "F %JJ=1:1:200" R *%A1:0 X "F %JJ=1:1:200" G:%A1<0&$D(%L1LUAH("TV")) ESC G:%A1<0 ENDC R *%B:0 G:'$D(%UPRCOD(%A1_%B)) CYC G:$T(@%UPRCOD(%A1_%B))="" CYC G @%UPRCOD(%A1_%B)
 I %A=0 R *%A1:0 G SERV
 I %A=25 G ESC
 I %A>47,%A<58 D  S %A=13 G CYC13
 .S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE,"_$S($D(%OTM(%I)):"I",1:"") X %XMSG
 .S %GETIN=$C(%A) S %BE="E",%GET=": mei#2" D N^%L1GET
 .S %I=%S S %SAY="" X %XMSGN D POZ
 .S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE,I" X %XMSG
 G CYC
SERV I %A=0,$G(%B)'>0,$G(%A1)>0,$D(%UPRCOD(%A_%A1)),$T(@%UPRCOD(%A_%A1))'="" G @%UPRCOD(%A_%A1)
 I %A=0 G CYC
VVERX G:%I=1 CYC D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE" X:'$D(%OTM(%I)) %XMSG S %I=%I-1 D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE,I" X %XMSG G CYC
VNIZ G:%I=COLD CYC D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE" X:'$D(%OTM(%I)) %XMSG S %I=%I+1 D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE,I" X %XMSG G CYC
PRAVO G:%I+7>COLD CYC D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE" X:'$D(%OTM(%I)) %XMSG S %I=%I+7 D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE,I" X %XMSG G CYC
LEVO G:%I-7<1 CYC D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE" X:'$D(%OTM(%I)) %XMSG S %I=%I-7 D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE,I" X %XMSG G CYC
PGUP S MM=MM-1 I MM<1 S MM=12,YY=YY-1 S:YY<0 YY=99
 K %OTM
 D HZG(YY,MM) G PZ
PGDN S MM=MM+1 I MM>12 S MM=1,YY=YY+1 S:YY>99 YY=0
 K %OTM
 D HZG(YY,MM) G PZ
 G CYC
ESC I $D(%L1LUAH("TV")) K %OTM
ENDC ;
 D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE" X:'$D(%OTM(%I)) %XMSG
 I $D(%L1LUAH("TV")),'$D(%OTM(%I)) Q 0
 I $D(%L1LUAH("TV")) S:YY=0 YY=2000 Q $$^%L1DC(%I_"/"_MM_"/"_YY,3)
 Q
 ;-
 Q
INIT ;
 S D(1)="`"
 S D(2)="a"
 S D(3)="b"
 S D(4)="c"
 S D(5)="d"
 S D(6)="e"
 S D(7)="y"
 S MMM(1)="31\x`epi"
 S MMM(2)=$S(YY#4:28,1:29)_"\x`exat"
 S MMM(3)="31\uxn"
 S MMM(4)="30\lixt`"
 S MMM(5)="31\i`n"
 S MMM(6)="30\ipei"
 S MMM(7)="31\ilei"
 S MMM(8)="31\hqebe`"
 S MMM(9)="30\xanhtq"
 S MMM(10)="31\xaehwe`"
 S MMM(11)="30\xanaep"
 S MMM(12)="31\xanvc"
 S STEPY=2,STEPX=4,NPY=6,NPX=28
 S X1=NPX-2,X2=NPX+(6*STEPX)
 S Y1=NPY-1,Y2=NPY+(8*STEPY)-1
 K %OTM
 Q
TV(STAM) ;--- BHIRAT TAARIH
 N (%UPRCOD,%XMSGV,COLD,COLDH,%OTM,%L1LUAH) D ^%L1C
 X %chista
 S YY=$E($$YYMM^%L1DC($H),1,2)
 S MM=$E($$YYMM^%L1DC($H),3,4)
 D INIT D HZG(YY,MM)
 S %I=$P($$^%L1DC($H,1),"/",1)
 D POZ S %SAY=$J(%I,2)_"++"_%YY_","_%XX_",EE,I" X %XMSG
 S %L1LUAH("TV")="" G CYC
 Q
HZG(YY,MM) D DEF
 S %L1RBCL=""
 D ^%L1RBUA K %L1RBCL D PR
 Q
