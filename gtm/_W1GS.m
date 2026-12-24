%W1GS ;service@greystone.com %GO;19920722 21:15;global output [ 20.07.26 07:37 ] [ 03.01.24 06:23 ] [ 30.08.16 15:32 ] 
 ;Extracts global data to standard global output (GO) file
 ;Invoke ^%GO to get interaction
 ;possible enhancements:
 ;selection by key list, range and/or wildcard, rather than global name
 ;callable entry point
 ;
 D W("Global Output Utility")
 i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%GO" u $p:(ctrap=$c(3):exc="zg "_$zl_":EXIT^%GO")
 n g,gn,m,n,%ZD,%ZG,%ZH,fmt
 I $D(%L1GS("SV"))>9 D  G M
 .D init^%L1GSEL
 .N N S N="" F  S N=$O(%L1GS("SV",N)) Q:N=""  S %ZG=N D BDK^%L1GSEL
 d ^%L1GSEL
M ;
 i %ZG=0 D W("No globals selected") q
 D SPACE(1)
 S %ZH=""
 s fmt=0
 f  d  q:$l(%ZD)
 .I $D(%L1GS("TO")) S %ZD=%L1GS("TO") K %L1GS("TO")
 .E  r !,"Output device: <terminal>: ",%ZD,!
 . D ZDV
 . q
 ;
BGW K %L1GS ; TV : IN : %ZD (OUT FILE),%ZG() - GLOBALS LIST
 q:%ZD="^"
 i '$l($G(%ZH)) s %ZH="%GO Global Output Utility"
 ;
 u %ZD w %ZH,!,"GT.M ",$zd($h,"DD-MON-YEAR 24:60:SS") w !
 s gn="",(m,n)=0
 f  s gn=$o(%ZG(gn)) q:gn=""  s g=gn d
 . D W(gn_"<br>")
 . u %ZD ;;i $p=%ZD w "<br>",!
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
 ;
 u %ZD w !!
 D W("Total of "_n_" node"_$s(n=1:"",1:"s")_" in "_m_" global"_$s(m=1:".",1:"s."),"color:green")
 c:%ZD'=$p %ZD
 u $p:(ctrap="":exc="")
 q
 ;
ERR D W($p($zs,",",2,99))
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
 i $zparse(%ZD)="" D W("  no such device") s %ZD="" q
 ;
 o %ZD:(newversion:block=2048:record=2044:exception="g noopen"):0
 i '$t  D W(%ZD_" is not available") s %ZD="" q
 Q
noopen w !,$p($ZS,",",2,999),! c %ZD s %ZD=""
 q
SVSHP(%ZD,CD) ;
 I '$D(^SHP(CD)) S %SAY=" ^SHP("_CD_") IS NOT EXIST ! " X %XMSGV(1) Q
 I $G(%ZD)="" S %SAY=" OUT FILE IS NOT DEFINED ! " X %XMSGV(1) Q
 K %ZG
 N N S N="" F  S N=$O(^SHP(CD,N)) Q:N=""  D
 .S %GN=$G(^(N)) Q:%GN=""  I $E(%GN)'="^" S %GN="^"_%GN
 .S %ZG(%GN)=""
 G TV
 ;
W(TXT,DOPSTYLE) ;
 I $D(%NOSHOW) Q
 N A
 S A="<div dir=""LTR"" style=""text-align:center;"_$$FONTFM^W3CSS
 I $L($G(DOPSTYLE)) S A=A_";"_DOPSTYLE
 S A=A_""">"
 S A=A_TXT
 S A=A_"</div>"
 S SH=$O(@TMP@(9999999),-1)+1
 D TMP
 S @TMP@(SH)=A
 Q
SPACE(COUNT) ;
 D TMP
 N I F I=1:1:COUNT S SH=SH+1,@TMP@(SH)="<br>"
 Q
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 
 
 
 
 
 
 
 
 
 
 
