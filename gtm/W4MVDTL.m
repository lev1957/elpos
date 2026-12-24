W4MVDTL(DTN,DTO,HZ) ; [ 16.04.24 21:20 ] [ 08.04.24 11:22 ] [ 29.12.22 02:54 ] 
 I $G(HZ)'>0 Q
 I '$$^W4HZFULL(HZ) Q
 I $$WASZ(DTO,HZ) Q
 I $$^W4CLOSE(HZ) Q
 N ITRA S ITRA=$$ITRA^W4HZMST(HZ)
 I ITRA<.5,ITRA>-.5,'$$NOCLDLVZ^W4PRM!($$MZM^W4HZMST(HZ)>9) Q
 ;
 D PUT^W4HZMST(HZ,"DATK",$ZD(DTN,"DD.MM.YY"))
 S @$$^W4GL("P1H")@(DTN,HZ)=$G(@$$^W4MAIN("VRMNP"))+1
 S @$$^W4GL("P1H0")@(DTN,HZ)=$G(@$$^W4MAIN("VRMNP"))+1
 S @$$^W4GL("P1HI")@(HZ,DTN)="MOVE\"_DTO
 S @$$^W4GL("P1HI0")@(HZ,DTN)="MOVE\"_DTO
 S @$$^W4MAIN("VRMNP")=$G(@$$^W4MAIN("VRMNP"))+1
 K @$$^W4GL("P1H")@(DTO,HZ)
 K @$$^W4GL("P1H0")@(DTO,HZ)
 K @$$^W4GL("P1HI")@(HZ,DTO)
 K @$$^W4GL("P1HI0")@(HZ,DTO)
 Q
 ;
 ;
WASZ(DTO,HZ) ; 
 N N S N=HZ-1
 N OK S OK=0
 F  S N=$O(@$$^W4REF@(DTO,N)) Q:N=""  I $G(^(N))[",^"!($G(^(N))[",?") S OK=1 Q
 Q OK
 
 
 
 
 
 
