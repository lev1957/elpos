%L1MSGPC ; [ 04/25/99  4:41 PM ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 D ^%L1C X %chista
 S %SAY=" WAIT ... ++10,35,EE" X %XMSG
 K ^TMPS111($J)
 S N="",I=0 F  S N=$O(^msg("I",N)) Q:N=""  D
 .S I=I+1,^TMPS111($J,I)=$J($G(^msg("I",N,1)),70)_"."_$J(N,3)
 .S ^TMPS111($J,I+1)=$J($G(^msg("I",N,0)),70)
 .S ^TMPS111($J,I+2)=""
 .s I=I+2
 S %S2V("PRINT")=""
 D ^%S2VIEW
