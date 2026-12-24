%L1RESET(%P) ; [ 06/07/99  8:49 AM ] [
 ; S %P=$P to avoid OPEN and CLOSE on device to reset modem cntrl flag
 NEW (%P) I $V(0,-4,2)#16'=8 S %P=$P Q
 ; turn off modem control
 S DDB=$V(4*%P+$V(7,-5),-3,0)
 I $ZB($V(DDB+20,-3,4),#10000000,1) S %P=$P Q  ; LAT device
 S X=$V(DDB+12,-3,4)
 S X=$ZB(X,#208,2) V DDB+12:-3:X:4
 ; reset xoff flag
 S PORT=%P D LOOKUP^DEVRESET Q:QF
 D RESET^DEVRESET
 Q
