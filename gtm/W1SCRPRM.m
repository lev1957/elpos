W1SCRPRM(SUG,NOM) ; [ 04.06.26 09:56 ] [ 12.04.26 09:19 ] [ 09.03.26 03:56 ] 
 N (JB,%ARG,%REM,NOM,SUG)
 S SCR=$$GETP^%W1PRM("SCR")
 ;
 W "<div align=""center"" dir=""LTR"">",!
 I SCR="" D  Q
 .W "<p style=""align:center;font-size:"_$$^W3FSZ(14)_""">",!
 . W "SCREEN NOT DEFINED !" 
 .W "</p>",!
 ;
 I 'NOM D  Q
 .W "<p style=""align:center;font-size:"_$$^W3FSZ(14)_""">",!
 . W "FIELD NUMBER NOT DEFINED !" 
 . D PUT^%W1PRM("SCRFLDNOM",NOM)
 .W "</p>",!
 ;
 W " <p style=""text-align:center;color:green;font-size:"_$$^W3FSZ(14)_""">"
  W $$^%W1DICT(SUG_"-PARAMETER NUMBER")_" : "_NOM
 W " </p>"
 W " <p></p>",!
 ;
 W "<style>input { direction:LTR }</style>",!
 ; 
 W "<table border=""1"" "
  W "cellspacing=""0"" cellpadding=""3"" >"
  ;
  I SUG="G" D HEADER
  ;
  W "<tr>"
  W " <td>"
   W "NAME"
  W " </td>"
  N NM S NM=$$NAME(NOM)
  W " <td>"
   W "<input type=""text"" id=""NAME"" value="""_NM_"""/>"
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W "TYPE"
  W " </td>"
  W " <td>"
   D TYPE(NOM)
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W "LENGTH"
  W " </td>"
  W " <td>"
   D LENGTH(NOM)
  W " </td>"
  W "</tr>",!
  ;
 W "<tr>"
 W " <td>"
  W "AFTER DOT"
 W " </td>"
 W " <td>"
  D DR(NOM)
 W " </td>"
 W "</tr>",!
 ;
  W "<tr>"
  W " <td>"
   W "OUTPUT"
  W " </td>"
  W " <td>"
   W " <input type=""checkbox"" id=""OUT"" "_$$CHOUT(NOM)_" />" 
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W "MUST"
  W " </td>"
  W " <td>"
   W " <input type=""checkbox"" id=""MUST"" "_$$CHMUST(NOM)_" />" 
  W " </td>"
  W "</tr>",!
  ;
  ;
  F I=1:1:2 D
  .W "<tr>"
  .W " <td>"
  . W "MUMPS COMMAND "_I
  .W " </td>"
  .W " <td>"
  . D COMMAND(NOM,I)
  .W " </td>"
  .W "</tr>",!
  ;
 W "</table>",!
 ;
 W "<br>",!
 W "<div id=""divbut"">",!
 W "<table>",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_SUG_"','"_NOM_"')","color:green",",,,70")
   W "</td>"
  W "</tr>",! 
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 Q
 ;
 ;
HEADER ;
 W "<tr>"
 W " <td>"
  W "HEADER"
 W " </td>"
 W " <td>"
  S SHEM=$G(@$$GL@(SCR,SUG,NOM,"SHEM"))
  W $$H2U^%L1FRM(SHEM)
 W " </td>"
 W "</tr>",!
 Q 
 ;
 ;
NAME(NOM)
 N NM S NM=$G(@$$GL@(SCR,SUG,"NM",NOM))
 Q NM
 ;
TYPE(NOM) 
 N TYP S TYP=$G(@$$GL@(SCR,SUG,NOM,"TYP"))
 N I
 W "<select id=""TYPE"" onchange=""ChangeType()"" >",!
 F I="E","N","H","HH","D","T","B" D
 .W "<option value="""_I_""""
 .I I=TYP W " selected=""selected"" " 
 .W ">" 
 .W I
 .W "</option>",!
 W "</select>",! 
 Q
 ;
LENGTH(NOM) 
 N LN S LN=$G(@$$GL@(SCR,SUG,NOM,"LMAX"))
 N I
 W "<select id=""LN"">",!
 F I=1:1:80 D
 .W "<option value="""_I_""""
 .I I=LN W " selected=""selected"" " 
 .W ">" 
 .W I
 .W "</option>",!
 W "</select>",! 
 Q
 ;
DR(NOM) 
 N DR S DR=+$P($G(@$$GL@(SCR,SUG,NOM,"CRD")),",",5)
 N I
 W "<select id=""DR"" "
 I $G(@$$GL@(SCR,SUG,NOM,"TYP"))'="N" S DR=0 W "disabled=""disabled"" "
 W ">",!
 F I=0:1:3 D
 .W "<option value="""_I_""""
 .I I=DR W " selected=""selected"" " 
 .W ">" 
 .W I
 .W "</option>",!
 W "</select>",! 
 Q
 ;
CHOUT(NOM) 
 I $D(@$$GL@(SCR,SUG,NOM,"OUTPUT")),^("OUTPUT")="" S ^("OUTPUT")=1
 N OUT S OUT=$G(@$$GL@(SCR,SUG,NOM,"OUTPUT"))
 I OUT=1!(OUT="Y") Q "checked=""checked"" "
 Q ""
 ;
CHMUST(NOM) 
 N MUST S MUST=$G(@$$GL@(SCR,SUG,NOM,"MUST"))
 I MUST=1!(MUST="Y") Q "checked=""checked"" "
 Q ""
 ;
COMMAND(NOM,I)
 N CMD
 S CMD=$G(@$$GL@(SCR,SUG,NOM,"MUMPS"_I))
 W "<textarea dir=""LTR"" id=""CMD"_I_""" cols=""50"" rows=""3"" >",!
  W CMD
 W "</textarea>",!
 W "<button onclick=""ShowProgramm('CMD"_I_"')"">Show Programm</button>",!
 Q
 ;
GL() ;
 Q $$^W4GL("SCR")
 ;
 ;
SAVE(PRM) ;
 N (JB,PRM)
 S SCR=$$GETP^%W1PRM("SCR") I SCR="" Q "SCREEN NOT DEFINED !"
 ;
 D PRS^%L1FRM(PRM,"SUG<<>>NOM<<>>NAME<<>>TYP<<>>LN<<>>DR<<>>OUT<<>>MUST<<>>CMD1<<>>CMD2","<<>>")
 I SUG="" Q "PARAMETER KIND IS NOT DEFINED !"
 I NOM="" Q "FIELD NUMBER IS NOT DEFINED !"
 I NAME="" Q "FIELD NAME IS NOT DEFINED !"
 ;
 S @$$GL@(SCR,SUG,"NM",NOM)=NAME
 S @$$GL@(SCR,SUG,"NAME",NAME)=NOM
 S @$$GL@(SCR,SUG,NOM,"TYP")=TYP
 S @$$GL@(SCR,SUG,NOM,"LMAX")=LN
 S @$$GL@(SCR,SUG,NOM,"OUTPUT")=OUT
 I OUT=1!(OUT="Y") S MUST=""
 S @$$GL@(SCR,SUG,NOM,"MUST")=MUST
 S @$$GL@(SCR,SUG,NOM,"MUMPS1")=CMD1
 S @$$GL@(SCR,SUG,NOM,"MUMPS2")=CMD2
 ;
 S $P(@$$GL@(SCR,SUG,NOM,"CRD"),",",3)=TYP
 S $P(@$$GL@(SCR,SUG,NOM,"CRD"),",",4)=LN
 S $P(@$$GL@(SCR,SUG,NOM,"CRD"),",",5)=$G(DR)
 Q 1
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
