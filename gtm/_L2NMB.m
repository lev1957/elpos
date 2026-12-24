%L2NMB(STAM) ; [ 11.03.07 14:03 ] [ 14.01.07 17:41 ] [ 09.01.07 05:30 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%NMB,%BEG,screen,%L2NMB) D ^%L1C
 U $P:(NOECHO:NOWRAP:CENABLE:CTRAP=$C(3))
 S %W=0 I $G(%PRKB) S %W=.1
BG00 S (%C0,%C00)=""
BG0 ;
BG ;
 S %L1NMB("X0")=0,%L1NMB("Y0")=0,%L1NMB("X2")=80,%L1NMB("Y2")=25
 I $G(%BEG)=1 D GET^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2) S %BEG=2
 D IN
 S %TO=""
 I $D(%NMB) S SH=%NMB
 W $C(27,91),"?25l"
READ0 S SH1=SH
READ ;
 I $G(%C2)=27 S %C=27 K %C2 G 27
 I $G(%C3)=27 S %C=27 K %C3 G 27
 I $G(%C4)=27 S %C=27 K %C4 G 27
 ;
 I %MOUSE S %CRD=$$REPORT^%L2MOUSE($G(%PORT),%XMIN,%XMAX,%YMIN,%YMAX) I %CRD D  G:OK END
 .S %PRKB=0
 .S %XX=$P(%CRD,",",1),%YY=$P(%CRD,",",2)
 .S N="",OK=0 F  S N=$O(%L2NMB("MTXT",N)) Q:N=""  D  Q:OK
 ..I %L2NMB("MTXT",N,"X")-1'>%XX,%L2NMB("MTXT",N,"X")+%L2NMB("MTXT",N,"SX")+1'<%XX,%L2NMB("MTXT",N,"Y")-1'>%YY,%L2NMB("MTXT",N,"Y")+%L2NMB("MTXT",N,"SY")+1'<%YY S OK=1
 .I OK S %TO="#"_%L2NMB("MTXT",N,"C") Q
 .S N="",OK=0 F  S N=$O(%L2NMB("MFUNC",N)) Q:N=""  D  Q:OK
 ..I %L2NMB("MFUNC",N,"X")-1'>%XX,%L2NMB("MFUNC",N,"X")+%L2NMB("MFUNC",N,"SX")+1'<%XX,%L2NMB("MFUNC",N,"Y")-1'>%YY,%L2NMB("MFUNC",N,"Y")+%L2NMB("MFUNC",N,"SY")+1'<%YY S OK=1
 .I OK S %TO="$"_%L2NMB("MFUNC",N,"C") Q
 ;
READ1 ;
 I $G(%C2)=27 S %C=27 K %C2 G 27
 I $G(%C3)=27 S %C=27 K %C3 G 27
 I $G(%C4)=27 S %C=27 K %C4 G 27
 U $P:(NOECHO:NOWRAP) R *%C:0 E  H .02 R *%C:0 G:'$T READ
 I %C'=13,%C'=10 S %PRKB=1
27 I %C=27 D DELAY R *%C1:%WAIT G:%C1<0 ESC D  I C,$D(%UPRCOD(C)) X "N %CC F  R *%CC:0 E  Q" G:$T(@%UPRCOD(C))="" TO K %FLL G @%UPRCOD(C)
 .S C="" Q:%C1=27  D DELAY R *%C2:%WAIT Q:%C2=27  S:%C2>0 C=%C1_%C2 Q:%C2<0  Q:$D(%UPRCOD(C))
 .R *%C3:%WAIT Q:%C3=27  S:%C3>0 C=C_%C3 Q:$D(%UPRCOD(C))  Q:%C3<0
 .R *%C4:%WAIT Q:%C4=27  S:%C4>0 C=C_%C4
 I $G(%C1)=27 S %C=27 K %C1 G 27
 I $G(%C2)=27 S %C=27 K %C2 G 27
 I $G(%C3)=27 S %C=27 K %C3 G 27
 I $G(%C4)=27 S %C=27 K %C4 G 27
 I %C=27 G 27
 I %C=0 S %TO="" D DELAY R *%C1:%WAIT D DELAY R *%C2:%WAIT I %C1>0 S %C=$S(%C1<104!(%C1>113&(%C1<121))!(%C1>129):"0"_%C1,1:60+%C1)
 I %C=13!(%C=10) S %TO=$G(%L2NMB("MTXT",SH,"C"),"") G END
 I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))'="" G @%UPRCOD(%C)
BD ;
 I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))="" S %TO=%UPRCOD(%C) G END
 I $C(%C)="=" S %TO=$C(%C) G END
 S %TO=$TR($C(%C),%TES2,%TES1)
 I $C(%C)="." S %TO=$C(%C)
 I $C(%C)="/" S %TO=$C(%C)
 G END
TO K %FLL S %TO=%UPRCOD(C) G END
VNIZ ;
 S %TO="DW" G END
VVERX ;
 S %TO="UP" G END
PRAVO ;
 S %TO="RIGHT" G END
LEVO ;
 S %TO="LEFT" G END
PGUP ;
 S %TO="PGUP" G END
PGDN ;
 S %TO="PGDW" G END
SAVE ;
 S %TO="F9" G END
ESC ;
 S %TO="END" G END
END ;
 I '$D(%TO) S %TO=""
 ;
 I $G(%C2)=27!($G(%C3)=27)!($G(%C4)=27) S C2=27 K %C2,%C3,%C4
 U $P:(NOECHO:NOWRAP)
 W $C(27,91),"?25h"
 I %TO'=".",%TO'="/" Q $TR(%TO,%TES1,%TES2)
 I %TO="." Q "."
 I %TO="/" Q "/"
 ;
 Q
IN ;
 S %PREV=""
 S:'$D(SH1) SH1=1 S:'$D(%NMB) %NMB=1
 N %L1INIT S %L1INIT=""
 S %MOUSE=$$INIT^%L2MOUSE,%PORT=$$PORT^%L2MOUSE
 Q
CLCDN Q
DELAY Q
PUT ;
 I $D(screen)!$D(^P1VIDEO($$POS^%L2MOUSE)),$D(%L1NMB("X0")) D
 .D PUT^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2)
 Q
