%L1GDEL ;
 n %ZG,n,yes
 u $p:(ECHO)
 d ^%GSEL Q:'$D(%ZG)
ZS R !!,"Are Yoy shure ? (y/n) ",yes
 s yes=$$FUNC^%LCASE($E(yes))
 i yes'="y",yes'="n" g ZS
 i yes'="y" q
 s n="" f  s n=$o(%ZG(n)) q:n=""  K @n u $p w !,n,"  -- deleted"
 q
