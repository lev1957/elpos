W4MAPPRM ; [ 12.05.20 14:43 ] [ 03.09.17 13:32 ] [ 31.08.17 17:14 ] 
 Q
 ;
GL(STAM) ;
 Q $$^W4GL("W4MAPPRM")
 ;
NAME(NMAP) ;
 Q $G(@$$GL@(NMAP))
 ;
CITY(NMAP) ;
 Q $P($G(@$$GL@(NMAP,1)),"\")
 ;
CENTER(NMAP) ;
 Q $P($G(@$$GL@(NMAP,1)),"\",2)
 ;
ZOOM(NMAP) ;
 Q $P($G(@$$GL@(NMAP,1)),"\",3)
 ;
MAPLAT(NMAP) ;
 N CENTER
 S CENTER=$$CENTER(NMAP)
 I CENTER["," Q $P(CENTER,",")
 Q $P(CENTER,";")
 ;
MAPLNG(NMAP) ;
 N CENTER
 S CENTER=$$CENTER(NMAP)
 I CENTER["," Q $P(CENTER,",",2)
 Q $P(CENTER,";",2)
 ;
GETPRM(NMAP) ;
 Q $$ZOOM(NMAP)_";"_$$MAPLAT(NMAP)_";"_$$MAPLNG(NMAP)
 
 
 
 
 
