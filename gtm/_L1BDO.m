%L1BDO ; BDIKA IM %FNAME=1/0 [ 05/23/99  2:30 PM ] [
 Q:$G(%FNAME)=""
 I $G(@%FNAME)'=1,$G(@%FNAME)'=0 S %SC("ER")=1
 Q
3 N %FNAME S %FNAME=$P(%MBG("O"),"\",J) G %L1BDO
