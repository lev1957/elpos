W4BCODE(PRM) ; [ 02.12.24 08:30 ] [ 
 N (JB,%ARG,PRM)
 S CD=$P(PRM,";")
 S COL=$P(PRM,";",2)
 F I=1:1:COL D ^W4BC(CD)
 Q 1
 
 
