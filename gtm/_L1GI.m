%L1GI(%ZD) ;service@greystone.com %GO;19920722 21:35;global input [ 23.12.26 10:33 ] [ 21.07.26 14:11 ] [ 20.07.26 07:35 ] 
 ;Load globals into database
 ;possible enhancements:
 ;selection and/or exclusion by key list, range and/or wildcard
 ;optional confirmation by global name
 ;callable entry point
 ;
 I $G(%ZD)'="",%ZD'["/" S %ZD="/home/gtmuser/"_%ZD
 I $E($G(%ZD))="." S %ZD="/home/gtmuser/ppj-transfer/downloads/"_$E(%ZD,2,255)
 ;
 w !,"Global Input Utility",!
 i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%L1GI" u $p:(ctrap=$c(3):exc="zg "_$zl_":EXIT^%GI")
 n d,g,glg,n,rest,sav,sel,x,x0,y,fmt
 s (sel,rest,glg)=""
 ;
 N %NODIALOG S %NODIALOG=0
 ;
 i $g(%ZD)'="" D
 . i $zparse(%ZD)="" w "  no such file" s %ZD="<ER>" q
 . o %ZD:(readonly:block=2048:record=2044:exception="g noopen"):0
 . i '$t  w !,%ZD," is not available" s %ZD="<ER>" q
 .S %NODIALOG=1
 I $G(%ZD)="<ER>" Q
 ;
ZI I $G(%ZD)="" f  d  q:$l(%ZD)
 . r !,"Input file: ",%ZD,!
 . I $E(%ZD)="." S %ZD="/home/gtmuser/ppj-transfer/downloads/"_$E(%ZD,2,255)
 . i %ZD="^"!(%ZD="") q
 . i %ZD="?" d  q
  . . w !!,"Select the file you want for input"
  . . w !,"If you wish to exit enter a carat (^)",!
 . i $e(%ZD)=">" S %ZD="/home/lev/"_$E(%ZD,2,255)
 . i $e(%ZD,1,3)="mu>" S %ZD=$$^%L1ENVAR("gtm_dist")_"/"_$E(%ZD,4,255)
 . i $e(%ZD,1,3)="ml>" S %ZD=$$^%L1ENVAR("gtm_dist")_"/mly/"_$E(%ZD,4,255)
 . i $e(%ZD,1,2)="a>"!($E(%ZD,1,2)="A:")!($E(%ZD,1,2)="a:") S %ZD="/mnt/floppy/"_$E(%ZD,3,255)
 . i %ZD["/mnt/floppy/" D ^%L1FLOP
 . i $zparse(%ZD)="" w "  no such file" s %ZD="" q
 . o %ZD:(readonly:block=2048:record=2044:exception="g noopen"):0
 . i '$t  w !,%ZD," is not available" s %ZD="" q
 . q
noopen . w !,$p($ZS,",",2,999),! c %ZD s %ZD=""
 q:%ZD="^"
 u %ZD:exception="g eof"
 r x,y u $p w !,x,!,y,!!
 u $p
 I $G(%NODIALOG) G ZS1
ZS r !,"Selective restore ? (y/n) <n> ",sel i sel="^" g ZI
ZS1 s sel=$e(sel)
 S:sel="" sel="n"
 s sel=$$FUNC^%LCASE(sel)
 i sel'="y",sel'="n" w *7 g ZS
 s sel=(sel="y")
 s rest="n" i 'sel s rest="y"
 ;
 s sav="",(g,n)=0
 W !!
 ;;u %ZD:exception="g eof"
 ;;r x,y u $p w !,x,!,y,!!
 ;;u $p
 i $l(x),$e("NO",1,$l(x))=$tr(x,"no","NO") c:%ZD'=$p %ZD u $p:(ctrap="":exc="") q
 s fmt=y["ZWR"
 ;
 i (fmt)  f  u %ZD  r x  q:x=""  i $e(x)="^",x["=" d  ; --- ZWR
 . S x=$TR(x,$C(13),"")
 . s x0=$p($p(x,"="),"(")  i x0'=sav,x0'="^" d
 . .i sel d
 . . .u $p w !,x0
 . . .i (rest="c"!(rest="s"))&(x0=("^"_glg))!("cs"'[rest) d ZREST
 . . .I rest="c"!(rest="y") s g=g+1
 . . .w " -- "_$s(rest="s"!(rest="n"):"Not ",1:"")_"restored"
 . . s sav=x0
 . . i 'sel u $p w:$x>70 ! w x0,?$x\10+1*10
 .I rest="c"!(rest="y") s @x
 ;
 i ('fmt)  f  u %ZD r x i $e(x)="^" r y d  ; --- GO
 .s x=$TR(x,$c(13),""),y=$TR(y,$C(13),"")
 . s x0=$p(x,"(") i x0'=sav,x0'="^" d
 . .i sel d
 . . .u $p w !,x0
 . . .i (rest="c"!(rest="s"))&(x0=("^"_glg))!("cs"'[rest) d ZREST
 . . .I rest="c"!(rest="y") s g=g+1
 . . .w " -- "_$s(rest="s"!(rest="n"):"Not ",1:"")_"restored"
 . . s sav=x0
 . . i 'sel u $p w:$x>70 ! w x0,?$x\10+1*10 s g=g+1
 .i rest="c"!(rest="y"),$e(x)="^" s @x=y,n=n+1
 ;
eof u $p
 w !!,"Restored ",n," node",$s(n=1:"",1:"s")
 w " in ",g," global",$s(g=1:".",1:"s.")
 c:%ZD'=$p %ZD u $p:(ctrap="":exc="")
 q
 ;
ERR u $p w !,$p($zs,",",2,99),!
 ; Warning - Fall-though
 s $ec=""
EXIT i $d(%ZD),%ZD'=$p c %ZD
 u $p:(ctrap="":exc="")
 q
ZREST ;
  s glg=""
  u $p w ?10," -- restore ? (y/n/s/c) <n> " r rest
  s rest=$e(rest)
  s:rest="" rest="n"
  i rest="^" s exit=1 q
  s rest=$$FUNC^%LCASE(rest)
  i "ynsc"'[rest w *7 w ! g ZREST
  I rest="s"!(rest="c") w "  until ^" r glg i glg=""!(glg="^") w ! G ZREST
  q
 
 
 
 
 
 
 


