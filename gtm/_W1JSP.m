%W1JSP ; [ 22.09.26 09:09 ] [ 03.03.21 10:29 ] [ 25.10.09 19:30 ] 
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
MF X %chista
 R !!,"FILE :" S %LS=40 D ^%ZMSL Q:%S=""!(%TO="END")
 S FILE=%S
 S FFILE=$$FULL^%L1WEBJS(FILE)
 I $$^%L1ZOS(10,FFILE)>0 U 0 W !!," FILE "_FFILE_" EXIST ! " H 3 G MF
MT R !!,"TITLE:" S %LS=40,%S="" D ^%ZMSL G:%S=""!(%TO="END") MF  S TITLE=%S
 R !!,"CAPTION :"
 W ! S %LS=40,%S="",%XX=50,%YY=$Y X %POSIC S %INV="" D ^%L1ZMS G:%S=""!(%TO="END") MT  S HD=%S
 ;
 D ^%L1WEBJS(FILE,TITLE,HD)
 ;
 D ED(FILE)
 Q
 ;
 ;
ED(FILE) ;
 N FFILE,YES,%Q,%W1JSP
 S FFILE=$$FULL^%L1WEBJS(FILE)
 c FFILE
 ;
 o FFILE:(readonly:record=2048:rewind)
 ;;S $ZT="g REOF"
 N I,X S I=0 K ^S000($P)
 f  u FFILE r X  Q:$ZEOF  S I=I+1,^S000($P,I)=$TR(X,$C(9)," ")
REOF ;
 c FFILE
 K ^S222($J) M ^S222($J)=^S000($P) ; -- OLD VERSION
 N %W1JSP,%TIP S %W1JSP="",%TIP="G"
 D ^%S2ERG
 K %Q  S %Q("Z")="SAVE" D N^%S1ASK I 'YES G END
 N NMO,NM S NMO=$P(FFILE,"/",$L(FFILE,"/"))
 S NMO=$P(NMO,".")
 N ZAPR S ZAPR="  NAME ["_NMO_"] :"
 W ZAPR S %ZMSL("LS")=15,%S="" D ^%L1ZMSL S NM=%S
 I NM="" S NM=NMO
 S FFILE=$$FULL^%L1WEBJS(NM)
 O FFILE:(WRITE:NEWVERSION:REWIND)
 U FFILE
 N I F I=1:1 Q:'$D(^S000($P,I))  W ^(I),!
 C FFILE
 ;
 S %PROG=$$FUNC^%UCASE(FILE)
 K ^UTILITY($J),^TMPS111($J)
 M ^UTILITY($J,1,"[ NEW ]")=^S000($P)
 M ^UTILITY($J,2,"[ OLD ]")=^S222($J)
 S ^UTILITY($J,1)="[ NEW ]"
 S ^UTILITY($J,2)="[ OLD ]" D ^%L2RCMP
 ;
 S DIR=$ZGBLDIR
 M ^[DIR]%ERGS(+$H,%PROG,$P($H,",",2))=^TMPS111($J)
 S ^[DIR]%ERGS(+$H,%PROG)=$$^%L1ZU(0)
 W !,"COMMENT :",! S %S="" D ^%ZMSL S ^[DIR]%ERGS(+$H,%PROG,$P($H,",",2))=%S
 ;;S ^[DIR]%ERGS(+$H,%PROG)=$ZROU
 K ^TMPS111($J),^S222($J)
END K ^S000($P) Q
 ;
 ;
VW(FILE) ;
 K ^TMPS111($J)
 N FFILE,YES,%Q
 S FFILE=$$FULL^%L1WEBJS(FILE)
 c FFILE
 o FFILE:(readonly:record=2048:rewind)
 S $ZT="g REOFVW"
 N I,X S I=0
 f  u FFILE r X S I=I+1,^TMPS111($J,I)=$TR(X,$C(9)," ")
REOFVW c FFILE
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
