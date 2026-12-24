W4PARSUG ; [ 30.01.23 17:52 ] [ 31.01.12 19:12 ] [
GET(KV) ;
 N VW S VW=$G(@$$^W4GL("W3SUG")@(KV))
 I VW=""!(VW=1) Q 1
 I VW=0 Q 2
 I VW=2 Q 3
 Q 4
 ;
GETDEP(KV)
 N DEP S DEP=$P($G(@$$^W4GL("PARSUG")@(KV,1)),"\",1)
 Q DEP
 ;
GETBG(KV)
 Q $P($G(@$$^W4GL("PARSUG")@(KV,1)),"\",2)
 ;
GETFG(KV)
 Q $P($G(@$$^W4GL("PARSUG")@(KV,1)),"\",3)
 ;
GETDG(KV)
 Q $P($G(@$$^W4GL("PARSUG")@(KV,1)),"\",4)
 ;
GETMN(KV)
 Q $P($G(@$$^W4GL("PARSUG")@(KV,1)),"\",6)
 ;
GETLZ(KV) ;
 Q $P($G(@$$^W4GL("PARSUG")@(KV,1)),"\",9)
 ;
PUT(KV,VL) ;
 I VL=1 S @$$^W4GL("W3SUG")@(KV)=1
 I VL=2 S @$$^W4GL("W3SUG")@(KV)=0
 I VL=3 S @$$^W4GL("W3SUG")@(KV)=2
 I VL=4 S @$$^W4GL("W3SUG")@(KV)=3
 Q
 ;
PUTDEP(KV,VL)
 S $P(@$$^W4GL("PARSUG")@(KV,1),"\",1)=VL
 Q
 ;
PUTBG(KV,VL)
 S $P(@$$^W4GL("PARSUG")@(KV,1),"\",2)=VL
 Q
 ;
PUTFG(KV,VL)
 S $P(@$$^W4GL("PARSUG")@(KV,1),"\",3)=VL
 Q
 ;
PUTDG(KV,VL)
 S $P(@$$^W4GL("PARSUG")@(KV,1),"\",4)=VL
 Q
 ;
PUTMN(KV,VL)
 S $P(@$$^W4GL("PARSUG")@(KV,1),"\",6)=VL
 Q
 ;
PUTLZ(KV,VL)
 S $P(@$$^W4GL("PARSUG")@(KV,1),"\",9)=VL
 Q
 
 
 
 
 
 
 
