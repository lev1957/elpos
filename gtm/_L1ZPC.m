%L1ZPC(%PRM) ; [ 30.01.05  3:10 PM ] [
 N %OTB1,%OTB2
 I '$L($G(%PRM)) S %PRM="99,97"
 S %OTB1=$P(%PRM,",")
 S %OTB2=$P(%PRM,",",2)
 S %GET=%OTB1_" - qitcdl"
 I $P(%PRM,",",2) S %GET=%GET_", "_%OTB2_" - EXCEL-l xiardl"
 D N^%L1GET S:%TO="F9" %S=99
 S:%TO="F7" %TO=97
 I %S=97!(%S=99) S:%S=97 %L1SCPC("EXCEL")="" D ^%L1SCPC
 Q
