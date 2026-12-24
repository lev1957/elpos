%S1MCIND(%MAC) ; [ 08.11.15 11:59 ] [ 26.10.15 12:45 ] [ 20.10.15 14:08 ]
 I %MAC'["(" Q %MAC
 N %IND,%IND1,%IN,%IN1,%J,%MAC1
 ;;S %MAC="^AA(A1,""B1"",C1,""D1"")"
 S %IND=$P($P(%MAC,"(",2),")")
 S %IND1=""
 ;
 F %J=1:1:$L(%IND,",") D
 .S (%IN,%IN1)=$P(%IND,",",%J)
 .I $E(%IN)'="""",$E(%IN)?1A!($E(%IN)="%") S %IN1="""""""_"_%IN_"_"""""""
 .S %IND1=%IND1_%IN1_","
 S %MAC1=$P(%MAC,"(")_"("_$E(%IND1,1,$L(%IND1)-1)_")"
 Q %MAC1
