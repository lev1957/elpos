W1GRAPH ; [ 14.01.19 22:26 ] [ 18.08.18 19:39 ] [ 06.05.18 15:42 ] 
 N (JB,%ARG,%REM)
 W "<script src=""./chart/Chart.js""></script>",!
 S WD=96
 I $G(%ARG("PRINT")) S WD=42
 W "<div class=""chart-container"" align=""center"" "
  W "style=""position:absolute;top:1%; left:1%; height:98%; width:"_WD_"% "" "
 W ">",!
  W "<canvas id=""myChart"" "
   W "style=""height:96%;width:96%"" "
  W ">"
  W "</canvas>",!
 W "</div>",!
 ;
 S COLG=$$COLG I COLG<1 S COLG=1
 I COLG=1 D
 .S NG=$G(%ARG("NG"))
 .I NG<1 S NG=1
 ;
 S COLX=$$COLX
 ;
 W "<script>",!
 I '$$PIE W " var ctx = document.getElementById(""myChart"");",!
 I $$PIE W " var ctx = document.getElementById('myChart').getContext('2d');",!
 ;
 W " var arrlab=new Array() ",!
 F I=1:1:COLX D
 .W " arrlab["_I_"]='"_$$LAB(I)_"' ",!
 W !
 D
 .I $$PIE D PREPPIE(COLG) Q
 .I COLG>1 D  Q
 ..F NG=1:1:COLG D PREP(NG,COLX)
 .I COLG'>1 D PREP(NG,COLX) Q
 ;
 W !
 W "var myChart = new Chart(ctx, {",!
 W "   type: '"_$$TYPE_"',",!
 W !
 W "   data: {",!
 I '$$PIE W "       labels : arrlab ,",!
 W "       datasets: [",!
 ;
 D
 .I $$PIE D DEFPIE Q
 .I COLG>1 D  Q
 ..F NG=1:1:COLG D DEF(NG,COLG)
 .I COLG'>1 D DEF(NG,COLG) Q
 ;
 W "   },",! ;; --- end data
 ;
 W !
 ;
 W "   options: {",!
 I '$$PIE D
 .W "       scales: {",!
 .W "           yAxes: [{",!
 .W "               ticks: {",!
 .W "                    beginAtZero:true",!
 .W "                      }",!
 .W "                  }]",!
 .W "               }",!
 ;
 I $$PIE D
 .W "responsive:true",!
 ;
 W " }",!
 W "})",!!
 ;
 W "myChart.update()",!
 W !
 W "</script>",!
 Q
 ;
 ;
TYPE(STAM) ;
 N TYPE S TYPE=$G(%ARG("TYPE"))
 I $G(%ARG("PIE")) Q "pie"
 I TYPE="" S TYPE="bar"
 Q TYPE
 ;
COLG(STAM) ;
 Q $G(@$$GLGR@("COLG"))
 ;
COLX(STAM) ;
 Q $G(@$$GLGR@("COLX"))
 ;
LAB(I)
 Q $G(@$$GLGR@("LAB",I))
 ;
VL(NG,I)
 Q $G(@$$GLGR@("VL",NG,I))
 ;
BGCOLOR(NG)
 Q $G(@$$GLGR@("BGC",NG))
 ;
BORDCOLOR(NG)
 Q $G(@$$GLGR@("BRDC",NG))
 ;
LB(NG)
 Q $G(@$$GLGR@("LB",NG))
 ;
 ;rgba(255,99,132,1)
 ;rgba(54, 162, 235, 1)
 ;rgba(255, 206, 86, 1)
 ;rgba(75, 192, 192, 1)
 ;rgba(153, 102, 255, 1)
 ;rgba(255, 159, 64, 1)
 Q
 ;
GLGR(STAM) ;
 Q $$^W4MAIN("TMPG")
 ;
 ;
TV ;
 N I,NG
 N GLGR S GLGR=$$GLGR
 K @GLGR
 S COLX=30
 S COLG=3
 S @GLGR@("COLX")=COLX
 S @GLGR@("COLG")=COLG
 S %ARG("TYPE")="bar"
 S @GLGR@("TYPE")="bar"
 ;
 F I=1:1:COLX S @GLGR@("LAB",I)=I
 F NG=1:1:COLG D
 .F I=1:1:COLX S @GLGR@("VL",NG,I)=I*10*NG
 ;
 S @$$GLGR@("BGC",1)="rgba(255,99,132,.4)"
 S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)"
 ;
 S @$$GLGR@("BGC",2)="rgba(54, 162, 235, .4)"
 S @$$GLGR@("BRDC",2)="rgba(54, 162, 235, 1)"
 ;
 S @$$GLGR@("BGC",3)="rgba(255, 206, 86, .4)"
 S @$$GLGR@("BRDC",3)="rgba(255, 206, 86, 1)"
 ;
 D W1GRAPH
 Q
 ;
 ;
PREP(NG,COLX) ;
 W " var arrdata"_NG_"=new Array() ",!
 W " var arrcolor"_NG_"=new Array() ",!
 W " var arrbordcolor"_NG_"=new Array() ",!
 W !
 N I F I=1:1:COLX D
 .W " arrdata"_NG_"["_I_"]='"_$$VL(NG,I)_"' ",!
 ; 
 W "arrcolor"_NG_"='"_$$BGCOLOR(NG)_"' ",!
 W "arrbordcolor"_NG_"='"_$$BORDCOLOR(NG)_"'",!
 W !
 Q
 ;
PREPPIE(COLG) ;
 W " var arrdata=new Array() ",!
 W " var arrcolor=new Array() ",!
 W " var arrbordcolor=new Array() ",!
 W " var arrlabels=new Array() ",!
 W !
 N I F I=1:1:COLG D
 .W " arrdata["_I_"]='"_$$VL(I,1)_"' ",!
 .W "arrcolor["_I_"]='"_$$BGCOLOR(I)_"' ",!
 .W "arrbordcolor["_I_"]='"_$$BORDCOLOR(I)_"'",!
 .W "arrlabels["_I_"]='"_$$LB(I)_"'",!
 W !
 Q
 ;
 ;
 ;
DEF(NG,COLG) ;
 W "        {",!  
 N LB S LB=$$H2UG^%L1FRM($G(@$$GLGR@("LB",NG)))
 W "           label : '"_LB_"',",!
 W "           data : arrdata"_NG_",",!
 W "           backgroundColor: arrcolor"_NG_",",!
 W "           borderColor: arrbordcolor"_NG_",",!
 W "           borderWidth: 1",!
 W "        }"
 I NG<COLG W ","
 W !
 I NG'<COLG W "]"
 Q
 ;
DEFPIE ;
 W "        {",!  
 W "           label : 'Dataset 1',",!
 W "           data : arrdata,",!
 W "           backgroundColor: arrcolor",!  ; ,
 ;;W "           borderColor: arrbordcolor,",!
 ;;W "           borderWidth: 1",!
 W "        }"
 W "],",!
 W "       labels : arrlabels ",!
 Q
 ;
PIE(STAM) ; 
 I $G(%ARG("PIE")) Q 1
 I $$TYPE="pie" Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
