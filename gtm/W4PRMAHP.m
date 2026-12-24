W4PRMAHP(NMB) ; [ 23.08.17 14:54 ] [ 21.09.13 18:16 ] [ 17.11.09 07:20 ] [
 N SUGS
 S SUGS=$$SUGS^W4L(NMB) I SUGS="" Q ""
 Q $P($G(@$$^W4GL("SUGS")@(SUGS,1)),"\",8)
 ;;
 ;; --- OLD -- 23/08/17
 I SUGS,$G(@$$^W4PRM@("AHP",SUGS)) Q 1
 Q +$G(@$$^W4PRM@("AHP"))
 
 
 
