%W1EDIT ; [ 08.10.25 11:16 ] [ 05.08.25 11:58 ] [ 30.07.25 14:30 ] 
 N (JB,%ARG,%REM)
 I $L($G(%ARG("TXTPROG"))) G SAVE
 ;
 S FILE=$$FUNC^%UCASE($G(%ARG("PROG")))
 S PROG=FILE
 I PROG["/" S PROG=$P(FILE,"/",$L(FILE,"/"))
 I PROG["." S PROG=$P(PROG,".")
 ;
 D PUT^%W1PRM("PROG",PROG)
 ;
 I FILE'[".m" S FILE=FILE_".m"
 I FILE'["/" S FILE=$ZDIR_FILE
 D ED(FILE)
 Q
 ;
 ;
ED(FFILE) ;
 D PUT^%W1PRM("PROGFILE",FFILE)
 ;
 N A S A=""
 I '$$EXIST^%L1ZOS(FFILE) G ED1
 ;
 c FFILE
 o FFILE:(readonly:record=4096:rewind)
 ;
 f  u FFILE r X  Q:$ZEOF  D
 .S A=A_X_$C(10)
REOF ;
 c FFILE
 ;
ED1 ;
 W "<form id=""Form"" action=""w1ed1ed.jsp?JB="_JB_"&PROG="_$G(%ARG("PROG"))_""" method=""post"" >",!
  
  W "<div align=""center"" >",!
  W "<textarea cols=""120"" rows=""24"" id=""prog"" name=""TXTPROG"" "
   N HG S HG=18 I $$1700^W4WDSCR S HG=22
   W " style=""line-height:"_HG_"px"
   I $$1700^W4WDSCR W ";font-size:"_$$^W3FSZ(12)
   W """ "
  W ">" 
   W A,!
  W "</textarea>",!
  W "<p></p>",!
  W "</div>",!
 ;
DIVBTN ;
 W "<table align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<tr>"
   W "<td id=""hbr"" width=""20%"">"
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ^W4BTN("SHOWHEBREW","ShowHebrew()")
   W "</td>" 
   W "<td>"
     D ^W4BTN("INVERSTEXT","InversText()")
   W "</td>" 
   W "<td width=""10%"">&nbsp;</td>"
   W "<td>"
    D ^W4SBM
   W "</td>" 
   W "<td>"
    D ^W4BCK 
   W "</td>"
   W "</tr>"
  W "</table>",!
 
  W "</form>",! 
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
