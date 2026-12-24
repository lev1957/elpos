W1EXM(CMD,ER) ; [ 22.10.25 18:16 ] [ 21.10.25 09:59 ] [ 
 N (CMD,ER)
 S ER=0
 S CMD=$$CNWEB^%L1FRM(CMD)
 S ^AA("W1EXM","CMD")=CMD
 W "<Result>" 
 D
 .I CMD="SS" S %BROWSER="" D ^%L2SS Q
 .X CMD
 W "</Result>"
 Q
 
 
 
 
 
 
 
