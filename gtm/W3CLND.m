W3CLND ; [ 17.02.09 20:46 ] [ 14.11.08 04:16 ] [ 27.10.08 09:34 ]
 N I,DD,DD0,DH,BGC,MEDT S:'$D(JB) JB=0
 S MEDT=+$H
 I $$GET^%W1PRM("FUTDAT") S MEDT=$$GET^%W1PRM("FUTDAT")
 F I=MEDT:1:$H+27 D
 .S ^[$$^W3MAIN]TMPCLN(JB,I-MEDT+1)=I_"~"_$P($$^%L1DC(I,1),".")_"~"_$$^%W1DICT("DAY"_$$^%L1DC(I,8))
VIEW ;
 S BGC="white"
 W "<table border='1' cellspacing='0' dir='LTR' >",!
 F I=1:1 Q:'$D(^[$$^W3MAIN]TMPCLN(JB,I))  D
 .S DH=$P($G(^(I)),"~")
 .S DD=$P($G(^(I)),"~",2)
 .S DD0=$P($G(^(I-1)),"~",2)
 .I I>1&(DD<DD0) S BGC="c0d2ec"; "yellow"
 .W "<td bgcolor='"_BGC_"' id='tdid"_I_"' style='padding:2px' >"
 .N HR S HR=0
 .I $$^W3VLDDT(DH)>0 W "<a href='#' onClick='ClickDate("_I_")' >" S HR=1
 .W DD
 .I HR W "</a>"
 .W "</td>",!
 W " </tr>",!
 S BGC="white"
 W " <tr>",!
 F I=1:1 Q:'$D(^[$$^W3MAIN]TMPCLN(JB,I))  D
 .S DD=$P($G(^(I)),"~",2)
 .S DD0=$P($G(^(I-1)),"~",2)
 .I I>1&(DD<DD0) S BGC="c0d2ec" ;"yellow"
 .W "<td dir='"_$$^%W1DIR_"' bgcolor='"_BGC_"'>"_$P($G(^[$$^W3MAIN]TMPCLN(JB,I)),"~",3)_"</td>",!
 W " </tr>",!
 W "</table>",!
 Q
