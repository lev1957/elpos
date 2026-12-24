WOW(STOUT) ; [ 08.12.11 09:10 ] [ 12.08.09 23:04 ] [
 S NP=$O(@$$^WO@("STOUT",99999),-1)+1
 S @$$^WO@("STOUT",NP)=STOUT
 D ^WO1WR("BKMVDATA.TXT",STOUT)
 S @$$^WOG@("NP")=$G(@$$^WOG@("NP"))+1
 Q
