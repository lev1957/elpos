W4MLMKDM ; [ 15.08.14 12:16 ] [ 13.08.14 20:53 ] [ 04.08.14 22:00 ]
 N (JB,%ARG,%REM)
 N MLMIDA S MLMIDA=$$^W4GL("MLMIDA")
 W "<br>"
 W "<div align=""center"" dir=""RTL"" "
 ; W "style=""width:100%;overflow-x:scroll;overflow-y:hidden"" "
 W ">",!
 S HG=26
 ;
 D EXAMPLE
 W "<br>",!
 ;
 W "<table id=""Tbl"" style=""font-size:"_$$^W3FSZ(10)_""" >",!
  W "<tr>"
   W "<th >&nbsp;&nbsp;"_$$H2U^%L1FRM("dcigil\dcigin")_"&nbsp;&nbsp;</th>"
   S N="" F  S N=$O(@MLMIDA@(N)) Q:N=""  D
   .S A=$G(^(N))
   .W "<th>"_$$H2U^%L1FRM("-l")_" "_$$H2U^%L1FRM(A)_"</th>"
  W "</tr>",!
  ;
  S N="" F I=1:1 S N=$O(@MLMIDA@(N)) Q:N=""  D
  .S A=$G(^(N))
  .W "<tr style=""height:"_HG_"px"">"
  . W "<td class=""fix"" >"
  .   W $$H2U^%L1FRM("-n")_" "_$$H2U^%L1FRM(A)
  . W "</td>",!
  . S N1="" F J=1:1  S N1=$O(@MLMIDA@(N1)) Q:N1=""  D
  . . W "<td id=""td"_I_"-"_J_""" align=""center"">"
  . .  S VL=$G(@$$^W4GL("MLMKDM")@(N,N1))
  . .  W "<input type=""text"" id=""from"_N_"to"_N1_""" "
  . .  W " style=""font-size:"_$$^W3FSZ(10)_";font-weight:bold"" "
  . .  W " value="""_VL_""" size=""4"" "
  . .  W " onKeyUp=""OnKeyUp()"" "
  . .  W " onFocus=""OnFocus("_I_","_J_",this)"" />"
  . . W "</td>"
  .W "</tr>",!
  W "</table>",!
  W "<br><br><br>",!
  W "</div>",!
 Q
 ;
SAVE(PRM) ;
 N I,TRI,EM1,EM2,KF
 K @$$^W4GL("MLMKDM")
 I $E(PRM,$L(PRM))=";" S PRM=$E(PRM,1,$L(PRM)-1)
 F I=1:1:$L(PRM,";") D
 .S TRI=$P(PRM,";",I)
 .S EM1=$P(TRI,"~")
 .S EM2=$P(TRI,"~",2)
 .S KF=$P(TRI,"~",3)
 .I EM1,EM2,KF S @$$^W4GL("MLMKDM")@(EM1,EM2)=KF
 Q 1
 ;
EXAMPLE ;
 W "<table width=""96%"" dir="""_$$^%W1DIR_""" "
   W " style=""background-color:lightyellow;border:1px brown solid"" "
  W " >",!
  W "<tr>"
   W "<td width=""10%"">"_$$H2U^%L1FRM(": dnbecl")_"</td>",!
   W "<td width=""90%"">"
    W $$H2U^%L1FRM(" 1000 `ed dxnd mcwn mxbl b""wn ")
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>&nbsp;</td>"
   W "<td>"
    W $$H2U^%L1FRM(" 0.330 `ed dxnd mcwn xhill xhil 0.33 weawan ")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q  ;
 ;
RKV(TXT) ;
 N ST
 S ST="<span style=""font-weight:bold;color:red"">"
 S ST=ST_$$H2U^%L1FRM(TXT)
 S ST=ST_"</span>"
 Q ST
