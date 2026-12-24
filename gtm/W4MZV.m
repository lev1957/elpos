W4MZV ; [ 29.09.23 07:16 ] [ 12.07.23 05:52 ] [ 10.07.23 15:39 ] 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S WD=30 I $$^W4TABLET=2 S WD=65
 W "<div dir="""_$$^%W1DIR_""">",!
  W "<table id=""Tbl"" width="""_WD_"%"" border=""0"">",!
   W "<tr>",!
    W "<td>"
     W $$^%W1DICT("USERCODE") W $$NBSP^%L1FRM(2)
     W "<input onFocus=""this.select()"" id=""usr"" type=""text"" size=""5"">"
    W "</td>"
 
    W "<td>"
     W $$^%W1DICT("PASSWORD") W $$NBSP^%L1FRM(2)
     W "<input id=""psw"" onFocus=""this.select()"" type=""password"" size=""8"" onKeyPress=""OnKeyPress(event)"" >"
    W "</td>"
 
    W "<td>"
     W "<button style=""color:green;font-size:"_$$^W3FSZ(11)_""" onClick=""Submit()"">"
      W $$^%W1DICT("SUBMIT")
     W "</button>",! 
    W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
