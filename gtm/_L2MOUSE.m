%L2MOUSE ; [ 06.04.09 14:41 ] [ 18.03.09 13:54 ] [ 10.03.09 13:20 ]
INIT(STAM) N OK ;
 N GLD S GLD=$$^%L1GLD
 I '$$HZGTOUCH Q 0
 I '$D(@$$^W4DEVI@($P)) Q 0
 S PORT=+$$PORT^%L1CRDTC I 'PORT Q 0
 I PORT<0 S OK=1 G CRD
 N PORTN S PORTN=$G(^[GLD]dev(PORT)) I PORTN="" Q 0
 C PORTN I $P'["/vc" D DELLOCK(PORTN)
 S OK=$$^%L1MDLCK(PORTN) I 'OK Q OK
 O PORTN S OK=1
CRD I '$D(@$$^W4DEVI@($P)) Q 0
 S %XMIN=$$XMIN^%L1CRDTC
 S %XMAX=$$XMAX^%L1CRDTC
 S %YMIN=$$YMIN^%L1CRDTC
 S %YMAX=$$YMAX^%L1CRDTC
 Q OK
REPORT(%PORT,%XMIN,%XMAX,%YMIN,%YMAX) ;
 N GLD S GLD=$$^%L1GLD
 N POS,CRD
 I %PORT<0 S POS=$$POS I POS'?.P S CRD=$G(^CRDTCH(POS)) S ^(POS)="?" D:CRD=""  Q CRD
 .I $P["/pts/" S %SAY=" ! zcaer `l ^P1CRDTCH dpkez " X %XMSGV(1)
 I $G(%PORT)="" Q 0
 N %I,%A,%B,%X,%Y,%CRD,%STAT
 S %CRD=0
CYC ;
 S %CRD=0,%DLY=0.1 K U
 U %PORT:(NOWRAP:NOECHO:NOESC:NOTERM:NOCENABLE:NOFILTER)
 I $D(%L2MOUSE("A")) S %A=%L2MOUSE("A") K %L2MOUSE("A")
 I $G(%A)=85 G CYC1
 F %I=1:1:100 R *%A:0 S:%A>0 U(%I)=%A Q:$C(%A)="U"
 I $C(%A)'="U" H %DLY G:%A>0 CYC H %DLY R *%A:0 S:%A>0 U(1)=%A S ^IRA(99999)="OK" I $C(%A)'="U" G END
CYC1 S U(1)=%A S %DLY=0 H %DLY S %DLY=0
 R *%A:%DLY I $C(%A)'="T" G CYC ; 1 - TOUCH
 S U(2)=%A
 R *%A:%DLY I %A<0 G END        ; 2 - %STAT
 S U(3)=%A I U(3)'=4 G CYC
 S %STAT=%A
 U %PORT S %X="" R *%A:%DLY R *%B:%DLY   ; 3-4 - %X
 S U(4)=%A,U(5)=%B
 I %A<0!(%B<0) G END
 S %X=%A+(%B*256)
 S %Y="" U %PORT R *%A:%DLY R *%B:%DLY           ; 5-6 - %Y
 S U(6)=%A,U(7)=%B
 I %A<0!(%B<0) G END
 S %Y=%A+(%B*256)
 S %B=""
 F %I=1:1:3 U %PORT R *%A:%DLY S:%A>0 %B=%B_$C(%A) S U(%I+7)=%A ; 7-9
 I %X>($S(%XMAX<%XMIN:%XMIN,1:%XMAX)+100) G CYC
 I %Y>($S(%YMAX<%YMIN:%YMIN,1:%YMAX)+100) G CYC
 ;;N %I,%J F %I=1:1:20 D
 .F %J=1:1:10 W $C(0)
 .W "Ua00000000"
 .F %J=1:1:20 R *%A:0
 F %J=1:1:200 R *%A:0
 S %CRD=$$SCX(%X)_","_$$SCY(%Y)_","_%STAT
END U $P
 Q %CRD
 ;
SCX(%X) ;
 N %STEP S %STEP=%XMAX-%XMIN/79
 Q %X-%XMIN\%STEP+1
SCY(%Y) ;
 N %STEP S %STEP=%YMAX-%YMIN/24
 I %STEP<0 Q 25-(%Y-%YMAX\-%STEP)
 Q %Y-%YMIN\%STEP+1
 ;
DELLOCK(PORTN) ;
 N MDLOCK,OK,DJ S OK=1
 S MDLOCK="/var/lock/LCK.."_$zparse(PORTN,"NAME")
 I $$EXIST^%L1ZOS(MDLOCK) D  I OK zsy "rm "_MDLOCK
 .C MDLOCK O MDLOCK:(REWIND:READONLY) U MDLOCK R A C MDLOCK
 .S DJ=$TR(A," ","")
 .ZSY "rm /var/lock/LCK..."_DJ
 Q
 ;
KB(STAM) Q $$KB^%L1CRDTC
 ;
PORT(STAM) N GLD S GLD=$$^%L1GLD
 I '$D(@$$^W4DEVI@($P)) Q 0
 N PORT S PORT=$$PORT^%L1CRDTC Q:PORT="" 0
 I PORT<0 Q PORT
 I $G(^[GLD]dev(PORT))="" Q 0
 Q $G(^[GLD]dev(PORT))
 ;
HZGTOUCH(STAM) ;
 ;;Q 1
 N GLD S GLD=$$^%L1GLD Q:'$D(@$$^W4DEVI@($P)) 0
 N PORT S PORT=$$PORT^%L1CRDTC I 'PORT Q 0
 I '$D(%TYPCRT) D ^%L1C
 I %TYPCRT'="PC" Q 0
 I $$NO^%L1CRDTC Q 0
 I $ZGLD["/mly.gld" Q 0
 I $ZGLD["/mln.gld" Q 0
 I '$D(%L1INIT),'$D(^P1HZMS($$^%L3MYDVN)),'$G(^P1PRM("TCHALL")) Q 0
 N PORTN S PORTN=$G(^[GLD]dev(PORT)) I PORT>0,PORTN="" Q 0
 Q 1
TCHONLY(STAM) I $$HZGTOUCH,'$$KB Q 1
 Q 0
POS(STAM) ;
 I $P["/vc" Q 0
 N GLD,POS S GLD=$$^%L1GLD
 S POS=$G(^[GLD]devi1($$^%L3MYDV))
 ;;I POS="",$P["/pts" H .1 D ^%L1DEFWS S POS=$G(^[GLD]devi1($P),0)
 I POS="" S POS=0
 Q POS
