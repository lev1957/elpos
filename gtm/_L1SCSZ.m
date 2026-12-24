%L1SCSZ ; ASK NUMBER ; OUTPUT: STRING [ 02/03/97  8:35 AM ]
 X %chista ; K STRING
 N %SCBEG,%SCSOF
 S %SCBEG=0,%SCSOF=0
 S:$G(STRING)="" %SCBEG=1
ZAPR1 U $P:(NOECHO:NOWRAP) K %ECHO S %HBRY=""
 S %SAY=NSNAME X %XMSGV
 S %SAY="<PGUP> - zncew dniyx, <PGDN> - d`a dniyx, <F7> - dbvd ,<F6> - my itl yetig" X %XMSGN
 S:'$D(FILE("Z")) FILE("Z")=" : oezp cew"
 S %GET=FILE("Z")_"++3,70,HH#"_$G(STRING)_"++"_FILE(1)_","_$G(FILE("REGKEY"),"E")_",I"
 S %FL="" D ^%L1GET
Z1 I %TO="PGDW" G:%SCSOF SOF S STRING=$O(@(FILE_"($G(STRING))")),%S=STRING S %SCSOF=$S(STRING?.P:1,1:0),%SCBEG=0 D PCT^%L1SCS G ZAPR1
 I %TO="PGUP" G:%SCBEG BEG S STRING=$ZP(@(FILE_"($G(STRING))")),%S=STRING S %SCBEG=$S(STRING?.P:1,1:0),%SCSOF=0 D PCT^%L1SCS G ZAPR1
 I %TO="F7" D DAFUS^%L3MBGS G ZAPR1
 I %TO="F6" D POISK^%L3MBGS G ZAPR1
 K %INV,%FL,%L1 G:%S=""!($G(%TO)="END") END
 K STRING
 S STRING=%S
 ;S %GET=" : oezp cew++3,70,HH#"_$G(STRING)
END S %XX=0,%YY=4 X %POSIC,%chiste
 Q
BEG S %SAY=" ! mipezp zligz " W *7 X %XMSGV H 2 W %vverxe,%chists G ZAPR1
SOF S %SAY=" ! mipezp seq " W *7 X %XMSGV H 2 W %vverxe,%chists G ZAPR1
