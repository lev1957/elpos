 ; [ 06.01.26 11:33 ] [ 
W1GLED ; [ 06.01.26 11:32 ] [ 23.10.25 13:09 ] [ 22.10.25 13:11 ] 
 N (JB,%ARG,%REM)
 W "<div>",!
 W "<br>",!
 W "Global Name : ^"
 W "&nbsp;<input id=""gl"" type=""text"" size=""38"">"
 W $$NBSP^%L1FRM(5)
 W "Delimeter : "
 W "&nbsp;<input id=""dlm"" type=""text"" size=""1"">"
 W $$NBSP^%L1FRM(5)
 W "Max. Cols. : "
 W "&nbsp;<input id=""cols"" type=""text"" size=""2"">"
 ;
 W "&nbsp;<input type=""button"" value=""Edit"" onClick=""Edit()"">"
 W $$NBSP^%L1FRM($$^W4KF(10))
 W "<input type=""button"" id=""Cmd"" style=""color:blue"" value=""Command"" onClick=""Cmd()"">",!
 W $$NBSP^%L1FRM($$^W4KF(5))
 W "<input type=""button"" id=""Save"" style=""color:green;visibility:hidden"" value=""Save"" onClick=""Save()"">",!
 W $$NBSP^%L1FRM($$^W4KF(5))
 W "<input type=""button"" id=""Exit"" style=""color:red"" value=""Exit"" onClick=""Back()"">",!
 ;
 W "<br><br>",!
 W "<iframe id=""ifrgl"" width=""98%"" height=""80%"" ></iframe>",!
 W "<br><br>",!
 W "&nbsp;<input type=""button"" value=""English"" onClick=""Edit('E')"">",!
 W "&nbsp;<input type=""button"" value=""Hebrew"" onClick=""Edit('H')"">",!
 W "</div>",!
END Q
 ;
 ;
SEARCH ;
 W "<div dir="""_$$^%W1DIR_""">"
  W $$^%W1DICT("SEARCH")_$$NBSP^%L1FRM(2)
    W "<input type=""text"" id=""search"" size=""35"" "
    W " onClick='this.select()' " 
    W " />&nbsp;"
    D ^W4BUTTON("SrchDn",">","FindText('search',false,GetId('ifrgl').contentWindow)","width:25px;height:25px;background-color:lightgrey")
    W "&nbsp;" 
    D ^W4BUTTON("SrchUp","<","FindText('search',true,self.frames[0])","width:25px;height:25px;background-color:lightgrey")
  W "</div>",!
 Q
 ;
 ;
SAVE(STAM) ;
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^W1GLED"
 S VRM=$$^W4MAIN("VRM")
 N I F I=1:1 Q:'$D(@VRM@(I))  D
 .N A S A=$G(^(I)) 
 .I $D(@VRM@(I,"CHN")) D
 ..S IND=$P(A,"=")
 ..S CONT=$P(A,"=",2,200)
 ..S @IND=CONT
 K @VRM
 Q 1
 ;
COMMAND ; 
ER ;
 Q $ZS
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
