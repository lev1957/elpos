P1PRMC ; PARAMETRIM KLALIIM                            [ 08.10.07 16:22 ] [ 06.07.06 13:16 ] [ 08.07.04 08:51 ]
 D ^%L1C K ^TEMP($P)
 I '$G(^P1PRM("MSD")),'$G(^P1PRM("MTAW")),'$G(^P1PRM("MSL")) D  Q
 .S %GET="<ENTER> ugl . zkxrn ly divxebitpew dligz xicbdl `p ++10,70,HH,I,R#++1,E,I" D ^%L1GET
 X %chista S %SAY="         miillk mixhnxt        ++6,58,HH,I,R" X %XMSG G ZS000
 ; TAW : ^P1PRM("HZM") - P1HZTA
 ; MSD : ^P1PRM("HZM") - P1HZMS
 ; $D(^P1PRM("HZM","TA")) - TAW + migelyn
 ; ELSE MISLOCHIM + MISADA
0 D ^%L1C X %chista ;
 S MSD=+$G(^P1PRM("MSD"))
 S MTAW=+$G(^P1PRM("MTAW"))
 S MSL=+$G(^P1PRM("MSL"))
 S MLY=($G(^PLUK)["MLY")
 S LKH=+$G(^P1PRM("LKH"))
 S MOADL=+$G(^P1PRM("MOADL"))
 S:'$D(^P1PRM("CHECK")) ^P1PRM("CHECK")=1
 S CHECK=+$G(^P1PRM("CHECK"))
 S SHAON=+$G(^P1PRM("SHAON"))
 S ASH96=1 ;+$G(^PL("ASH96"))
 S MATB=+$G(^PL("MATB"))
 S HZMNEW=+$G(^P1PRM("HZMNEW"))
 S TIP=+$G(^P1PRM("TIP"))
1 S %SCRN="P1PRMC" S %SC("A")="",%SCNC="" D ^%L1SC G:%BS END
 S %GETIN=2,%GET=" 0 - miepiy lhal , 2 - rval , 1 - owzl " D N^%L1GET K %GETIN G:%S=0 END
 I %S=1 G 0
 I 'MSD,'MSL,'MTAW S %GET=" <ENTER> ! zkxrn oiivl mzgky " D N^%L1GET G 1
 S ^P1PRM("MSD")=MSD
 K ^P1PRM("MM") S ^P1PRM("MSL")=MSL I MSL=2 S ^P1PRM("MM")=1
 S ^P1PRM("MTAW")=MTAW
 S ^PLUK="" I MLY S ^PLUK="MLY"
 S ^P1PRM("LKH")=LKH,$P(^PLUK,"*",2)="LKH"
 S ^P1PRM("CHECK")=CHECK
 S ^P1PRM("MOADL")=MOADL
 S ^P1PRM("SHAON")=SHAON
 S ^PL("ASH96")=1 ;ASH96
 S ^P1PRM("HZMNEW")=HZMNEW
 S ^P1PRM("TIP")=TIP
 S ^PL("MATB")=MATB
 S ^UCI=$P($P($ZG,"/",$L($ZG,"/")),",")
 S MISHL=$G(^P1PRM("MSL"))
 S MSD=$G(^P1PRM("MSD"))
 K ^P1PRM("HZM") Q
 ;
ZS000 S %GET=": (`l-0,ok-1) lwynde xpwq mr dcear zexyt` zniiw m`d++12,75,HH,,,C#"_+$G(^P1PRM("SCANER"))_"++1,E,I++01" D ^%L1GET
 ;G:%S=""!($G(%TO)="END")!(%TO="UP") 0
 I %S=""!($G(%TO)="END")!(%TO="UP") G END
 I %S=$G(^P1PRM("SCANER")) G ZS001
 S ^P1PRM("SCANER")=%S
 ;
 I $G(^P1PRM("SCANER")) D
 .K ^SCR("P1HZMS") S MAC1="^SCR(""P1HZMS3"")",MAC2="^SCR(""P1HZMS"")" D ^%S1GC1
 .K ^SCR("P1HZ") S MAC1="^SCR(""P1HZ3"")",MAC2="^SCR(""P1HZ"")" D ^%S1GC1
 .K ^SCR("P1HZTA") S MAC1="^SCR(""P1HZT3"")",MAC2="^SCR(""P1HZTA"")" D ^%S1GC1
 .K ^SCR("P1HZMS4") S MAC1="^SCR(""P1HZMS43"")",MAC2="^SCR(""P1HZMS4"")" D ^%S1GC1
 ;
 I '$G(^P1PRM("SCANER")) D
 .K ^SCR("P1HZMS") S MAC1="^SCR(""P1HZMS0"")",MAC2="^SCR(""P1HZMS"")" D ^%S1GC1
 .K ^SCR("P1HZMS4") S MAC1="^SCR(""P1HZMS40"")",MAC2="^SCR(""P1HZMS4"")" D ^%S1GC1
 .K ^SCR("P1HZ") S MAC1="^SCR(""P1HZ0"")",MAC2="^SCR(""P1HZ"")" D ^%S1GC1
 .K ^SCR("P1HZTA") S MAC1="^SCR(""P1HZTA0"")",MAC2="^SCR(""P1HZTA"")" D ^%S1GC1
 ;
ZS001 I $G(^P1PRM("MSD")) S ^P1PRM("HZM")=$S(%ENGLISH:"P1HZME",1:"P1HZMS")
 I $G(^P1PRM("MTAW")) S ^P1PRM("HZM")="P1HZTA"
 I '$G(^P1PRM("MSD")),'$G(^P1PRM("MTAW")),$G(^P1PRM("MSL")) S ^P1PRM("HZM")="P1HZ"
ZS00 ;;I $G(^P1PRM("MSL")) S %GET=": (`l - 0, ok - 1) zecrqn-ax migelyn zkxrn zniiw m`d++13,75,HH#"_+$G(^P1PRM("MM"))_"++1,E,I++0123" D ^%L1GET G:%S=""!($G(%TO)="END")!(%TO="UP") ZS000 S ^P1PRM("MM")=%S K:'%S ^P1TFR,^P1TFRM
ZS0 G:$G(^P1PRM("NOSHVA")) NOSHVA S %GET=":   0- `""k lawl `l, 3- 'zitqk' jxc, 2 - DOS-a `""k xeciy++14,75,HH#"_$G(^P1PRM("SHVA"))_"++1,E,I++0123"
 D ^%L1GET G:%S=""!($G(%TO)="END")!(%TO="UP") ZS000
 I %S'=2,%S'=3,%S'=0 W *7 G ZS0
 S ^P1PRM("SHVA")=%S,SHIDUR=%S
ZS I SHIDUR=2 S %GET="?   DOS-l `ay ivaw miyl okid++15,75,HH#"_$G(^PATH,"/root/dosemu/msdos/ash96/")_"++40,E,I" D ^%L1GET G:$G(%TO)="END"!(%TO="UP") ZS0 S %MBS("O",1)=%S,IOLD=1,I=1 D DIR G:'IOLD ZS S ^PATH=%MBS("O",1)
 I SHIDUR'=2 S %SAY="++15,75,HH,,,C" X %XMSG
ZS01 S %GET="? DOS-l zxewia hxq miyl okid++16,75,HH#"_$G(^PL("PATHM"),"/root/dosemu/msdos/msd04/")_"++40,E,I" D ^%L1GET G:$G(%TO)="END"!(%TO="UP") ZS0 S %MBS("O",1)=%S,IOLD=1,I=1 D DIR G:'IOLD ZS S ^PL("PATHM")=%MBS("O",1)
 S THZ=$G(^P1PRM("TIMEHZ"),30)
 S TTM=$G(^P1PRM("TIMETM"),10)
ZS02 S %GET="? DOS-ly ziy`x dixtiq z`vnp okid++17,75,HH#"_$G(^PATHDOS,"/root/dosemu/msdos/")_"++36,E,I" D ^%L1GET G:$G(%TO)="END"!(%TO="UP") ZS01 S %MBS("O",1)=%S,IOLD=1,I=1 D DIR G:'IOLD ZS S ^PATHDOS=%MBS("O",1)
ZS1 S ^P1PRM("TIMEHZ")=THZ
 S ^P1PRM("TIMETM")=TTM
ZS2 S %GET=":                (%) n""rn ly daeb++18,75,HH#"_+$G(^P1PRM("MAM"),17)_"++4,E,I" D ^%L1GET G:$G(%TO)="END"!(%TO="UP") ZS01 S ^P1PRM("MAM")=%S
ZS21 I $G(^P1PRM("LKH")) D  S %GET=":('n'a) i`xy` ly daeb++18,30,HH#"_+$G(^P1PRM("GDCR"),2000)_"++4,E,I" D ^%L1GET G:$G(%TO)="END"!(%TO="UP") ZS2 S ^P1PRM("GDCR")=%S
 .S ^UCIKL=$P($P($ZG,"/",$L($ZG,"/")),","),^UCI=^UCIKL,^PL("UCI")=^UCIKL ; ^UCI--^LKH, ^UCIKL -- ^KLF,PROG
 .;;S %GLB="["_^UCIKL_"]KL",%STAT="4,4,4,4" D ^%L1GCH
ZS3 S %GET=": (0-`l, 1-ok) mihixtza ""d`ivi""-l xefgl m`d++20,75,HH#"_+$G(^P1PRM("EXIT"))_"++1,E,I++01"
 D ^%L1GET G:$G(%TO)="END"!(%TO="UP") ZS2
 I %S'=1,%S'=0 W *7 G ZS3
 S ^P1PRM("EXIT")=%S
ZS4 ;
 S %GET=": (rval `l - 0 ) ihnehe` ieaib rval dry dfi`a++21,75,HH#"_$TR($G(^PL("BACKUP")),":","")_"++5,T,I"
 D ^%L1GET G:%TO="END" ZS3
 I '%S K ^PL("BACKUP")
 I %S D  G:'$G(^PL("BACKUP")) ZS4
 .K ^PL("BACKUP")
 .I $$^%L1ZOS(10,$G(^PATHDOS)_"MSMGIB.BAT")<0 S %GET="<ENTER> ywd ! `vnp `l MSMGIB.BAT uaew " D N^%L1GET Q
 .S ^PL("BACKUP")=%L1TIME1 Q
ZS5 ;
 S %GET=": dlil zxnyn zxnbp dry dfi`a++22,75,HH#"_+$G(^P1PRM("SHAAZ"),6)_"++2,E,I"
 D ^%L1GET G:%TO="END"!'%S ZS4
 S ^P1PRM("SHAAZ")=+$E(%S,1,2)
ZS6 ;
 S %GET=": (0-`l,1-ok) qn zeipeayge zelawa melyzl dxzi qitcdl m`d++23,75,HH#"_+$G(^P1PRM("ITRA"))_"++1,E,I++01"
 D ^%L1GET G:%TO="END"!(%S="") ZS5
 S ^P1PRM("ITRA")=+%S
 ;;S %GET=":                (lcgn zxixa) xir++22,75,HH#"_$G(^P1PRM("IR"))_"++14,H,I" D ^%L1GET G:$G(%TO)="END"!(%TO="UP") ZS3 S ^P1PRM("IR")=%S
 G END
MTAW ;
 I MTAW'=1,MTAW'=0 S %SC("ER")=1 Q
 I MTAW,MSD S %SAY=" ! dcrqn e` T.A.W e` " X %XMSGV(1) S %SC("ST")=1 Q
 Q
MSL ;
 I MSL'=1,MSL'=2,MSL'=0 S %SC("ER")=1 Q
 Q
DIR ;
 S %SSS=%MBS("O",I) S %MBS("NEW",I)=1 I %SSS="" W *7 S IOLD=IOLD-1 Q
 I $E(%SSS,$L(%SSS))'="/" S %SAY="'/' seqa" W *7 X %XMSGV S IOLD=IOLD-1 Q
 S:$E(%SSS,$L(%SSS)-1)'=":" %SSS=$E(%SSS,1,$L(%SSS)-1)
 I '$$EXIST^%L1ZOS(%SSS) D  I %S'=99!(%ER<0) S %S="",IOLD=IOLD-1 Q
 .S %ER=0 S %GET=" 99 - xviil . zniiw `l dvign " D N^%L1GET Q:%S'=99
 .S %ER=$$^%L1ZOS(6,%SSS) I %ER'<0 S %SAY=" CREATED ..." X %XMSGV(1)
 S %S=%MBS("O",I)
 Q
END D IS2^%L1GET I 'YES S %SAY="" X %XMSGN G ZS000
 Q
 ;;;------------MICHAEL
NOSHVA S ^P1PRM("SHVA")=0  S %GET="!!! xebq `ay++14,25" D ^%L1GET
 G ZS01
