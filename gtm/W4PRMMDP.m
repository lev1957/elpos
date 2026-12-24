W4PRMMDP ; [ 29.03.17 05:46 ] [ 10.03.15 10:32 ] [ 09.03.15 14:41 ] 
 N (JB,%ARG,%REM)
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  S CONFMAX=$$MAXCONF
  S CURCONF=$G(@$$^W4GL("W4PRMMDP"))
  I 'CURCONF S CURCONF=1
  W "<br>",!
  W "<table>",!
   W "<tr>"
    W "<td>"
      W "<span style=""font-weight:bold"">"
       W $$^%W1DICT("CURRENTCONFIGURATION")
      W "</span>",!
      W "&nbsp;"
      W "<select id=""conf"" >",!
      F I=1:1:CONFMAX D
      .W "<option value="""_I_""" "
      .I I=CURCONF W " selected=""selected"" "
      .W ">",!
      . W $$^%W1DICT("CONF",I)
      .W "</option>"
      W "</select>",!
    W "</td>"
   W "</tr>",!
  W "</table>",!
  W "<br>",!
  ;
  W "<table id=""TblPrm"" cellspacing=""0"" cellpadding=""5"" border=""1"">",!
   W "<tr>",!
    W "<th>"_$$^%W1DICT("PRINTERNUMBER")_"</th>"
    W "<th>"_$$^%W1DICT("PRINTERNAME")_"</th>"
    ;
    F I=1:1:CONFMAX D
    .W "<th>"_$$^%W1DICT("CONF",I)_"</th>"
   W "</tr>",!
   ;
   ;
   S NP="" F  S NP=$O(@$$^W4PRM@("MDP",NP)) Q:NP=""  D
   .N A,PRN,PRNP
   .S A=$G(^(NP))
   .S PRN=$P(A,"\",3)
   .S PRN1=$P(A,"\",4)
   .W "<tr>"
   . W "<td>"_NP_"</td>",!
   . W "<td>"_$$H2U^%L1FRM(PRN1)_"</td>",!
   . N N
   . F CONF=1:1:$$MAXCONF D
   . .S AP=$G(@$$^W4GL("W4PRMMDP")@(CONF,NP))
   . .I AP="" S AP=$P(A,"\",3)
   . .S PRNP=AP
   . .W "<td>" D SELMDP(NP,CONF,PRNP) W "</td>"
   .W "</tr>",!
   W "</table>",!
   ;
   W "<br>",!
   ;
   D DIVBUT
 W "</div>",!
 Q
 ;
SELMDP(NP,CONF,PRN) ;
 W "<select id=""mdp"_NP_"_"_CONF_""" >",!
  N N S N="" F  S N=$O(@$$^W4DEV@(N)) Q:N=""  D
  .N A S A=$G(^(N))
  .W "<option value="""_N_""" "
  .I N=PRN W " selected=""selected"" "
  .W " >",!
  . W N_" : "_A
  .W "</option>",!
 W "</select>",!
 Q
 ;
DIVBUT ;
 D ^W4DIVBUT("SB")
 Q
 ;
SAVE(PRM) ;
 N CONF,CUR,I
 S CONF=$P(PRM,";") I CONF="" Q -1
 S CUR=$P(PRM,";",2)
 ;
 K @$$^W4GL("W4PRMMDP")@(CONF)
 ;
 F I=3:1:$L(PRM,";") D
 .S COUPL=$P(PRM,";",I)
 .S NOM=$P($E(COUPL,4,5),"_")
 .S VL=$P(COUPL,"=",2)
 .I NOM=""!(VL="") Q
 .S @$$^W4GL("W4PRMMDP")@(CONF,NOM)=VL
 .I CONF=CUR S $P(@$$^W4PRM@("MDP",NOM),"\",3)=VL
 ;
 S @$$^W4GL("W4PRMMDP")=CUR
 ;
 Q 1
 ;
 ;
MAXCONF(STAM) ;
 N MAXCONF S MAXCONF=$G(%ARG("MAXCONF"))
 I MAXCONF<1 S MAXCONF=2
 Q MAXCONF
 
