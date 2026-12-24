W4PZLTM(SH) ; [ 25.10.18 17:56 ] [ 15.05.18 10:23 ] [ 18.12.17 09:05 ] 
 N (JB,%ARG,SH)
 S TM=$$CMNST^W3HZMST(JB,SH)
 S TOSHAAHZ=$$TIME(TM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 W "<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"
  W $$^%W1DICT("TYPEORDERTIME")
 W "</span><br><br>",!
 D SHAA
 W "<br><br><br>",!
 I SH="NEW" S SH=$O(@$$^W4TMPORD@(99999),-1)
 S %ARG("W4SBM")=SH
 D ^W4BTN("SUBMIT","Submit('"_SH_"')","green")
 W "<br><br>",!
 W "</div>",!
 Q
 ;
SHAA
 W "<select style=""background-color:yellow"" "
 W " id=""TOSHAAmnid"" "
 W " >"
 ;
 F I=0:5:55 D
 .W "<option value="""_I_""""
 .I +I=+$P(TOSHAAHZ,":",2) W " selected=""selected"" "
 .W " >"_$TR($J(I,2)," ",0)_"</option>",!
 W "</select>",!
 ;
 W "<select style=""background-color:yellow"" "
 W " id=""TOSHAAhrid"" "
 W " >"
 N I F I=0:1:23 D
 .W "<option value="""_I_""" "
 .I +I=+TOSHAAHZ W " selected=""selected"" "
 .W ">"
 . W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 ;
 Q
 ;
 ;
SET(PRM) ;
 N (JB,%ARG,PRM)
 S SH=$P(PRM,";")
 S TM=$P(PRM,";",2)
 I TM'[":" Q 0
 S TM=$TR($J($P(TM,":"),2)," ",0)_":"_$TR($J($P(TM,":",2),2)," ",0)
 I $$PLUSTIME^W4PRM S TM=TM_"-"_$$SHIFTSHAA^W4PIZUL(TM)
 S $P(@$$^W4TMPORD@(SH),"~",7)=TM_" gewll drbd onf"
 Q 1
 ;
TIME(TX) ; 
 N TM,J S TM="",J=0
TIMEJ S J=J+1 I J>$L(TX) G TIMEE
 I $E(TX,J)'?1N G TIMEJ
 I $E(TX,J,255)?1N.N1":"2N.E D  G TIMEE
 .S TM=$E(TX,J,J+4)
 .S TM=$TR($J($P(TM,":"),2)," ",0)_":"_$TR($J(+$P(TM,":",2),2)," ",0)
 E  G TIMEJ
TIMEE Q TM
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
