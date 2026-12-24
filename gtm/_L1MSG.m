%L1MSG ; [ 04/25/99  4:48 PM ] [ 09/13/97  9:02 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
BG K  D ^%L1C I %XMSG(0)'>1 S %HBRY=""
 S J=0 F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4),MM2(J)=$P(T,";",5)
 S MM(0)=" zerceda letih "
 S MAC="MM" D ^%L2MENU
 I %I=1 G END
 D @MM1(%I) G BG
END Q
 ;
MENU ;
 ;1; d ` i v i ;
 ;1; zerced oekcr;3;
 ;1; zerced uaew xevii;1;
 ;1; zeipkeza zerced ztlgd;2;
 ;1; zerced uaew zpirh;4;
 ;1;zerced zbvd;5;
 Q  ;
1 D ^%L1MSGCR Q
2 D ^%L1MSGUP Q
3 D ^%L1MSGED Q
4 D ^%L1MSGLD Q
5 D ^%L1MSGPC Q
