W3TREE ; [ 21.06.13 14:07 ] [ 01.11.08 14:25 ] [ 28.06.08 12:59 ]
 N SUGA S SUGA=$$SUGA
 K ^[$$^W3MAIN]TMPEZ($$^%W1JB)
 ;
 I SUGA="A" D
 .N N S N="" F  S N=$O(@$$^W4GL("P1EZA")@(N)) Q:N=""  I $D(^(N))>9 D
 ..M ^[$$^W3MAIN]TMPEZ($$^%W1JB,N)=@$$^W4GL("P1EZA")@(N)
 ..S $P(^[$$^W3MAIN]TMPEZ($$^%W1JB,N),"\",2)="A"
 ;
 I SUGA="T" D
 .S N="" F  S N=$O(@$$^W4GL("P1EZT")@(N)) Q:N=""  I $D(^(N))>9 D
 ..I $D(@$$^W4GL("P1EZA")@(N))>9 Q
 ..M ^[$$^W3MAIN]TMPEZ($$^%W1JB,N)=@$$^W4GL("P1EZT")@(N)
 ..S $P(^[$$^W3MAIN]TMPEZ($$^%W1JB,N),"\",2)="T"
 Q
 ;
SUGA(STAM) ;
 Q $$GETP^%W1PRM("SUGA")
 ;
TABLENAME(STAM)
 I $$SUGA^W3TREE="A" Q $$^%W1DICT("TREETABLE")
 Q $$^%W1DICT("ITEMADDGROUPTABLE")
