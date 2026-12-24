%W1EDJS ; [ 03.05.26 10:44 ] [ 21.04.26 11:29 ] [ 15.04.26 20:12 ] 
 N (JB,%ARG,%REM)
 I $L($G(%ARG("TXTPROG"))) ZWR %ARG Q  ;;G SAVE
 ;
 S FILE=$$FUNC^%LCASE($G(%ARG("PROG")))
 S PROG=FILE
 I PROG["/" S PROG=$P(FILE,"/",$L(FILE,"/"))
 I PROG["." S PROG=$P(PROG,".")
 S PROG=$TR(PROG,"%","_")
 ;
 D PUT^%W1PRM("PROG",PROG)
 ;
 I FILE'["." S FILE=FILE_".jsp"
 N PATH S PATH=$$PATHJSP^%L1WEBJS
 I $E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 I FILE'["/" S FILE=PATH_FILE
 D ED(FILE)
 Q
 ;
 ;
ED(FFILE) ;
 D PUT^%W1PRM("PROGFILE",FFILE)
 ;
 N A,ER S A="",ER=0
 I '$$EXIST^%L1ZOS(FFILE) G ED1
 ;
 c FFILE
 o FFILE:(readonly:record=4096:rewind)
 ;
 f  u FFILE r X  Q:$ZEOF  D
 .I X["&amp;" S ER=1
 .S A=A_X_$C(10)
REOF ;
 c FFILE
 ;
ED1 ;
  W "<div align=""center"" >",!
  ;
  I ER D  W "</div>",! Q
  .W "<p>&nbsp</p>",! 
  .W "<p style=""font-size:"_$$^W3FSZ(16)_""">PROGRAMM HAS [AMP] SYMBOLS - EDITING FORBIDDEN !</p>",!
  ;
  D CHN 
  ;
  S A=$$RPL^%L1FRM(A,"&","&amp;")
  ;
  W "<textarea cols=""120"" rows=""20"" id=""prog"" name=""TXTPROG"" "
   N HG S HG=18 I $$1700^W4WDSCR S HG=22
   W " style=""line-height:"_HG_"px"
   I $$1700^W4WDSCR W ";font-size:"_$$^W3FSZ(12)
   W """ "
  W ">" 
   W A,!
  W "<" W "/textarea>",!
  W "<p></p>",!
  W "</div>",!
 ;
DIVBTN ;
 D DIVBTN^%W1EDIT
 Q
 ;
 ;
SAVE ;
 N FILE,TX,I
 S TX=$$CNWEB^%L1FRM(%ARG("TXTPROG"))
 S FILE=$$GETP^%W1PRM("PROGFILE")
 I FILE="" G END
 ;
 O FILE:(WRITE:NEWVERSION:REWIND)
 U FILE
 F I=1:1:$L(TX,"$10$") D
 .S T=$P(TX,"$10$",I)
 .S T=$TR(T,$C(13,10,27,8,9),"")
 .S T=$$CNWEB^%L1FRM(T)
 .W T,!
 C FILE
 ; 
 W "<script>",!
 W " Back()",!
 W "</script>",!
END Q
 ;
 ;
CHN ;
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>"
    W "<td>"
      W $$^%W1DICT("FROM")_" :"
      W $$NBSP^%L1FRM(3) W "<input id=""fromtx"" type=""text"">"
    W "<td>"
    W "<td>"
      W $$^%W1DICT("TO")_" : "
      W $$NBSP^%L1FRM(3) W "<input id=""totx"" type=""text"">"
    W "</td>"
   ;
   W "<td>"
    W "<button onClick=""w1procChangeAll()"">"_$$^%W1DICT("CHANGEALL")_"</button>",!
   W "</td>"
   ;
   W "<td>"
    W "<button onClick=""w1procChangeOneOne()"">"_$$^%W1DICT("CHANGEONEONE")_"</button>",!
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<div id=""overlay""></div>",!
 W "<div id=""dialog"">",!
 W "<div id=""dialogText""></div>",!
 W "  <br>",!
 W " <button id=""okBtn"">Replace</button>",!
 W "  <button id=""skipBtn"">Skip</button>",!
 W " <button id=""cancelBtn"">Cancel</button>",!
 W "</div>",!
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
