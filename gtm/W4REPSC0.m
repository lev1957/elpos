W4REPSCR(STAM) ; [ 11.09.13 15:09 ] [ 23.05.13 07:36 ] [ 05.12.12 11:33 ]
 Q "^[$$^W3MAIN]W4REPSCR"
 ;
REPST(REPN) Q:$G(REPN)=""
 S ST=$G(@$$^W4REPSCR@(REPN))
 Q
 ;
PRS(PRM) ;
 N A,B,I,COUP
 F I=1:1:$L(PRM,";") D
 .S COUP=$P(PRM,";",I)
 .S A=$P(COUP,"=") Q:A=""
 .S B=$P(COUP,"=",2)
 .S @A=B
 Q
 ;
REPNAME(REPN)
 I $G(REPN)="" Q ""
 N ST D REPST(REPN)
 D PUT^%W1PRM("REPNAME",$P(ST,";"))
 Q $$^%W1DICT($P(ST,";"))
 ;
CHKPRM(PRM) ;
 N (PRM,JB,%ARG,%REM)
 D PUT^%W3DEB("W4REPSCR-CHKPRM","PRM=PRM")
 S REPN=$P(PRM,";")
 I REPN["=" S REPN=$P(REPN,"=",2)
 I $G(REPN)="" Q 1
 ;
 D PRS($P(PRM,";",2,255))
 S OU=1
 ;
 N ST D REPST(REPN)
 S CHKPROG=$P(ST,";",2)
 I CHKPROG="" Q 1
 ;
 Q @CHKPROG
 ;
 ;
SCR(REPN) ;
 N ST,SCR D REPST(REPN)
 S SCR=$P(ST,";",3)
 I $E(SCR,1,2)'="$$" Q SCR
 ;
 Q @SCR
 ;
PROG(REPN) ;
 N ST,PROG D REPST(REPN)
 S PROG=$P(ST,";",4)
 I PROG="" Q
 I PROG'["^" S PROG="^"_PROG
 D @PROG
 Q
 ;
DATVLD(DAT) ;
 I '$$^%L1DC(DAT,3) Q "dd"
 I $E(DAT,1,2)<1 Q "dd"
 I $E(DAT,1,2)>31 Q "dd"
 I $E(DAT,1,2)'?2N Q "dd"
 I $E(DAT,4,5)>12 Q "mm"
 I $E(DAT,4,5)<1 Q "mm"
 I $E(DAT,4,5)'?2N Q "mm"
 I $E(DAT,7,8)'?2N Q "yy"
 Q 1
 ;
SORT(REPN) ;
 N NOM S NOM=$$GET^%W1PRM("CURSORT")
 I 'NOM D PROG(REPN) Q
 D SORT^%W1FREP($$SCR(REPN),NOM)
 S %SCRN=$$SCR(REPN)
 D PC2^W4DMANY
 Q
