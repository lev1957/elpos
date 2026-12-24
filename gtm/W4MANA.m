W4MANA ; [ 01.07.24 08:09 ] [ 12.06.22 20:55 ] [ 30.05.22 14:22 ] 
 N (JB,%ARG,%REM)
 D CLOSE
 W "<table id=""Tbl"" dir="""_$$^%W1DIR_""" border=""1"" style=""width:80%;font-weight:bold;font-size:"_$$^W3FSZ(12)_""" cellpadding=""10px"">",!
 W "<caption >"_$$^%W1DICT("SIGNDISHNUMBER")_"</caption>",!
 N I
 ;
 S PRALL=0
 S NST=$E($G(%ARG("NST")),4,20)
 Q:'NST
 S ST=$G(@$$^W4TMPORD@(NST,"MANA"))
 D MN
 ;
 F I=0:1:15 Q:'$D(MN(I))  D
 .W "<tr height="""_$S($$1024^W4WDSCR:"30",1:"35")_"px"" >"
 . S CLR="white"
 . I ","_ST_","[(","_I_",") S CLR="yellow"
 . W "<td id=""td"_I_""" style=""text-align:center;background-color:"_CLR_""" "_$$^W4TOUCH_"=""Click('"_I_"')"">"
 .  W $G(MN(I))
 . W "</td>"
 .W "</tr>",!
 W "</table>",!
 ;
 W "<br>",!
 D CLOSE
 Q
 ;
CLOSE ;
 W "<input type=""button"" class=""btn"" value="""_$$^%W1DICT("CLOSE")_""" onClick=""Close()"" style=""color:red"" >",!
 W "<br>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 N MN
 D MN
 ;
 D PUT^%W3DEB("W4MANA-SUBMIT","PRM=PRM")
 N SH,LIST
 S SH=$P(PRM,";") I 'SH Q 0
 S MANA=$P(PRM,";",2)
 I MANA?.P S MANA=""
 S @$$^W4TMPORD@(SH,"MANA")=MANA
 Q MANA_";"_$G(MN(MANA))
 ;
MN ;
 N I
 N MAXMANA S MAXMANA=5
 I $G(@$$^W4PRM@("MAXMANA")) S MAXMANA=^("MAXMANA")
 I MAXMANA>15 S MAXMANA=15
 I MAXMANA<2 S MAXMANA=2
 S MN(0)=""
 F I=1:1:MAXMANA S MN(I)=$$GETI^W4DEFMN(I)
 Q
 ;
SETGL ;
 N I,GL S GL=$$^W4GL("W4MANA")
 S @GL@(0)="dbvd `ll"
 F I=1:1:10 S @GL@(I)=$$GETI^W4DEFMN(I)
 Q
 
 
 
 
 
 
 
 
 
