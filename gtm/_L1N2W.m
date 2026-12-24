%L1N2W(%NMB) ; INTEGER NUMBER TO WORD     [ 10.06.01  6:51 PM ] [ 30.05.01  2:16 PM ] [ 07.05.01  9:55 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%NMB) D ^%L1C
 F I=1:1 S T=$T(N1+I) Q:T=""  Q:T["Q  ;"  S N1($P(T,";",2))=$P(T,";",3),N11($P(T,";",2))=$P(T,";",4)
 F I=1:1 S T=$T(N2+I) Q:T=""  Q:T["Q  ;"  S N2($P(T,";",2))=$P(T,";",3)
 F I=1:1 S T=$T(N3+I) Q:T=""  Q:T["Q  ;"  S N3($P(T,";",2))=$P(T,";",3)
 F I=1:1 S T=$T(N5+I) Q:T=""  Q:T["Q  ;"  S N5($P(T,";",2))=$P(T,";",3)
 I $L(%NMB)=1 Q $G(N1(%NMB))
 I $L(%NMB)=2 Q $$M2(%NMB)
 I $L(%NMB)=3 Q $$M2($E(%NMB,2,3))_" "_$$M3($E(%NMB))
 I $L(%NMB)=4 Q $$M2($E(%NMB,3,4))_" "_$$M3($E(%NMB,2))_" "_$$M4($E(%NMB))
 I $L(%NMB)=5 Q $$M2($E(%NMB,4,5))_" "_$$M3($E(%NMB,3))_" "_$S($E(%NMB,1,2)="10":"mitl` zxyr",1:"sl` "_$$M2($E(%NMB,1,2)))
 I $L(%NMB)=6 Q $$M2($E(%NMB,5,6))_" "_$$M3($E(%NMB,4))_" "_"sl` "_$$M2($E(%NMB,2,3))_$S($E(%NMB,2,3)=10:"e",1:"")_" "_$$M3($E(%NMB))
 Q ""
M2(%NMB) ;
 I $E(%NMB)=0 Q:$E(%NMB,2)=0 ""  S %O=N1($E(%NMB,2))_"e" Q %O
 I $E(%NMB)=1 S %O=N2($E(%NMB,1,2)) Q %O
 I $E(%NMB,2)=0 S %O=N3($E(%NMB,1)) Q %O
 S %O=$G(N1($E(%NMB,2)))_"e "_$G(N3($E(%NMB)))
 Q %O
M3(%NMB) ;
 I $E(%NMB)=0 Q ""
 I $E(%NMB)=1 Q "d`n"
 I $E(%NMB)=2 Q "miiz`n"
 Q "ze`n "_N11($E(%NMB))
M4(%NMB) ;
 Q N5($E(%NMB))
N1 ;
 ;1;cg`;zg`
 ;2;miipy;miizy;
 ;3;dyely;yely;
 ;4;drax`;rax`;
 ;5;dying;yng;
 ;6;dyy;yy;
 ;7;dray;ray;
 ;8;dpeny;dpeny;
 ;9;dryz;ryz;
 Q  ;
N2 ;
 ;10;dxyr;xyr;
 ;11;xyr cg`;dxyr cg`;
 ;12;xyr mipy;dxyr mizy;
 ;13;xyr dyely;dxyr yely;
 ;14;xyr drax`;dxyr rax`;
 ;15;xyr dying;dxyr yng;
 ;16;xyr dyy;dxyr yy;
 ;17;xyr dray;dxyr ray;
 ;18;xyr dpeny;dxyr dpeny;
 ;19;xyr dryz;dxyr ryz;
 Q  ;
N3 ;
 ;2;mixyr;
 ;3;miyely;
 ;4;mirax`;
 ;5;miying;
 ;6;miyiy
 ;7;miray;
 ;8;mipeny;
 ;9;miryz;
 Q  ;
N4 ;
 ;1;d`n;
 ;2;miiz`n;
 Q  ;
N5 ;
 ;1;sl`;
 ;2;miitl`;
 ;3;mitl` zyely;
 ;4;mitl` zrax`;
 ;5;mitl` zyng;
 ;6;mitl` zyy;
 ;7;mitl` zray;
 ;8;mitl` zpeny;
 ;9;mitl` zryz;
 Q  ;
