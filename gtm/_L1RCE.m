%L1RCE ;GT.M %RCE utility - change every occurrence of a string in one or more routines [ 29.12.16 18:40 ] [ 20.06.07 08:18 ] [ 19.11.05 18:47 ] 
 ;invoke ^%L1RCE to get interaction
 ;invoke CALL^%L1RCE with %ZF - string to find, %ZN - new string, %ZR - routine array or name,
 ;   %ZD an optional device to receive a trail
 ;
 n cnt1,cnt2,cnt3,fnd,h,i,o,out,outd,r,tf,x,xn,%ZC,%ZD,%ZF,%ZN,%ZR
 i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%L1RCE" u $p:(ctrap=$c(3):exc="zg "_$zl_":LOOP^%L1RCE")
 d init,MAIN
 u $p:(ctrap="":exc="")
 q
CALL i '$l($g(%ZF)) q
 n %ZC,cnt1,cnt2,cnt3,fnd,h,i,o,out,outd,r,tf,x,xn n:'$d(%ZD) %ZD
 s %ZC=1,%ZD=$g(%ZD),%ZN=$g(%ZN),(cnt1,cnt2,cnt3,out)=0,outd=$l(%ZD),tf=$j_"rce.tmp" s:'outd %ZD=$p
 i $d(%ZR)<10 D ^%L1RSEL ;; d CALL^%RSEL
 d work
 q
init s %ZC=1,(cnt1,cnt2,cnt3)=0,out=1,tf=$j_"rce.tmp"
 w !,"Routine Change Every occurrence",!
 q
MAIN s %ZR="" d ^%L1RSEL ;CALL^%RSEL
 i %ZR=0 w !,"No routines selected" q
 w !,$s(%ZC:"Old",1:"Find")," string: " S %S="" K %LS D ^%ZMSL S %ZF=%S ;r %ZF
 i '$l(%ZF) w !,"No search string to find - no search performed",! q
 i %ZF?.E1C.E w !,"The find string contains control characters"
 i %ZC w !,"New string: " S %S="" K %LS D ^%ZMSL S %ZN=%S ;r %ZF
 i %ZC,%ZN?.E1C.E w !,"The New string contains control characters"
 w !,$s(%ZC:"Replace",1:"Find")," all occurrences of:",!,">",%ZF,"<",! i %ZC w "With: ",!,">",%ZN,"<",!
 i %ZC f  r !,"Show changed lines <Yes>?: ",x,! q:$e(x)'="?"  d help
 i %ZC,$l(x) q:"\QUIT"[("\"_$tr(x,"quit","QUIT"))  s outd=$e("NO",1,$l(x))'=$e($tr(x,"no","NO"),1,2)
 e  s outd=1
 i outd f  d  q:$l(%ZD)
 . r !,"Output device: <terminal>: ",%ZD,!
 . i '$l(%ZD) s %ZD=$S(%ZC:$p,1:"aaaaa") q:%ZD=$p
 . i %ZD="^" q
 . i %ZD="?" d  q
  . . w !!,"Select the device you want for output"
  . . w !,"If you wish to exit enter a carat (^)",!
 . i $zparse(%ZD)="" w "  no such device" s %ZD="" q
 . c %ZD:DELETE
 . o %ZD:(newversion:block=2048:record=2044:exception="g noopen"):0
 . i '$t  w !,%ZD," is not available" s %ZD="" q
 . q
noopen . w !,$p($ZS,",",2,999),! c %ZD s %ZD=""
 q:%ZD="^"
 w !
 d work
 q
work s %ZR="",r=$zsearch("__")
 i outd,%ZD'=$p u %ZD w $zd($h,"DD-MON-YEAR 24:60:SS"),!
 i  w "Routine ",$s(%ZC:"Change",1:"Search for")," Every occurrence of:",!,">",%ZF,"<",! i %ZC w "To:",!,">",%ZN,"<",!
 i '%ZC d
 . s gtmvt=$$GTMVT^%GSE
 . i gtmvt s sx=$c(27)_"[7m"_%ZF_$c(27)_"[0m"
 . e  s sx=%ZF,flen=$l(%ZF),tics=$tr($j("",flen)," ","^")
 ;
 K ^RSEWORD
 f  s %ZR=$o(%ZR(%ZR)) q:'$l(%ZR)  d scan
 q:'out
 u %ZD w !!,"Total of ",cnt1," routine",$s(cnt1=1:"",1:"s")," parsed.",!
 w cnt2," occurrence",$s(cnt2=1:" ",1:"s "),$s(%ZC:"changed",1:"found")," in ",cnt3," routine",$s(cnt3=1:".",1:"s."),!
 c %ZD
 I %ZD="aaaaa" D
 .S %NMF=%ZD_">",%S2V("NOHB")="",%S2V("TXT")=" LOOKING FOR : "_%ZF_" "
 .I $D(%JSP) S %S2V("JSP")=%JSP
 .S %S2V("PROG")="viewpr^%L1RCE"
 .D ^%S2V O %ZD C %ZD:(DELETE)
 q
viewpr ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,U,%JSP) D ^%L1C
 s %st=$g(^TMPS111($J,U))
 I $E(%st,1,2)'="<<",$E(%st,$L(%st)-1,$L(%st))'=">>" q
 s %ind="+"_+$p(%st,"+",2)_"^"_$p($p(%st,"<<",2),"+")
 d POISK^%L1ER(%ind)
 q
scan s r=%ZR(%ZR)_$tr($e(%ZR),"%","_")_$e(%ZR,2,9999)_$S($D(%JSP):".jsp",1:".m"),o=$zsearch(r),fnd=0
 u $p i out,%ZD'=$p!'outd w:$x>70 ! w %ZR,?$x\10+1*10
 ;;i outd,%ZC u %ZD w !!,r
 o:%ZC tf:(newversion:exception="s fnd=0 g reof") o o:(readonly:record=2048:rewind:exception="g rnoopen")
 u o:(exception="g reof")
 s cnt1=cnt1+1 s cntr=0,yes=""
 f  u o:TERM=$C(13) r x s h=$l(x,%ZF) d
 .s cntr=cntr+1
 . i h=1 d:%ZC  q
 . . u tf w x,!
 . ;----------------- F O U N D
 . i outd,'fnd u %ZD w !!,r
 . s fnd=fnd+h-1
 . i %ZC d  q
 . . i outd u %ZD w !,$c(27),"[1m",%ZR,"+",cntr,">>",$c(27),"[0m"
 . . s xn=""
 . . f i=1:1:h-1 d
 . . .d:yes'="."&(yes'=2) ask(i) i 'yes s xn=xn_$p(x,%ZF,i)_%ZF q
 . . .s xn=xn_$p(x,%ZF,i)_%ZN
 . .s xn=xn_$p(x,%ZF,h)
 . . i outd w !,"Now: ",xn
 . . u tf w xn,! q
 . ; -------------------- S H O W  O N L Y
 . u %ZD w ! s rl=""
 . w "<<",%ZR,"+",cntr,">>" w !
 . N POS S POS=0
 . f i=1:1:h-1 D
 .. N WORD S POS=$F(x,%ZF,POS)-$L(%ZF)
 .. S WORD=$P($P($E(x,POS,1000)," "),",")
 .. ;
 .. S WORD=$P(WORD,"(")
 .. S WORD=$P(WORD,"]")
 .. I WORD'="" S ^RSEWORD(WORD)=%ZR
 .. s p=$tr($p(x,%ZF,i),$c(9)," ")
 .. w p,sx
 .. i 'gtmvt s rl=rl_$j(tics,$l(p)+flen)
 .
 . w $p(x,%ZF,h)
 . i 'gtmvt w !,rl
 q
reof i fnd s cnt2=cnt2+fnd,cnt3=cnt3+1 i %ZC c:$zver'["VMS" o:(DELETE) c tf:(RENAME=r)
 e  c o i %ZC c tf:(DELETE)
 ; warning - fall-through
rnoopen i $zs'["EOF" w !,$p($zs,",",2,999),!
 q
help i "Dd"[$e(x,2),$l(%x)=2 d cur q
 i %ZC w !,"Answer No to this prompt if you do not wish a trail of the changes"
 w !,"Enter Q to exit",!
 w !,"?D for the current routine selection"
 q
cur w ! s r=""
 f  s r=$o(%ZR(r)) q:'$l(r)  w:$x>70 ! w r,?$x\10+1*10
 q
ERR i $d(tf) c tf:(DELETE)
 i $d(o) c o
 i $d(%ZD),%ZD'=$p c %ZD
 u $p w !,$p($ZS,",",2,999),!
 u $p:(ctrap="":exception="")
 s $ec=""
 q
LOOP i $d(tf) c tf:delete
 i $d(o) c o
 i $d(%ZD),%ZD'=$p c %ZD
 d MAIN
 u $p:(ctrap="":exception="")
 q
ask(i) ;
 w !,xn_$p(x,%ZF,i)_$c(27)_"[7m"_%ZF_$c(27)_"[0m"_$p(x,%ZF,i+1,255)
 f  r !,"Change (y,yy,n,.) : ",yes i $l(yes),"YyNn."[$e(yes) q
 i yes'="." s yes=$s(yes="yy"!(yes="YY"):2,"Yy"[$E(yes):1,1:0)
 q
 
 
 
 
 
 
 
 
