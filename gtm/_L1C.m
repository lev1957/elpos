%L1C ;  [ 05.02.26 10:31 ] [ 16.02.25 04:06 ] [ 
 ;----------------------------------------------------------------------
 ;-- NASTROYKI ZDOC-7
 ; CONNECTION TYPE - SECURE SHELL
 ; LAYOUT/FONTS - HEBREW/LATIN
 ; EMULATION - VT220 8 BIT / BLI UTF8
 ;----------------------------------------------------------------------
 S %XMSG(0)=+$G(^PL("LAN"),-1)
 ;;S GLD=$$^%L1GLD()
 S %L3GLD=$$^%L1GLD()
 S %l1b="U $P W $G(%CLI),$ZPOS_"":""_$G(%CCL),! ZP @$ZPOS U $P W ! B"
 S %ENGLISH=(%XMSG(0)>1!($G(^m(1))?.P1U.E))
 S %TYPCRT=$$^%L1TYPCR()
 S %L3MYDVN=$$^%L3MYDVN()
 S %L3MYDV=$$^%L3MYDV()
 S %OPT=$S(%TYPCRT["PC":1,1:65)
 S %WAIT=0 I %TYPCRT="PC1" S %WAIT=1
 ;K %HBRY I %XMSG(0)'>1 S %HBRY=""
 S %HBR="",%ENG="" S %DELAY=50000
 S %HBR0="" I $G(%XMSG(0))>1 S %HBR=%HBR0
 S (%MODE80,%MODE132)=""
 ;I %TYPCRT["PC" S %MODE80=$C(27)_"[64"_$C(34)_"p"_$C(155)_"?3l"_$C(155)_"61"_$C(34)_"p"
 I %TYPCRT["VT5" S %MODE80=$C(27)_"[?3l"
 ;;I %TYPCRT["PC" S %MODE132=$C(27)_"[64"_$C(34)_"p"_$C(155)_"?3l"_$C(155)_"?3h"_$C(155)_"61"_$C(34)_"p"
 I $P=1 S %MODE132=$C(27)_"[64"_$C(34)_"p"_$C(155)_"?3l"_$C(155)_"?3h"_$C(155)_"61"_$C(34)_"p"
 I %TYPCRT["VT5" S %MODE132=$C(27)_"[?3h"
 S %CS=$C(27,91,63,50,53,104)
 S %ENG="" ;$C(27,41,76)
 I %TYPCRT["VT" S (%ENG,%HBR)=""
 ;;S %ENGLISH="$G(^m(1))?.P1U.E!(%XMSG(0)>1)"
 S %LIGHT="W *27,""[1m"""
 S %LIGHT1=$C(27)_"[1m"
 S %L1DEV="$S($$^%L3MYLPT():$$^%L3MYLPT(),$D(^PL(""LP"")):^(""LP""),1:3)"
 S %L1SUG="$S($$SUG^%L3MYLPT():$$SUG^%L3MYLPT(),$$^%L3MYLPT:5,$D(^PL(""LP"",""SUG"")):^(""SUG""),1:5)"
 S %CVET=$$^%L3CVET
 I $D(^VIEWONLY) S %CVET=0
 D
 .S %CV("BCF")=$C(27,91)_"30m"
 .S %CV("RF")=$C(27,91)_"31m"
 .S %CV("GF")=$C(27,91)_"32m"
 .S %CV("YF")=$C(27,91)_"33m"
 .S %CV("BF")=$C(27,91)_"34m"
 .S %CV("MF")=$C(27,91)_"35m"
 .S %CV("CF")=$C(27,91)_"36m"
 .S %CV("WF")=$C(27,91)_"37m"
 .S %CV("BCB")=$C(27,91)_"40m"
 .S %CV("RB")=$C(27,91)_"41m"
 .S %CV("GB")=$C(27,91)_"42m"
 .S %CV("YB")=$C(27,91)_"43m"
 .S %CV("BB")=$C(27,91)_"44m"
 .S %CV("MB")=$C(27,91)_"45m"
 .S %CV("CB")=$C(27,91)_"46m" ;; S %CV("BB")=%CV("CB"),%CV("WF")=%CV("BF")
 .S %CV("WB")=$C(27,91)_"47m"
 .S %CL0=$$CL0^%L3CVET
 .S %CL1=$C(27,91)_"45;37m"
 .S %CL2=$C(27,91)_"47;31m"
 .N N I '%CVET S N="" F  S N=$O(%CV(N)) Q:N=""  S %CV(N)=""
 .I '%CVET S (%CL0,%CL1,%CL2)=""
 s %pravo=$C(27,91,67)
 s %levo=$C(27,91,68)
 s %vniz=$C(27,91,66)
 s %vverx=$C(27,91,65)
 s %pravon="w $C(27,91),%pn,$C(67)"
 s %levon="w $C(27,91),%pn,$C(68)"
 s %vnizn="w $C(27,91),%pn,$C(66)"
 s %vverxn="W $C(27,91),%pn,$C(65)"
 s %POSIC="S:%YY>24&(%TYPCRT[""VT"") %YY=24 W $C(27,91),(%YY\1+1),"";"",(%XX\1+1),""H"""
 ; s %POSIC="S:%YY>24 %YY=24 W $C(27,91),(%YY\1),"";"",(%XX\1),""H"""
 s %POSIC1="W $C(27,91),%YY,"";"",%XX,""H"""
 S %SCROLL="W $C(27,91),%Y1,"";"",%Y2,$C(114) W $C(27,91),%Y1,"";"",1,""H"""
 s %vverxe=$C(27,91,48,59,48,72)
 S ZPT00=""",""",ZPT01=",""",SKOB01=""")",SKOB02="("""
 ;;S %XCL="W $C(27,91,48,109) W:$G(%CVET) %CL0"
 S %XCL="W $C(27,91,48,109) W:$G(%CVET) %CL0 W:$D(%HBRY)&(%TYPCRT'[""VT"") %HBR"
 S %CCL=$C(27,91,48,109)
 S:$G(%CVET) %CCL=%CCL_%CL0
 S %chists=$C(27,91,75),%chiste="W $C(27,91,74)",%chista="X %XCL W:%CVET %CV(""BB""),%CV(""WF"") W *27,""[1;1H"" W $C(27,91),2,""J"",#"
 I %TYPCRT="VT220" S %chists=$C(27,91,48,75) ;,%chista="W $C(27,91,50,74) W #",%chiste="W $C(27,91,74)"
 s PEREX="W *13,%chists"
 I %TYPCRT="PC1" S %CLI=$C(27,91,55,109)
 E  S %CLI=$C(27,91,55,109)
 I %CVET S %CLI=%CV("WB")_%CV("BF")
 ;
    S %TEN1="XEUGPA>HIBC;VZJYLFK`W,RSMDNO'/Q????????­????????¤f????????·????????¸????????¹w????????»????????¼????????½????????¥????????«g????????¨????????¦????????²????????�b�š?¬?????¬???????¬??????�`z¬????¬??????¬?????????????©????????°/"
    S %TES1="abcdgehiklmoprtvyz,`xwfjqsu/'." ; . -> ,
    S %TES2="cdsvjuyhfkoibgpma,'trezlx;"_$S(%XMSG(0)<0:$C(149),1:$C(245))_"qw/"
     S %TEN="qwertyuiopasdfghjkl;'zxcvbnm,/"
    S %THB="/'"_$C(247)_$C(248)_$C(224)_$C(232)_$C(229)_$C(239)_$C(237)
    S %THB=%THB_$C(244)_$C(249)_$C(227)_$C(226)_$C(235)_$C(242)_$C(233)
    S %THB=%THB_$C(231)_$C(236)_$C(234)_$C(243)_","_$C(230)_$C(241)_$C(225)
    S %THB=%THB_$C(228)_$C(240)_$C(238)_$C(246)_$C(250)_$C(46)_$C(245)
    I %TYPCRT["VT" S %THB=%TEN
    I %XMSG(0)<0 D
    .N %J F %J=1:1:$L(%THB) S $E(%THB,%J)=$S($A(%THB,%J)>223:$C($A(%THB,%J)-96),1:$E(%THB,%J))
   S %TBIG="QWERTYUIOPASDFGHJKL;'ZXCVBNM,./????????­????????¤f????????·????????¸????????¹w????????»????????¼????????½????????¥????????«g????????¨????????¦????????²????????�b�š?¬?????¬???????¬??????�`z¬????¬??????¬?????????????©????????°/"  ; CAPS LOCK +
 S %TSMALL=%TEN
 ;
 S %XMSG="N %SAY2,%CLSAY,%INVR,%RGST,%RBUA,z N:'$D(%L1GETR) %XX,%YY S z="","",%SAY2=$P(%SAY,""++"",2),%YY=$P(%SAY2,z),%XX=$P(%SAY2,z,2),%RGST=$P(%SAY2,z,3),%INVR=$P(%SAY2,z,4),%RBUA=$P(%SAY2,z,5),%CLSAY=$P(%SAY2,z,6) X %XMSG(1)"
 S %XMSG(1)="Q:$L($P)<3  U $P:(NOECHO:NOWRAP) N %SAY3,%CLS1,%CLS2,%XX1,%XX2 S %SAY3=$P(%SAY,""++"",3) S %CLS1=$P(%SAY3,"","") S %CLS2=$P(%SAY3,"","",2) X %XMSG(2)"
 ;;S %XMSG(2)="N %SAY1 S %SAY1=$P(%SAY,""++"") S:%RGST[""H""!(%SAY?.E1L.E) %SAY1=$TR($TR(%SAY1,%TES1,%TES2),%TEN,%THB) X %XMSG(3),%XMSG(4),%XMSG(5),%XMSG(6),%XMSG(7)"
 S %XMSG(2)="N %SAY1 S %SAY1=$P(%SAY,""++"") S:%RGST[""H""!(%SAY?.E1L.E) %SAY1=$$W^%L1C(%SAY1) X %XMSG(3),%XMSG(4),%XMSG(5),%XMSG(6),%XMSG(7)"
 S %XMSG(3)="S:$E(%XX,$L(%XX))="">"" %XMSG(10)=1,%XX=+%XX I %XX?1N.N,%YY?1N.N,%XX<81,%YY<25 X %POSIC"
 S %XMSG(4)="W:%CLSAY=""C"" *13,%chists X:%CLSAY=""C"" %XMSG(3) W:%INVR=""I"" %CLI"
 S %XMSG(41)="X:$E(%CLS1,4)=""L""!($E(%CLS2,4)=""L"") %XMSG(12) I $L(%CLS1),$L(%CLS2) W:$D(%CV(%CLS1)) %CV(%CLS1) W:$D(%CV(%CLS2)) %CV(%CLS2)"
 S %XMSG(5)="X %XMSG(50) D:%RBUA=""R""&'$D(%ZMSFO) TV^%L1RBUA(%YY,%XX1,%YY+2,%XX2) X %POSIC X %XMSG(41),%XMSG(51)"
 S %XMSG(50)="S %XX1=$S($E(%RGST)=""E"":%XX,1:%XX-$L($TR(%SAY1,""{}"",""""))),%XX2=$S($E(%RGST)=""E"":%XX+$L($TR(%SAY1,""{}"",""""))+2,1:%XX+1)"
 S %XMSG(51)="W:%TYPCRT'[""VT"" %HBR I $E(%RGST)=""H"" S:$D(%XMSG(10)) %XX=80-%XX S %XX=%XX-$L($TR(%SAY1,""{}"","""")) S:%XX<0 %XX=0 X %POSIC"
 ;S %XMSG(6)=" %XMSG(8) I $E(%RGST,2)=""H"" K %CLS1,%CLS2 I $E(%RGST)=""H"" S %XX=%XX-1 S:%XX<0 %XX=0 X %POSIC"
 S %XMSG(6)="X %XMSG(8) I $E(%RGST,2)=""H"" K %CLS1,%CLS2 I $E(%RGST)=""H"" S %XX=%XX-1 S:%XX<0 %XX=0 X %POSIC"
 S %XMSG(7)="W:(%TYPCRT[""PC"") %HBR X %XCL K %SAY1,%RGST,%INVR,%XMSG(10)"
 ; ---
 S %XMSG(8)="N I W $P(%SAY1,""{}"") F I=2:1:$L(%SAY1,""{}"") W:I#2&(%INVR=""I"")!('(I#2)&(%INVR'=""I"")) %CLI X:I#2&(%INVR'=""I"")!('(I#2)&(%INVR=""I"")) %XCL,%XMSG(41) W $P(%SAY1,""{}"",I)"
 S %XMSG(11)="N %L F %L=1:1:$L($P(%SAY1,""{}"")) I $E(%SAY1,%L)'="" "" S %L=%L-1 Q"
 S %XMSG(12)="X %LIGHT S %CLS1=$TR($E(%CLS1,1,3),"" "",""""),%CLS2=$TR($E(%CLS2,1,3),"" "","""") X %LIGHT"
 I '%ENGLISH S %XMSGN="N %SAY1,%SAY1X S %SAY1=$P(%SAY,""++""),%SAY1X=80-(80-$L($TR(%SAY1,""{}"",""""))\2) S %SAY=%SAY1_""++24,""_%SAY1X_"",HH,I,,C++RB,WF"" X %XMSG" ; S $Y=24"
 I %ENGLISH S %XMSGN="N %SAY1,%SAY1X S %SAY1=$P(%SAY,""++""),%SAY1X=(80-$L($TR(%SAY1,""{}"",""""))\2) S %SAY=%SAY1_""++24,""_%SAY1X_"",EE,I,,C++RB,WF"" X %XMSG" ; S $Y=24"
 I '%ENGLISH S %XMSGV="Q:$L($P)<3  N %SAY1,%SAY1X S %SAY1=$P(%SAY,""++""),%SAY1X=80-(80-$L($TR(%SAY1,""{}"",""""))\2) S %SAY=%SAY1_""++0,""_%SAY1X_"",HH,I,,C++RF,WB"" X %XMSG" ; S $Y=0"
 I %ENGLISH S %XMSGV="Q:$L($P)<3  N %SAY1,%SAY1X S %SAY1=$P(%SAY,""++""),%SAY1X=80-$L($TR(%SAY1,""{}"",""""))\2 S %SAY=%SAY1_""++0,""_%SAY1X_"",EE,I,,C++RF,WB"" X %XMSG" ;S $Y=0"
 S %XMSGV(1)="Q:$L($P)<3  W *7,*7,*7 W:$G(%CVET) %CV(""WB""),%CV(""RF"") N %SAY2 S %SAY2=$J("""",$L($P(%SAY,""++""))) X %XMSGV H $S($L(%SAY2)<15:1,$L(%SAY2)<30:2,$L(%SAY2)<60:3,1:4) S %SAY="""" X %XCL X %XMSGV X %XCL"
 S %XMSGV("ER")="N i F i=1:1:5 W *7 ;S %SAY="" ! d ` i b y "" X %XMSGV"
 S %XMSGN("ER")="N i F i=1:1:5 W *7 ;S %SAY="" ! d ` i b y "" X %XMSGN"
 I %XMSG(0)>1 S %XMSGV("ER")="S %SAY="" E R R O R ! "" X %XMSGV(1)"
 S %XMSGV("NO")="S %SAY="" ! mipezp oi` "" X %XMSGV(1)"
 I %XMSG(0)>1 S %XMSGV("NO")="S %SAY="" Has no data ! "" X %XMSGV(1)"
 S %XMSGN(1)="Q:$L($P)<3  W *7,*7,*7 N %SAY2 S %SAY2=$J("""",$L($P(%SAY,""++""))) X %XMSGN H $S($L(%SAY2)<15:1,$L(%SAY2)<30:2,$L(%SAY2)<60:3,1:4) X %XCL S %SAY="""" X %XMSGN X %XCL"
 S %LEVO=68,%PRAVO=67,%VNIZ=66,%VVERX=65,%VVERXE=72,%CHISTE=74,%CHISTS=75
 S ZWEZD="*******************************************************************"
 S %DEL=8
 S %UPRCOD("0132")="BEGF"
 S %UPRCOD("04")="BEGF"
 S %UPRCOD("039")="BEGF"
 S %UPRCOD("0118")="ENDF"
 S %UPRCOD("0101")="ENDF"
 S %UPRCOD("2843")="ENDF"
 S %UPRCOD("0100")="ENDF"
 S %UPRCOD(7968)="LEVO"
 S %UPRCOD(9168)="LEVO"
 S %UPRCOD(5147)="LEVO"
 S %UPRCOD(9167)="PRAVO"
 S %UPRCOD(4891)="PRAVO"
 S %UPRCOD(7967)="PRAVO"
 S %UPRCOD(9172)="HOME"
 S %UPRCOD(9149126)="HOME"
 I %TYPCRT["VT5"  S %UPRCOD(915052126)="HOME"
 S %UPRCOD("071")="HOME"
 S %UPRCOD("0119")="BEGF"
 ;;S %UPRCOD("039")="VVERXE"
 S %UPRCOD("0117")="ENDF"
 S %UPRCOD(9165)="VVERX"
 S %UPRCOD(7965)="VVERX"
 S %UPRCOD(4379)="VVERX"
 S %UPRCOD(9166)="VNIZ"
 S %UPRCOD(7966)="VNIZ"
 S %UPRCOD(4635)="VNIZ"
 S %UPRCOD("096")="KOD"
 S %UPRCOD("2")="HBEN"
 S %UPRCOD(127)="DEL"
 S %UPRCOD(9151126)="DEL"
 S %UPRCOD(8)="DEL"
 S %UPRCOD(9)="TAB"
 S %UPRCOD(27)="ESC"
 S %UPRCOD(25)="ESC"
 S %UPRCOD(11035)="ESC"
 S %UPRCOD(915051126)="ESC"
 S %UPRCOD("015")="TABN"
 S %UPRCOD("10779")="TABN"
 S %UPRCOD(22)="ADDL"
 S %UPRCOD(919169)="ADDL"
 S %UPRCOD(21)="DELL"
 S %UPRCOD(914955126)="DELL"
 S %UPRCOD(7986)="COR"
 S %UPRCOD(9755)="COR"
 S %UPRCOD(914956126)="COR"
 S %UPRCOD(11)="COR"
 S %UPRCOD("079")="ENDS"
 S %UPRCOD("15")="ENDS"
 S %UPRCOD("29")="ENDS"
 S %UPRCOD(9152126)="ENDS"
 S %UPRCOD("11291")="HOME"
 S %UPRCOD(7987)="FIND"
 S %UPRCOD(5403)="FIND"
 S %UPRCOD(10011)="FIND"
 S %UPRCOD(914957126)="FIND"
 S %UPRCOD(7963)="CHISTS"
 S %UPRCOD(28)="CHISTS"
 S %UPRCOD(914949126)="CHISTS"
 S %UPRCOD(919165)="CHISTS"
 S %UPRCOD(919166)="CHISTE"
 S %UPRCOD(914950126)="CHISTE"
 S %UPRCOD(8219)=$S(%TYPCRT="VT220":"PGUP",%TYPCRT="VT520":"CHISTE",1:"CHISTS")
 S %UPRCOD("31")="CHISTS"
 S %UPRCOD(7981)=$S(%TYPCRT="VT220":"PGDN",1:"CHISTE")
 S %UPRCOD(8475)=$S(%TYPCRT="VT220":"PGDN",%TYPCRT="VT520":"SBROS",1:"CHISTE")
 S %UPRCOD(5915)="CHISTE"
 S %UPRCOD(7982)="SBROS"
 S %UPRCOD(919167)="SBROS"
 S %UPRCOD(914951126)="SBROS"
 S %UPRCOD(8731)=$S(%TYPCRT="VT520":"IND",1:"SBROS")
 ;;S %UPRCOD(6171)=$S(%TYPCRT="VT520":"BEGF",1:"SBROS")
 S %UPRCOD(6171)="ENDS"
 S %UPRCOD(7983)="IND"
 S %UPRCOD(919168)="IND"
 S %UPRCOD(914952126)="IND"
 S %UPRCOD(8987)=$S(%TYPCRT="VT520":"ADDL",1:"IND")
 S %UPRCOD(7984)="ADDL"
 S %UPRCOD(914953126)="ADDL"
 S %UPRCOD(9243)="ADDL"
 S %UPRCOD(11547)="ADDL"
 S %UPRCOD(7985)="DELL"
 S %UPRCOD(9499)="DELL"
 S %UPRCOD(7988)="SAVE"
 S %UPRCOD(10267)="SAVE"
 S %UPRCOD(7989)="REST"
 S %UPRCOD(10523)="REST"
 S %UPRCOD(12)="PGLN"
 S %UPRCOD(16)="PGRG"
 S %UPRCOD("073")="PGUP"
 S %UPRCOD("1307")="PGUP"
 S %UPRCOD("6427")="PGUP"
 S %UPRCOD("9153126")="PGUP"
 S %UPRCOD("30")="PGUP"
 S %UPRCOD("081")="PGDN"
 S %UPRCOD("14")="PGDN"
 S %UPRCOD("1563")="PGDN"
 S %UPRCOD("6683")="PGDN"
 S %UPRCOD("9154126")="PGDN"
 S %UPRCOD("082")="INS"
 S %UPRCOD("5659")="INS"
 S %UPRCOD("9150126")="INS"
 S %UPRCOD("094")="HELP"
 S %UPRCOD("053126")="HELP"
 S %UPRCOD("2843")="HELP"
 S %UPRCOD("095")="HBR"
 S %UPRCOD("098")="MDRG"
 S %UPRCOD("4")="MDRG"
 S %UPRCOD("0112")="MDRG"
 S %UPRCOD(13)="BK"
 S %UPRCOD(7451)="BK"
 S %UPRCOD(20)="VNIZE"
 S %UPRCOD(24)="XEC"
 S %UPRCOD(23)="ADD"
 S %UPRCOD(31)="FINDS"
 S %UPRCOD(7)="MET"
 S %UPRCOD(1)="MOD"
 S %UPRCOD(18)="REST"
 S %UPRCOD(915049126)="REST"
 S %UPRCOD(26)="SAVE"
 S %UPRCOD(915048126)="SAVE"
 S %UPRCOD(5)="MOD"
 S %UPRCOD(6)="FIND"
 Q
 ;
DB(I) ;
 U $P W %vverxe,I," ",$C(224) H 1
 Q
 ;
W(%ST) ; -- write %ST
 N %ST1,%SMB S %ST1=""
 N %J F %J=1:1:$L(%ST) D
 .S %SMB=$A(%ST,%J)
 .;;I %SMB>95,%SMB<123 S %SMB=%SMB+$S($P="/dev/pts/0":32,1:128)
 .I %SMB>95,%SMB<123 S %SMB=%SMB+128
 .S %ST1=%ST1_$C(%SMB)
 Q %ST1
 
 
 
 
 
 
 
 
 
