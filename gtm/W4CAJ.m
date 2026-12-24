W4CAJ ; [ 18.11.26 10:47 ] [ 16.09.25 12:04 ] [ 18.03.21 18:03 ] 
 N (JB,%ARG,%REM)
 D M
 W "<div align=""center"">",!
  W "<br>",!
  ;
  W "<span style=""color:darkred;font-size:"_$$^W3FSZ(14)_""">"
   W $$^%W1DICT("ENTERPAYMENTDETAILS")
  W "</span>",!
  W "<br><br>",!
  ;
  W "<table dir="""_$$^%W1DIR_""" cellpadding=""5"" >",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("PAYMENTSUM")
   W "</td>"
   W "<td>"
    W "<input id=""sum"" size=""6"" value="""_$G(%ARG("SUM"))_""" onFocus=""this.select()"">"
   W "</td>"
  W "</tr>",!
  ;
  W " <tr>"
   W " <td>"_$$^%W1DICT("CHOICECREDITCARDKIND")_"</td>"
  ;
   W " <td>"
   W "  <select id=""crkind"">",!
    F J=1:1:6 D
    .W "  <option value="""_J_""">"_$$^%W1DICT(M(J))_"</option>",!
   W "  </select>",!
   W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
    W $$^%W1DICT("PAYMENTSNUMBER")
  W " </td>"
  W " <td>"
   W " <select id=""pynmb"" onChange=""PaymNumberChanged()"">",!
    F I=1:1:18 W "<option value="""_I_""">"_I_"</option>",!
   W " </select>",!
  W " </td>",!
  W "</tr>",!
  ;
  W "<tr>"
   W " <td>",!
    W $$^%W1DICT("FIRSTPAYMENT")
   W " </td>",!
   W "<td>"
    W "<input id=""first"" size=""6"" disabled=""disabled"">"
   W "</td>"
  W "</tr>",!
  W "</table>",!
  ;
  W "<br><br>",!
  ;
  W "<table>",!
   W "<tr>",!
    W " <td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
    W "</td>"
    W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
    W "</td>"
   W "</tr>",!
  W "</table>",!
  Q
  ;
  ;
SAVE(PRM) ;
 D PUT^%W3DEB("W4CAJ-SAVE","PRM=PRM")
 N SUGCA,SUM,FIRST,PYNMB,NEXT
 S SUM=$P(PRM,";")
 S SUGCA=$P(PRM,";",2)
 S PYNMB=$P(PRM,";",3)
 S FIRST=$P(PRM,";",4)
 S NEXT=""
 I PYNMB>1 D
 .S NEXT=$J(SUM-FIRST/(PYNMB-1),2,2)
 ;
 S $P(S21,"*",1)="$V"_SUGCA
 S $P(S21,"*",6)=SUM
 S $P(S21,"*",7)=SUM
 S $P(S21,"*",8)=$J(FIRST,2,2)*100
 S $P(S21,"*",9)=PYNMB-1
 S $P(S21,"*",10)=$J(NEXT,2,2)*100
 ;
 D PUT^%W3DEB("W4CAJ-SAVE","S21=S21")
 D PUT^%W1PRM("S21",S21)
 Q
 ;
M ;
 N M M M=@$$^W4GL("W4SLK")
 Q
 
 
 

