W3SHM(NMB) ; [ 11.02.12 04:33 ] [ 10.02.12 21:13 ] [ 04.02.12 18:10 ]
 S NMB=$G(NMB)
 N IND S IND="W3SHM"_NMB
 W "<table>",!
 W "<tr><td>",!
 N I F I=1:1 Q:'$D(^[$$^W3MAIN]SHP(IND,I))  D
 .N A S A=$$H2U^%L1FRM(^[$$^W3MAIN]SHP(IND,I))
 .S A=$$RPL^%L1FRM(A,"<N>","&nbsp;")
 .S A=$$RPL^%L1FRM(A,"<>","&bull;")
 .S A=$$RPL^%L1FRM(A,"<S1>","<span>")
 .S A=$$RPL^%L1FRM(A,"<S2>","</span>")
 .I A["LEV1957@GMAIL.COM" S A=$$FUNC^%LCASE(A)
 .W A,"<br>",!
 W "</tr>",!
 W "</table>",!
 Q
