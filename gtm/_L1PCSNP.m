%L1PCSNP ; [ 23.12.05  1:50 PM ] [ 22.12.05 11:05 AM ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 Q:'$D(^L1PCSND($P))
 D FORM Q:'$D(^TMPS111($J))
 ;
 S %S2V("TXT")=" mifkxnn zegec zxardd lewehext "
 D ^%S2VIEW
 K ^TMPS111($J) Q
 ;
S1(TXT) ;
 S ^TMPS111($J,$O(^TMPS111($J,999999),-1)+1)=$J("",SM)_TXT
 Q
FORM ;
 Q:'$D(^L1PCSND($P))
 K ^TMPS111($J) S SM=5
 S ^TMPS111($J,1)=$J("",SM)_"-------------------------------------------------------------"
 S ^TMPS111($J,2)=$J("",SM)_": d`vez :  zxeywz onf  :           fkxn my           : fkxn :"
 S ^TMPS111($J,3)=$J("",SM)_"-------------------------------------------------------------"
 S N="" F  S N=$O(^L1PCSND($P,N)) Q:N=""  S A=$G(^(N)) D
 .S TXT="  "_$J($P(A,"~"),3)_"   :"
 .S TXT=TXT_$$^%L1DC($P(A,"~",2),1)_" "_$$T^%L1TIME($P($P(A,"~",2),",",2))_":"
 .S TXT=TXT_$$HBR^%L1FRM($G(^YZRN(N)),28)_" :"
 .S TXT=TXT_$J(N,5)
 .D S1(TXT)
 Q
PC D FORM
 S:'$D(USTR) USTR=3
 S %L1OUT("NOTST")=""
 D Z31^%L1OUT
 Q
