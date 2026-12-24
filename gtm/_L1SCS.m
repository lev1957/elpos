%L1SCS ; INPUT TABLE PROVIDED      [ 21.11.05 21:56 ] [ 13.02.02 12:25 PM ] [ 28.11.01  8:58 AM ]
 ; INPUT: FILE,FILE(1),FILE(2),NSNAME
 ;-
ZAPR3 ;
 I '$D(%POSIC) D ^%L1C
 ;I $E(FILE,$L(FILE))=")" S FILE=$E(FILE,1,$L(FILE)-1)_","
 ;I FILE'["(" S FILE=FILE_"("
 ;I $E(FILE,$L(FILE))'="(",$E(FILE,$L(FILE))'="," S FILE=FILE_","
 S:'$D(RZD) RZD="*"
 N %MBS,VGR0,J,SH,SCH S %MBS("PAR",1)=" ;oezp xe`z;8,50;20;H;"
I S %SCSFIN=0 D ^%L1MBS1
 K %L1SCSZ ;-------------- PR NE OCHISTKI EKR
 D ^%L1SCSZ ;------------- ASK NUMBER ; OUTPUT - STRING
 K %L1SCSZ I %S=""!($G(%TO)="END") S %SCSFIN=1 G E3
 D VVSP I '$D(%L1SCS) G I
E3 Q:$D(%L1SCS)  S %GET="<99> - "_NSNAME_" qitcdl" D N^%L1GET
 I %S=99 S %UNIT=3 D ^%L1SCSP U 0 S %GET="<ENTER> ugl" D N^%L1GET
 Q
 ;-
VVSP ;
 I $D(@(FILE_"(STRING)"))=0 K %MBS("O") G INP
 D PCT
 S %GET=" <ESC> - d`ivi, 0 - leha, 3 - dqtcd ,2 - xtqn iepiy, 1 - mipezp oekcr++5,75,HH#1++1,E,I++01234"
 I %ENGLISH S %GET="MODIFY -1, CHANGE NUMBER - 2, PRINT - 3, ERASE - 0 , EXIT - ESC++5,7,EE#1++1,E,I++01234"
 D ^%L1GET Q:%S=""!(%TO="END")
 I %S=0 K %Q S %Q("Z")=$S(%ENGLISH:"ARE YOU SHURE",1:"geha"),%Q("X")=3,%Q("Y")=22 D ^%S2ASK I YES D KF^%L1SCSV K @FILE@(STRING) S STRING="" Q
 I %S=1 G INP
 I %S=2 D  Q
 .S %GET=": ycg xtqn++2,34,HH#++"_$G(FILE(1),10)_",E,I" D ^%L1GET Q:%S=""!(%TO="END")
 .N NEW S NEW=%S I $D(@FILE@(NEW)) S %SAY=" ! miiw xak xtqnd " X %XMSGV(1) Q
 .S MAC1=FILE_"(STRING)",MAC2=FILE_"(NEW)" D ^%S1GC1
 .D KF^%L1SCSV
 .K @FILE@(STRING) S STRING=NEW D SF^%L1SCSV
 I %S=3 D
 .D ^%L1LPT Q:$G(%EROP)
 .S %GETIN=1 D ^%L1TS
 .S %GET=" miwzrd zenk "
 .I %ENGLISH S %GET="COPIES NUMBER :"
 .D N^%L1GET K %GETIN Q:%TO="END"  S %EKZ=%S
 .N JJJ F JJJ=1:1:%EKZ+1 D
 ..U USTR W $C(18) W $J("",70-($L(%MBS("O",1))+$L(STRING)*2)\2),%L1OUT("MDP","B"),$TR(%MBS("O",1)_"  "_STRING,TS0,TSS),%L1OUT("MDP","N"),!!?10,$TR($J("",60)," ","-")
 ..F I=2:1:COLS W !,$TR($J(%MBS("O",I),40)_" : "_$J(%MBS("Z",I),LZ),TS0,TSS)
 ..W !?10,$TR($J("",60)," ","-"),#
 .D CLOSE^%L1LPT U 0
 I %S=4,FILE="^LAK",$G(STRING)'="" D
 .N MODEM S MODEM=$P($G(^LAK(STRING,1)),"\",3)
 .;;U 0 W $C(27)_"P$scomm1.psl "_MODEM_$c(27)_"\"
 .;;S %GET="<DONE>" D N^%L1GET
 .D ^%L1MDCON(STRING)
 Q
INP D ^%L1SCSV
 Q
PCT ;
 Q:STRING=""
 S %MBS("O",1)=$G(@(FILE_"(STRING)"))
 F I=2:1:COLS S %MBS("O",I)=$P($G(@(FILE_"(STRING,1)")),RZD,I-1)
 S %L1MBS="" D ^%L1MBS K %L1MBS
 Q
