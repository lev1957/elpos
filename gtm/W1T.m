W1T ; [ 17.06.26 10:50 ] [ 02.12.25 11:57 ] [ 01.12.25 19:29 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
 D ^%W1HD("!TABLE GENERATOR")
 S GLNM=$G(%ARG("GLNM"))
 W "<p></p>",!
 W "<p>"
  W $$H2U^%L1FRM("MUMPS uaew")_$$NBSP^%L1FRM(2)
   W "<input type=""text"" id=""glob"" size=""8"" value="""_GLNM_""" onKeyUp=""EnglishOnly(event,'glob')"" />"
   W $$NBSP^%L1FRM(2)
   W "<button onClick=""Edit()"" >"_$$^%W1DICT("SHOW")_"</button>",!
   W $$NBSP^%L1FRM(2)
   W "<button onClick=""Back2Ut()"" style=""color:red"" >"_$$^%W1DICT("BACK")_"</button>",!
   W $$NBSP^%L1FRM(5)
   W $$H2U^%L1FRM("dlah my")_$$NBSP^%L1FRM(2)
   W "<input type=""text"" id=""tbname"" size=""50"" value="""_$$CLRKV($$NAME(GLNM))_"""/>"
 W "</p>",!
 
 W "<table>",!
  W "<tr>",!
   W "<td>"_$$H2U^%L1FRM("gztn `hli`y")_$$NBSP^%L1FRM(2)
    W "<input type=""text"" id=""key"" size=""30"" value="""_$$CLRKV($$KEY(GLNM))_"""/>"
   W "</td>"
   ;
   W "<td>"_$$H2U^%L1FRM("gztn jxe`")_$$NBSP^%L1FRM(2)
    W "<input type=""text"" id=""keyln"" size=""2"" onFocus=""this.select()"" value="""_$$KEYLN(GLNM)_"""/>"
   W "</td>"
   ;
   W "<td>"_$$H2U^%L1FRM("beq")_$$NBSP^%L1FRM(2)
    W "<select id=""keysug"">",!
     W "<option "_$$KEYSUG(GLNM,"E")_">E</option>",!
     W "<option "_$$KEYSUG(GLNM,"H")_">H</option>",!
     W "<option "_$$KEYSUG(GLNM,"D")_">D</option>",!
     W "<option "_$$KEYSUG(GLNM,"T")_">T</option>",!
    W "</select>",!
   W "</td>"
 W "</tr>",!
 ;
  W "<tr>",!
   W "<td>"_$$H2U^%L1FRM("oezpl dzli`y")_$$NBSP^%L1FRM(2)
    W "<input type=""text"" id=""data"" size=""30"" value="""_$$CLRKV($$DATA(GLNM))_"""/>"
   W "</td>"
   ;
   W "<td>"_$$H2U^%L1FRM("oezp jxe`")_$$NBSP^%L1FRM(2)
    W "<input type=""text"" id=""dataln"" onFocus=""this.select()"" size=""2"" value="""_$$DATALN(GLNM)_"""/>"
   W "</td>"
   ;
   W "<td>"_$$H2U^%L1FRM("beq")_$$NBSP^%L1FRM(2)
    W "<select id=""datasug"">",!
     W "<option "_$$DATASUG(GLNM,"E")_">E</option>",!
     W "<option "_$$DATASUG(GLNM,"H")_">H</option>",!
     W "<option "_$$DATASUG(GLNM,"D")_">D</option>",!
     W "<option "_$$DATASUG(GLNM,"T")_">T</option>",!
    W "</select>",!
   W "</td>"
 W "</tr>",!
 W "</table>",! 
 ;
 I GLNM'="" D
 .W "<table id=""TbDop"" width=""80%"" >",!
 .W "<tr>"
 . W "<th>"_$$H2U^%L1FRM("sqep oezp my")_"</th>"
 . W "<th>"_$$H2U^%L1FRM("jxe`")_"</th>"
 . W "<th>"_$$H2U^%L1FRM("beq")_"</th>"
 . W "<th>"_$$H2U^%L1FRM("laelb")_"</th>"
 . W "<th>"_$$H2U^%L1FRM("daeg dcy")_"</th>"
 . W "<th>"_$$H2U^%L1FRM("lcgn zxixa")_"</th>"
 .W "</tr>",!
 .
 .S RZD=$G(@$$GL(GLNM)@("RZD")) I RZD="" S RZD="\"
 . F N=1:1:15 D 
 ..N A S A=$G(^(N))
 ..W "<tr>"
 ..N VL S VL=$$H2U^%L1FRM($P(A,RZD,1))
 .. W "<td>"
 ..  W "<input type=""text"" id=""name"_N_""" size=30 value="""_$$CLRKV(VL)_"""/>"
 .. W "</td>",!  
 ..
 .. S VL=$P(A,RZD,2)
 .. W "<td>"
 ..  W "<input type=""text"" id=""ln"_N_""" size=2 onFocus=""this.select()"" value="""_VL_"""/>"
 .. W "</td>",!  
 ..
 .. W "<td>"
 ..  W "<select id=""sug"_N_""">",!
 ..    W "<option "_$$DOPSUG(GLNM,"E",N)_">E</option>",!
 ..    W "<option "_$$DOPSUG(GLNM,"H",N)_">H</option>",!
 ..    W "<option "_$$DOPSUG(GLNM,"D",N)_">D</option>",!
 ..    W "<option "_$$DOPSUG(GLNM,"T",N)_">T</option>",!
 ..  W "</select>",! 
 .. W "</td>",!  
 ..
 .. S VL=$P(A,RZD,4)
 .. W "<td>"
 ..  W "<input type=""text"" dir=""LTR"" id=""glob"_N_""" size=9 value="""_VL_"""/>"
 .. W "</td>",!  
 ..
 .. S VL=$P(A,RZD,5)
 .. W "<td>"
 ..  W "<input type=""checkbox"" id=""must"_N_""" "_$S(VL="Y"!(VL=1):" checked=""checked"" ",1:"")_" />"
 .. W "</td>",!  
 ..
 .. S VL=$P(A,RZD,6)
 .. W "<td>"
 ..  W "<input type=""text"" id=""dflt"_N_""" size=8 value="""_VL_"""/>"
 .. W "</td>",!  
 ..
 ..W "</tr>",!
 .W "</table>",! 
 .
 .W "<p>&nbsp;</p>",!
 .D ^W4SBMBCK
 W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 N (JB,%ARG,%REM,PRM)
 ;;S ^AA("W1T-SAVE","PRM")=PRM
 S PRMDOP=$P(PRM,"<>",2,200)
 S PRM=$P(PRM,"<>")
 S GLNM=$P(PRM,"~") I GLNM="" Q "!GLOBAL NOT DEFINED;glob"
 S TBNM=$$CNWEB^%L1FRM($P(PRM,"~",2)) I TBNM="" Q "TABLE NAME NOT DEFINED;tbname"
 S KEY=$$CNWEB^%L1FRM($P(PRM,"~",3)) I KEY="" Q "KEY NAME NOT DEFINED;key"
 S KEYLN=$P(PRM,"~",4) I 'KEYLN Q "MAX KEY LENGTH NOT DEFINED;keyln"
 S KEYSUG=$P(PRM,"~",5)
 S DATA=$$CNWEB^%L1FRM($P(PRM,"~",6)) I DATA="" Q "NAME OF MAIN FIELD NOT DEFINED;data"
 S DATALN=$P(PRM,"~",7) I DATALN="" Q "MAX LENGTH OF MAIN FIELD NOT DEFINED;dataln"
 S DATASUG=$P(PRM,"~",8)
 S RZD=$P(PRM,"~",9) I RZD="" S RZD="\"
 ;
 N GL S GL=$$GL(GLNM)
 S @GL=$$HB(TBNM)_RZD_$$HB(KEY)_RZD_KEYLN_RZD_$$HB(DATA)_RZD_DATALN_RZD_RZD_KEYSUG_RZD_DATASUG
 S @GL@("RZD")=RZD
 ;
 S ER=""
 F I=1:1:$L(PRMDOP,"<>") D  Q:$L(ER)
 .S DP=$P(PRMDOP,"<>",I)
 .S NM=$$HB($$CNWEB^%L1FRM($P(DP,"~",1)))
 .S DL=$P(DP,"~",2)
 .S SUG=$P(DP,"~",3)
 .S GLOB=$P(DP,"~",4)
 .I (DL!(GLOB'=""))&(NM="") S ER="NAME FIELD NOT DEFINED;name"_I Q
 .I NM'=""&'DL S ER="LENGTH FIELD NOT DEFINED;ln"_I Q
 .I NM="" Q
 .S MUST=$P(DP,"~",5) S MUST=$S(MUST=1!(MUST="Y"):"Y",1:"N")
 .S DFLT=$P(DP,"~",6)
 .S ST=NM_RZD_DL_RZD_SUG_RZD_GLOB_RZD_MUST_RZD_DFLT
 .S @GL@(I)=ST
 ;
 I ER'="" Q ER
 Q 1
 ;
 ;
NAME(GLNM) ;
 I $G(GLNM)="" Q ""
 Q $$H2U^%L1FRM($P($G(@$$GL(GLNM)),"\"))
 ;
KEY(GLNM) ;
 I $G(GLNM)="" Q ""
 Q $$H2U^%L1FRM($P($G(@$$GL(GLNM)),"\",2))
 ;
KEYLN(GLNM) ;
 I $G(GLNM)="" Q ""
 Q $P($G(@$$GL(GLNM)),"\",3)
 ;
DATA(GLNM) ;
 I $G(GLNM)="" Q ""
 Q $$H2U^%L1FRM($P($G(@$$GL(GLNM)),"\",4))
 ;
DATALN(GLNM) ;
 I $G(GLNM)="" Q ""
 Q $P($G(@$$GL(GLNM)),"\",5)
 ;
KEYSUG(GLNM,IND) ;
 I $G(GLNM)="" Q ""
 N VL S VL=$P($G(@$$GL(GLNM)),"\",7)
 I VL=IND Q " selected=""selected"" "
 Q ""
 ;
DATASUG(GLNM,IND) ;
 I $G(GLNM)="" Q ""
 N VL S VL=$P($G(@$$GL(GLNM)),"\",8)
 I VL=IND Q " selected=""selected"" "
 Q ""
 ;
DOPSUG(GLNM,IND,I) ;
 I $G(GLNM)="" Q ""
 N VL S VL=$P($G(@$$GL(GLNM)@(I)),"\",3)
 I VL=IND Q " selected=""selected"" "
 Q ""
 ;
GL(GLNM) ;
 Q $$^W4GL("TABLs")_"("""_GLNM_""")"
 ;
CLRKV(VL)
 Q $$RPL^%L1FRM(VL,"""","&quot;")
 ;
HB(TX) ;
 Q $$INVH^%L1FRM(TX)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
