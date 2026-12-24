W4TOTYRX(KOT,KIND,MM1,MM2,IND1) ; [ 06.01.19 11:19 ] [ 25.12.18 10:20 ] [ 
 N (JB,%ARG,KOT,KIND,FLCSV,MM1,MM2,IND1)
 S LNG=$$^%W1LNG
 D GLTMP^W4TOTYR
 ;
 S COD="W4TOTYR"
 S FL=$$FL^%W1FREPX(COD,"csv")
 ;
 S FLCSV=FL_".csv"
 ;
 C FLCSV:(DELETE)
 zsy "rm -f "_FLCSV
 ;
 D OPEN^%W1FREPX(FLCSV)
 ;
 ;S ST=","
 ;F I=MM1:1:MM2 D
 ;.S ST=ST_$$RKV($$DICT("MM"_I))
 ;.S ST=ST_$$RKV($$DICT("TOTAL"))
 ;D W(ST)
 
 S ST=$$RKV($$DICT("TOTAL"))
 S SUMS=0
 F I=MM1:1:MM2 D
 .S VL=$G(@GLTMP@(I,KIND,"S"))
 .S ST=ST_$$RKV($J(VL,1,1))
 .S SUMS=SUMS+VL
  S ST=ST_$$RKV($J(SUMS,1,1))
  D W(ST)
  ;
  S ST=$$RKV($$DICT("TOTALORDS"))
  S SUMQ=0
  F I=MM1:1:MM2 D
  .S VL=$G(@GLTMP@(I,KIND,"Q"))
  .S ST=ST_$$RKV(VL)
  .S SUMQ=SUMQ+VL
  S ST=ST_$$RKV(SUMQ)
  D W(ST)
   ;
  S ST=$$RKV($$DICT("TOTALGUESTS"))
  S SUMG=0
  F I=MM1:1:MM2 D
  .S VL=$G(@GLTMP@(I,KIND,"G"))
  .S ST=ST_$$RKV(VL)
  .S SUMG=SUMG+VL
  S ST=ST_$$RKV(SUMG)
  D W(ST)
  ;
  S ST=$$RKV($$DICT("AVGUEST"))
  S SUM=0
  F I=MM1:1:MM2 D
  .N SOAD S SOAD=$G(@GLTMP@(I,KIND,"G"))
  .I SOAD S VL=$J($G(@GLTMP@(I,KIND,"S"))/SOAD,1,1)
  .I 'SOAD S VL="0"
  .S ST=ST_$$RKV(VL)
  ;
  S AV=$S(SUMG:$J(SUMS/SUMG,1,1),1:"-")
  S ST=ST_$$RKV(AV)
  D W(ST)
  C FLCSV
  Q
  ;
  ;
RKV(TX) ;
 Q $$RKV^%W1PCEX(TX)
 ;
DICT(KEY) ;
 Q $$TV^%W1DICT($$^%W1LNG,KEY)
 ;
W(ST) ;
 U FLCSV W ST,!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
