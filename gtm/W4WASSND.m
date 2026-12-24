W4WASSND(TM)  ; [ 15.06.18 15:46 ] [ 
 N SEC1 S SEC1=$P(TM,",")*(3600*24)+$P(TM,",",2) 
 N TRANL S TRANL=$$^W4GL("TRANL")
 N LAST S LAST=$O(@TRANL@(99999999),-1)
 I 'LAST Q 0
 N I F I=LAST:-1:1 Q:$G(@TRANL@(I))
 N TML S TML=$P($G(@$$^W4GL("TRANL")@(I)),"^")
 ;
 I 'TML Q 0
 I SEC1<($P(TML,",")*(3600*24)+$P(TML,",",2)) Q 1
 Q 0
 
 
 
