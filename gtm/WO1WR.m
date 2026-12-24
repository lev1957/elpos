WO1WR(NMDOC,ST,PR) ; [ 21.07.25 14:02 ] [ 26.03.15 07:06 ] [ 18.03.15 22:02 ] 
 N TYP,TYPD,SUMD
 S TYP=$E(ST,1,4)
 S TYPD=$E(ST,23,25)
 I TYPD=400 S SUMD=$E(ST,348,362) ; - KABALA
 E  S SUMD=$E(ST,318,332) ; --- LELO MAM
 S @$$^WO@("ST",$O(@$$^WO@("ST",99999),-1)+1)=ST
 ;;F I=1:1:8 W "1234567890"
 ;;W ST,!,"LEN="_$L(ST),!!
 Q:$L(ST)<10
 ;
 S @$$^WOG@("NMDOC",TYP)=$G(@$$^WOG@("NMDOC",TYP))+1
 ;
 I TYP="C100",$L(TYPD) D
 .S @$$^WOG@("NMDOC","C100K",TYPD)=$G(@$$^WOG@("NMDOC","C100K",TYPD))+1
 .S @$$^WOG@("NMDOC","C100S",TYPD)=$G(@$$^WOG@("NMDOC","C100S",TYPD))+SUMD
 ;
 ;;U 0 W ST,! ;------- !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 ;;Q
 ;
 S PATH=@$$^WOG@("DIR0")_@$$^WOG@("DIR")
 ;;ZSY "mkdir -p "_PATH
 ;
 S FL=PATH_NMDOC
 S @$$^WO@("FL")=FL
 ;
 I $G(@$$^WOG@("TO"))="W" W ST,! G END
 I $G(PR)'="W" O FL:(APPEND)
 I $G(PR)="W" O FL:(WRITE:REWIND:NEWVERSION)
 ;
 U FL W ST,!
 C FL
END Q
 
 
