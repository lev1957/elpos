%W1ED ; [ 28.07.25 10:45 ] [ 13.06.08 11:35 ] [ 12.09.07 14:39 ] 
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
MF X %chista
 R !!,"FILE :" S %LS=40 D ^%ZMSL Q:%S=""!(%TO="END")
 S FILE=%S
 D ED(FILE)
 Q
 ;
 ;
ED(FFILE) ;
 I FFILE'[".m" S FFILE=FFILE_".m"
 I FFILE'["/" S FFILE=$ZDIR_FFILE 
 N YES,%Q
 c FFILE
 o FFILE:(readonly:record=4096:rewind)
 ;;S $ZT="g REOF"
 N I,X S I=0 K ^S000($P)
 f  u FFILE r X  Q:$ZEOF  D
 .F J1=1:1:$L(X,$C(9)) D
 ..S X1=$P(X,$C(9),J1)
 ..F J2=1:1:$L(X1,$C(10)) D
 ...S X2=$P(X1,$C(10),J2)
 ...S I=I+1,^S000($P,I)=X2
REOF ;
 c FFILE
 N %W1JSP,%TIP S %W1JSP="",%TIP="G"
 D ^%S2ERG
 K %Q  S %Q("Z")="SAVE" D N^%S1ASK I 'YES G END
 O FFILE:(WRITE:NEWVERSION:REWIND)
 U FFILE
 N I F I=1:1 Q:'$D(^S000($P,I))  W ^(I),!
 C FFILE
END K ^S000($P) Q
 ;
VW(FFILE) ;
 K ^TMPS111($J)
 N YES,%Q
 c FFILE
 o FFILE:(readonly:record=2048:rewind)
 S $ZT="g REOFVW"
 N I,X S I=0
 f  u FFILE r X S I=I+1,^TMPS111($J,I)=$TR(X,$C(9)," ")
REOFVW c FFILE
 Q
 
 
 
 
