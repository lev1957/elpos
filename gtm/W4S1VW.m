W4S1VW(I) ; [ 01.08.21 12:46 ] [ 01.07.21 11:49 ] [ 16.10.20 05:28 ] 
 N (JB,%ARG,I,COLS1VW)
 I '$D(COLS1VW) S COLS1VW=""
 N ST S ST=$$SPA^%L1FRM($G(@$$^W4MAIN("TMPS111")@(I)))
 I $D(^(I,"KOT")) S COLS1VW=$L(ST,":")
 ;
 I ST?.P1"----"."-".P,$D(@$$^W4MAIN("TMPS111")@(I+1,"KOT")) D
 .S COLS1VW=$L($G(@$$^W4MAIN("TMPS111")@(I+1)),":")
 ;
 D WTD(ST,COLS1VW)
 Q
 ;
 ;
WTD(ST,COL) ;
 N FLD 
 I '$G(COL) S COL=2
 S ST=$$SPA^%L1FRM(ST)
 ;
 I ST'[":" W "<td " D  W "</td>" Q
 .W "colspan="""_COL_""" >"
 .I ST?.P1"----"."-".P W "<hr>" Q
 .I ST["g""ec" W "<br><br>"
 .W $$H2U^%L1FRM($$SPA^%L1FRM(ST))
 ;
 I $$^%W1LNG="H" N J F J=$L(ST,":"):-1:1 D PCTD(J)
 I $$^%W1LNG'="H" N J F J=1:1:$L(ST,":") D PCTD(J)
 Q
 ;
 ;
PCTD(J) ;
 N FLD
 S FLD=$P(ST,":",J)
 I J=$L(ST,":") D  Q
 .W "<td>"
 . I $D(%ARG("MIN2DV",J)) S FLD=$TR(FLD,"-",":")
 . W $$H2U^%L1FRM($$SPA^%L1FRM(FLD)) ; -- TEUR
 .W "</td>"
 ;
 W "<td "
 D
 .I $G(%ARG("COLOR",J))="GRED" D  Q
 ..W " style=""color:"_$S(FLD>0:"green",+FLD=0&(FLD?1N.E):"grey",FLD<0:"red",1:"black")_""" "
 .I $G(%ARG("COLOR",J))'="" D  Q
 ..W " style=""color:"_%ARG("COLOR",J)_""" "
 .
 .I FLD?.P1"0.0"."0".P D
 ..W " style=""color:grey"" "
 W ">"
  W $$H2U^%L1FRM(FLD)
 W "</td>"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
