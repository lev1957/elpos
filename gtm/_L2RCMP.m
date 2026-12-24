%L2RCMP ;JWC;COMPARE ROUNTINES {BETWEEN UCI'S} [ 03.01.03  5:07 PM ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S %WH=30,%SP=.55,%LL="B" K ^TMPS111($J)
 S %N=$G(^UTILITY($J,1),1)
 S %DN=$G(^UTILITY($J,2),2)
 S %ES=$O(^UTILITY($J,1,%N,999999),-1)
 F %ES=%ES:-1:1 Q:$G(^(%ES))'=""
 S %ED=$O(^UTILITY($J,2,%DN,999999),-1)
 F %ED=%ED:-1:1 Q:$G(^(%ED))'=""
NOE ;
 D W($J("= STATUS = === LINES FROM "_%N_" ===",%WH+14)_"=== LINES FROM "_%DN_" ===")
 S (%Q,%LCT,%TTL,%TAD,%TSM,%TMD,%TDL)=0,%D=1
 F %S=1:1:%ES S %DD=%D D RATE,FRMT Q:%Q
 Q:%Q  G:%D>%ED STA
 S %DD=%D,%D=%ED+1 D DLT Q:%Q
STA D W("") G ESTA
 D W($J("STATISTICS: "_$S(%TSM:%TSM,1:"ZERO"),16)_" LINE"_$S(%TSM'=1:"S ARE",1:" IS")_" THE SAME")
 D W($J($S(%TMD:%TMD,1:"ZERO"),28)_" LINE"_$S(%TMD'=1:"S",1:"")_" MODIFIED IN SOURCE ROUTINE")
 D W($J($S(%TAD:%TAD,1:"ZERO"),28)_" LINE"_$S(%TAD'=1:"S",1:"")_" ADDED TO SOURCE ROUTINE")
 D W($J($S(%TDL:%TDL,1:"ZERO"),28)_" LINE"_$S(%TDL'=1:"S",1:"")_" DELETED FROM SOURCE ROUTINE")
ESTA K ^UTILITY($J,1),^(2) Q
 ;
RATE S %X=^UTILITY($J,1,%N,%S)
 I %D>%ED S %P=0 Q
 D LRT Q:%P>%SP
 K %T S %TP=0
 F %=2:1:$L(%X," ") S %LX=$P(%X," ",%) D:(%LX'="") RAT1
RAT0 I %TP>2 X "F %=1:1:%TP S %P=%P+(%Y[%T(%))" S %P=%P/%TP
 Q:%P>%SP!(%D=%ED)!(%D=(%DD+7))
 S %D=%D+1 D LRT Q:%P>%SP
 G RAT0
RAT1 I %LX'="" S %TP=%TP+1,%T(%TP)=" "_%LX
 Q:%T(%TP)'[","
 S %T=%T(%TP),%TP=%TP-1
 F %I=1:1:$L(%T,",") S %TP=%TP+1,%T(%TP)=$P(%T,",",%I)
 Q
LRT S %Y=^UTILITY($J,2,%DN,%D)
 I %X=%Y S %P=2 QUIT
 S %LX=$P(%X," ",1),%LY=$P(%Y," ",1)
 S %P=(%LX'="")&(%LY'="")&(%LX=%LY)
 Q
FRMT G:%P>%SP FMT1 S %Y="" D DSP S %D=%DD Q
FMT1 G:%D=%DD FMT2
 S %T=%X,%TY=%Y D DLT S %X=%T,%Y=%TY
FMT2 D DSP S %D=%D+1 Q
DLT S %X="" F %DD=%DD:1:%D-1 S %Y=^UTILITY($J,2,%DN,%DD) D DSP Q:%Q
 Q
DSP S %V=$S(%X="":"%TDL",%Y="":"%TAD",%P=2:"%TSM",1:"%TMD")
 S @%V=@%V+1,%Q=0,%TTL=%TTL+1
 Q:(%LL="B"&(%P=2))!(%LL="S")
 D W($$ENG^%L1FRM("["_$S(%X="":"DELETED ",%Y="":"  ADDED ",%P=2:"  SAME  ",1:"MODIFIED")_"]"_$E(%X,1,%WH+2),%WH+12)_" <> "_$E(%Y,1,%WH+2))
 S %LX=$L(%X),%LY=$L(%Y),%LM=$S(%LX>%LY:%LX,1:%LY)
 F %=%WH+3:%WH:%LM D
 .D W($$ENG^%L1FRM($E(%X,%,%+%WH-1),%WH+12)_" <>   "_$E(%Y,%,%+%WH-1))
 Q
W(TXT) ;
 S ^TMPS111($J,$O(^TMPS111($J,99999),-1)+1)=TXT
 Q
