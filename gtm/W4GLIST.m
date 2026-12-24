W4GLIST ; [ 31.07.15 14:01 ] [ 20.05.15 10:00 ] [ 19.05.15 19:12 ]
 N (JB,%ARG,%REM)
 W "<table id=""Tbl"" dir="""_$$^%W1DIR_""" border=""1"" style=""width:80%;font-weight:bold;font-size:"_$$^W3FSZ(12)_""" cellpadding=""8px"">",!
 W "<caption >"_$$^%W1DICT("SIGNGUESTNUMBERS")_"</caption>",!
 N I
 ;
 S PRALL=0
 S NST=$$GETNST($G(%ARG("STID"))) Q:'NST
 S ST=$G(@$$^W4TMPORD@(NST,"GLIST"))
 I ST="*" S PRALL=1
 S ISALL=0
 I $G(%ARG("SOAD"))=$G(%ARG("MAX"))!$$GLISTALL^W4PRM S ISALL=1
 ;
 W "<tr>"
  S CLR="white"
  I PRALL S CLR="yellow"
   W "<td id=""td0"" style=""text-align:center;background-color:"_CLR_";"
    W $S(ISALL:"color:black",1:"color:lightgrey")
   W " "" "_$$^W4TOUCH_"=""Click('0')"" "
  W ">"
   W $$^%W1DICT("ALL")
  W "</td>"
 W "</tr>",!
 ;
 I '$$GLIST D
 .F I=1:1:$G(%ARG("SOAD")) D
 ..W "<tr>"
 .. S CLR="white"
 .. I ","_ST_","[(","_I_",")!PRALL S CLR="yellow"
 .. W "<td id=""td"_I_""" style=""text-align:center;background-color:"_CLR_""" "_$$^W4TOUCH_"=""Click('"_I_"')"">"
 ..  W I
 .. W "</td>"
 ..W "</tr>",!
 ;
 I $$GLIST D
 .N P1GLIST S P1GLIST=$$GLIST
 .F II=1:1:$L(P1GLIST,",") D  ;Q:II>$G(%ARG("SOAD"))  D
 ..S I=$P(P1GLIST,",",II)
 ..W "<tr>"
 .. S CLR="white"
 .. I ","_ST_","[(","_I_",")!PRALL S CLR="yellow"
 .. W "<td id=""td"_II_""" style=""text-align:center;background-color:"_CLR_""" "_$$^W4TOUCH_"=""Click('"_II_"')"">"
 ..  W I
 .. W "</td>"
 ..W "</tr>",!
 ;
 W "</table>",!
 W "<br>"
 W "<input type=""button"" class=""rkvsbm"" style=""width:80%"" value="""_$$^%W1DICT("SUBMIT")_""" id=""sbm"" "_$$^W4TOUCH_"=""Submit()"">",!
 W "<br>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 D PUT^%W3DEB("W4GLIST-SUBMIT","PRM=PRM")
 N SH,LIST,STID,GLIST,GLIST1
 S STID=$P(PRM,";") I STID="" Q 0
 S SH=$$GETNST(STID) I 'SH Q 0
 S GLIST=$P(PRM,";",2,200)
 I $E(GLIST,$L(GLIST))=";" S GLIST=$E(GLIST,1,$L(GLIST)-1)
 S GLIST=$TR(GLIST,";",",")
 I GLIST?.P,GLIST'="*" S GLIST=""
 I GLIST="*" S GLIST1="*" G SUBME
 N P1GLIST S P1GLIST=$$GLIST
 N GLIST1 S GLIST1="" I P1GLIST="" S GLIST1=GLIST
 ;
 N J F J=1:1:$L(GLIST,",") D
 .N IND S IND=$P(GLIST,",",J) Q:IND=""
 .I $P(P1GLIST,",",IND)="" Q
 .S GLIST1=GLIST1_$P(P1GLIST,",",IND)_","
 I $E(GLIST1,$L(GLIST1))="," S GLIST1=$E(GLIST1,1,$L(GLIST1)-1)
 ;
 N ER S ER=0
 I $$LVST^W3HZMST(JB,SH) D  I ER Q ER
 .N SH0,GLIST0 S GLIST0=""
 .S SH0=$$SH0^W3HZMST(JB,SH)
 .I SH0 S GLIST0=$$GLIST^W3HZMST(JB,SH0)
 .;
 .I GLIST0'="" D
 ..N J F J=1:1:$L(GLIST1,",") D  Q:ER
 ...N IND S IND=$P(GLIST1,",",J) Q:IND=""
 ...I (","_GLIST0_",")'[(","_IND_",") S ER=-1
 ;
SUBME ;
 S @$$^W4TMPORD@(SH,"GLIST")=GLIST1
 Q GLIST1
 ;
GLIST(STAM) ;
 Q $G(@$$^W4PRM@("GLIST"))
 ;
GETNST(STID) ;
 N SH
 S SH=$$FINDSH^W4HZORD(STID) I 'SH Q 0
 Q SH
