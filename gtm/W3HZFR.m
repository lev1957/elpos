P1HZFR(NMB) ; [ 10.08.08 19:04 ] [ 28.10.04 01:00 ] [ 22.10.04 12:00 ]
 I '$G(NMB) Q 0
 N HZM S HZM=$O(^P1HL(NMB,""),-1)
 I HZM="ycg" Q -1
 I HZM="" Q 0
 I $G(^P1HZ(HZM,"S"))>1 Q 0
 Q HZM
