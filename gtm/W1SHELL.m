W1SHELL ; [ 18.01.26 08:55 ] [ 11.01.26 08:32 ] [ 05.01.24 12:55 ] 
 N (JB,%ARG,%REM)
 S RZ=100
 W "<div dir=""LTR"" align=""center"">",!
  W "<table>",!
   W "<tr>",!
   W " <td width=""20%"" align=""left"">"
    W "Session "_JB_" [ "_$$^W4MYDVN_" ]",!
    W $$NBSP^%L1FRM(3)
     W "<span id=""curtime"" style=""font-size:"_$$^W3FSZ(12)_";color:brown;font-weight:bold"">"_$ZD($H,"24:60")_"</span>"
   W " </td>"
   W "<td>&nbsp;</td>" 
   W "<td>"
    D ^W4BCK
   W "</td>"
   W "</tr>"
  W "</table>",!
  ;
  W "<br>",!
  ;
  S WD=60
  N LENSZ S LENSZ=120
  I $$1024^W4WDSCR S LENSZ=90
  I $$^W4TABLET=2 S LENSZ=40
  ;
  ;;S VL1="mumps -r ^%L3RI 'PROG.R'" 
  ;;S VL2="mumps -r ^%L3GI 'GLOB.G'" 
  ;;S VL3="unzip /home/gtmuser/ZIP -d /home/gtmuser/jsp/"
  ;;S VL4="find / -type f -size +100M -exec ls -lh {} \; 2>/dev/null" 
  ;;S VL5="find . -type f | wc -l" 
  ;
  W "<table width=""98%"">",!
   S K=0
   F I=1:2:RZ D
   .S K=K+1
   .W "<tr>"
   . S NN=I\2+1 
   . W " <td width=""5"">"_NN_"</td>"
   . W "<td width="""_WD_"%""><input style=""color:blue"" id=""cmd"_NN_""" size="""_LENSZ_""" value="""_$G(@("VL"_K))_"""></td>"
   . W "<td width=""5%""><input type=""button"" value=""Do"" onClick=""Cmd('"_NN_"','"_I_"')"" ></td>"
   . W "<td><input type=""button"" value=""Clear"" onClick=""Clear('"_NN_"','"_I_"')"" ></td>"
   .W "</tr>",!
   .W "<tr>"
   .W "<td>&nbsp;</td>"
   . W "<td id=""ou"_NN_""">&nbsp;</td>"
   .W "</tr>",!
  W "</table>",!
 W "</div>",! 
 Q
 ;
CMD(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D TMP K @TMP
 S NN=$P(PRM,";")
 S PRM=$P(PRM,";",2,255)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^W1SHELL"
 D FL(NN)
 I $$EXIST^%L1ZOS(FL) ZSY "rm "_FL
 C FL:(DELETE)
 S CMD=$P(PRM," ")
 I CMD="cd"!(CMD="vi")!(CMD="top") Q "COMMAND IS NOT AVAILABLE FROM THIS PROGRAMM !"
 ;
 ZSY PRM_" >> "_FL
 D FL(NN)
 I '$$EXIST^%L1ZOS(FL) Q "&nbsp;"
 O FL:(REWIND:READONLY)
 S OU=""
 F II=1:1:1000 U FL R A Q:$ZEOF  S @TMP@(II)=A
 C FL
 S:OU="" OU="&nbsp;"
 Q "$ZSY="_$ZSY_";"_II
 ;
FL(NN) ;
 S FL="/tmp/w1shell"_JB_"."_NN
 Q
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
OU(II)
 N (JB,%ARG,%REM,II)
 D TMP 
 S OU=$$RPL^%L1FRM($G(@TMP@(II)),"<","[OP]")
 S OU=$$RPL^%L1FRM(OU,">","[CL]")
 S O1=""
 F J=1:1:$L(OU) D
 .I $A(OU,J)<32!($A(OU,J)>126) Q
 .S O1=O1_$E(OU,J)
 Q O1
 ;
ER() ;
 Q "ERROR "_$ZS
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
