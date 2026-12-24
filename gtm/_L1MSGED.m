%L1MSGED ; [ 09/16/97 10:47 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S STRING="" D KOT
Z S %XX=0,%YY=4 X %POSIC X:$G(%TO)'="PGUP"&($G(%TO)'="PGDW") %chiste S KV=""""
 S %SAY=" F10 - mebxiz `ll oey`x ,F9 - dpkez itl, F8 - zilbp`a, F6- zixara yetig " X %XMSGN
 D ZNMB K %L1GET
 I %TO="END" D  Q
 .S %GET=" 99 - zerced oerzl " D N^%L1GET Q:%S'=99
 .D ^%L1MSGLD
 I %TO="F6" D  G Z
 .S %GET=" my zlgzd ++23,60,HH,,,C#++15,H,I" D ^%L1GET I %S=""!($G(%TO)="END") Q
 .N N K ^TEMP($P)
 .S N="" F  S N=$O(^msg("I",N)) Q:N=""  I $G(^(N,1))[%S S ^TEMP($P,N)=""
 .K %L1 S MAC="^TEMP($P)",%L1("EU")=2,%L1("BE")=6
 .S %L1("TXT1")="$G(^msg(""I"",%NXN,1))<>60H\/%NXN<>4"
 .D ^%L1NU I FLAG="" S STRING=INDEX
 I %TO="F7" D  G Z
 .S MAC="^msg(""I"")"
 .N N K ^TEMP($P)
 .K %L1 S %L1("EU")=2,%L1("BE")=6
 .S %L1("TXT1")="$G(^msg(""I"",%NXN,1))<>60H\/%NXN<>4"
 .D ^%L1NU I FLAG="" S STRING=INDEX
 I %TO="F8" D  G Z
 .S %GET=" my zlgzd ++23,60,HH,,,C#++15,E,I" D ^%L1GET I %S=""!($G(%TO)="END") Q
 .N N K ^TEMP($P)
 .S N="" F  S N=$O(^msg("I",N)) Q:N=""  I $G(^(N,0))[%S S ^TEMP($P,N)=""
 .K %L1 S MAC="^TEMP($P)",%L1("EU")=2,%L1("BE")=6
 .S %L1("TXT1")="$G(^msg(""I"",%NXN,0))<>60\/%NXN<>4"
 .D ^%L1NU I FLAG="" S STRING=INDEX
 I %TO="F9" D  G Z
 .;;S %GET=" dpkez my ++23,60,HH,,,C#++8,E,I" D ^%L1GET I %S=""!($G(%TO)="END") Q
 .;;S PROG=%S
 .S MAC="^msg(""R"")"
 .K %L1 S %L1("EU")=3,%L1("BE")=4,%L1("BE",3)=8
 .S %L1("TXT1",2)="%NXN<>8"
 .S %L1("TXT1",3)="$G(^msg(""I"",%NXN,%XMSG(0)))<>60\/%NXN<>4"
 .D ^%L1NU I FLAG="" S STRING=INDEX
 I %TO="F10" D  G Z
 .N N S N=$G(STRING) F  S N=$O(^msg("I",N)) Q:N=""  I $D(^msg("I",N,1)),'$D(^msg("I",N,0)) S STRING=N Q
PGDN I %TO="PGDW" S (STRING,NMB)=$O(^msg("I",STRING)) D VIEW S %L1GET="" G Z
 I %TO="PGUP" S (STRING,NMB)=$O(^msg("I",STRING),-1) D VIEW S %L1GET="" G Z
 I %S'?1N.N W *7 G Z
 S (NMB,STRING)=%S D VSV S %SAY=" <F9> - zeipkeza drced bivdl " X %XMSGN
 K M
 S M(0)=$G(^msg("I",NMB,0))
 S M(1)=$G(^msg("I",NMB,1))
HB S %INV="" K %L1WH S %S=M(1) D VHB D  G:%TO="F9" HB G:%TO="PGUP"!(%TO="PGDW") PGDN G:%TO="END"!(%TO="UP") Z
 .I %TO="F9" D HZGP
 .N %TO K %INV S %L1WH="" D VHB K %L1WH
 S %S=$G(^msg("I",NMB,0))
EN S %INV="" K %L1WE S %S=M(0) D VEN D  G:%TO="F9" EN G:%TO="END"!(%TO="UP")!(%TO="PGUP") HB
 .I %TO="F9" D HZGP
 .N %TO K %INV S %L1WE="" D VEN K %L1WE
 K %L1GET
 D IS2^%L1GET I YES F I=0,1 I $L($G(M(I))) S ^msg("I",NMB,I)=M(I)
 G Z
VHB ;
 S %X1=2,%X2=77,%Y1=7,%Y2=6 D ^%L1WH
 I '$D(%L1GET),$L(%S) S M(1)=%S
 Q
VEN ;
 S %X1=2,%X2=77,%Y1=12,%Y2=6 D ^%L1WE
 I '$D(%L1GET),$L(%S) S M(0)=%S
 Q
VIEW ;
 N %TO,%L1GET,%S S %L1GET="",STRING=NMB D KOT,ZNMB,VSV
 Q
VSV ;
 Q:'$G(NMB)  N %TO
 I $D(^msg("I",NMB)) D  I $L(LISTP) S %SAY=LISTP_"++14,4,EE" X %XMSG
 .S LISTP="" S N="" F  S N=$O(^msg("I",NMB,N)) Q:N=""  I N'?1N.N S LISTP=LISTP_N_","
 .I $E(LISTP,$L(LISTP))="," S LISTP=$E(LISTP,1,$L(LISTP)-1)
 S %SAY=" : drced++5,78,HH" X %XMSG
 S %SAY="MESSAGE : ++10,1,EE" X %XMSG
 D TV^%L1RBUA(7,1,9,79)
 D TV^%L1RBUA(12,1,14,79)
 S %L1WH="",%L1WE="" N %INV
 S %S=$G(^msg("I",NMB,1)) D VHB
 S %S=$G(^msg("I",NMB,0)) D VEN
 Q
KOT N %INV X %chista S %SAY=" zerced oekcr / zbvd " X %XMSGV
 Q
ZNMB S %GET=" drced xtqn++3,70,HH#"_$G(STRING)_"++4,E,I" D ^%L1GET
 Q
HZGP ;
 K ^TMPS111($J) N I S I=0
 N N,J S N="A" F  S N=$O(^msg("I",NMB,N)) Q:N=""  I N'?1N.N D
 .X "ZR  ZL @N F J=1:1 Q:$T(+J)=""""  I $T(+J)[(KV_^msg(""I"",NMB,1)_KV)!($T(+J)[(""^m(""_NMB_"")"")) S I=I+1,^TMPS111($J,I)=""<<""_N_""+""_J_"">>"",I=I+1,^TMPS111($J,I)=$T(+J)"
 S %S2V("VGR")=16,%S2V("TXT1")=" <ESC> - z`vl ",%S2V("IND")=1
 S %S2V("PROG")="ED^%L1MSGED"
 D ^%S2VIEW N %TO S %L1GET="",STRING=NMB D VIEW K %L1GET
 Q
ED ;
 N INDEX
 S INDEX=$G(@$R) Q:$E(INDEX,1,2)'="<<"
 S %PR=$P($P(INDEX,"<<",2),"+"),U=+$P($P(INDEX,"<<",2),"+",2)
 S %L1ER="",%FLI=1 X ^%ERG(2) K %L1ER
 Q
