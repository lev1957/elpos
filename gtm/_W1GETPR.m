%W1GETPR(%PRM) ; [ 09.04.21 17:18 ] [ 25.06.20 18:40 ] [ 07.05.17 09:12 ] 
 N %A,%B,%COUPL,%I
 S ^AA("W1GETPR")=%PRM
 F %I=1:1:$L(%PRM,";")-1 D
 .S %COUPL=$P(%PRM,";",%I)
 .S %A=$P(%COUPL,"=") Q:%A=""
 .S %B=$P(%COUPL,"=",2,200)
 .S @%A=$$SPA^%L1FRM(%B)
 Q
 
 
 
 
