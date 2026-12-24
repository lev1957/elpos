W4HSVHST ; [ 16.11.17 12:29 ] [ 13.09.17 14:43 ] [ 10.09.17 18:04 ] 
 N REG S REG=$$^W4HSVREG
 W "<span>"_$$^%W1DICT("MOVING2HASHAVSHEVETPROTOCOL")_"</span>"
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width="""_$S($$US:"70",1:"40")_"%"" cellspacing=""0"" cellpadding=""0"">",!
 ;
 W "<tr><th>"_$$^%W1DICT("MEDATE")_"</th>"
  W "   <th>"_$$^%W1DICT("ADDATE")_"</th>"
  W "   <th>"_$$^%W1DICT("DOINGTIME")_"</th>"
  ;
  I $$US D
  .W "<th>"_$$^%W1DICT("RVNBEFOREVAT")_"</th>"
  .W "<th>"_$$^%W1DICT("MAM")_"</th>"
  .W "<th>"_$$^%W1DICT("RVNWITHOUTVAT")_"</th>"
  .W "<th>"_$$^%W1DICT("SUMALLPROFIT")_"</th>"
  .W "<th>"_$$^%W1DICT("RVNTOTWITHVAT")_"</th>"
 W "</tr>",!
 ;
 N A,N
 S HSVGL=$$^W4HSVGLA(REG)
 ;
 S N="" F  S N=$O(@HSVGL@(N),-1) Q:N=""  D
 .S A=$G(^(N))
 .S METRH=$ZD($P(A,"\"),"DD.MM.YY")
 .S ADTRH=$ZD($P(A,"\",2),"DD.MM.YY")
 .S ZBIZUA=$ZD($P(A,"\",3),"DD.MM.YY  24:60")
 .W "<tr style=""cursor:pointer"" onClick=""Show('"_N_"')"">"
 . W " <td>"_METRH_"</td><td>"_ADTRH_"</td><td>"_ZBIZUA_"</td>",!
 .I $$US D
 ..D CALC(N)
 ..W "<td>"_$J(SUMLFMAM,2,2)_"</td>"
 ..W "<td>"_$J(MAM,2,2)_"</td>"
 ..W "<td>"_$J(SUMNOMAM,2,2)_"</td>"
 ..W "<td>"_$J(SUMLFMAM+SUMNOMAM,2,2)_"</td>"
 ..W "<td>"_$J(SUMLFMAM+SUMNOMAM+MAM,2,2)_"</td>"
 .W "</tr>",!
 W "</table>",!
 Q
 ;
CALC(DT) ;
 N (JB,%ARG,DT,SUM,SUMLFMAM,SUMNOMAM,MAM)
 K SUM
 S HSHMK=$G(@$$^W4PL@("HSV","HMK"))
 S HSHB=$G(@$$^W4PL@("HSV","HB"))
 S HSNOMAM=$G(@$$^W4PL@("HSV","NOMAM"))
 S HSZIC=$G(@$$^W4PL@("HSV","HBZIC"))
 S HSMAM=$G(@$$^W4PL@("HSV","MAMI"))
 ;
 S GL=$$^W4GL("HFKD")_"("_DT_",""OK"")"
 N I F I=1:1 Q:'$D(@GL@(I))  D
 .S A=$G(^(I))
 .S HH1=$TR($E(A,51,58)," ","")
 .S HH2=$TR($E(A,59,66)," ","")
 .S HZ1=$TR($E(A,67,74)," ","")
 .S HZ2=$TR($E(A,75,82)," ","")
 .S SH1=$TR($E(A,83,94)," ","")
 .S SH2=$TR($E(A,95,106)," ","")
 .S SZ1=$TR($E(A,107,118)," ","")
 .S SZ2=$TR($E(A,119,130)," ","")
 .I SH1,HH1'?.P S SUM(HH1,"H")=$G(SUM(HH1,"H"))+SH1
 .I SH2,HH2'?.P S SUM(HH2,"H")=$G(SUM(HH2,"H"))+SH2
 .I SZ1,HZ1'?.P S SUM(HZ1,"Z")=$G(SUM(HZ1,"Z"))+SZ1
 .I SZ2,HZ2'?.P S SUM(HZ2,"Z")=$G(SUM(HZ2,"Z"))+SZ2
 ;
 S SUMLFMAM=$G(SUM(HSHMK,"Z"))+$G(SUM(HSHB,"Z"))-$G(SUM(HSZIC,"H"))
 S SUMNOMAM=$G(SUM(HSNOMAM,"Z"))-$G(SUM(HSNOMAM,"H"))
 S MAM=$G(SUM(HSMAM,"Z"))-$G(SUM(HSMAM,"H"))
 Q
 ;
US(STAM) ;
 I REG=2,$G(@$$^W4PL@("HSV","HMK"))'=""&($G(@$$^W4PL@("HSV","HB"))'="")&($G(@$$^W4PL@("HSV","HBZIC"))'="") Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
