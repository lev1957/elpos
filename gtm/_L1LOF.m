%L1LOF(%X) ; DOS FILE ATTRIBUTES %LL^%DD^%TT [ 05/23/99  5:12 PM ] [ 02/27/99  7:06 AM ] [ 06/19/97  1:08 PM ]
 N A
 S A=$$^%L1FLP(%X)
 Q $P(A,"^",2)_"^"_$ZD($P(A,"^",3),"DD/MM/YEAR")_"^"_$P(A,"^",4)
