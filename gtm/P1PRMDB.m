P1PRMDB(GLB) ;             [ 31.12.02 12:46 PM ] [ 15.12.02  2:23 PM ] [ 03.11.02  1:05 PM ]
 D ^%L1C X %chista
 D TV^%L1RBUA(8,5,18,75)
BG S %GETIN=$G(@GLB@("LP"))
 S %GET=": (-1 ywd lehial) zegec zqtcnl hxet xtqn++10,70,HH#"_$G(@GLB@("LP"),$S(GLB["DEV":54,1:3))_"++2,E,I"
 D ^%L1GET S PORT=%S Q:PORT=""!(%TO="END")
 I PORT<2 K @GLB@("LP") Q
 S @GLB@("LP")=PORT
SUG S %GET=": zqtcn beq ywd++12,70,HH#"_$G(@GLB@("LP","SUG"),5)_"++2,E,I++++ 3 - CIT. 3540-41, 5- CIT.90/240, 7- HP , 7B - BROTHER"
 D ^%L1GET I %TO="END"!(%S="") G BG
 S @GLB@("LP","SUG")=%S
 S MDBD=$G(@GLB@("LP","MDB"))
 I 'MDBD S MDBD=$S(@GLB@("LP","SUG")<7:1,1:3)
 S %GET=": zewacn xiip beq ywd++14,70,HH#"_MDBD_"++2,E,I++++ 3 - geex ila cica , 2 - geex mr cica ,1 - zewacn oia geex mr sivx"
 D ^%L1GET I %TO="END"!(%S="") G SUG
 S @GLB@("LP","MDB")=%S
 D IS1^%L1GET I 'YES G BG
 Q
