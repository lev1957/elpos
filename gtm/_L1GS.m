%L1GS ;service@greystone.com %GO;19920722 21:15;global output [ 20.07.26 07:36 ] [ 06.06.10 11:31 ] [ 03.08.05 11:01 ] 
 ;Extracts global data to standard global output (GO) file
 ;Invoke ^%GO to get interaction
 ;possible enhancements:
 ;selection by key list, range and/or wildcard, rather than global name
 ;callable entry point
 ;
 w !,"Global Output Utility",!
 i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%GO" u $p:(ctrap=$c(3):exc="zg "_$zl_":EXIT^%GO")
 n g,gn,m,n,%ZD,%ZG,%ZH,fmt
 I $D(%L1GS("SV"))>9 D  G M
 .D init^%L1GSEL
 .N N S N="" F  S N=$O(%L1GS("SV",N)) Q:N=""  S %ZG=N D BDK^%L1GSEL
 d ^%L1GSEL
 ;;S %ZG=0
 ;;F  R !!,"Global selector ^",GL Q:GL=""!(GL="^")  S %ZG("^"_GL)="",%ZG=%ZG+1
M ;
 i %ZG=0 w !,"No globals selected" q
 S %ZH=""
 I '$D(%L1GS) r !,"Header Label: ",%ZH,!
 s fmt=0
 f  d  q:$l(%ZD)
 .I $D(%L1GS("TO")) S %ZD=%L1GS("TO") K %L1GS("TO")
 .E  r !,"Output device: <terminal>: ",%ZD,!
 . D ZDV
 . q
 ;
BGW K %L1GS ; TV : IN : %ZD (OUT FILE),%ZG() - GLOBALS LIST
 q:%ZD="^"
 w !!
 i '$l($G(%ZH)) s %ZH="%GO Global Output Utility"
 u %ZD w %ZH,!,"GT.M ",$zd($h,"DD-MON-YEAR 24:60:SS") w !
 s gn="",(m,n)=0
 f  s gn=$o(%ZG(gn)) q:gn=""  s g=gn d
 . u $p w gn,! u %ZD i $p=%ZD w !
 . s m=m+1
 .i $d(@g)'[0 w g  d   s n=n+1
 . .w !,@g,!
 . i g'["(" d  q  ; whole globals
 . . f  s g=$q(@g) q:g=""  d
 . . . w g,!,@g,!
 . . . s n=n+1
 .N MAC,%MAC2,%MAC1 S MAC=g
 .I $E(MAC,$L(MAC))["," S MAC=$E(MAC,1,$L(MAC)-1)
 .I MAC["(",$E(MAC,$L(MAC))'[")" S MAC=MAC_")"
 .I $D(@MAC)
 .S %MAC2=$E($R,1,$L($R)-1)_$S(MAC["(":",",1:"")
 .S %MAC1=$E(MAC,1,$L(MAC)-1)_","""")"
 .S %MAC1=$Q(@%MAC1) Q:%MAC1=""
 .F  Q:%MAC1'[%MAC2  Q:%MAC1=""  W %MAC1,!,@%MAC1,! S %MAC1=$Q(@%MAC1)
 u %ZD w !!
 u $p
 w !!,"Total of ",n," node",$s(n=1:"",1:"s")
 w " in ",m," global",$s(m=1:".",1:"s."),!!
 c:%ZD'=$p %ZD u $p:(ctrap="":exc="")
 q
 ;
ERR u $p w !,$p($zs,",",2,99),!
 ; Warning - Fall-though
 s $ec=""
EXIT i $d(%ZD),%ZD'=$p c %ZD
 u $p:(ctrap="":exc="")
 q
TV ; IN : %ZD - OUT FILE, %ZG() - GLOBALS LIST
 S %ZH="" D ZDV G BGW
 Q
ZDV ;
 i '$l(%ZD) s %ZD=$p q
 i $E(%ZD)="." S %ZD="/home/gtmuser/ppj-transfer/"_$E(%ZD,2,255)
 i %ZD="^" q
 i %ZD="?" d  q
  . w !!,"Select the device you want for output"
  . w !,"If you wish to exit enter a carat (^)",!
  . s %ZD=""
 I %ZD["/mnt/floppy/" D ^%L1FLOP
 i $zparse(%ZD)="" w "  no such device" s %ZD="" q
 o %ZD:(newversion:block=2048:record=2044:exception="g noopen"):0
 i '$t  w !,%ZD," is not available" s %ZD="" q
 Q
noopen . w !,$p($ZS,",",2,999),! c %ZD s %ZD=""
 q
SVSHP(%ZD,CD) ;
 I '$D(^SHP(CD)) S %SAY=" ^SHP("_CD_") IS NOT EXIST ! " X %XMSGV(1) Q
 I $G(%ZD)="" S %SAY=" OUT FILE IS NOT DEFINED ! " X %XMSGV(1) Q
 K %ZG
 N N S N="" F  S N=$O(^SHP(CD,N)) Q:N=""  D
 .S %GN=$G(^(N)) Q:%GN=""  I $E(%GN)'="^" S %GN="^"_%GN
 .S %ZG(%GN)=""
 G TV
 
 
