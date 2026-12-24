%L1MSGLD ; ^msg("I") --> ^m [ 09/17/97 10:07 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S %SAY=" MESSAGE SET LOADING " X %XMSGV
Z S %GET=" ENGLISH - 0, HEBREW -1 ++10,20,EE#++1,E,I++10" D ^%L1GET Q:%S=""!(%TO="END")
 D LD(%S) Q
 ;
LD(%S) K ^m
 S N="" F  S N=$O(^msg("I",N)) Q:N=""  I N?1N.N S ^m(N)=$G(^msg("I",N,%S),"*** <"_N_">")
 S %GET=$S(%S=1:"HEBREW",1:"ENGLISH")_" MESSAGE SET LOAD... <DONE>" D NE^%L1GET
 Q
