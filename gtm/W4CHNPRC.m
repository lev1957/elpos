W4CHNPRC ; [ 23.11.24 19:55 ] [ 22.11.24 04:04 ] [ 21.11.24 17:25 ] 
 N (JB,%ARG,PRM)
 W "<br>",!
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  ; 
  W "<table width=""80%"">",!
   W "<tr>",!
    W "<td>",! 
     D SELGR
    W "</td>",!
    ;
    W "<td>",!
     D SELCHN
    W "</td>",!
    ;
    W "<td>",!
     D SELIGUL
    W "</td>",!
    ;
    W "<td>",!
     D SBMBCK
    W "</td>",!
 ;
    W "</tr>",!
   W "</table>",! 
  W "</div>",!
 Q
 ;
 ;
SELGR ;
  W $$^%W1DICT("CHOICEGRIT") W $$NBSP^%L1FRM(2)
  W "<select id=""kvz"">",!
  W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
   S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
   .W "<option value="""_N_""">"_$$H2U^%L1FRM($G(^(N)))_"</option>",!
  W "</select>",!
 Q
 ;
SELCHN ;
  W $$^%W1DICT("CHOICEPRCCHNG") W $$NBSP^%L1FRM(2)
  W "<select id=""chn"">",!
   F I=-10:1:99 D
   .W "<option value="""_I_""" "
   .I I=0 W "selected=""selected"" "
   .N SGN S SGN=$S(I>0:"+",I<0:"-",1:"")
  .S I1=I I I<0 S I1=-I
   .W ">"_I1_"%"_SGN_"</option>",!   
  W "</select>",!
  Q
  ;
SELIGUL ;
 W $$^%W1DICT("CHOICEIGUL") W $$NBSP^%L1FRM(2)
 W "<select id=""igul"">",!
  F I=0,10,1 D
  .S MTB=$S(I=1:$$^%W1DICT("NIS"),1:$$^%W1DICT("zexeb`"))
  .W "<option value="""_I_""">"_I_" "_MTB_"</option>",!
 W "</select>",!
 Q
 ;
SBMBCK ;
 D ^W4SBMBCK
 Q
 ;
CHNPRC(PRM) ;
 N (JB,PRM)
 S KV=$P(PRM,";")
 S CHN=$P(PRM,";",2)
 S IGUL=$P(PRM,";",3)
 S GLPAR=$$^W4GL("PAR")
 S GLPAR00=$$^W4GL("PAR00") K @GLPAR00
 ;
 M @GLPAR00=@GLPAR
 ;
 S N="" F  S N=$O(@GLPAR@(N)) Q:N=""  D
 .S SUG=$$SUG^W4P(N)
 .I KV,+KV'=+SUG Q
 .S MH=$J($$MH^W4P(N),2,2)
 .S MH=MH*(100+CHN)*.01
 .I IGUL D
 ..S DR=$P(MH,".",2)
 ..I IGUL=10 S MH=$J($J(MH,1,1),2,2) Q
 ..I IGUL=1 S MH=$J($J(MH,0,0),2,2) Q
 .S $P(@GLPAR@(N),"**",2)=MH
 Q
 
 
 
 
 
 
 
 
 
 
