%L1GSEL ;GT.M %GSEL utility - global select into a local array [ 26.05.03 08:44 ] [
 ;invoke ^%L1GSEL to create %ZG - a local array of existing globals, interactively
 ;
 N (%ZG)
 n add,beg,cnt,end,g,gd,gdf,k,out,pat,stp
 i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%L1GSEL" u $p:(ctrap=$c(3):exc="zg "_$zl_":LOOP^%L1GSEL")
 D init
 D SEL W ! D cur W ! K SEL
 d main
 u $p:(ctrap="":exc="")
 q
GD n add,beg,cnt,end,g,gd,gdf,k,out,pat,stp
 s cnt=0,(out,gd,gdf)=1
 d main
 i gdf s %ZG="*" d setup,it w !,"Total of ",cnt," global",$s(cnt=1:".",1:"s."),!
 q
CALL n add,beg,cnt,end,g,gd,gdf,k,out,pat,stp
 s (cnt,gd)=0
 i $d(%ZG)>1 s g="" f  s g=$o(%ZG(g)) q:'$l(g)  s cnt=cnt+1
 i $g(%ZG)'?.N s out=0 d setup,it s %ZG=cnt q
 s out=1
 d main
 q
init k %ZG
 s (cnt,gd)=0,out=1 u $p
 q
main f  d inter q:'$l(%ZG)
 s %ZG=cnt
 q
inter r !,"Global ^",%ZG,! q:'$l(%ZG)
 i $e(%ZG)="?",$l(%ZG)=1 d help q
 i (%ZG="?D")!(%ZG="?d") d cur q
BDK I %ZG["(" d  q
 .I $E(%ZG,$L(%ZG))="," S %ZG=$E(%ZG,1,$L(%ZG)-1)
 .I %ZG["(",%ZG'[")" S %ZG=%ZG_")"
 .n $zt s $zt="zg "_$zl_":ERI^%L1GSEL"
 .i $E(%ZG)'="-",'$d(@("^"_%ZG)) W *7," -- not exist !!!" g ES
 .i $e(%ZG)="-" S g="^"_$e(%ZG,2,99),add=0 d save q
 .s g="^"_%ZG,add=1 d save
ES .q
ERI .w *7," -- wrong name !!!" G ES
 d setup,it
 I '$D(SEL) w !,$s(gd:"T",1:"Current t"),"otal of ",cnt," global",$s(cnt=1:".",1:"s."),!
 q
setup i gd s add=1,cnt=0,g=%ZG k %ZG s %ZG=g
 e  i "'-"[$e(%ZG) s add=0,g=$e(%ZG,2,999)
 e  s add=1,g=%ZG
 s g=$tr(g,"? !""#$&'()+'-./;<=>@[]\^_`{}|~","%")
 s g=$tr(g,$c(0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,127))
 s end=$p(g,":",2),beg=$p(g,":")
 i end=beg s end=""
 q
it s gdf=0
 i end'?."*",end']beg q
 s g=beg d pat
 i pat["""" d start f  d search q:'$l(g)  d save
 i pat["""",'$l(end) q
 s beg=stp
 i '$l(g) s g=stp
 s pat=".E",stp="^"_$e(end)_$tr($e(end,2,9999),"%","z") d start f  d search q:'$l(g)  d save
 s g=end d pat
 i pat["""" s:beg]g g=beg d start f  d search q:'$l(g)  d save
 q
pat ;;
 i $e(g)="%" s g="!"_$e(g,2,9999)
 s pat=g
 f  q:$l(g,"%")<2  s g=$p(g,"%",1)_"#"_$p(g,"%",2,999),pat=$p(pat,"%",1)_"""1E1"""_$p(pat,"%",2,999)
 f  q:$l(g,"*")<2  s g=$p(g,"*",1)_"$"_$p(g,"*",2,999),pat=$p(pat,"*",1)_""".E1"""_$p(pat,"*",2,999)
 i $e(g)="!" s g="%"_$e(g,2,9999),pat="%"_$e(pat,2,9999)
 i pat["""" s pat="1""^"_pat_""""
 s g="^"_$p($p(g,"#"),"$"),stp=g_$e("zzzzzzz",$l(g)-1,8)
 q
start i g="^" s g="^%"
 i g?@pat,$d(@g) d save
 q
search f  s g=$o(@g) s:g]stp g="" q:g?@pat!'$l(g)
 q
save i add,'$d(%ZG(g)) s %ZG(g)="",cnt=cnt+1,%ZG=cnt d prt:out
 i 'add,$d(%ZG(g)) k %ZG(g) s cnt=cnt-1 S %ZG=cnt d prt:out
 q
prt w:$x>70 ! w g,?$x\10+1*10
 q
help ;
 w !,?2,"<RET>",?25,"to leave",!,?2,"""*""",?25,"for all"
 w !,?2,"global",?25,"for 1 global"
 w !,?2,"global1:global2",?25,"for a range"
 w !,?2,"""*"" as a wildcard",?25,"permitting any number of characters"
 w !,?2,"""%"" as a wildcard",?25,"for a single character in positions other than the first"
 w !,?2,"""?"" as a wildcard",?25,"for a single character in positions other than the first"
 i gd q
 w !,?2,"""'"" as the 1st character",!,?25,"to remove globals from the list"
 w !,?2,"?D",?25,"for the currently selected globals",!
 q
cur w ! s g=""
 f  s g=$o(%ZG(g)) q:'$l(g)  w:$x>70 ! w g,?($x\10+1*10)
 q
ERR u $p w !,$p($ZS,",",2,999),!
 u $p:(ctrap="":exc="")
 s $ec=""
 q
LOOP d main
 u $p:(ctrap="":exc="")
 q
SEL ;
 N ANS K %ZG S SEL="" n out s out=0
 U $P R !!,"SAVE DATE - 1, SAVE SET - 2 , SAVE NORMAL - 3 : ",ANS Q:ANS=""
 I ANS'=1,ANS'=2,ANS'=3 W *7," ???" G SEL
 I ANS=3 K %ZG Q
 G:ANS=2 S2
 ;
 F  R !!,"HOW MANY DAYS:",NDAY Q:NDAY=""  Q:NDAY?1N.N  W *7," ???"
 G:NDAY="" SEL
 S N=$H-NDAY-1 K %ZG S cnt=0
 F  S N=$O(^%ERGS(N)) Q:N=""  S N1="" F  S N1=$O(^%ERGS(N,N1)) Q:N1=""  I $E(N1)="^" D
 .D GLB(N1)
 .S %ZG(GLB)="",cnt=cnt+1
 Q
S2 K %ZG
 R !!,"  NAME :",NAME
 I NAME="?" D  G S2
 .S (N,N0)="%GS" F I=1:1  S N=$O(^SHP(N)) Q:N=""  Q:N'[N0  W !,$P(N,N0,2)," ",$G(^(N)) I '(I#18) R "<>",Y Q:Y="."
 I '$D(^SHP("%GS"_NAME)) W *7," -- NOT EXIST !!! " G S2
 S gd=0,cnt=0
S21 S N="" F  S N=$O(^SHP("%GS"_NAME,N)) Q:N=""  S %ZG=$G(^(N)) Q:%ZG=""  D BDK
 Q
GLB(GLOB) ;
 I $E(GLOB,$L(GLOB))="," S GLOB=$E(GLOB,$L(GLOB)-1)
 I GLOB["(",$E(GLOB,$L(GLOB))'=")" S GLOB=GLOB_")"
 S GLB=GLOB
 I GLOB["(" D
 .S GLB=$P(GLOB,"(")_"("
 .N J F J=1:1:$L(GLOB,",") S GLB=GLB_""""_$$^%L1IND(GLOB,J)_""","
 .S GLB=$E(GLB,1,$L(GLB)-1)_")"
 Q
