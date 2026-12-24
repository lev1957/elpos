%L1NMB(STAM) ; [ 27.03.08 09:39 ] [ 26.03.08 22:44 ] [ 21.08.07 08:09 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%NMB,%BEG,screen,%L1NMB,%MBG,%PRKB,%ZMSL) D ^%L1C
 U $P:(NOECHO:NOWRAP:CENABLE:CTRAP=$C(3))
 K %ZMSL("NMB")
 S YY0=$G(%L1NMB("ZY"),$Y) S:'$D(%PRKB) %PRKB=0
 S %W=0 I $G(%PRKB) S %W=.1
BG00 S (%C0,%C00)=""
BG0 ;
BG ;;R *%C:0 S %PRKB=1 G:$T 27 E  H %W R *%C:0 S:$T %PRKB=1 G:$T 27
 S %L1NMB("X0")=0,%L1NMB("Y0")=0,%L1NMB("X2")=80,%L1NMB("Y2")=25
 I $G(%BEG)=1 D GET^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2) S %BEG=2
 I $D(^kb($P)),'$D(%L1NMB("MTXT")) D IN1 W $C(27,91),"?25l" D VIEWRB G READ
 D IN
 D VIEWRB
 S %TO="",%KB=0
 S LINE=%NMB-.1\COLX+1,COL=%NMB-.1#COLX+.1
 W $C(27,91),"?25l"
 I LINE,COL D TXT($G(MTXT(LINE,COL)),LINE,COL,1)
READ0 S LINE1=LINE,COL1=COL
READ ;
 ;;D ^%L1MSGBR
 I $G(%C2)=27 S %C=27 K %C2 G 27
 I $G(%C3)=27 S %C=27 K %C3 G 27
 I $G(%C4)=27 S %C=27 K %C4 G 27
 I %MOUSE S %CRD=$$REPORT^%L2MOUSE($G(%PORT),%XMIN,%XMAX,%YMIN,%YMAX) I %CRD,%TO'="KB" D  G:%KB=2 BG G:'$D(MTXT(LINE,COL)) READ1 G:$D(MTXT(LINE,COL,"DIS")) READ1 S %TO=$G(MTXT(LINE,COL,"C")) G END
 .S %PRKB=0
 .S %XX=$P(%CRD,",",1),%YY=$P(%CRD,",",2)
 .S COL=%XX-X0+$G(^SMXX(%L3MYDVN))\STEPX+1,LINE=%YY-Y0+$G(^SMXY(%L3MYDVN))\STEPY+1
 .I $D(MTXT(LINE,COL,"DIS")) Q
 .I '$D(MTXT(LINE,COL)),$D(^kb($P)) D  Q
 ..S ^kb($P)=%XX_"\"_%YY,%KB=2 D PUT
 .I $G(COL1),$G(LINE1),$D(MTXT(LINE1,COL1)) D TXT($G(MTXT(LINE1,COL1)),LINE1,COL1,0)
 .I $G(LINE),$G(COL),$D(MTXT(LINE,COL)) D TXT($G(MTXT(LINE,COL)),LINE,COL,1)
 .S LINE1=LINE,COL1=COL
READ1 I %TO="KB" S %TO=""
 I $G(%C2)=27 S %C=27 K %C2 G 27
 I $G(%C3)=27 S %C=27 K %C3 G 27
 I $G(%C4)=27 S %C=27 K %C4 G 27
 U $P:(NOECHO:NOWRAP) R *%C:0 E  H .02 R *%C:0 G:'$T READ
 I %C'=13,%C'=10 S %PRKB=1
 ;;I %C=32!(%C>47&(%C<58))!(%C>96&(%C<122)) S %PRKB=1
27 I %C=27 D DELAY R *%C1:%WAIT G:%C1<0 ESC D  I C,$D(%UPRCOD(C)) X "N %CC F  R *%CC:0 E  Q" G:$T(@%UPRCOD(C))="" TO K %FLL G @%UPRCOD(C)
 .S C="" Q:%C1=27  D DELAY R *%C2:%WAIT Q:%C2=27  S:%C2>0 C=%C1_%C2 Q:%C2<0  Q:$D(%UPRCOD(C))
 .R *%C3:%WAIT Q:%C3=27  S:%C3>0 C=C_%C3 Q:$D(%UPRCOD(C))  Q:%C3<0
 .R *%C4:%WAIT Q:%C4=27  S:%C4>0 C=C_%C4
 I $G(%C1)=27 S %C=27 K %C1 G 27
 I $G(%C2)=27 S %C=27 K %C2 G 27
 I $G(%C3)=27 S %C=27 K %C3 G 27
 I $G(%C4)=27 S %C=27 K %C4 G 27
 I %C=27 G 27
 ;;I %C=27 G ESC
 I %C=0 S %TO="" D DELAY R *%C1:%WAIT D DELAY R *%C2:%WAIT I %C1>0 S %C=$S(%C1<104!(%C1>113&(%C1<121))!(%C1>129):"0"_%C1,1:60+%C1)
 I %C=13!(%C=10) S %TO=$G(MTXT(LINE,COL,"C"),"ENTER") G END
 I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))'="" G @%UPRCOD(%C)
BD ;
 I $D(%UPRCOD(%C)),$T(@%UPRCOD(%C))="" S %TO=%UPRCOD(%C) G END
 I $C(%C)="=" S %TO=$C(%C) G END
 S %TO=$TR($C(%C),%TES2,%TES1)
 I $C(%C)="." S %TO=$C(%C)
 I $C(%C)="/" S %TO=$C(%C)
 G END
TO K %FLL S %TO=%UPRCOD(C) G END
TXT(%FRAZA,LINE,COL,INV) ;
 S:COL<1 COL=1 S:COL>COLX COL=COLX
 S:LINE<1 LINE=1 S:LINE>COLY LINE=COLY
 N %XX,%YY,%DLG,%I,%CHAST
 S %FRAZA=$TR($TR(%FRAZA,%TES1,%TES2),%TEN,%THB)
 I $D(%L1NMB("HZM"))!$D(%L1NMB("LINE"))!$D(%L1NMB("HIST")) S %DLG=STEPX-2 D DELG^%L1SCPC
 I '$G(INV) X %LIGHT
 I $G(INV),'$D(MTXT(LINE,COL,"DIS")) W %CV("WB"),%CV("RF")
 I '$G(INV) W %L1RBCL,%CV("YF") I $D(MTXT(LINE,COL,"DIS")) W %CV("RF")
 S %YY=Y0+(LINE-1*STEPY)
 S %XX=X0+(COL-1*STEPX)+1
 I '$D(%L1NMB("HZM")),'$D(%L1NMB("LINE")),'$D(%L1NMB("HIST")) S:$L(%FRAZA)>4 %XX=%XX-1 X %POSIC W $S($L(%FRAZA)<3:" "_%FRAZA_" ",1:%FRAZA)
 I $D(%L1NMB("HZM"))!$D(%L1NMB("LINE"))!$D(%L1NMB("HIST")) N %I F %I=1:1 Q:'$D(%CHAST(1,%I))  D
 .I %I=2,$E(%CHAST(1,%I))=" ",$E(%CHAST(1,1),$L(%CHAST(1,1)))=" " S %CHAST(1,%I)=$E(%CHAST(1,%I),2,255)_" "
 .X %POSIC W %CHAST(1,%I) S %YY=%YY+1
 X %XCL Q
VNIZ ;
 D CLCDN
 S:'$D(COLY) COLY=1
 I '$D(LINE) S %TO="VNIZ" G END
 I LINE+1>COLY S %TO="VNIZ" G END
 I COLY=1 S %TO="VNIZ" G END
 S %PRKB=0
 I '$D(MTXT(LINE+1,COL)) G READ
 D TXT($G(MTXT(LINE,COL)),LINE,COL,0) ;
 S LINE=LINE+1
 D TXT($G(MTXT(LINE,COL)),LINE,COL,1) ;
 S LINE1=LINE,COL1=COL
 G READ1
VVERX ;
 D CLCDN
 I '$D(COLY) S COLY=1
 I '$D(LINE) S %TO="VVERX" G END
 I LINE<2 S %TO="VVERX" G END
 I COLY=1 S %TO="VVERX" G END
 S %PRKB=0
 I '$D(MTXT(LINE-1,COL)) G READ
 D TXT($G(MTXT(LINE,COL)),LINE,COL,0) ;
 S LINE=LINE-1
 D TXT($G(MTXT(LINE,COL)),LINE,COL,1) ;
 S LINE1=LINE,COL1=COL
 G READ1
PRAVO ;
 I '$D(COLX) S COLX=1
 I COLX=1 S %TO="PRAVO" G END
 I '$D(COL) S %TO="PRAVO" G END
 I COL+1>COLX S %TO="PRAVO" G END
 D CLCDN
 S %PRKB=0
 I '$D(MTXT(LINE,COL+1)) G READ
 D TXT($G(MTXT(LINE,COL)),LINE,COL,0) ;
 S COL=COL+1
 D TXT($G(MTXT(LINE,COL)),LINE,COL,1) ;
 G READ0
LEVO ;
 I '$D(COLX) S COLX=1
 I '$D(COL) S %TO="LEVO" G END
 I COL<2 S %TO="LEVO" G END
 I COLX=1 S %TO="LEVO" G END
 D CLCDN
 S %PRKB=0
 I '$D(MTXT(LINE,COL-1)) G READ
 D TXT($G(MTXT(LINE,COL)),LINE,COL,0) ;
 S COL=COL-1
 D TXT($G(MTXT(LINE,COL)),LINE,COL,1) ;
 G READ0
 ;ENTER S %TO="" G END
END ;
 I '$D(%TO) S %TO=""
 ;
 ;;I %TO="SHIFT" D  G READ
 .x %chista D PUT
 .I '$D(%L1NMB("ALB")) S %L1NMB("ALB")=1 D IN,VIEWRB S %XX=%L1NMB("ZX"),%YY=%L1NMB("ZY") X %POSIC D PC^%ZMSL Q
 .K %L1NMB("ALB") D IN,VIEWRB S %XX=%L1NMB("ZX"),%YY=%L1NMB("ZY") X %POSIC D PC^%ZMSL Q
 ;
 I %TO="KB" S %KB='%KB D  G READ
 .I %KB D  Q
 ..X %chista D PUT
 ..D IN1,VIEWRB
 ..S ^kb($P)=""
 .; - '%KB
 .x %chista D PUT
 .D IN,VIEWRB
 .K ^kb($P)
 ;
 I $G(%C2)=27!($G(%C3)=27)!($G(%C4)=27) S C2=27 K %C2,%C3,%C4
 U $P:(NOECHO:NOWRAP)
 W $C(27,91),"?25h"
 I $D(LINE),$D(COLX),$D(COL) S %NMB=LINE-1*COLX+COL ;;,%ZMSL("NMB")=%NMB
 I $G(%L1NMB("ALB"))'=1,%TO="," Q %TO
 I $G(%L1NMB("ALB"))'=1,%TO="'" Q %TO
 I %TO'=".",%TO'="/" Q $TR(%TO,%TES1,%TES2)
 I %TO="." Q "."
 I %TO="/" Q "/"
ESC S %TO="ESC" G END
 ;
 Q
VIEWRB ;
 I $D(%L1NMB("MTXT")) D VIEWMTXT Q
 N I,J
 F I=Y0:STEPY:Y2-STEPY F J=X0:STEPX:X2-STEPX D
 .W %LIGHT1 W %CV("CF")
 .D TV^%L1RBUA(I,J,I+STEPY,J+STEPX)
 ; W %HBR
 S I=0
 F I=1:1:COLY F J=1:1:COLX D
 .D TXT($G(MTXT(I,J)),I,J,0)
 .I $G(MTXT(I,J,"C"))=$G(MTXT(I+1,J,"C")) D
 ..W %LIGHT1 W %CV("CF")
 ..S %YY=Y0+(STEPY*I-1),%XX=X0+(STEPX*(J-1)-1) X %POSIC D VLIN W $J("",STEPX-1) D VLIN
 Q
VLIN ;
 I %TYPCRT["PC" W $C(179) Q
 I %TYPCRT["VT5" W $C(27)_"(0"_$C(120)_$C(27),"(B" Q
 W "|"
 Q
IN ;
 S %L1RBCL=%CV("MB")
 S %PREV=""
 S STEPY=2,STEPX=6
 S COLY=3,COLX=10
 I $D(%L1NMB("ALB")) S COLY=5,STEPY=2
 I $D(%L1NMB("HZM")) S COLY=1,STEPX=8,STEPY=3
 I $D(%L1NMB("LINE")) S COLY=1,STEPX=8,STEPY=3
 I $D(%L1NMB("HIST")) S COLY=1,STEPX=10,STEPY=3
 I $D(%L1NMB("VIEW")) S COLY=1,STEPX=12,STEPY=2
 S:'$D(COL1) COL1=1 S:'$D(LINE1) LINE1=1 S:'$D(%NMB) %NMB=1
 S Y0=$S($G(YY0)>12:2,1:14)
 I $D(%L1NMB("ALB")),$D(%L1NMB("ALB","Y0")) S Y0=%L1NMB("ALB","Y0")
 S X0=1
 S Y2=Y0+(STEPY*COLY),X2=X0+(STEPX*COLX)
 N %L1INIT S %L1INIT=""
 S %MOUSE=$$INIT^%L2MOUSE,%PORT=$$PORT^%L2MOUSE
 ;
 I $D(%L1NMB("VIEW")) K MTXT D  Q
 .S Y0=23,X0=8 S MTXT("MIN")=1
 .N I,J,T,T1 F I=1:1 S T=$T(TEXT6+I),T1=$T(TEXT7+I) Q:T=""  Q:T["Q  ;"  D
 ..F J=1:1:$L(T,";")-2 S MTXT(I,J)=$P(T,";",J+1),MTXT(I,J,"C")=$P(T1,";",J+1)
 .D PRMXY
 ;
 I $D(%L1NMB("HZM")) K MTXT D  Q
 .S Y0=22,X0=0 S MTXT(1,1,"DEF")=""
 .N I,J,T,T1 F I=1:1 S T=$T(TEXT4+I),T1=$T(TEXT5+I) Q:T=""  Q:T["Q  ;"  D
 ..F J=1:1:$L(T,";")-2 S MTXT(I,J)=$P(T,";",J+1),MTXT(I,J,"C")=$P(T1,";",J+1)
 .D PRMXY
 ;
 I $D(%L1NMB("LINE")) K MTXT D  Q
 .S Y0=21
 .N I,J,T,T1 S I=1,T=$T(TEXT8+I),T1=$T(TEXT9+I) D
 ..F J=1:1:$L(T,";")-2 S MTXT(I,J)=$P(T,";",J+1),MTXT(I,J,"C")=$P(T1,";",J+1)
 .I '$D(%MBG("MIUN")) S MTXT(1,8,"DIS")=""
 .I '$D(%MBG("MOVE")) S MTXT(1,9,"DIS")=""
 .I $D(%MBG("DELAS")) S MTXT(1,6,"DIS")=""
 .S I=2
 .S X0=80-(($L(T,";")-2)*(STEPX))\2
 .D PRMXY
 ;
 I $D(%L1NMB("HIST")) K MTXT D  Q
 .S Y0=22,X0=5
 .N I,J,T,T1 F I=1:1 S T=$T(TEXT10+I),T1=$T(TEXT11+I) Q:T=""  Q:T["Q  ;"  D
 ..F J=1:1:$L(T,";")-2 S MTXT(I,J)=$P(T,";",J+1),MTXT(I,J,"C")=$P(T1,";",J+1)
 .D PRMXY
 ;
 I $G(%L1NMB("ALB"))=1 K MTXT D  S:'$D(%NMB)!($G(%NMB)=1)!$G(%PRKB) %NMB=12 Q
 .N I,J,T,T1 F I=1:1 S T=$T(TEXT2+I),T1=$T(TEXT3+I) Q:T=""  Q:T["Q  ;"  D
 ..F J=1:1:$L(T,";")-2 S MTXT(I,J)=$P(T,";",J+1),MTXT(I,J,"C")=$P(T1,";",J+1)
 .D PRMXY
 ;
 I $G(%L1NMB("ALB"))=2 K MTXT D  Q
 .N I,J,T,T1 F I=1:1 S T=$T(TEXT12+I),T1=$T(TEXT13+I) Q:T=""  Q:T["Q  ;"  D
 ..F J=1:1:$L(T,";")-2 S MTXT(I,J)=$P(T,";",J+1),MTXT(I,J,"C")=$P(T1,";",J+1)
 .D PRMXY
 ;
 I $D(%L1NMB("MTXT")) K COLX,COLY,STEPX,STEPY Q
 ; --------------- NORMAL
 K MTXT D  S %NMB=7 ;S:'$D(%NMB)!$G(%PRKB)!($G(%NMB)=1) %NMB=7
 .N I,J,T,T1 F I=1:1 S T=$T(TEXT+I),T1=$T(TEXT1+I) Q:T=""  Q:T["Q  ;"  D
 ..F J=1:1:$L(T,";")-2 S MTXT(I,J)=$P(T,";",J+1),MTXT(I,J,"C")=$P(T1,";",J+1)
 .D PRMXY
 I $D(%L1NMB("=")) S %NMB=2 K %L1NMB("=")
 Q
IN1 ;
 S %PREV="",%TO="",%KB=1
 S %L1RBCL=%CV("MB")
 N %L1INIT S %L1INIT=""
 S %MOUSE=$$INIT^%L2MOUSE,%PORT=$$PORT^%L2MOUSE
 S STEPY=3,STEPX=6
 S COLY=1,COLX=1,(COL,LINE,COL1,LINE1)=1,%NMB=1
 S Y0=$S($Y>5:1,1:21),X0=1
 I $P($G(^kb($P)),"\") S X0=$P($G(^kb($P)),"\")-2 S:X0<1 X0=1 S:X0>74 X0=74
 I $P($G(^kb($P)),"\",2) S Y0=$P($G(^kb($P)),"\",2)-2 S:Y0>21 Y0=21 S:Y0<1 Y0=1
 S Y2=Y0+(STEPY*COLY),X2=X0+(STEPX*COLX)
 K MTXT S MTXT(1,1)="KB",MTXT(1,1,"C")="KB"
 Q
VIEWMTXT ;
 N I,J
 S I="" F  S I=$O(MTXT(I)) Q:I=""  I I?1N.N
 .S J="" F  S J=$O(MTXT(I,J)) Q:J=""  I J?1N.N D
 ..S %X1=MTXT(I,J,"X")
 ..S %Y1=MTXT(I,J,"Y")
 ..S %X2=%X1+MTXT(I,J,"SX")
 ..S %Y2=%Y1+MTXT(I,J,"SY")
 ..D TV^%L1RBUA(%Y1,%X1,%Y2,%X2)
 Q
CLCDN Q
DELAY Q
TEXT ;
 ;;ESC;DEL;UP;DN;POPUP;;ENT;
 ;;1;2;3;F5;F6;F7;ER ;
 ;=;4;5;6;F8;F9;F10;DELL;
 ;;7;8;9;F1;F2;HOME;END;
 ;;0;.;*;-;PGUP;PGDN;KB;
 Q  ;
TEXT1 ;
 ;=;ESC;DEL;VVERX;VNIZ;VNIZE;ENTER;ENTER;
 ;=;1;2;3;ADDL;DELL;COR;ENTER;
 ;=;4;5;6;FIND;SAVE;REST;MOD;
 ;=;7;8;9;CHISTS;CHISTE;HOME;ENDS;
 ;=;0;.;*;-;PGUP;PGDN;KB;
 Q  ;
TEXT0 ;
 ;ESC;=;DEL;UP;DN;POPUP;ENT;
 ;1;2;3;F5;F6;F7;ENT;
 ;4;5;6;F8;F9;F10;DELL;
 ;7;8;9;F1;F2;HOME;END;
 ;0;.;*;-;PGUP;PGDN;KB;
 Q  ;
TEXT01 ;
 ;ESC;=;DEL;VVERX;VNIZ;VNIZE;ENTER;
 ;1;2;3;ADDL;DELL;COR;ENTER;
 ;4;5;6;FIND;SAVE;REST;MOD;
 ;7;8;9;CHISTS;CHISTE;HOME;ENDS;
 ;0;.;*;-;PGUP;PGDN;KB;
 Q  ;
TEXT2 ;
 ;ESC;f;e;d;c;b;a;`;UP;DN;POPUP;ENT;
 ;m;n;l;j;k;i;h;g;F6;F7;DELL;SHIFT;
 ;u;v;s;t;r;q;o;p;+;F9;<-;->;
 ;z;y;x;w;.;,; ;-;=;F10;/;';
 ;1;2;3;4;5;6;7;8;9;0;DEL;KB;
 Q  ;
TEXT3 ;
 ;ESC;f;e;d;c;b;a;`;VVERX;VNIZ;VNIZE;;
 ;m;n;l;j;k;i;h;g;DELL;COR;MOD;SHIFT;
 ;u;v;s;t;r;q;o;p;+;SAVE;LEVO;PRAVO;
 ;z;y;x;w;.;,; ;-;=;REST;/;';
 ;1;2;3;4;5;6;7;8;9;0;DEL;KB;
 Q  ;
TEXT4 ;
 ;dqtcde d`ivi;zncew  dxey ;d`ad  dxey ;mcew sc ;`ad sc ;hixt yetig;dpnfd zbvd ;dxey lehia;zepey ;mihixt ztqed;
 Q  ;
TEXT5 ;
 ;=;VVERX;VNIZ;PGUP;PGDN;DELL;CHISTE;MOD;VNIZE;FIND;
 Q  ;
TEXT6 ;
 ;   d`ivi;zncew dxey;d`ad dxey; mcew sc ;  `ad sc;
 Q  ;
TEXT7 ;
 ;ESC;VVERX;VNIZ;PGUP;PGDN;
 Q  ;
TEXT8 ;
 ;d`ivi ;zncew  dxey ;d`ad  dxey ;mcew sc ;`ad sc ;dxey lehia;zepey ;oein  ;dxey qpkd;
 Q  ;
TEXT9 ;
 ;=;VVERX;VNIZ;PGUP;PGDN;MOD;VNIZE;FIND;INS;
 Q  ;
TEXT10 ;
 ;d`ivi ;zncew  dxey ;d`ad  dxey ;mcew sc ;`ad sc ;zepey ; dpnfd zbvd ;
 Q  ;
TEXT11 ;
 ;=;VVERX;VNIZ;PGUP;PGDN;VNIZE;SAVE;
 Q  ;
TEXT12 ;
 ;ESC;A;B;C;D;E;F;G;UP;DN;POPUP;ENT;
 ;H;I;J;K;L;M;N;O;F6;F7;DELL;SHIFT;
 ;P;Q;R;S;T;U;V;W;F8;F9;<-;->;
 ;X;Y;Z;%;.;,; ;-;=;+;/;';
 ;1;2;3;4;5;6;7;8;9;0;DEL;KB;
 Q  ;
TEXT13 ;
 ;ESC;A;B;C;D;E;F;G;VVERX;VNIZ;VNIZE;;
 ;H;I;J;K;L;M;N;O;DELL;COR;MOD;SHIFT;
 ;P;Q;R;S;T;U;V;W;FIND;SAVE;LEVO;PRAVO;
 ;X;Y;Z;%;.;,; ;-;=;+;/;';
 ;1;2;3;4;5;6;7;8;9;0;DEL;KB;
 Q  ;
PUT ;
 I $D(screen)!$D(^P1VIDEO($$POS^%L2MOUSE)),$D(%L1NMB("X0")) D
 .D PUT^%VIDEO("screen",%L1NMB("X0"),%L1NMB("Y0"),%L1NMB("X2"),%L1NMB("Y2"),2)
 Q
PRMXY ;
 S COLX=J,COLY=I-1,X2=X0+(COLX*STEPX),Y2=Y0+(COLY*STEPY)
 Q
