%S2ERG01 ; [ 05/15/98  8:02 PM ] [ 07/09/96 10:38 AM ]
1 K %STROKA,%STROKA1,%LAB,%SM,%,%UOLD S %E=0
 G:%TIP'="R" 1111 S TXT="    LABEL <"_$P(^S000($P,1)," ",1)_"> " D STR1^%S2ERG
 U $P:(ECHO) R %STROKA S %UOLD=U
13 I %STROKA="-" W %vverxe,%chists K %UOLD G 3^%S2ERG
 S:%STROKA="" %STROKA=$P(^S000($P,1)," ",1) S %STROKA1=$P(%STROKA,":",1)
 S %=$S(%STROKA1["+":"+",%STROKA1["-":"-",1:" ") S %LAB=$P(%STROKA1,%,1)
 S:%LAB="" %LAB=$P(^(1)," ",1)
 S %LAB=$P(%LAB,"(")
 S %E='(%LAB?1"%".AN!(%LAB?.AN))
 I '%E S %SM=$P(%STROKA1,%,2) S:%SM="" %SM=0 S:%'=" " %SM=%_%SM S %E='(%SM?1"+"1N.N!(%SM?1"-"1N.N)!(%SM?1N.N))
 I %E W *7,"     LABEL ISN'T RIGHT !" H 2 G 1
 I $G(%UOLD) S %LABOLD($O(%LABOLD(""),-1)+1)=%UOLD K %UOLD
 F I=1:1 Q:'$D(^(I))  Q:$P($P(^(I)," ",1),"(")=%LAB
 I '$D(^(I)) W *7,"   LABEL NOT !" H 2 G 1
 I '$D(^(I+%SM)) W *7,"   OFFSET TOO LARGE !" H 2 G 1
 S U=I+%SM,L=0,R=L+%GWUL K %STROKA,%STROKA1,%LAB,%SM,%E,% G M12^%S2ERG
1111 U $P:(ECHO) S TXT="    LINE NUMBER <1> " D STR1^%S2ERG  R %STROKA U $P:(NOECHO:NOWRAP:ESCAPE)
 S:%STROKA="" %STROKA="1" S %UOLD=U
 I %STROKA="-" K %UOLD G 3^%S2ERG
11113 S %LAB=$P(%STROKA,":",1) S:%LAB="" %LAB=1
 S %E='(%LAB?1"+"1N.N!(%LAB?1N.N))
 I %E W *7,"   NUMBER ISN'T RIGHT !" H 2 G 1
 I '$D(^S000($P,%LAB)) W *7,"   NUMBER TOO LARGE !" H 2 G 1
 I $G(%UOLD) S %LABOLD($O(%LABOLD(""),-1)+1)=%UOLD K %UOLD
 S U=%LAB,L=0,R=L+%GWUL K %STROKA,%STROKA1,%LAB,%E G M12^%S2ERG
 Q
