W4MZVM(MSDR,MSD,DAT) ; [ 16.02.26 10:44 ] [ 14.01.25 11:17 ] [ 06.01.25 12:47 ] 
 N (JB,%ARG,%REM,MSDR,MSD,DAT)
 I $G(MSD)="" Q
 I $G(DAT)="" Q
 ;
 S DT=$$^%L1DC(DAT,3)
 D GET(MSD,DT)
 ;
 S PRMSL=$$PRMSL
 S PRMSD=$$PRMSD
 ;
 N OPORD S OPORD="QNOPENORDERS"
 I PRMSL S OPORD="QNOPENDLVORDERS"
 I PRMSD S OPORD="QNOPENRESTORDERS"
 I PRMSL,PRMSD S OPORD="QNOPENORDERS"
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<span style=""font-size:"_$$^W3FSZ(16)_""">"
  W $$^%W1DICT("RESTSTATUS",$$MSDN^W3R(MSD)_"<>"_DAT)
  W "<br>"
  W "<span style=""font-size:"_$$^W3FSZ(11)_""" >"
   W $$^%W1DICT("ISSUETIME",$ZD($H,"DD.MM.YY")_"<>"_$ZD($H,"24:60"))
  W "</span>",!
 W "<br><br>",!
 ;
 D TBLPRM
 ;
 W "<br>",!
 ;
 W " <table>",!
  W "<tr>"
   W "<td style=""font-weight:bold"">"_$$^%W1DICT(OPORD)_"</td>"
   W "<td>"_$$RKV($$VL("QNORD"))_"</td>"
  W "</tr>",!
  ; 
  W "<tr>" 
   W "<td>"_$$^%W1DICT("TOSUM")_"</td>"
   W "<td>"_$$RKV($J($$VL("SSUM"),2,2))_"</td>"
  W "</tr>",!
 ;
 W "<tr>"
  W "<td>"_$$^%W1DICT("GUESTSQN")_"</td><td>"_$$RKV($$VL("SSOAD"))_"</td>"
 W "</tr>",! 
 ;
 W "<tr>"
  W "<td>"_$$^%W1DICT("AVMSD")_"</td><td>"_$$RKV($J($$VL("AVRG"),2,2))_"</td>"
 W "</tr>",!
 ;
 I PRMSL D TRSP
 ;
 N CLORD S CLORD="QNCLOSEORDERS"
 I PRMSL S CLORD="QNCLOSEDLVORDERS"
 I PRMSD S CLORD="QNCLOSERESTORDERS"
 I PRMSL,PRMSD S CLORD="QNCLOSEORDERS"
 ;
 D TRSP
 ;
 W "<tr>"
  W "<td style=""font-weight:bold"" >"_$$^%W1DICT(CLORD)_"</td>"
  W "<td>"_$$RKV($$VL("QNORDS"))_"</td>"
 W "</tr>",!
 W "<tr>"
  W "<td>"_$$^%W1DICT("TOSUM")_"</td><td>"_$$RKV($J($$VL("SSUMS"),2,2))_"</td>"
 W "</tr>",!
 ;
 D
 .W "<tr>" 
 . W "<td>"_$$^%W1DICT("GUESTSQN")_"</td><td>"_$$RKV($$VL("SSOADS"))_"</td>"
 .W "</tr>",!
 .W "<tr>"
 . W "<td>"_$$^%W1DICT("AVMSD")_"</td><td>"_$$RKV($J($$VL("AVRGS"),2,2))_"</td>"
 .W "</tr>",!
 ;
 D TRSP
 W "<tr>"
  W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTMANY")_"</td>"
  W "<td> "_$$RKV($J($$VL("SSUM")+$$VL("SSUMS"),2,2),"brown")_"</td>"
 W "</tr>",!
 ;
 I ($$VL("SSOAD")+$$VL("SSOADS")) D
 .W "<tr>"
 . W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTAV")_"</td>"
 . W "<td>"_$$RKV($J(($$VL("SSUM")+$$VL("SSUMS"))/($$VL("SSOAD")+$$VL("SSOADS")),2,2),"brown")_"</td>"
 .W "</tr>",!
 .
 ;
 D TRSP
 ;
 W "</table>",!
 W "<br><br>",!
 S ADDR=$$SITE^W3R(MSD)
 I $E(ADDR,$L(ADDR))'="/" S ADDR=ADDR_"/"
 I ADDR'="" D
 .D ^W4BTN("SHOWRESTREPORTS","ShowRestReports('"_ADDR_"')","green")
 .W "<br><br>",!
 D ^W4BCK
 W "</div>",!
 Q
 ;
 ;
RKV(RKV,COLOR) ;
 I $G(COLOR)="" S COLOR="green"
 Q "&nbsp;&nbsp;<span style=""color:"_COLOR_";font-weight:bold"">"_RKV_"</span>"
 ;
TRSP ;
 W "<tr>"
  W "<td>&nbsp;</td><td>&nbsp;</td>"
 W "</tr>",!
 Q
 ;
 ;
GET(MSD,DT) ; 
 N A,GL S GL="^[$$^W3MAIN]W4MSDMZV(MSD)"
 K MT
 ;
 S A=$G(@GL@(DT)) 
 ;
 S QNORD=$P(A,"~",3)
 S QNORD("D")=$P(A,"~",4)
 S QNORD("R")=$P(A,"~",5)
 ;
 S SSUM=$P(A,"~",6)
 S SSUM("D")=$P(A,"~",7)
 S SSUM("R")=$P(A,"~",8)
 ;
 S SSOAD=$P(A,"~",9)
 S SSOAD("D")=$P(A,"~",10)
 S SSOAD("R")=$P(A,"~",11)
 ;
 S AVRG=$P(A,"~",12)
 ;
 S QNORDS=$P(A,"~",13) 
 S QNORDS("D")=$P(A,"~",14) 
 S QNORDS("R")=$P(A,"~",15) 
 ;
 S SSUMS=$P(A,"~",16)
 S SSUMS("D")=$P(A,"~",17)
 S SSUMS("R")=$P(A,"~",18) 
 ;
 S SSOADS=$P(A,"~",19) 
 S SSOADS("D")=$P(A,"~",20) 
 S SSOADS("R")=$P(A,"~",21) 
 ;
 S AVRGS=$P(A,"~",22) 
 S SAVRG=$P(A,"~",23)
 S I=$P(A,"~",24)
 S TM=$P(A,"~",25)
 S FIRSTTIME=$P(A,"~",26)
 ;
 S QNHZ1=$P(A,"~",27)
 S QNHZ2=$P(A,"~",28)
 S QNHZ3=$P(A,"~",29)
 S QNRDY=$P(A,"~",30)
 ;
 S QNHZ1M=$P(A,"~",31)
 S QNHZ2M=$P(A,"~",32)
 S QNHZ3M=$P(A,"~",33)
 S QNHZ4M=$P(A,"~",34)
 S QNSEND=$P(A,"~",36)
 S SHL=$P(A,"~",37)
 S TIMEPREP=$P(A,"~",40)
 ;
 S QNSP=$P(A,"~",41)
 S TMSP=$P(A,"~",42)
 S QNSP30=$P(A,"~",43)
 S TMSP30=$P(A,"~",44)
 ;
 N I,QN,SUM
 F I=56:1:79 D
 .I $P(A,"~",I) D
 ..N ST,SHAA S ST=$P(A,"~",I)
 ..S SHAA=$P(ST,"^") Q:SHAA=""
 ..S MT(SHAA,"QR")=$P(ST,"^",2)
 ..S MT(SHAA,"SR")=$P(ST,"^",3)
 ..S MT(SHAA,"QD")=$P(ST,"^",4)
 ..S MT(SHAA,"SD")=$P(ST,"^",5)
 Q
 ;
 ;
VL(RKV) ;
 N VL S VL=0
 I $$PRMSL S VL=VL+$G(@RKV@("D"))
 I $$PRMSD S VL=VL+$G(@RKV@("R"))
 Q VL
 ;
TBLPRM ;
 Q:'$G(QNORD("D"))
 W "<table id=""TblPrm"" >"
  W "<tr>"
   W "<td>"_$$^%W1DICT("RESTAURANT")_"</td>"
   W "<td>"
    W "<input type=""checkbox"" id=""prmsd"" "_$S($$PRMSD:" checked=""checked""",1:"")_""" "
     W " onClick=""ReView('prmsd','PRMSD')"" "
    W " />"
   W "</td>"
   ;
   W "<td>"_$$^%W1DICT("DELIVERY")_"</td>"
   W "<td>"
    W "<input type=""checkbox"" id=""prmsl"" "_$S($$PRMSL:" checked=""checked""",1:"")_""" "
     W " onClick=""ReView('prmsl','PRMSL')"" "
    W " />"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
PRMSL(STAM) ;
 Q $G(%ARG("PRMSL"))
 ;
PRMSD(STAM) ;
 Q $G(%ARG("PRMSD"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
