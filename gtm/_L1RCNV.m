%L1RCNV ;GT.M %RCE utility - change every occurrence of a string in one or more routines [ 07.02.06 09:07 ] [ 22.01.06 15:32 ] [ 18.01.06 18:24 ]
 ;invoke ^%RCE to get interaction
 ;invoke CALL^%RCE with %ZF - string to find, %ZN - new string, %ZR - routine array or name,
 ;   %ZD an optional device to receive a trail
 ;
 n cnt1,cnt2,cnt3,fnd,h,i,o,out,outd,r,tf,x,xn,%ZC,%ZD,%ZF,%ZN,%ZR
 i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%RCE" u $p:(ctrap=$c(3):exc="zg "_$zl_":LOOP^%RCE")
 d init,MAIN
 u $p:(ctrap="":exc="")
 q
CALL i '$l($g(%ZF)) q
 n %ZC,cnt1,cnt2,cnt3,fnd,h,i,o,out,outd,r,tf,x,xn n:'$d(%ZD) %ZD
 s %ZC=1,%ZD=$g(%ZD),%ZN=$g(%ZN),(cnt1,cnt2,cnt3,out)=0,outd=$l(%ZD),tf=$j_"rce.tmp" s:'outd %ZD=$p
 i $d(%ZR)<10 d CALL^%RSEL
 d work
 q
init s %ZC=1,(cnt1,cnt2,cnt3)=0,out=1,tf=$j_"rce.tmp"
 w !,"Routine Change Every occurrence",!
 q
MAIN s %ZR="" d CALL^%RSEL S %NR=0
 i %ZR=0 w !,"No routines selected" q
 S %ZF(1)="O 0:(0::::%OPT)",%ZN(1)="U $P:(NOECHO:NOWRAP)"
 S %ZF(2)="O 0:(::::%OPT)",%ZN(2)="U $P:(NOECHO:NOWRAP)"
 S %ZF(3)="U 0:(0::::%OPT)",%ZN(3)="U $P:(NOECHO:NOWRAP)"
 S %ZF(4)="U 0:(::::%OPT)",%ZN(4)="U $P:(NOECHO:NOWRAP)"
 S %ZF(5)="O 0:(::::1)",%ZN(5)="U $P:(NOECHO:NOWRAP)"
 S %ZF(6)="U 0:(::::1)",%ZN(6)="U $P:(NOECHO:NOWRAP)"
 S %ZF(7)="O 0:(0::::1)",%ZN(7)="U $P:(NOECHO:NOWRAP)"
 S %ZF(8)="U 0:(0::::1)",%ZN(8)="U $P:(NOECHO:NOWRAP)"
 ;
 S %ZF(9)="O 0:(:::::%OPT)",%ZN(9)="U $P:(ECHO:WRAP)"
 S %ZF(10)="O 0:(0:::::%OPT)",%ZN(10)="U $P:(ECHO:WRAP)"
 S %ZF(11)="O 0:(80:::::%OPT)",%ZN(11)="U $P:(ECHO:WRAP)"
 S %ZF(12)="U 0:(:::::%OPT)",%ZN(12)="U $P:(ECHO:WRAP)"
 S %ZF(13)="U 0:(0:::::%OPT)",%ZN(13)="U $P:(ECHO:WRAP)"
 S %ZF(14)="U 0:(80:::::%OPT)",%ZN(14)="U $P:(ECHO:WRAP)"
 S %ZF(15)="O 0:(:::::1)",%ZN(15)="U $P:(ECHO:WRAP)"
 S %ZF(16)="O 0:(0:::::1)",%ZN(16)="U $P:(ECHO:WRAP)"
 S %ZF(17)="O 0:(80:::::1)",%ZN(17)="U $P:(ECHO:WRAP)"
 S %ZF(18)="U 0:(:::::1)",%ZN(18)="U $P:(ECHO:WRAP)"
 S %ZF(19)="U 0:(0:::::1)",%ZN(19)="U $P:(ECHO:WRAP)"
 S %ZF(20)="U 0:(80:::::1)",%ZN(20)="U $P:(ECHO:WRAP)"
 ;
 ;;S %ZF(21)="$ZT=""",%ZN(21)="$ZT=""ZG ""_$ZL_"":"
 S %ZF(21)="$ZT=""",%ZN(21)="$ZT="""
 S %ZF(22)=" B 0",%ZN(22)=" U $P:(NOCENABLE)"
 S %ZF(23)=" B 1",%ZN(23)=" U $P:(CENABLE:CTRAP=$C(3))"
 S %ZF(24)=" ZQ",%ZN(24)=" Q"
 S %ZF(25)="$P(ZU(0),"","")",%ZN(25)="$$^%L1UCI"
 S %ZF(26)="$P(ZU(0),"","",1)",%ZN(26)="$$^%L1UCI"
 S %ZF(27)="$ZU(0)",%ZN(27)="$$^%L1UCI"
 S %ZF(28)="$ZR",%ZN(28)="$R"
 S %ZF(29)="$ZD($H,3)",%ZN(29)="$$^%L1DC($H,1)"
 S %ZF(30)="$ZD(P1DZ,3)",%ZN(30)="$$^%L1DC(P1DZ,1)"
 S %ZF(31)="$ZD(DT,3)",%ZN(31)="$$^%L1DC(DT,1)"
 S %ZF(32)="ZU 0",%ZN(32)="U $P"
 S %ZF(33)="[""MER""]",%ZN(33)="[^UCI(""MGG"")]"
 S %ZF(34)=" B  ",%ZN(34)=" "
 S %ZF(35)=".B  ",%ZN(35)="."
 S %ZF(36)="$ZO(",%ZN(36)="$Q("
 S %ZF(37)="$ZE",%ZN(37)="$P($ZS,"","",3)"
 S %ZF(38)="^[UCI]LKH",%ZN(38)="^LKH"
 S %ZF(39)="'USTR",%ZN(39)="USTR=0!(USTR=$P)"
 S %ZF(40)="$ZOS(",%ZN(40)="$$^%L1ZOS("
 S %ZF(41)="$ZU(0)",%ZN(41)="$$^%L1UCI"
 S %ZF(42)="$ZCRC",%ZN(42)="$$^%L1ZCRC"
 S %ZF(43)="%OPT=65",%ZN(43)="%TYPCRT[""VT"""
 S %ZF(44)="$ZU(""MLY"")",%ZN(44)="$$^%L1ZU(""MLY"")"
 S %ZF(45)=".B 0",%ZN(45)=".U $P:(NOCENABLE)"
 S %ZF(46)=".B 1",%ZN(46)=".U $P:(CENABLE:CTRAP=$C(3))"
 S %ZF(47)="<INRPT>",%ZN(47)="<CTRLC>"
 S %ZF(48)="""INRPT""",%ZN(48)="""CTRAP"""
 S %ZF(49)="^THZ1($P",%ZN(49)="^THZ1(%L3MYDVN"
 S %ZF(50)="^THZ($P",%ZN(50)="^THZ(%L3MYDVN"
 S %ZF(51)="^DEV($P",%ZN(51)="^DEV(%L3MYDVN"
 S %ZF(52)=" I USTR ",%ZN(52)=" I '$$^%L1DISP(USTR) "
 S %ZF(53)=" I 'USTR ",%ZN(53)=" I $$^%L1DISP(USTR) "
 S %ZF(54)="[""MLY""]",%ZN(54)="^[^UCI(""MLG"")]"
 S %ZF(55)="$ZCR",%ZN(55)="$$^%L1ZCRC"
 S %ZF(56)="$ZH",%ZN(56)="$$^%L1ZH"
 ;
CYC ;w !,$s(%ZC:"Old",1:"Find")," string: " r %ZF
 ;i '$l(%ZF) w !,"No search string to find - no search performed",! q
 ;i %ZF?.E1C.E w !,"The find string contains control characters"
 ;i %ZC r !,"New string: ",%ZN
 S %NR=%NR+1 I '$D(%ZF(%NR)) G END
 S %ZF=%ZF(%NR),%ZN=%ZN(%NR)
 i %ZC,%ZN?.E1C.E w !,"The New string contains control characters"
 w !,$s(%ZC:"Replace",1:"Find")," all occurrences of:",!,">",%ZF,"<",! i %ZC w "With: ",!,">",%ZN,"<",!
 S x="Y" ;i %ZC f  r !,"Show changed lines <Yes>?: ",x,! q:$e(x)'="?"  d help
 i %ZC,$l(x) q:"\QUIT"[("\"_$tr(x,"quit","QUIT"))  s outd=$e("NO",1,$l(x))'=$e($tr(x,"no","NO"),1,2)
 e  s outd=1
 i outd f  d  q:$l(%ZD)
 . S %ZD="" ;r !,"Output device: <terminal>: ",%ZD,!
 . i '$l(%ZD) s %ZD=$p q
 . i %ZD="^" q
 . i %ZD="?" d  q
  . . w !!,"Select the device you want for output"
  . . w !,"If you wish to exit enter a carat (^)",!
 . i $zparse(%ZD)="" w "  no such device" s %ZD="" q
 . o %ZD:(newversion:block=2048:record=2044:exception="g noopen"):0
 . i '$t  w !,%ZD," is not available" s %ZD="" q
 . q
noopen . w !,$p($ZS,",",2,999),! c %ZD s %ZD=""
 q:%ZD="^"
 w !
 d work G CYC
END q
work s %ZR="",r=$zsearch("__")
 i outd,%ZD'=$p u %ZD w $zd($h,"DD-MON-YEAR 24:60:SS"),!
 i  w "Routine ",$s(%ZC:"Change",1:"Search for")," Every occurrence of:",!,">",%ZF,"<",! i %ZC w "To:",!,">",%ZN,"<",!
 i '%ZC d
 . s gtmvt=$$GTMVT^%GSE
 . i gtmvt s sx=$c(27)_"[7m"_%ZF_$c(27)_"[0m"
 . e  s sx=%ZF,flen=$l(%ZF),tics=$tr($j("",flen)," ","^")
 f  s %ZR=$o(%ZR(%ZR)) q:'$l(%ZR)  d scan
 q:'out
 u %ZD w !!,"Total of ",cnt1," routine",$s(cnt1=1:"",1:"s")," parsed.",!
 w cnt2," occurrence",$s(cnt2=1:" ",1:"s "),$s(%ZC:"changed",1:"found")," in ",cnt3," routine",$s(cnt3=1:".",1:"s."),!
 c %ZD
 q
scan s r=%ZR(%ZR)_$tr($e(%ZR),"%","_")_$e(%ZR,2,9999)_".m",o=$zsearch(r),fnd=0
 u $p i out,%ZD'=$p!'outd w:$x>70 ! w %ZR,?$x\10+1*10
 i outd u %ZD w !!,r
 o:%ZC tf:(newversion:exception="s fnd=0 g reof") o o:(readonly:record=2048:rewind:exception="g rnoopen")
 u o:exception="g reof"
 s cnt1=cnt1+1 s cntr=0,yes=""
 f  u o r x s h=$l(x,%ZF) d
 .s cntr=cntr+1
 . i h=1 d:%ZC  q
 . . u tf w x,!
 . s fnd=fnd+h-1
 . i %ZC d  q
 . . i outd u %ZD w !,$c(27),"[1m",%ZR,"+",cntr,">>",$c(27),"[0m"
 . . s xn=""
 . . f i=1:1:h-1 d
 . . .d:yes'="." ask(i)
 . . .i 'yes s xn=xn_$p(x,%ZF,i)_%ZF q
 . . .s xn=xn_$p(x,%ZF,i)_%ZN
 . .s xn=xn_$p(x,%ZF,h)
 . . i outd w !,"Now: ",xn
 . . u tf w xn,! q
 . u %ZD w ! s rl=""
 . f i=1:1:h-1 s p=$tr($p(x,%ZF,i),$c(9)," ") w p,sx i 'gtmvt s rl=rl_$j(tics,$l(p)+flen)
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
 s yes=1 q
 f  r !,"Change (y,n,.) : ",yes i $l(yes),"YyNn."[$e(yes) q
 i yes'="." s yes="Yy"[$E(yes)
 q
